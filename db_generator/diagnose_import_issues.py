#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
诊断导入问题
检查CSV文件和数据库表的匹配情况
"""

import os
import json
import logging
from pathlib import Path
import pandas as pd
import duckdb

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class ImportDiagnostics:
    """导入诊断器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        data_dir: str = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data",
        config_path: str = "config/interface_file_mapping.json"
    ):
        self.db_dir = Path(db_dir)
        self.data_dir = Path(data_dir)
        self.config_path = Path(config_path)
        
        # 加载配置
        with open(self.config_path, 'r', encoding='utf-8') as f:
            self.interface_mapping = json.load(f)
        
        # 问题统计
        self.issues = {
            'table_not_found': [],
            'file_not_found': [],
            'column_mismatch': [],
            'database_unknown': [],
            'success': []
        }
    
    def check_interface(self, interface_name: str) -> dict:
        """检查单个接口"""
        if interface_name not in self.interface_mapping:
            return {'status': 'not_in_config', 'interface': interface_name}
        
        config = self.interface_mapping[interface_name]
        database_name = config.get('database', 'unknown')
        table_name = config.get('table', interface_name)
        file_path = self.data_dir.parent / config['file_path']
        
        result = {
            'interface': interface_name,
            'database': database_name,
            'table': table_name,
            'file_path': str(file_path),
            'status': 'unknown',
            'details': {}
        }
        
        # 检查数据库
        if database_name == 'unknown':
            result['status'] = 'database_unknown'
            return result
        
        # 检查文件
        if not file_path.exists():
            result['status'] = 'file_not_found'
            return result
        
        # 读取CSV文件
        try:
            df = pd.read_csv(file_path, nrows=5)
            csv_columns = df.columns.tolist()
            result['details']['csv_columns'] = csv_columns
            result['details']['csv_column_count'] = len(csv_columns)
        except Exception as e:
            result['status'] = 'csv_read_error'
            result['details']['error'] = str(e)
            return result
        
        # 检查数据库表
        db_path = self.db_dir / f"{database_name}.duckdb"
        if not db_path.exists():
            result['status'] = 'database_not_found'
            return result
        
        try:
            con = duckdb.connect(str(db_path), read_only=True)
            
            # 检查表是否存在
            tables = con.execute(
                "SELECT table_name FROM information_schema.tables WHERE table_schema='main'"
            ).fetchall()
            table_names = [t[0] for t in tables]
            
            if table_name not in table_names:
                result['status'] = 'table_not_found'
                result['details']['available_tables'] = table_names[:10]  # 只显示前10个
                con.close()
                return result
            
            # 获取表结构
            table_info = con.execute(f"DESCRIBE {table_name}").fetchall()
            db_columns = [col[0] for col in table_info]
            result['details']['db_columns'] = db_columns
            result['details']['db_column_count'] = len(db_columns)
            
            # 比较列数
            if len(csv_columns) != len(db_columns):
                result['status'] = 'column_count_mismatch'
                result['details']['csv_only'] = [c for c in csv_columns if c not in db_columns]
                result['details']['db_only'] = [c for c in db_columns if c not in csv_columns]
            else:
                result['status'] = 'success'
            
            con.close()
            
        except Exception as e:
            result['status'] = 'database_error'
            result['details']['error'] = str(e)
        
        return result
    
    def diagnose_all(self, limit: int = None):
        """诊断所有接口"""
        interfaces = list(self.interface_mapping.keys())
        if limit:
            interfaces = interfaces[:limit]
        
        logger.info(f"开始诊断 {len(interfaces)} 个接口...")
        
        for i, interface_name in enumerate(interfaces, 1):
            if i % 50 == 0:
                logger.info(f"进度: {i}/{len(interfaces)}")
            
            result = self.check_interface(interface_name)
            status = result['status']
            
            if status == 'success':
                self.issues['success'].append(result)
            elif status == 'table_not_found':
                self.issues['table_not_found'].append(result)
            elif status == 'file_not_found':
                self.issues['file_not_found'].append(result)
            elif status in ['column_count_mismatch', 'column_mismatch']:
                self.issues['column_mismatch'].append(result)
            elif status == 'database_unknown':
                self.issues['database_unknown'].append(result)
        
        self._print_summary()
        self._save_report()
    
    def _print_summary(self):
        """打印摘要"""
        logger.info(f"\n{'='*60}")
        logger.info("诊断摘要")
        logger.info(f"{'='*60}")
        
        total = sum(len(v) for v in self.issues.values())
        
        logger.info(f"总接口数: {total}")
        logger.info(f"✅ 成功: {len(self.issues['success'])}")
        logger.info(f"❌ 表不存在: {len(self.issues['table_not_found'])}")
        logger.info(f"❌ 文件不存在: {len(self.issues['file_not_found'])}")
        logger.info(f"❌ 列不匹配: {len(self.issues['column_mismatch'])}")
        logger.info(f"⚠️  数据库未知: {len(self.issues['database_unknown'])}")
        
        # 详细信息
        if self.issues['table_not_found']:
            logger.info(f"\n表不存在的接口 ({len(self.issues['table_not_found'])}个):")
            for item in self.issues['table_not_found'][:10]:
                logger.info(f"  - {item['interface']} -> {item['database']}.{item['table']}")
            if len(self.issues['table_not_found']) > 10:
                logger.info(f"  ... 还有 {len(self.issues['table_not_found']) - 10} 个")
        
        if self.issues['column_mismatch']:
            logger.info(f"\n列不匹配的接口 ({len(self.issues['column_mismatch'])}个):")
            for item in self.issues['column_mismatch'][:5]:
                logger.info(f"  - {item['interface']}")
                logger.info(f"    CSV列数: {item['details']['csv_column_count']}")
                logger.info(f"    DB列数: {item['details']['db_column_count']}")
                if 'csv_only' in item['details'] and item['details']['csv_only']:
                    logger.info(f"    CSV多出: {item['details']['csv_only'][:3]}")
                if 'db_only' in item['details'] and item['details']['db_only']:
                    logger.info(f"    DB多出: {item['details']['db_only'][:3]}")
            if len(self.issues['column_mismatch']) > 5:
                logger.info(f"  ... 还有 {len(self.issues['column_mismatch']) - 5} 个")
        
        if self.issues['database_unknown']:
            logger.info(f"\n数据库未知的接口 ({len(self.issues['database_unknown'])}个):")
            for item in self.issues['database_unknown'][:10]:
                logger.info(f"  - {item['interface']}")
            if len(self.issues['database_unknown']) > 10:
                logger.info(f"  ... 还有 {len(self.issues['database_unknown']) - 10} 个")
    
    def _save_report(self):
        """保存报告"""
        report_file = Path("reports/import_diagnostics.json")
        report_file.parent.mkdir(exist_ok=True)
        
        with open(report_file, 'w', encoding='utf-8') as f:
            json.dump(self.issues, f, indent=2, ensure_ascii=False)
        
        logger.info(f"\n详细报告已保存: {report_file}")
        
        # 生成修复建议
        self._generate_fix_suggestions()
    
    def _generate_fix_suggestions(self):
        """生成修复建议"""
        suggestions_file = Path("reports/fix_suggestions.md")
        
        with open(suggestions_file, 'w', encoding='utf-8') as f:
            f.write("# 导入问题修复建议\n\n")
            
            # 表不存在
            if self.issues['table_not_found']:
                f.write("## 1. 表不存在问题\n\n")
                f.write(f"共 {len(self.issues['table_not_found'])} 个接口\n\n")
                f.write("### 修复方案\n\n")
                f.write("需要更新 `interface_file_mapping.json` 中的表名，或者重新生成数据库schema。\n\n")
                f.write("### 详细列表\n\n")
                f.write("| 接口名 | 数据库 | 期望表名 | 建议 |\n")
                f.write("|--------|--------|----------|------|\n")
                for item in self.issues['table_not_found'][:20]:
                    interface = item['interface']
                    database = item['database']
                    table = item['table']
                    # 查找相似表名
                    if 'available_tables' in item['details']:
                        similar = [t for t in item['details']['available_tables'] 
                                 if interface.lower() in t.lower() or t.lower() in interface.lower()]
                        suggestion = similar[0] if similar else "需要创建表"
                    else:
                        suggestion = "检查数据库"
                    f.write(f"| {interface} | {database} | {table} | {suggestion} |\n")
                f.write("\n")
            
            # 列不匹配
            if self.issues['column_mismatch']:
                f.write("## 2. 列不匹配问题\n\n")
                f.write(f"共 {len(self.issues['column_mismatch'])} 个接口\n\n")
                f.write("### 修复方案\n\n")
                f.write("需要调整CSV列或数据库表结构，使其匹配。\n\n")
                f.write("### 详细列表\n\n")
                for item in self.issues['column_mismatch'][:10]:
                    f.write(f"#### {item['interface']}\n\n")
                    f.write(f"- 数据库: {item['database']}.{item['table']}\n")
                    f.write(f"- CSV列数: {item['details']['csv_column_count']}\n")
                    f.write(f"- DB列数: {item['details']['db_column_count']}\n")
                    if 'csv_only' in item['details'] and item['details']['csv_only']:
                        f.write(f"- CSV多出的列: {', '.join(item['details']['csv_only'])}\n")
                    if 'db_only' in item['details'] and item['details']['db_only']:
                        f.write(f"- DB多出的列: {', '.join(item['details']['db_only'])}\n")
                    f.write("\n")
            
            # 数据库未知
            if self.issues['database_unknown']:
                f.write("## 3. 数据库未知问题\n\n")
                f.write(f"共 {len(self.issues['database_unknown'])} 个接口\n\n")
                f.write("### 修复方案\n\n")
                f.write("需要根据接口名称判断所属数据库，更新配置。\n\n")
                f.write("### 建议映射\n\n")
                f.write("| 接口名 | 建议数据库 |\n")
                f.write("|--------|------------|\n")
                for item in self.issues['database_unknown'][:20]:
                    interface = item['interface']
                    # 根据前缀推断数据库
                    if interface.startswith('stock_'):
                        db = 'stock'
                    elif interface.startswith('index_'):
                        db = 'index'
                    elif interface.startswith('fund_'):
                        db = 'fund_public'
                    elif interface.startswith('bond_'):
                        db = 'bond'
                    elif interface.startswith('futures_'):
                        db = 'futures'
                    elif interface.startswith('macro_'):
                        db = 'macro'
                    elif interface.startswith('option_'):
                        db = 'futures'
                    else:
                        db = '需要手动判断'
                    f.write(f"| {interface} | {db} |\n")
                f.write("\n")
        
        logger.info(f"修复建议已保存: {suggestions_file}")


def main():
    """主程序"""
    import argparse
    
    parser = argparse.ArgumentParser(description='诊断导入问题')
    parser.add_argument('--limit', type=int, help='限制检查数量')
    parser.add_argument('--interface', type=str, help='检查单个接口')
    
    args = parser.parse_args()
    
    diagnostics = ImportDiagnostics()
    
    if args.interface:
        result = diagnostics.check_interface(args.interface)
        print(json.dumps(result, indent=2, ensure_ascii=False))
    else:
        diagnostics.diagnose_all(limit=args.limit)


if __name__ == '__main__':
    main()
