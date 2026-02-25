#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
数据完整性检查脚本
功能: 检查数据行数、空值比例、数据质量等

使用方法:
    python db_generator/check_data_integrity.py
    python db_generator/check_data_integrity.py --database stock
    python db_generator/check_data_integrity.py --null-threshold 0.5
    
参数:
    --database: 指定数据库名称 (可选，默认检查所有数据库)
    --db-dir: 数据库目录 (可选，默认: /Users/yuping/Downloads/ossdata/duckdb)
    --null-threshold: 空值比例阈值 (可选，默认: 0.3，即30%)
    --output: 输出报告文件路径 (可选)
"""

import os
import json
import logging
import argparse
from pathlib import Path
from typing import Dict, List, Optional, Tuple
from datetime import datetime
import duckdb

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/integrity_check.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class DataIntegrityChecker:
    """数据完整性检查器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        config_path: str = "db_generator/config/interface_file_mapping.json",
        null_threshold: float = 0.3
    ):
        """
        初始化数据完整性检查器
        
        Args:
            db_dir: 数据库目录
            config_path: 接口映射配置文件路径
            null_threshold: 空值比例阈值（0-1之间）
        """
        self.db_dir = Path(db_dir)
        self.config_path = Path(config_path)
        self.null_threshold = null_threshold
        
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
                'total_rows': 0,
                'empty_tables': 0,
                'high_null_tables': 0,
                'duplicate_tables': 0,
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
    
    def _check_table_integrity(
        self, 
        con: duckdb.DuckDBPyConnection, 
        table_name: str
    ) -> Dict:
        """
        检查单个表的数据完整性
        
        Args:
            con: 数据库连接
            table_name: 表名
        
        Returns:
            检查结果字典
        """
        result = {
            'table': table_name,
            'status': 'ok',
            'row_count': 0,
            'column_count': 0,
            'null_stats': {},
            'high_null_columns': [],
            'duplicate_count': 0,
            'has_duplicates': False,
            'issues': [],
            'error': None
        }
        
        try:
            # 1. 获取表的行数
            row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
            result['row_count'] = row_count
            
            # 如果表为空
            if row_count == 0:
                result['status'] = 'empty'
                result['issues'].append('表为空')
                return result
            
            # 2. 获取表的列信息
            columns_info = con.execute(f"DESCRIBE {table_name}").fetchall()
            column_names = [col[0] for col in columns_info]
            result['column_count'] = len(column_names)
            
            # 3. 检查每列的空值比例
            null_stats = {}
            high_null_columns = []
            
            for col_name in column_names:
                try:
                    # 计算空值数量
                    null_count = con.execute(
                        f"SELECT COUNT(*) FROM {table_name} WHERE {col_name} IS NULL"
                    ).fetchone()[0]
                    
                    null_ratio = null_count / row_count if row_count > 0 else 0
                    null_stats[col_name] = {
                        'null_count': null_count,
                        'null_ratio': round(null_ratio, 4)
                    }
                    
                    # 如果空值比例超过阈值
                    if null_ratio > self.null_threshold:
                        high_null_columns.append({
                            'column': col_name,
                            'null_ratio': round(null_ratio, 4),
                            'null_count': null_count
                        })
                
                except Exception as e:
                    logger.debug(f"检查列 {col_name} 空值失败: {e}")
            
            result['null_stats'] = null_stats
            result['high_null_columns'] = high_null_columns
            
            if high_null_columns:
                result['issues'].append(f'{len(high_null_columns)}列空值比例超过{self.null_threshold*100}%')
            
            # 4. 检查重复行（仅对小表检查，避免性能问题）
            if row_count < 100000:
                try:
                    # 计算重复行数
                    duplicate_query = f"""
                        SELECT COUNT(*) - COUNT(DISTINCT *) as dup_count
                        FROM {table_name}
                    """
                    duplicate_count = con.execute(duplicate_query).fetchone()[0]
                    result['duplicate_count'] = duplicate_count
                    
                    if duplicate_count > 0:
                        result['has_duplicates'] = True
                        result['issues'].append(f'存在{duplicate_count}行重复数据')
                
                except Exception as e:
                    logger.debug(f"检查重复行失败: {e}")
            
            # 5. 确定最终状态
            if result['issues']:
                result['status'] = 'warning'
            else:
                result['status'] = 'ok'
            
            return result
            
        except Exception as e:
            result['status'] = 'error'
            result['error'] = str(e)
            result['issues'].append(f'检查失败: {str(e)}')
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
                'total_rows': 0,
                'empty_tables': 0,
                'ok_tables': 0,
                'warning_tables': 0,
                'error_tables': 0,
                'high_null_tables': 0,
                'duplicate_tables': 0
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
            
            # 获取所有表（排除update_log）
            tables = con.execute("SHOW TABLES").fetchall()
            table_names = [table[0] for table in tables if table[0] != 'update_log']
            
            db_result['summary']['total_tables'] = len(table_names)
            
            logger.info(f"找到 {len(table_names)} 个表")
            
            # 检查每个表
            for i, table_name in enumerate(table_names, 1):
                if i % 50 == 0:
                    logger.info(f"进度: {i}/{len(table_names)}")
                
                table_result = self._check_table_integrity(con, table_name)
                db_result['tables'].append(table_result)
                
                # 更新统计
                db_result['summary']['total_rows'] += table_result['row_count']
                
                status = table_result['status']
                if status == 'empty':
                    db_result['summary']['empty_tables'] += 1
                elif status == 'ok':
                    db_result['summary']['ok_tables'] += 1
                elif status == 'warning':
                    db_result['summary']['warning_tables'] += 1
                elif status == 'error':
                    db_result['summary']['error_tables'] += 1
                
                if table_result['high_null_columns']:
                    db_result['summary']['high_null_tables'] += 1
                
                if table_result['has_duplicates']:
                    db_result['summary']['duplicate_tables'] += 1
            
            con.close()
            
            # 打印数据库统计
            logger.info(f"\n数据库 {database_name} 统计:")
            logger.info(f"  总表数: {db_result['summary']['total_tables']}")
            logger.info(f"  总行数: {db_result['summary']['total_rows']:,}")
            logger.info(f"  正常: {db_result['summary']['ok_tables']}")
            logger.info(f"  警告: {db_result['summary']['warning_tables']}")
            logger.info(f"  空表: {db_result['summary']['empty_tables']}")
            logger.info(f"  高空值表: {db_result['summary']['high_null_tables']}")
            logger.info(f"  重复数据表: {db_result['summary']['duplicate_tables']}")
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
                if config.get('database') and config.get('database') != 'unknown'
            ))
            database_names.sort()
        
        logger.info(f"\n{'='*80}")
        logger.info(f"开始检查数据完整性")
        logger.info(f"空值阈值: {self.null_threshold*100}%")
        logger.info(f"检查时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        logger.info(f"{'='*80}")
        
        # 检查每个数据库
        for database_name in database_names:
            db_result = self.check_database(database_name)
            self.results['databases'][database_name] = db_result
            
            # 更新总体统计
            self.results['summary']['total_databases'] += 1
            self.results['summary']['total_tables'] += db_result['summary']['total_tables']
            self.results['summary']['total_rows'] += db_result['summary']['total_rows']
            self.results['summary']['empty_tables'] += db_result['summary']['empty_tables']
            self.results['summary']['high_null_tables'] += db_result['summary']['high_null_tables']
            self.results['summary']['duplicate_tables'] += db_result['summary']['duplicate_tables']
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
        logger.info(f"总行数: {self.results['summary']['total_rows']:,}")
        logger.info(f"空表数: {self.results['summary']['empty_tables']}")
        logger.info(f"高空值表数: {self.results['summary']['high_null_tables']}")
        logger.info(f"重复数据表数: {self.results['summary']['duplicate_tables']}")
        logger.info(f"错误表数: {self.results['summary']['error_tables']}")
        
        # 计算健康度
        total_checkable = self.results['summary']['total_tables'] - self.results['summary']['empty_tables']
        if total_checkable > 0:
            problem_tables = (
                self.results['summary']['high_null_tables'] + 
                self.results['summary']['error_tables']
            )
            health_rate = ((total_checkable - problem_tables) / total_checkable) * 100
            logger.info(f"数据健康度: {health_rate:.1f}%")
    
    def generate_report(self, output_path: Optional[str] = None):
        """
        生成详细报告
        
        Args:
            output_path: 输出文件路径，如果为None则使用默认路径
        """
        if not output_path:
            timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
            output_path = f"db_generator/reports/integrity_report_{timestamp}.md"
        
        # 确保报告目录存在
        Path(output_path).parent.mkdir(parents=True, exist_ok=True)
        
        with open(output_path, 'w', encoding='utf-8') as f:
            f.write("# 数据完整性检查报告\n\n")
            f.write(f"**检查时间**: {self.results['check_time']}\n")
            f.write(f"**空值阈值**: {self.null_threshold*100}%\n\n")
            
            # 总体统计
            f.write("## 总体统计\n\n")
            f.write(f"- 检查数据库数: {self.results['summary']['total_databases']}\n")
            f.write(f"- 总表数: {self.results['summary']['total_tables']}\n")
            f.write(f"- 总行数: {self.results['summary']['total_rows']:,}\n")
            f.write(f"- 空表数: {self.results['summary']['empty_tables']}\n")
            f.write(f"- 高空值表数: {self.results['summary']['high_null_tables']}\n")
            f.write(f"- 重复数据表数: {self.results['summary']['duplicate_tables']}\n")
            f.write(f"- 错误表数: {self.results['summary']['error_tables']}\n\n")
            
            # 计算健康度
            total_checkable = self.results['summary']['total_tables'] - self.results['summary']['empty_tables']
            if total_checkable > 0:
                problem_tables = (
                    self.results['summary']['high_null_tables'] + 
                    self.results['summary']['error_tables']
                )
                health_rate = ((total_checkable - problem_tables) / total_checkable) * 100
                f.write(f"**数据健康度**: {health_rate:.1f}%\n\n")
            
            # 按数据库详细统计
            f.write("## 按数据库统计\n\n")
            for db_name, db_result in self.results['databases'].items():
                f.write(f"### {db_name}\n\n")
                f.write(f"- 总表数: {db_result['summary']['total_tables']}\n")
                f.write(f"- 总行数: {db_result['summary']['total_rows']:,}\n")
                f.write(f"- 正常: {db_result['summary']['ok_tables']}\n")
                f.write(f"- 警告: {db_result['summary']['warning_tables']}\n")
                f.write(f"- 空表: {db_result['summary']['empty_tables']}\n")
                f.write(f"- 高空值表: {db_result['summary']['high_null_tables']}\n")
                f.write(f"- 重复数据表: {db_result['summary']['duplicate_tables']}\n")
                f.write(f"- 错误: {db_result['summary']['error_tables']}\n\n")
            
            # 高空值表详情
            f.write("## 高空值表详情\n\n")
            for db_name, db_result in self.results['databases'].items():
                high_null_tables = [t for t in db_result['tables'] if t['high_null_columns']]
                if high_null_tables:
                    f.write(f"### {db_name}\n\n")
                    for table in high_null_tables:
                        f.write(f"#### {table['table']}\n\n")
                        f.write(f"- 行数: {table['row_count']:,}\n")
                        f.write(f"- 列数: {table['column_count']}\n")
                        f.write(f"- 高空值列数: {len(table['high_null_columns'])}\n\n")
                        
                        if table['high_null_columns']:
                            f.write("| 列名 | 空值数 | 空值比例 |\n")
                            f.write("|------|--------|----------|\n")
                            for col in sorted(table['high_null_columns'], key=lambda x: x['null_ratio'], reverse=True):
                                f.write(f"| {col['column']} | {col['null_count']:,} | {col['null_ratio']*100:.1f}% |\n")
                            f.write("\n")
            
            # 重复数据表详情
            f.write("## 重复数据表详情\n\n")
            for db_name, db_result in self.results['databases'].items():
                dup_tables = [t for t in db_result['tables'] if t['has_duplicates']]
                if dup_tables:
                    f.write(f"### {db_name}\n\n")
                    f.write("| 表名 | 行数 | 重复行数 | 重复比例 |\n")
                    f.write("|------|------|----------|----------|\n")
                    for table in sorted(dup_tables, key=lambda x: x['duplicate_count'], reverse=True):
                        dup_ratio = (table['duplicate_count'] / table['row_count'] * 100) if table['row_count'] > 0 else 0
                        f.write(f"| {table['table']} | {table['row_count']:,} | {table['duplicate_count']:,} | {dup_ratio:.1f}% |\n")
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
        description='数据完整性检查脚本 - 检查数据行数、空值比例等',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
示例:
  # 检查所有数据库
  python db_generator/check_data_integrity.py
  
  # 检查指定数据库
  python db_generator/check_data_integrity.py --database stock
  
  # 设置空值阈值为50%
  python db_generator/check_data_integrity.py --null-threshold 0.5
  
  # 指定输出报告路径
  python db_generator/check_data_integrity.py --output reports/integrity.md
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
        '--null-threshold',
        type=float,
        default=0.3,
        help='空值比例阈值 (0-1之间，默认: 0.3即30%%)'
    )
    parser.add_argument(
        '--output',
        type=str,
        help='输出报告文件路径 (可选)'
    )
    
    args = parser.parse_args()
    
    # 验证空值阈值
    if not 0 <= args.null_threshold <= 1:
        logger.error("空值阈值必须在0-1之间")
        return 1
    
    # 创建检查器
    checker = DataIntegrityChecker(
        db_dir=args.db_dir,
        null_threshold=args.null_threshold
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
        if checker.results['summary']['error_tables'] > 0:
            logger.warning(f"\n⚠️  发现 {checker.results['summary']['error_tables']} 个错误表")
            return 1
        
        if checker.results['summary']['high_null_tables'] > 0:
            logger.warning(f"\n⚠️  发现 {checker.results['summary']['high_null_tables']} 个高空值表")
        
        logger.info("\n✅ 数据完整性检查完成")
        return 0
        
    except Exception as e:
        logger.error(f"程序执行失败: {e}")
        return 1


if __name__ == '__main__':
    exit(main())
