#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
生成表统计信息
功能: 统计每个表的行数、日期范围等信息

使用方法:
    python db_generator/generate_table_statistics.py
    python db_generator/generate_table_statistics.py --db-dir /path/to/duckdb
    python db_generator/generate_table_statistics.py --output report.md
"""

import os
import json
import logging
import argparse
from pathlib import Path
from typing import Dict, List, Optional
from datetime import datetime
import duckdb

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class TableStatisticsGenerator:
    """表统计信息生成器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb_new",
        config_path: str = "db_generator/config/interface_file_mapping.json"
    ):
        self.db_dir = Path(db_dir)
        self.config_path = Path(config_path)
        
        # 加载接口映射配置
        self.interface_mapping = self._load_interface_mapping()
        
        # 统计结果
        self.statistics = {
            'databases': {},
            'summary': {
                'total_databases': 0,
                'total_tables': 0,
                'total_rows': 0
            },
            'generated_at': datetime.now().isoformat()
        }
    
    def _load_interface_mapping(self) -> Dict:
        """加载接口映射配置"""
        try:
            with open(self.config_path, 'r', encoding='utf-8') as f:
                return json.load(f)
        except Exception as e:
            logger.error(f"加载接口映射配置失败: {e}")
            return {}
    
    def _identify_date_field(self, con: duckdb.DuckDBPyConnection, table_name: str) -> Optional[str]:
        """识别表中的日期字段"""
        try:
            columns = con.execute(f"DESCRIBE {table_name}").fetchall()
            
            # 常见的日期字段名
            date_candidates = [
                '日期', 'date', '报告日', '交易日期', '时间', 
                'trade_date', 'report_date', '日', 'Date', 'TIME',
                '净值日期', '数据日期', '统计日期', '查询日期',
                '成立日期', '上市日期', '发行日期', '公告日期'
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
            return None
    
    def _get_table_statistics(
        self, 
        con: duckdb.DuckDBPyConnection, 
        table_name: str
    ) -> Dict:
        """获取单个表的统计信息"""
        stats = {
            'table': table_name,
            'row_count': 0,
            'date_field': None,
            'min_date': None,
            'max_date': None,
            'date_range_days': None,
            'error': None
        }
        
        try:
            # 获取行数
            row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
            stats['row_count'] = row_count
            
            if row_count == 0:
                return stats
            
            # 识别日期字段
            date_field = self._identify_date_field(con, table_name)
            stats['date_field'] = date_field
            
            if not date_field:
                return stats
            
            # 获取日期范围
            try:
                result = con.execute(f"""
                    SELECT 
                        MIN({date_field}) as min_date,
                        MAX({date_field}) as max_date
                    FROM {table_name}
                    WHERE {date_field} IS NOT NULL
                """).fetchone()
                
                if result and result[0] and result[1]:
                    min_date = result[0]
                    max_date = result[1]
                    
                    # 转换为字符串
                    if isinstance(min_date, str):
                        stats['min_date'] = min_date
                        stats['max_date'] = max_date
                        min_dt = datetime.strptime(min_date, '%Y-%m-%d')
                        max_dt = datetime.strptime(max_date, '%Y-%m-%d')
                    else:
                        stats['min_date'] = min_date.strftime('%Y-%m-%d')
                        stats['max_date'] = max_date.strftime('%Y-%m-%d')
                        min_dt = min_date
                        max_dt = max_date
                    
                    # 计算日期范围
                    stats['date_range_days'] = (max_dt - min_dt).days
            except Exception as e:
                logger.debug(f"获取日期范围失败 {table_name}: {e}")
            
            return stats
            
        except Exception as e:
            stats['error'] = str(e)
            return stats
    
    def analyze_database(self, database_name: str) -> Dict:
        """分析指定数据库"""
        logger.info(f"\n{'='*80}")
        logger.info(f"分析数据库: {database_name}")
        logger.info(f"{'='*80}")
        
        db_stats = {
            'database': database_name,
            'tables': [],
            'summary': {
                'total_tables': 0,
                'total_rows': 0,
                'tables_with_dates': 0,
                'tables_without_dates': 0,
                'empty_tables': 0
            }
        }
        
        try:
            # 检查数据库文件是否存在
            db_path = self.db_dir / f"{database_name}.duckdb"
            if not db_path.exists():
                logger.warning(f"数据库文件不存在: {db_path}")
                return db_stats
            
            # 连接数据库
            con = duckdb.connect(str(db_path), read_only=True)
            
            # 获取所有表
            tables = con.execute("SHOW TABLES").fetchall()
            table_names = [table[0] for table in tables if table[0] != 'update_log']
            
            db_stats['summary']['total_tables'] = len(table_names)
            
            logger.info(f"找到 {len(table_names)} 个表")
            
            # 分析每个表
            for i, table_name in enumerate(table_names, 1):
                if i % 50 == 0:
                    logger.info(f"进度: {i}/{len(table_names)}")
                
                table_stats = self._get_table_statistics(con, table_name)
                db_stats['tables'].append(table_stats)
                
                # 更新统计
                db_stats['summary']['total_rows'] += table_stats['row_count']
                
                if table_stats['row_count'] == 0:
                    db_stats['summary']['empty_tables'] += 1
                elif table_stats['date_field']:
                    db_stats['summary']['tables_with_dates'] += 1
                else:
                    db_stats['summary']['tables_without_dates'] += 1
            
            con.close()
            
            # 打印数据库统计
            logger.info(f"\n数据库 {database_name} 统计:")
            logger.info(f"  总表数: {db_stats['summary']['total_tables']}")
            logger.info(f"  总行数: {db_stats['summary']['total_rows']:,}")
            logger.info(f"  有日期字段: {db_stats['summary']['tables_with_dates']}")
            logger.info(f"  无日期字段: {db_stats['summary']['tables_without_dates']}")
            logger.info(f"  空表: {db_stats['summary']['empty_tables']}")
            
            return db_stats
            
        except Exception as e:
            logger.error(f"分析数据库失败: {e}")
            return db_stats
    
    def analyze_all_databases(self) -> Dict:
        """分析所有数据库"""
        # 获取所有数据库名称
        database_names = list(set(
            config.get('database')
            for config in self.interface_mapping.values()
            if config.get('database') and config.get('database') != 'unknown'
        ))
        database_names.sort()
        
        logger.info(f"\n{'='*80}")
        logger.info(f"开始分析所有数据库")
        logger.info(f"数据库目录: {self.db_dir}")
        logger.info(f"{'='*80}")
        
        # 分析每个数据库
        for database_name in database_names:
            db_stats = self.analyze_database(database_name)
            self.statistics['databases'][database_name] = db_stats
            
            # 更新总体统计
            self.statistics['summary']['total_databases'] += 1
            self.statistics['summary']['total_tables'] += db_stats['summary']['total_tables']
            self.statistics['summary']['total_rows'] += db_stats['summary']['total_rows']
        
        # 打印总体统计
        self._print_summary()
        
        return self.statistics
    
    def _print_summary(self):
        """打印总体统计"""
        logger.info(f"\n{'='*80}")
        logger.info(f"总体统计")
        logger.info(f"{'='*80}")
        logger.info(f"数据库数: {self.statistics['summary']['total_databases']}")
        logger.info(f"总表数: {self.statistics['summary']['total_tables']}")
        logger.info(f"总行数: {self.statistics['summary']['total_rows']:,}")
    
    def generate_report(self, output_path: Optional[str] = None):
        """生成详细报告"""
        if not output_path:
            timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
            output_path = f"db_generator/reports/table_statistics_{timestamp}.md"
        
        # 确保报告目录存在
        Path(output_path).parent.mkdir(parents=True, exist_ok=True)
        
        with open(output_path, 'w', encoding='utf-8') as f:
            f.write("# 数据库表统计报告\n\n")
            f.write(f"**生成时间**: {self.statistics['generated_at']}\n")
            f.write(f"**数据库目录**: {self.db_dir}\n\n")
            
            # 总体统计
            f.write("## 总体统计\n\n")
            f.write(f"- 数据库数: {self.statistics['summary']['total_databases']}\n")
            f.write(f"- 总表数: {self.statistics['summary']['total_tables']}\n")
            f.write(f"- 总行数: {self.statistics['summary']['total_rows']:,}\n\n")
            
            # 按数据库统计
            f.write("## 按数据库统计\n\n")
            for db_name, db_stats in sorted(self.statistics['databases'].items()):
                f.write(f"### {db_name}\n\n")
                f.write(f"- 总表数: {db_stats['summary']['total_tables']}\n")
                f.write(f"- 总行数: {db_stats['summary']['total_rows']:,}\n")
                f.write(f"- 有日期字段: {db_stats['summary']['tables_with_dates']}\n")
                f.write(f"- 无日期字段: {db_stats['summary']['tables_without_dates']}\n")
                f.write(f"- 空表: {db_stats['summary']['empty_tables']}\n\n")
            
            # 详细表信息
            f.write("## 详细表信息\n\n")
            for db_name, db_stats in sorted(self.statistics['databases'].items()):
                f.write(f"### {db_name}\n\n")
                f.write("| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |\n")
                f.write("|------|------|----------|----------|----------|-------------|\n")
                
                # 按行数排序
                sorted_tables = sorted(db_stats['tables'], key=lambda x: x['row_count'], reverse=True)
                
                for table in sorted_tables:
                    row_count = f"{table['row_count']:,}" if table['row_count'] > 0 else "0"
                    date_field = table['date_field'] or "-"
                    min_date = table['min_date'] or "-"
                    max_date = table['max_date'] or "-"
                    date_range = f"{table['date_range_days']}" if table['date_range_days'] is not None else "-"
                    
                    f.write(f"| {table['table']} | {row_count} | {date_field} | {min_date} | {max_date} | {date_range} |\n")
                
                f.write("\n")
        
        logger.info(f"\n报告已生成: {output_path}")


def main():
    """主函数"""
    parser = argparse.ArgumentParser(
        description='生成表统计信息 - 包括行数、日期范围等',
        formatter_class=argparse.RawDescriptionHelpFormatter
    )
    
    parser.add_argument(
        '--db-dir',
        type=str,
        default='/Users/yuping/Downloads/ossdata/duckdb_new',
        help='数据库目录 (默认: /Users/yuping/Downloads/ossdata/duckdb_new)'
    )
    parser.add_argument(
        '--output',
        type=str,
        help='输出报告文件路径 (可选)'
    )
    
    args = parser.parse_args()
    
    # 创建统计生成器
    generator = TableStatisticsGenerator(db_dir=args.db_dir)
    
    # 执行分析
    try:
        generator.analyze_all_databases()
        
        # 生成报告
        generator.generate_report(args.output)
        
        return 0
        
    except Exception as e:
        logger.error(f"程序执行失败: {e}")
        return 1


if __name__ == '__main__':
    exit(main())
