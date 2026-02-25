#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
数据新鲜度检查脚本
功能: 检查每个数据库中所有表的最新日期，判断数据是否新鲜

使用方法:
    python db_generator/check_data_freshness.py
    python db_generator/check_data_freshness.py --database stock
    python db_generator/check_data_freshness.py --days 3
    
参数:
    --database: 指定数据库名称 (可选，默认检查所有数据库)
    --db-dir: 数据库目录 (可选，默认: /Users/yuping/Downloads/ossdata/duckdb)
    --days: 数据新鲜度阈值天数 (可选，默认: 2天)
    --output: 输出报告文件路径 (可选)
"""

import os
import json
import logging
import argparse
from pathlib import Path
from typing import Dict, List, Optional, Tuple
from datetime import datetime, timedelta
import duckdb

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/freshness_check.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class DataFreshnessChecker:
    """数据新鲜度检查器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        config_path: str = "db_generator/config/interface_file_mapping.json",
        freshness_days: int = 2
    ):
        """
        初始化数据新鲜度检查器
        
        Args:
            db_dir: 数据库目录
            config_path: 接口映射配置文件路径
            freshness_days: 数据新鲜度阈值（天数）
        """
        self.db_dir = Path(db_dir)
        self.config_path = Path(config_path)
        self.freshness_days = freshness_days
        
        # 创建日志目录
        Path('db_generator/logs').mkdir(parents=True, exist_ok=True)
        
        # 加载接口映射配置
        self.interface_mapping = self._load_interface_mapping()
        
        # 检查结果
        self.results = {
            'databases': {},
            'summary': {
                'total_databases': 0,
                'total_tables': 0,
                'fresh_tables': 0,
                'stale_tables': 0,
                'no_date_tables': 0,
                'empty_tables': 0,
                'error_tables': 0
            },
            'check_time': datetime.now().isoformat()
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
            
            # 常见的日期字段名（按优先级排序）
            date_candidates = [
                '日期', 'date', '报告日', '交易日期', '时间', 
                'trade_date', 'report_date', '日', 'Date', 'TIME'
            ]
            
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
    
    def _check_table_freshness(
        self, 
        con: duckdb.DuckDBPyConnection, 
        table_name: str
    ) -> Dict:
        """
        检查单个表的数据新鲜度
        
        Args:
            con: 数据库连接
            table_name: 表名
        
        Returns:
            检查结果字典
        """
        result = {
            'table': table_name,
            'status': 'unknown',
            'last_date': None,
            'date_field': None,
            'row_count': 0,
            'days_old': None,
            'is_fresh': None,
            'error': None
        }
        
        try:
            # 获取表的行数
            row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
            result['row_count'] = row_count
            
            # 如果表为空
            if row_count == 0:
                result['status'] = 'empty'
                result['is_fresh'] = False
                return result
            
            # 识别日期字段
            date_field = self._identify_date_field(con, table_name)
            result['date_field'] = date_field
            
            # 如果没有日期字段
            if not date_field:
                result['status'] = 'no_date_field'
                result['is_fresh'] = None
                return result
            
            # 查询最新日期
            last_date_result = con.execute(f"SELECT MAX({date_field}) FROM {table_name}").fetchone()
            last_date = last_date_result[0] if last_date_result and last_date_result[0] else None
            
            if not last_date:
                result['status'] = 'no_date_data'
                result['is_fresh'] = False
                return result
            
            # 转换为datetime
            if isinstance(last_date, str):
                last_date_dt = datetime.strptime(last_date, '%Y-%m-%d')
            else:
                last_date_dt = last_date
            
            result['last_date'] = last_date_dt.strftime('%Y-%m-%d')
            
            # 计算距今天数
            days_old = (datetime.now() - last_date_dt).days
            result['days_old'] = days_old
            
            # 判断是否新鲜
            if days_old <= self.freshness_days:
                result['status'] = 'fresh'
                result['is_fresh'] = True
            else:
                result['status'] = 'stale'
                result['is_fresh'] = False
            
            return result
            
        except Exception as e:
            result['status'] = 'error'
            result['error'] = str(e)
            result['is_fresh'] = False
            return result
    
    def check_database(self, database_name: str) -> Dict:
        """
        检查指定数据库的所有表
        
        Args:
            database_name: 数据库名称
        
        Returns:
            检查结果字典
        """
        logger.info(f"\n{'='*80}")
        logger.info(f"检查数据库: {database_name}")
        logger.info(f"{'='*80}")
        
        db_result = {
            'database': database_name,
            'tables': [],
            'summary': {
                'total_tables': 0,
                'fresh_tables': 0,
                'stale_tables': 0,
                'no_date_tables': 0,
                'empty_tables': 0,
                'error_tables': 0
            }
        }
        
        try:
            # 检查数据库文件是否存在
            db_path = self._get_database_path(database_name)
            if not db_path.exists():
                logger.warning(f"数据库文件不存在: {db_path}")
                return db_result
            
            # 连接数据库
            con = duckdb.connect(str(db_path), read_only=True)
            
            # 获取所有表
            tables = con.execute("SHOW TABLES").fetchall()
            table_names = [table[0] for table in tables if table[0] != 'update_log']
            
            db_result['summary']['total_tables'] = len(table_names)
            
            logger.info(f"找到 {len(table_names)} 个表")
            
            # 检查每个表
            for i, table_name in enumerate(table_names, 1):
                if i % 50 == 0:
                    logger.info(f"进度: {i}/{len(table_names)}")
                
                table_result = self._check_table_freshness(con, table_name)
                db_result['tables'].append(table_result)
                
                # 更新统计
                status = table_result['status']
                if status == 'fresh':
                    db_result['summary']['fresh_tables'] += 1
                elif status == 'stale':
                    db_result['summary']['stale_tables'] += 1
                elif status in ['no_date_field', 'no_date_data']:
                    db_result['summary']['no_date_tables'] += 1
                elif status == 'empty':
                    db_result['summary']['empty_tables'] += 1
                elif status == 'error':
                    db_result['summary']['error_tables'] += 1
            
            con.close()
            
            # 打印数据库统计
            logger.info(f"\n数据库 {database_name} 统计:")
            logger.info(f"  总表数: {db_result['summary']['total_tables']}")
            logger.info(f"  新鲜: {db_result['summary']['fresh_tables']}")
            logger.info(f"  过期: {db_result['summary']['stale_tables']}")
            logger.info(f"  无日期字段: {db_result['summary']['no_date_tables']}")
            logger.info(f"  空表: {db_result['summary']['empty_tables']}")
            logger.info(f"  错误: {db_result['summary']['error_tables']}")
            
            return db_result
            
        except Exception as e:
            logger.error(f"检查数据库失败: {e}")
            return db_result
    
    def check_all_databases(self, database_names: Optional[List[str]] = None) -> Dict:
        """
        检查所有数据库或指定的数据库列表
        
        Args:
            database_names: 数据库名称列表，如果为None则检查所有数据库
        
        Returns:
            检查结果字典
        """
        # 如果没有指定数据库，从配置中获取所有数据库
        if not database_names:
            database_names = list(set(
                config.get('database')
                for config in self.interface_mapping.values()
                if config.get('database')
            ))
            database_names.sort()
        
        logger.info(f"\n{'='*80}")
        logger.info(f"开始检查数据新鲜度")
        logger.info(f"新鲜度阈值: {self.freshness_days} 天")
        logger.info(f"检查时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        logger.info(f"{'='*80}")
        
        # 检查每个数据库
        for database_name in database_names:
            db_result = self.check_database(database_name)
            self.results['databases'][database_name] = db_result
            
            # 更新总体统计
            self.results['summary']['total_databases'] += 1
            self.results['summary']['total_tables'] += db_result['summary']['total_tables']
            self.results['summary']['fresh_tables'] += db_result['summary']['fresh_tables']
            self.results['summary']['stale_tables'] += db_result['summary']['stale_tables']
            self.results['summary']['no_date_tables'] += db_result['summary']['no_date_tables']
            self.results['summary']['empty_tables'] += db_result['summary']['empty_tables']
            self.results['summary']['error_tables'] += db_result['summary']['error_tables']
        
        # 打印总体统计
        self._print_summary()
        
        return self.results
    
    def _print_summary(self):
        """打印总体统计"""
        logger.info(f"\n{'='*80}")
        logger.info(f"总体统计")
        logger.info(f"{'='*80}")
        logger.info(f"检查数据库数: {self.results['summary']['total_databases']}")
        logger.info(f"总表数: {self.results['summary']['total_tables']}")
        logger.info(f"新鲜表数: {self.results['summary']['fresh_tables']}")
        logger.info(f"过期表数: {self.results['summary']['stale_tables']}")
        logger.info(f"无日期字段表数: {self.results['summary']['no_date_tables']}")
        logger.info(f"空表数: {self.results['summary']['empty_tables']}")
        logger.info(f"错误表数: {self.results['summary']['error_tables']}")
        
        # 计算新鲜度百分比
        total_checkable = (
            self.results['summary']['fresh_tables'] + 
            self.results['summary']['stale_tables']
        )
        if total_checkable > 0:
            freshness_rate = (self.results['summary']['fresh_tables'] / total_checkable) * 100
            logger.info(f"新鲜度: {freshness_rate:.1f}%")
    
    def generate_report(self, output_path: Optional[str] = None):
        """
        生成详细报告
        
        Args:
            output_path: 输出文件路径，如果为None则使用默认路径
        """
        if not output_path:
            timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
            output_path = f"db_generator/reports/freshness_report_{timestamp}.md"
        
        # 确保报告目录存在
        Path(output_path).parent.mkdir(parents=True, exist_ok=True)
        
        with open(output_path, 'w', encoding='utf-8') as f:
            f.write("# 数据新鲜度检查报告\n\n")
            f.write(f"**检查时间**: {self.results['check_time']}\n")
            f.write(f"**新鲜度阈值**: {self.freshness_days} 天\n\n")
            
            # 总体统计
            f.write("## 总体统计\n\n")
            f.write(f"- 检查数据库数: {self.results['summary']['total_databases']}\n")
            f.write(f"- 总表数: {self.results['summary']['total_tables']}\n")
            f.write(f"- 新鲜表数: {self.results['summary']['fresh_tables']}\n")
            f.write(f"- 过期表数: {self.results['summary']['stale_tables']}\n")
            f.write(f"- 无日期字段表数: {self.results['summary']['no_date_tables']}\n")
            f.write(f"- 空表数: {self.results['summary']['empty_tables']}\n")
            f.write(f"- 错误表数: {self.results['summary']['error_tables']}\n\n")
            
            # 计算新鲜度百分比
            total_checkable = (
                self.results['summary']['fresh_tables'] + 
                self.results['summary']['stale_tables']
            )
            if total_checkable > 0:
                freshness_rate = (self.results['summary']['fresh_tables'] / total_checkable) * 100
                f.write(f"**新鲜度**: {freshness_rate:.1f}%\n\n")
            
            # 按数据库详细统计
            f.write("## 按数据库统计\n\n")
            for db_name, db_result in self.results['databases'].items():
                f.write(f"### {db_name}\n\n")
                f.write(f"- 总表数: {db_result['summary']['total_tables']}\n")
                f.write(f"- 新鲜: {db_result['summary']['fresh_tables']}\n")
                f.write(f"- 过期: {db_result['summary']['stale_tables']}\n")
                f.write(f"- 无日期字段: {db_result['summary']['no_date_tables']}\n")
                f.write(f"- 空表: {db_result['summary']['empty_tables']}\n")
                f.write(f"- 错误: {db_result['summary']['error_tables']}\n\n")
            
            # 过期表详情
            f.write("## 过期表详情\n\n")
            for db_name, db_result in self.results['databases'].items():
                stale_tables = [t for t in db_result['tables'] if t['status'] == 'stale']
                if stale_tables:
                    f.write(f"### {db_name}\n\n")
                    f.write("| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |\n")
                    f.write("|------|----------|----------|----------|------|\n")
                    for table in sorted(stale_tables, key=lambda x: x['days_old'], reverse=True):
                        f.write(f"| {table['table']} | {table['last_date']} | {table['days_old']} | {table['date_field']} | {table['row_count']:,} |\n")
                    f.write("\n")
            
            # 空表列表
            f.write("## 空表列表\n\n")
            for db_name, db_result in self.results['databases'].items():
                empty_tables = [t for t in db_result['tables'] if t['status'] == 'empty']
                if empty_tables:
                    f.write(f"### {db_name}\n\n")
                    for table in empty_tables:
                        f.write(f"- {table['table']}\n")
                    f.write("\n")
            
            # 错误表列表
            f.write("## 错误表列表\n\n")
            for db_name, db_result in self.results['databases'].items():
                error_tables = [t for t in db_result['tables'] if t['status'] == 'error']
                if error_tables:
                    f.write(f"### {db_name}\n\n")
                    for table in error_tables:
                        f.write(f"- {table['table']}: {table['error']}\n")
                    f.write("\n")
        
        logger.info(f"\n报告已生成: {output_path}")


def main():
    """主函数"""
    parser = argparse.ArgumentParser(
        description='数据新鲜度检查脚本 - 检查每个表的最新日期',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
示例:
  # 检查所有数据库
  python db_generator/check_data_freshness.py
  
  # 检查指定数据库
  python db_generator/check_data_freshness.py --database stock
  
  # 设置新鲜度阈值为3天
  python db_generator/check_data_freshness.py --days 3
  
  # 指定输出报告路径
  python db_generator/check_data_freshness.py --output reports/freshness.md
        """
    )
    
    parser.add_argument(
        '--database',
        type=str,
        help='指定数据库名称 (可选，默认检查所有数据库)'
    )
    parser.add_argument(
        '--db-dir',
        type=str,
        default='/Users/yuping/Downloads/ossdata/duckdb',
        help='数据库目录 (默认: /Users/yuping/Downloads/ossdata/duckdb)'
    )
    parser.add_argument(
        '--days',
        type=int,
        default=2,
        help='数据新鲜度阈值天数 (默认: 2天)'
    )
    parser.add_argument(
        '--output',
        type=str,
        help='输出报告文件路径 (可选)'
    )
    
    args = parser.parse_args()
    
    # 创建检查器
    checker = DataFreshnessChecker(
        db_dir=args.db_dir,
        freshness_days=args.days
    )
    
    # 执行检查
    try:
        if args.database:
            checker.check_all_databases([args.database])
        else:
            checker.check_all_databases()
        
        # 生成报告
        checker.generate_report(args.output)
        
        # 根据结果返回退出码
        if checker.results['summary']['stale_tables'] > 0:
            logger.warning(f"\n⚠️  发现 {checker.results['summary']['stale_tables']} 个过期表")
            return 1
        
        logger.info("\n✅ 所有表数据都是新鲜的")
        return 0
        
    except Exception as e:
        logger.error(f"程序执行失败: {e}")
        return 1


if __name__ == '__main__':
    exit(main())
