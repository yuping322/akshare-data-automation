#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
修复所有失败的导入
分析失败原因并自动修复
"""

import os
import re
import json
import logging
from pathlib import Path
from typing import Dict, List, Tuple
import pandas as pd
import duckdb

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class FailedImportFixer:
    """失败导入修复器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        data_dir: str = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data",
        log_file: str = "import_retry_log.txt"
    ):
        self.db_dir = Path(db_dir)
        self.data_dir = Path(data_dir)
        self.log_file = Path(log_file)
        
        self.db_mapping = {
            'stock': 'stock.duckdb',
            'index': 'index.duckdb',
            'fund_public': 'fund_public.duckdb',
            'fund_private': 'fund_private.duckdb',
            'bond': 'bond.duckdb',
            'futures': 'futures.duckdb',
            'macro': 'macro.duckdb',
            'qdii': 'qdii.duckdb'
        }
    
    def parse_failed_imports(self) -> List[Dict]:
        """
        解析日志文件，提取所有失败的导入
        
        Returns:
            失败导入列表
        """
        failed_imports = []
        
        try:
            with open(self.log_file, 'r', encoding='utf-8') as f:
                lines = f.readlines()
            
            for i, line in enumerate(lines):
                if '❌ 导入失败' in line:
                    # 向上查找接口名称
                    interface_name = None
                    database_name = None
                    table_name = None
                    
                    for j in range(i-1, max(0, i-10), -1):
                        if '开始导入:' in lines[j]:
                            # 提取接口名称和表名
                            match = re.search(r'开始导入:\s+(\w+)\s+->\s+(\w+)\.(\w+)', lines[j])
                            if match:
                                interface_name = match.group(1)
                                database_name = match.group(2)
                                table_name = match.group(3)
                            break
                    
                    # 提取错误信息
                    error_msg = line.split('❌ 导入失败:')[1].strip()
                    
                    if interface_name:
                        failed_imports.append({
                            'interface_name': interface_name,
                            'database': database_name,
                            'table': table_name,
                            'error': error_msg
                        })
            
            logger.info(f"从日志中解析出 {len(failed_imports)} 个失败的导入")
            
        except Exception as e:
            logger.error(f"解析日志文件失败: {e}")
        
        return failed_imports
    
    def categorize_errors(self, failed_imports: List[Dict]) -> Dict:
        """
        分类错误类型
        
        Returns:
            {error_type: [interfaces]}
        """
        categories = {
            'column_mismatch': [],  # 列数不匹配
            'type_conversion': [],  # 类型转换错误
            'other': []
        }
        
        for item in failed_imports:
            error = item['error']
            
            if 'Binder Error' in error and 'columns but' in error:
                categories['column_mismatch'].append(item)
            elif 'Conversion Error' in error:
                categories['type_conversion'].append(item)
            else:
                categories['other'].append(item)
        
        logger.info(f"\n错误分类:")
        logger.info(f"  列数不匹配: {len(categories['column_mismatch'])}")
        logger.info(f"  类型转换错误: {len(categories['type_conversion'])}")
        logger.info(f"  其他错误: {len(categories['other'])}")
        
        return categories
    
    def fix_column_mismatch(self, interface_name: str, database: str, table: str) -> bool:
        """
        修复列数不匹配问题
        策略：重新生成表结构，使用CSV的列定义，并使用VARCHAR类型避免类型问题
        """
        try:
            # 1. 找到CSV文件
            csv_path = None
            for freq in ['static', 'yearly', 'quarterly', 'monthly', 'weekly', 'daily', 'realtime']:
                potential_path = self.data_dir / freq / f"{interface_name}.csv"
                if potential_path.exists():
                    csv_path = potential_path
                    break
            
            if not csv_path:
                logger.warning(f"找不到CSV文件: {interface_name}")
                return False
            
            # 2. 读取CSV获取列信息
            df = pd.read_csv(csv_path, nrows=5)
            csv_columns = df.columns.tolist()
            
            # 3. 标准化列名（处理特殊字符）
            normalized_columns = []
            for col in csv_columns:
                normalized = col
                normalized = normalized.replace('/', '_')
                normalized = normalized.replace('(', '_')
                normalized = normalized.replace(')', '_')
                normalized = normalized.replace('（', '_')
                normalized = normalized.replace('）', '_')
                normalized = normalized.replace(' ', '_')
                normalized = normalized.replace('-', '_')
                while '__' in normalized:
                    normalized = normalized.replace('__', '_')
                normalized = normalized.strip('_')
                normalized_columns.append(normalized)
            
            # 4. 连接数据库
            db_path = self.db_dir / self.db_mapping[database]
            con = duckdb.connect(str(db_path))
            
            # 5. 获取表的列信息
            try:
                table_info = con.execute(f"DESCRIBE {table}").fetchall()
                db_columns = [col[0] for col in table_info]
            except:
                db_columns = []
            
            logger.info(f"\n修复 {interface_name}:")
            logger.info(f"  CSV列数: {len(csv_columns)}")
            logger.info(f"  DB列数: {len(db_columns)}")
            
            # 6. 删除并重建表 - 使用VARCHAR类型避免类型问题
            con.execute(f"DROP TABLE IF EXISTS {table}")
            
            # 7. 创建新表，所有列都用VARCHAR类型
            column_defs = [f"{col} VARCHAR" for col in normalized_columns]
            create_sql = f"CREATE TABLE {table} ({', '.join(column_defs)})"
            con.execute(create_sql)
            
            logger.info(f"  ✅ 表 {table} 已重建 (所有列为VARCHAR类型)")
            
            con.close()
            return True
            
        except Exception as e:
            logger.error(f"  ❌ 修复失败: {e}")
            return False
    
    def fix_type_conversion(self, interface_name: str, database: str, table: str, error: str) -> bool:
        """
        修复类型转换错误
        策略：将有问题的列改为VARCHAR类型
        """
        try:
            # 从错误信息中提取列名
            match = re.search(r"source column (.+)", error)
            if not match:
                logger.warning(f"无法从错误信息中提取列名: {error}")
                return False
            
            problem_column = match.group(1).strip()
            
            logger.info(f"\n修复 {interface_name}:")
            logger.info(f"  问题列: {problem_column}")
            
            # 连接数据库
            db_path = self.db_dir / self.db_mapping[database]
            con = duckdb.connect(str(db_path))
            
            # 获取表结构
            table_info = con.execute(f"DESCRIBE {table}").fetchall()
            
            # 找到问题列并修改类型
            found = False
            for col_name, col_type, *_ in table_info:
                if col_name == problem_column:
                    found = True
                    if col_type != 'VARCHAR':
                        # 重建表，将该列改为VARCHAR
                        logger.info(f"  将列 {problem_column} 从 {col_type} 改为 VARCHAR")
                        
                        # 创建新表结构
                        new_columns = []
                        for c_name, c_type, *_ in table_info:
                            if c_name == problem_column:
                                new_columns.append(f"{c_name} VARCHAR")
                            else:
                                new_columns.append(f"{c_name} {c_type}")
                        
                        # 重建表
                        con.execute(f"DROP TABLE IF EXISTS {table}")
                        con.execute(f"CREATE TABLE {table} ({', '.join(new_columns)})")
                        
                        logger.info(f"  ✅ 表 {table} 已重建")
                    break
            
            if not found:
                logger.warning(f"  未找到列 {problem_column}")
            
            con.close()
            return found
            
        except Exception as e:
            logger.error(f"  ❌ 修复失败: {e}")
            return False
    
    def fix_all(self):
        """修复所有失败的导入"""
        logger.info("="*60)
        logger.info("开始修复所有失败的导入")
        logger.info("="*60)
        
        # 1. 解析失败的导入
        failed_imports = self.parse_failed_imports()
        
        if not failed_imports:
            logger.info("没有失败的导入需要修复")
            return
        
        # 2. 分类错误
        categories = self.categorize_errors(failed_imports)
        
        # 3. 修复列数不匹配
        logger.info(f"\n{'='*60}")
        logger.info(f"修复列数不匹配问题 ({len(categories['column_mismatch'])}个)")
        logger.info(f"{'='*60}")
        
        fixed_count = 0
        for item in categories['column_mismatch']:
            if self.fix_column_mismatch(item['interface_name'], item['database'], item['table']):
                fixed_count += 1
        
        logger.info(f"\n列数不匹配修复完成: {fixed_count}/{len(categories['column_mismatch'])}")
        
        # 4. 修复类型转换错误
        logger.info(f"\n{'='*60}")
        logger.info(f"修复类型转换错误 ({len(categories['type_conversion'])}个)")
        logger.info(f"{'='*60}")
        
        fixed_count = 0
        for item in categories['type_conversion']:
            if self.fix_type_conversion(item['interface_name'], item['database'], item['table'], item['error']):
                fixed_count += 1
        
        logger.info(f"\n类型转换错误修复完成: {fixed_count}/{len(categories['type_conversion'])}")
        
        # 5. 保存修复报告
        self.save_fix_report(failed_imports, categories)
        
        logger.info(f"\n{'='*60}")
        logger.info(f"修复完成！")
        logger.info(f"{'='*60}")
        logger.info(f"下一步: 重新运行导入")
        logger.info(f"  python3 import_manager.py --mode all --force")
    
    def save_fix_report(self, failed_imports: List[Dict], categories: Dict):
        """保存修复报告"""
        report_path = Path("reports/fix_report.json")
        report_path.parent.mkdir(parents=True, exist_ok=True)
        
        report = {
            'total_failed': len(failed_imports),
            'categories': {
                'column_mismatch': len(categories['column_mismatch']),
                'type_conversion': len(categories['type_conversion']),
                'other': len(categories['other'])
            },
            'failed_imports': failed_imports
        }
        
        with open(report_path, 'w', encoding='utf-8') as f:
            json.dump(report, f, ensure_ascii=False, indent=2)
        
        logger.info(f"\n修复报告已保存: {report_path}")


def main():
    """主函数"""
    fixer = FailedImportFixer()
    fixer.fix_all()


if __name__ == '__main__':
    main()
