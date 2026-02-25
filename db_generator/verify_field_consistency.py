#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
验证DuckDB数据库字段与CSV源文件的一致性
"""

import json
import duckdb
import pandas as pd
from pathlib import Path
from typing import Dict, List, Tuple

class FieldConsistencyChecker:
    """字段一致性检查器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb_new",
        data_dir: str = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data",
        config_path: str = "db_generator/config/interface_file_mapping.json"
    ):
        self.db_dir = Path(db_dir)
        self.data_dir = Path(data_dir)
        self.config_path = Path(config_path)
        
        # 加载接口映射配置
        with open(self.config_path, 'r', encoding='utf-8') as f:
            self.interface_mapping = json.load(f)
    
    def get_csv_columns(self, csv_file: Path) -> List[str]:
        """获取CSV文件的列名"""
        try:
            df = pd.read_csv(csv_file, nrows=1, encoding='utf-8-sig')
            return [col.strip() for col in df.columns.tolist()]
        except Exception as e:
            print(f"  ❌ 读取CSV失败: {e}")
            return []
    
    def get_db_columns(self, database: str, table: str) -> List[str]:
        """获取数据库表的列名"""
        try:
            db_path = self.db_dir / f"{database}.duckdb"
            con = duckdb.connect(str(db_path))
            result = con.execute(f"DESCRIBE {table}").fetchall()
            con.close()
            return [col[0] for col in result]
        except Exception as e:
            print(f"  ❌ 读取数据库失败: {e}")
            return []
    
    def check_interface(self, interface_name: str) -> Dict:
        """检查单个接口的字段一致性"""
        config = self.interface_mapping.get(interface_name)
        if not config:
            return {'status': 'skip', 'reason': '接口不在配置中'}
        
        database = config.get('database', 'unknown')
        if database == 'unknown':
            return {'status': 'skip', 'reason': '数据库未知'}
        
        table = config.get('table', interface_name)
        file_path_str = config.get('file_path', '')
        
        # 去除downloaded_data前缀
        if file_path_str.startswith('downloaded_data/'):
            file_path_str = file_path_str[len('downloaded_data/'):]
        
        csv_file = self.data_dir / file_path_str
        
        if not csv_file.exists():
            return {'status': 'skip', 'reason': 'CSV文件不存在'}
        
        # 获取CSV和数据库的列名
        csv_columns = self.get_csv_columns(csv_file)
        db_columns = self.get_db_columns(database, table)
        
        if not csv_columns or not db_columns:
            return {'status': 'error', 'reason': '无法读取列名'}
        
        # 比较列名
        csv_set = set(csv_columns)
        db_set = set(db_columns)
        
        if csv_set == db_set:
            return {
                'status': 'match',
                'csv_columns': csv_columns,
                'db_columns': db_columns,
                'count': len(csv_columns)
            }
        else:
            missing_in_db = csv_set - db_set
            extra_in_db = db_set - csv_set
            return {
                'status': 'mismatch',
                'csv_columns': csv_columns,
                'db_columns': db_columns,
                'missing_in_db': list(missing_in_db),
                'extra_in_db': list(extra_in_db)
            }
    
    def check_database(self, database_name: str) -> Dict:
        """检查整个数据库的字段一致性"""
        print(f"\n{'='*80}")
        print(f"检查数据库: {database_name}")
        print(f"{'='*80}")
        
        # 筛选该数据库的接口
        interfaces = [
            name for name, config in self.interface_mapping.items()
            if config.get('database') == database_name
        ]
        
        print(f"找到 {len(interfaces)} 个接口")
        
        results = {
            'match': 0,
            'mismatch': 0,
            'skip': 0,
            'error': 0,
            'details': []
        }
        
        for i, interface_name in enumerate(interfaces, 1):
            print(f"\n[{i}/{len(interfaces)}] {interface_name}")
            result = self.check_interface(interface_name)
            
            if result['status'] == 'match':
                print(f"  ✅ 字段一致 ({result['count']}个字段)")
                results['match'] += 1
            elif result['status'] == 'mismatch':
                print(f"  ⚠️  字段不一致")
                if result.get('missing_in_db'):
                    print(f"     CSV中有但DB中没有: {result['missing_in_db'][:5]}")
                if result.get('extra_in_db'):
                    print(f"     DB中有但CSV中没有: {result['extra_in_db'][:5]}")
                results['mismatch'] += 1
                results['details'].append({
                    'interface': interface_name,
                    'result': result
                })
            elif result['status'] == 'skip':
                print(f"  ⏭️  跳过: {result['reason']}")
                results['skip'] += 1
            else:
                print(f"  ❌ 错误: {result['reason']}")
                results['error'] += 1
        
        # 打印统计
        print(f"\n{'-'*80}")
        print(f"{database_name} 数据库检查完成")
        print(f"{'-'*80}")
        print(f"一致: {results['match']}")
        print(f"不一致: {results['mismatch']}")
        print(f"跳过: {results['skip']}")
        print(f"错误: {results['error']}")
        
        return results
    
    def check_all(self) -> Dict:
        """检查所有数据库"""
        databases = ['stock', 'macro', 'fund_public', 'fund_private', 
                    'index', 'bond', 'futures', 'qdii']
        
        total_results = {
            'match': 0,
            'mismatch': 0,
            'skip': 0,
            'error': 0,
            'details': []
        }
        
        for db in databases:
            results = self.check_database(db)
            total_results['match'] += results['match']
            total_results['mismatch'] += results['mismatch']
            total_results['skip'] += results['skip']
            total_results['error'] += results['error']
            total_results['details'].extend(results['details'])
        
        # 打印总体统计
        print(f"\n{'='*80}")
        print(f"全部数据库检查完成")
        print(f"{'='*80}")
        print(f"一致: {total_results['match']}")
        print(f"不一致: {total_results['mismatch']}")
        print(f"跳过: {total_results['skip']}")
        print(f"错误: {total_results['error']}")
        
        if total_results['details']:
            print(f"\n不一致的接口详情 ({len(total_results['details'])}个):")
            for detail in total_results['details'][:10]:
                print(f"\n接口: {detail['interface']}")
                result = detail['result']
                print(f"  CSV字段: {result['csv_columns'][:5]}...")
                print(f"  DB字段: {result['db_columns'][:5]}...")
                if result.get('missing_in_db'):
                    print(f"  CSV中有但DB中没有: {result['missing_in_db']}")
                if result.get('extra_in_db'):
                    print(f"  DB中有但CSV中没有: {result['extra_in_db']}")
        
        # 保存报告
        self.save_report(total_results)
        
        return total_results
    
    def save_report(self, results: Dict):
        """保存检查报告"""
        report_dir = Path('db_generator/reports')
        report_dir.mkdir(parents=True, exist_ok=True)
        
        from datetime import datetime
        timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        report_file = report_dir / f'field_consistency_{timestamp}.json'
        
        with open(report_file, 'w', encoding='utf-8') as f:
            json.dump(results, f, ensure_ascii=False, indent=2)
        
        print(f"\n报告已保存: {report_file}")


def main():
    """主函数"""
    import argparse
    
    parser = argparse.ArgumentParser(description='验证DuckDB字段与CSV源文件的一致性')
    parser.add_argument('--database', type=str, help='指定数据库名称')
    parser.add_argument('--interface', type=str, help='指定接口名称')
    parser.add_argument('--all', action='store_true', help='检查所有数据库')
    
    args = parser.parse_args()
    
    checker = FieldConsistencyChecker()
    
    if args.all:
        checker.check_all()
    elif args.database:
        checker.check_database(args.database)
    elif args.interface:
        result = checker.check_interface(args.interface)
        print(f"\n接口: {args.interface}")
        print(f"状态: {result['status']}")
        if result['status'] == 'match':
            print(f"字段数: {result['count']}")
            print(f"字段: {result['csv_columns']}")
        elif result['status'] == 'mismatch':
            print(f"CSV字段: {result['csv_columns']}")
            print(f"DB字段: {result['db_columns']}")
            if result.get('missing_in_db'):
                print(f"CSV中有但DB中没有: {result['missing_in_db']}")
            if result.get('extra_in_db'):
                print(f"DB中有但CSV中没有: {result['extra_in_db']}")
    else:
        parser.print_help()


if __name__ == '__main__':
    main()
