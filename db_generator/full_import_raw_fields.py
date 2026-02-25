#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
全量数据导入器 - 保持原始字段名版本
使用DuckDB的COPY命令进行高性能导入，保持AKShare接口的原始字段名
"""

import os
import json
import logging
from pathlib import Path
from typing import Dict, Optional
import duckdb
import pandas as pd
from datetime import datetime

logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/full_import_raw.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class RawFieldImporter:
    """保持原始字段名的数据导入器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb_new",
        data_dir: str = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data",
        config_path: str = "db_generator/config/interface_file_mapping.json"
    ):
        """
        初始化导入器
        
        Args:
            db_dir: 数据库输出目录
            data_dir: CSV数据文件目录
            config_path: 接口映射配置文件路径
        """
        self.db_dir = Path(db_dir)
        self.data_dir = Path(data_dir)
        self.config_path = Path(config_path)
        
        # 创建输出目录
        self.db_dir.mkdir(parents=True, exist_ok=True)
        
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
            'total_rows': 0,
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
    
    def _sanitize_column_name(self, col_name: str) -> str:
        """
        清理列名中的特殊字符（仅用于DuckDB列名）
        保持原始含义，只处理DuckDB不支持的字符
        """
        # 去除首尾空格
        col_name = col_name.strip()
        
        # 如果列名包含特殊字符，用双引号包裹
        special_chars = ['(', ')', '%', '/', '-', ' ', '.', ',']
        if any(char in col_name for char in special_chars):
            return f'"{col_name}"'
        
        return col_name
    
    def _create_table_from_csv(self, con: duckdb.DuckDBPyConnection, table_name: str, csv_file: Path) -> bool:
        """
        从CSV文件创建表（自动推断字段类型）
        
        Args:
            con: DuckDB连接
            table_name: 表名
            csv_file: CSV文件路径
        
        Returns:
            是否成功
        """
        try:
            # 读取CSV的前几行来推断结构
            df_sample = pd.read_csv(csv_file, nrows=100, encoding='utf-8-sig')
            
            if df_sample.empty:
                logger.warning(f"  CSV文件为空: {csv_file.name}")
                return False
            
            # 清理列名
            df_sample.columns = [col.strip() for col in df_sample.columns]
            
            # 使用DuckDB自动推断类型创建表
            con.register('temp_df', df_sample)
            con.execute(f"CREATE TABLE IF NOT EXISTS {table_name} AS SELECT * FROM temp_df WHERE 1=0")
            con.unregister('temp_df')
            
            logger.info(f"  创建表 {table_name}，字段数: {len(df_sample.columns)}")
            return True
            
        except Exception as e:
            logger.error(f"  创建表失败: {e}")
            return False
    
    def import_interface(self, interface_name: str, force: bool = False) -> bool:
        """
        导入单个接口数据
        
        Args:
            interface_name: 接口名称
            force: 是否强制导入（覆盖已有数据）
        
        Returns:
            是否成功
        """
        # 获取接口配置
        if interface_name not in self.interface_mapping:
            logger.warning(f"接口 {interface_name} 不在映射配置中")
            self.stats['skipped'] += 1
            return False
        
        config = self.interface_mapping[interface_name]
        database_name = config.get('database', 'unknown')
        table_name = config.get('table', interface_name)
        file_path_str = config.get('file_path', '')
        
        # 检查数据库
        if database_name == 'unknown':
            logger.debug(f"接口 {interface_name} 的数据库未知，跳过")
            self.stats['skipped'] += 1
            return False
        
        # 构建完整文件路径
        # 去除file_path中的downloaded_data前缀（如果存在）
        if file_path_str.startswith('downloaded_data/'):
            file_path_str = file_path_str[len('downloaded_data/'):]
        csv_file = self.data_dir / file_path_str
        
        # 检查文件是否存在
        if not csv_file.exists():
            logger.warning(f"数据文件不存在: {csv_file}")
            self.stats['skipped'] += 1
            return False
        
        logger.info(f"导入: {interface_name} -> {database_name}.{table_name}")
        
        try:
            # 连接数据库
            db_path = self._get_database_path(database_name)
            con = duckdb.connect(str(db_path))
            
            # 检查表是否存在
            table_exists = False
            try:
                result = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()
                table_exists = True
                existing_rows = result[0] if result else 0
                
                if existing_rows > 0 and not force:
                    logger.info(f"  表已有 {existing_rows} 行，跳过（使用--force强制导入）")
                    con.close()
                    self.stats['skipped'] += 1
                    return False
                
                if force:
                    logger.info(f"  删除现有表 {table_name}")
                    con.execute(f"DROP TABLE IF EXISTS {table_name}")
                    table_exists = False
            except:
                table_exists = False
            
            # 如果表不存在，创建表
            if not table_exists:
                if not self._create_table_from_csv(con, table_name, csv_file):
                    con.close()
                    self.stats['failed'] += 1
                    return False
            
            # 使用COPY命令导入数据（高性能）
            logger.info(f"  使用COPY命令导入数据...")
            
            try:
                # DuckDB的COPY命令会自动处理字段名和类型
                con.execute(f"""
                    COPY {table_name} 
                    FROM '{csv_file}' 
                    (FORMAT CSV, HEADER TRUE, AUTO_DETECT TRUE, IGNORE_ERRORS TRUE)
                """)
                
                # 获取导入的行数
                result = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()
                imported_rows = result[0] if result else 0
                
                logger.info(f"  ✅ 成功导入 {imported_rows} 行")
                
                self.stats['success'] += 1
                self.stats['total_rows'] += imported_rows
                
                con.close()
                return True
                
            except Exception as e:
                logger.error(f"  COPY命令失败: {e}")
                logger.info(f"  尝试使用INSERT方式导入...")
                
                # 回退到INSERT方式
                try:
                    df = pd.read_csv(csv_file, encoding='utf-8-sig')
                    df.columns = [col.strip() for col in df.columns]
                    
                    # 删除全空行
                    df = df.dropna(how='all')
                    
                    if df.empty:
                        logger.warning(f"  数据为空")
                        con.close()
                        self.stats['skipped'] += 1
                        return False
                    
                    # 使用pandas导入
                    con.register('temp_df', df)
                    con.execute(f"INSERT INTO {table_name} SELECT * FROM temp_df")
                    con.unregister('temp_df')
                    
                    logger.info(f"  ✅ 成功导入 {len(df)} 行（INSERT方式）")
                    
                    self.stats['success'] += 1
                    self.stats['total_rows'] += len(df)
                    
                    con.close()
                    return True
                    
                except Exception as e2:
                    logger.error(f"  INSERT方式也失败: {e2}")
                    con.close()
                    self.stats['failed'] += 1
                    self.stats['errors'].append({
                        'interface': interface_name,
                        'error': str(e2)
                    })
                    return False
            
        except Exception as e:
            logger.error(f"  ❌ 导入失败: {e}")
            self.stats['failed'] += 1
            self.stats['errors'].append({
                'interface': interface_name,
                'error': str(e)
            })
            return False
    
    def import_by_database(self, database_name: str, force: bool = False) -> Dict:
        """
        按数据库导入所有接口
        
        Args:
            database_name: 数据库名称
            force: 是否强制导入
        
        Returns:
            统计信息
        """
        logger.info(f"\n{'='*80}")
        logger.info(f"开始导入数据库: {database_name}")
        logger.info(f"{'='*80}")
        
        # 筛选该数据库的接口
        interfaces = [
            name for name, config in self.interface_mapping.items()
            if config.get('database') == database_name
        ]
        
        logger.info(f"找到 {len(interfaces)} 个接口")
        
        # 重置统计
        self.stats = {
            'total': len(interfaces),
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'total_rows': 0,
            'errors': []
        }
        
        # 逐个导入
        for i, interface_name in enumerate(interfaces, 1):
            logger.info(f"\n[{i}/{len(interfaces)}] {interface_name}")
            self.import_interface(interface_name, force=force)
        
        # 打印统计
        self._print_stats(database_name)
        
        return self.stats.copy()
    
    def import_all(self, force: bool = False) -> Dict:
        """
        导入所有数据库
        
        Args:
            force: 是否强制导入
        
        Returns:
            总体统计信息
        """
        databases = ['stock', 'macro', 'fund_public', 'fund_private', 
                    'index', 'bond', 'futures', 'qdii']
        
        total_stats = {
            'total': 0,
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'total_rows': 0,
            'errors': []
        }
        
        start_time = datetime.now()
        
        for db in databases:
            stats = self.import_by_database(db, force=force)
            
            total_stats['total'] += stats['total']
            total_stats['success'] += stats['success']
            total_stats['failed'] += stats['failed']
            total_stats['skipped'] += stats['skipped']
            total_stats['total_rows'] += stats['total_rows']
            total_stats['errors'].extend(stats['errors'])
        
        end_time = datetime.now()
        duration = (end_time - start_time).total_seconds()
        
        # 打印总体统计
        logger.info(f"\n{'='*80}")
        logger.info(f"全部数据导入完成")
        logger.info(f"{'='*80}")
        logger.info(f"总接口数: {total_stats['total']}")
        logger.info(f"成功: {total_stats['success']}")
        logger.info(f"失败: {total_stats['failed']}")
        logger.info(f"跳过: {total_stats['skipped']}")
        logger.info(f"总行数: {total_stats['total_rows']:,}")
        logger.info(f"耗时: {duration:.1f}秒 ({duration/60:.1f}分钟)")
        
        if total_stats['errors']:
            logger.info(f"\n失败接口 ({len(total_stats['errors'])}个):")
            for error in total_stats['errors'][:20]:
                logger.info(f"  - {error['interface']}: {error['error']}")
        
        # 保存报告
        self._save_report(total_stats, duration)
        
        return total_stats
    
    def _print_stats(self, database_name: str):
        """打印统计信息"""
        logger.info(f"\n{'-'*80}")
        logger.info(f"{database_name} 数据库导入完成")
        logger.info(f"{'-'*80}")
        logger.info(f"总接口数: {self.stats['total']}")
        logger.info(f"成功: {self.stats['success']}")
        logger.info(f"失败: {self.stats['failed']}")
        logger.info(f"跳过: {self.stats['skipped']}")
        logger.info(f"总行数: {self.stats['total_rows']:,}")
    
    def _save_report(self, stats: Dict, duration: float):
        """保存导入报告"""
        report_dir = Path('db_generator/reports')
        report_dir.mkdir(parents=True, exist_ok=True)
        
        timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        report_file = report_dir / f'full_import_raw_{timestamp}.json'
        
        report = {
            'timestamp': datetime.now().isoformat(),
            'duration_seconds': duration,
            'stats': stats
        }
        
        with open(report_file, 'w', encoding='utf-8') as f:
            json.dump(report, f, ensure_ascii=False, indent=2)
        
        logger.info(f"\n报告已保存: {report_file}")


def main():
    """主函数"""
    import argparse
    
    parser = argparse.ArgumentParser(description='全量数据导入器（保持原始字段名）')
    parser.add_argument('--database', type=str, help='指定数据库名称')
    parser.add_argument('--interface', type=str, help='指定接口名称')
    parser.add_argument('--all', action='store_true', help='导入所有数据')
    parser.add_argument('--force', action='store_true', help='强制导入（覆盖已有数据）')
    
    args = parser.parse_args()
    
    importer = RawFieldImporter()
    
    if args.all:
        # 导入所有数据
        importer.import_all(force=args.force)
    elif args.database:
        # 按数据库导入
        importer.import_by_database(args.database, force=args.force)
    elif args.interface:
        # 导入单个接口
        importer.import_interface(args.interface, force=args.force)
    else:
        parser.print_help()


if __name__ == '__main__':
    main()
