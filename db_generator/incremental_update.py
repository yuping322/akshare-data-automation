#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
增量更新脚本 - 按数据库增量更新
参考: code/duckdb_update.py
功能:
1. 查询每个表的最新日期
2. 只获取最新日期之后的数据
3. 使用COPY命令高性能导入
4. 错误隔离（单个接口失败不影响其他）
"""

import os
import json
import logging
import time
import argparse
from pathlib import Path
from typing import Dict, Optional, Tuple, List
from datetime import datetime, timedelta
import duckdb
import pandas as pd
import akshare as ak

logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/incremental_update.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class IncrementalUpdater:
    """增量更新器 - 按数据库更新"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        temp_dir: str = "/tmp/incremental_update",
        config_path: str = "db_generator/config/interface_file_mapping.json",
        sleep_seconds: float = 0.5
    ):
        """
        初始化增量更新器
        
        Args:
            db_dir: 数据库目录
            temp_dir: 临时文件目录
            config_path: 接口映射配置文件路径
            sleep_seconds: API调用间隔（秒）
        """
        self.db_dir = Path(db_dir)
        self.temp_dir = Path(temp_dir)
        self.config_path = Path(config_path)
        self.sleep_seconds = sleep_seconds
        
        # 创建临时目录
        self.temp_dir.mkdir(parents=True, exist_ok=True)
        
        # 创建日志目录
        Path('db_generator/logs').mkdir(parents=True, exist_ok=True)
        
        # 加载接口映射配置
        self.interface_mapping = self._load_interface_mapping()
        
        # 统计信息
        self.stats = {
            'total': 0,
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'total_new_rows': 0,
            'errors': []
        }
    
    def _load_interface_mapping(self) -> Dict:
        """加载接口映射配置"""
        try:
            with open(self.config_path, 'r', encoding='utf-8') as f:
                return json.load(f)
        except Exception as e:
            logger.error(f"加载接口映射配置失败: {e}")
            return {}
    
    def _get_database_path(self, database_name: str) -> Path:
        """获取数据库文件路径"""
        return self.db_dir / f"{database_name}.duckdb"
    
    def _ensure_update_log_table(self, con: duckdb.DuckDBPyConnection):
        """确保update_log表存在"""
        try:
            con.execute("""
                CREATE TABLE IF NOT EXISTS update_log (
                    interface VARCHAR,
                    database VARCHAR,
                    last_date DATE,
                    new_rows INTEGER,
                    update_time TIMESTAMP,
                    status VARCHAR,
                    error_message VARCHAR
                )
            """)
        except Exception as e:
            logger.warning(f"创建update_log表失败: {e}")
    
    def _identify_date_field(self, con: duckdb.DuckDBPyConnection, table_name: str) -> Optional[str]:
        """
        识别表中的日期字段
        
        Args:
            con: 数据库连接
            table_name: 表名
        
        Returns:
            日期字段名，如果没有则返回None
        """
        try:
            # 获取表的所有列
            columns = con.execute(f"DESCRIBE {table_name}").fetchall()
            
            # 常见的日期字段名
            date_candidates = ['日期', 'date', '报告日', '交易日期', '时间', 
                             'trade_date', 'report_date', '日', 'Date']
            
            # 首先查找常见的日期字段名
            for col_name, col_type, *_ in columns:
                if col_name in date_candidates:
                    return col_name
            
            # 查找DATE类型的列
            for col_name, col_type, *_ in columns:
                if 'DATE' in col_type.upper():
                    return col_name
            
            # 查找包含"日期"或"date"的列名
            for col_name, col_type, *_ in columns:
                if '日期' in col_name or 'date' in col_name.lower():
                    return col_name
            
            return None
            
        except Exception as e:
            logger.error(f"识别日期字段失败: {e}")
            return None
    
    def _get_table_last_date(self, con: duckdb.DuckDBPyConnection, table_name: str) -> Tuple[Optional[str], Optional[str]]:
        """
        获取表的最新日期
        
        Args:
            con: 数据库连接
            table_name: 表名
        
        Returns:
            (最新日期, 日期字段名)
        """
        try:
            # 识别日期字段
            date_field = self._identify_date_field(con, table_name)
            
            if not date_field:
                logger.warning(f"  表 {table_name} 没有日期字段")
                return None, None
            
            # 查询最新日期
            result = con.execute(f"SELECT MAX({date_field}) FROM {table_name}").fetchone()
            last_date = result[0] if result and result[0] else None
            
            return last_date, date_field
            
        except Exception as e:
            logger.error(f"  获取最新日期失败: {e}")
            return None, None
    
    def _fetch_interface_data(self, interface_name: str) -> Optional[pd.DataFrame]:
        """
        调用AKShare接口获取数据
        
        Args:
            interface_name: 接口名称
        
        Returns:
            DataFrame或None
        """
        try:
            # 动态调用AKShare接口
            if not hasattr(ak, interface_name):
                logger.warning(f"  AKShare没有接口: {interface_name}")
                return None
            
            func = getattr(ak, interface_name)
            df = func()
            
            if df is None or df.empty:
                logger.info(f"  接口返回空数据")
                return None
            
            # 清理列名
            df.columns = [col.strip() for col in df.columns]
            
            return df
            
        except Exception as e:
            logger.error(f"  调用AKShare接口失败: {e}")
            return None
    
    def _filter_incremental_data(self, df: pd.DataFrame, last_date: str, date_field: str) -> pd.DataFrame:
        """
        过滤出增量数据
        
        Args:
            df: 原始数据
            last_date: 最新日期
            date_field: 日期字段名
        
        Returns:
            过滤后的DataFrame
        """
        try:
            # 转换日期字段为datetime
            df[date_field] = pd.to_datetime(df[date_field], errors='coerce')
            last_date_dt = pd.to_datetime(last_date)
            
            # 过滤出大于最新日期的数据
            df_new = df[df[date_field] > last_date_dt].copy()
            
            return df_new
            
        except Exception as e:
            logger.error(f"  过滤增量数据失败: {e}")
            return pd.DataFrame()
    
    def _import_with_copy(self, con: duckdb.DuckDBPyConnection, table_name: str, csv_file: Path) -> int:
        """
        使用COPY命令导入数据
        
        Args:
            con: 数据库连接
            table_name: 表名
            csv_file: CSV文件路径
        
        Returns:
            导入的行数
        """
        try:
            # 获取导入前的行数
            before_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
            
            # 使用COPY命令导入
            con.execute(f"""
                COPY {table_name} 
                FROM '{csv_file}' 
                (FORMAT CSV, HEADER TRUE, AUTO_DETECT TRUE, IGNORE_ERRORS TRUE)
            """)
            
            # 获取导入后的行数
            after_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
            
            return after_count - before_count
            
        except Exception as e:
            logger.error(f"  COPY命令失败: {e}")
            # 尝试使用INSERT方式
            try:
                df = pd.read_csv(csv_file, encoding='utf-8-sig')
                df.columns = [col.strip() for col in df.columns]
                df = df.dropna(how='all')
                
                if df.empty:
                    return 0
                
                before_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
                con.register('temp_df', df)
                con.execute(f"INSERT INTO {table_name} SELECT * FROM temp_df")
                con.unregister('temp_df')
                after_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
                
                return after_count - before_count
                
            except Exception as e2:
                logger.error(f"  INSERT方式也失败: {e2}")
                raise
    
    def _log_update(self, con: duckdb.DuckDBPyConnection, database_name: str, interface_name: str,
                   last_date: Optional[str], new_rows: int, status: str, 
                   error_message: Optional[str] = None):
        """
        记录更新日志
        
        Args:
            con: 数据库连接
            database_name: 数据库名称
            interface_name: 接口名称
            last_date: 更新后的最新日期
            new_rows: 新增行数
            status: 状态 (success/failed/skipped)
            error_message: 错误信息
        """
        try:
            con.execute("""
                INSERT INTO update_log 
                (interface, database, last_date, new_rows, update_time, status, error_message)
                VALUES (?, ?, ?, ?, ?, ?, ?)
            """, [
                interface_name, database_name, last_date, new_rows, 
                datetime.now(), status, error_message
            ])
        except Exception as e:
            logger.warning(f"  记录更新日志失败: {e}")
    
    def update_interface(self, database_name: str, interface_name: str, table_name: str) -> int:
        """
        更新单个接口
        
        Args:
            database_name: 数据库名称
            interface_name: 接口名称
            table_name: 表名
        
        Returns:
            新增的行数
        """
        logger.info(f"  处理接口: {interface_name}")
        
        try:
            # 连接数据库
            db_path = self._get_database_path(database_name)
            if not db_path.exists():
                logger.warning(f"  数据库文件不存在: {db_path}")
                self.stats['skipped'] += 1
                return 0
            
            con = duckdb.connect(str(db_path))
            
            # 确保update_log表存在
            self._ensure_update_log_table(con)
            
            # 检查表是否存在
            try:
                con.execute(f"SELECT 1 FROM {table_name} LIMIT 1")
            except:
                logger.warning(f"  表 {table_name} 不存在，跳过")
                con.close()
                self.stats['skipped'] += 1
                return 0
            
            # 获取表的最新日期
            last_date, date_field = self._get_table_last_date(con, table_name)
            
            if not date_field:
                logger.info(f"  表没有日期字段，跳过增量更新")
                con.close()
                self.stats['skipped'] += 1
                return 0
            
            logger.info(f"  最新日期: {last_date}, 日期字段: {date_field}")
            
            # 调用AKShare接口获取数据
            df = self._fetch_interface_data(interface_name)
            
            if df is None:
                con.close()
                self.stats['skipped'] += 1
                return 0
            
            # 如果有最新日期，过滤出增量数据
            if last_date:
                df_new = self._filter_incremental_data(df, last_date, date_field)
            else:
                # 首次导入，全部数据都是新数据
                df_new = df
            
            if df_new.empty:
                logger.info(f"  ✅ 无新数据，已是最新")
                self._log_update(con, database_name, interface_name, last_date, 0, "skipped")
                con.close()
                self.stats['skipped'] += 1
                return 0
            
            # 保存到临时CSV文件
            temp_file = self.temp_dir / f"{interface_name}_update.csv"
            df_new.to_csv(temp_file, index=False, encoding='utf-8-sig')
            
            # 使用COPY命令导入
            logger.info(f"  导入 {len(df_new)} 行新数据...")
            new_rows = self._import_with_copy(con, table_name, temp_file)
            
            # 获取更新后的最新日期
            new_last_date, _ = self._get_table_last_date(con, table_name)
            
            # 记录更新日志
            self._log_update(con, database_name, interface_name, new_last_date, new_rows, "success")
            
            # 清理临时文件
            if temp_file.exists():
                temp_file.unlink()
            
            logger.info(f"  ✅ 成功导入 {new_rows} 行")
            
            con.close()
            self.stats['success'] += 1
            self.stats['total_new_rows'] += new_rows
            
            return new_rows
            
        except Exception as e:
            error_msg = str(e)
            logger.error(f"  ❌ 更新失败: {error_msg}")
            
            # 记录错误日志
            try:
                con = duckdb.connect(str(self._get_database_path(database_name)))
                self._ensure_update_log_table(con)
                self._log_update(con, database_name, interface_name, None, 0, "failed", error_msg)
                con.close()
            except:
                pass
            
            self.stats['failed'] += 1
            self.stats['errors'].append({
                'interface': interface_name,
                'error': error_msg
            })
            
            return 0
    
    def update_database(self, database_name: str) -> Dict:
        """
        更新指定数据库的所有接口
        
        Args:
            database_name: 数据库名称
        
        Returns:
            统计信息
        """
        logger.info(f"\n{'='*80}")
        logger.info(f"开始增量更新数据库: {database_name}")
        logger.info(f"{'='*80}")
        
        # 筛选该数据库的接口
        interfaces = [
            (name, config.get('table', name))
            for name, config in self.interface_mapping.items()
            if config.get('database') == database_name
        ]
        
        logger.info(f"找到 {len(interfaces)} 个接口")
        
        # 重置统计信息
        self.stats = {
            'total': len(interfaces),
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'total_new_rows': 0,
            'errors': []
        }
        
        start_time = datetime.now()
        
        # 逐个更新接口
        for i, (interface_name, table_name) in enumerate(interfaces, 1):
            logger.info(f"\n进度 {i}/{len(interfaces)}")
            
            # 更新接口（错误隔离）
            self.update_interface(database_name, interface_name, table_name)
            
            # API限流保护
            if self.sleep_seconds > 0:
                time.sleep(self.sleep_seconds)
        
        # 计算耗时
        duration = (datetime.now() - start_time).total_seconds()
        
        # 打印统计信息
        logger.info(f"\n{'='*80}")
        logger.info(f"更新完成: {database_name}")
        logger.info(f"{'='*80}")
        logger.info(f"总接口数: {self.stats['total']}")
        logger.info(f"成功: {self.stats['success']}")
        logger.info(f"失败: {self.stats['failed']}")
        logger.info(f"跳过: {self.stats['skipped']}")
        logger.info(f"新增行数: {self.stats['total_new_rows']}")
        logger.info(f"耗时: {duration:.1f}秒")
        
        if self.stats['errors']:
            logger.info(f"\n失败的接口:")
            for error in self.stats['errors']:
                logger.info(f"  - {error['interface']}: {error['error']}")
        
        return self.stats


def main():
    """主函数"""
    parser = argparse.ArgumentParser(description='增量更新数据库')
    parser.add_argument('--database', type=str, required=True,
                       help='数据库名称 (stock, macro, fund_public, fund_private, index, bond, futures, qdii)')
    parser.add_argument('--db-dir', type=str, default='/Users/yuping/Downloads/ossdata/duckdb',
                       help='数据库目录')
    parser.add_argument('--sleep', type=float, default=0.5,
                       help='API调用间隔（秒）')
    
    args = parser.parse_args()
    
    # 创建更新器
    updater = IncrementalUpdater(
        db_dir=args.db_dir,
        sleep_seconds=args.sleep
    )
    
    # 执行更新
    try:
        updater.update_database(args.database)
    except Exception as e:
        logger.error(f"程序执行失败: {e}")
        return 1
    
    return 0


if __name__ == '__main__':
    exit(main())
