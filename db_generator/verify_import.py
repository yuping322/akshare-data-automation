#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
验证导入结果
比较CSV文件和数据库表的行数
"""

import json
import logging
from pathlib import Path
import pandas as pd
import duckdb

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class ImportVerifier:
    """导入验证器"""
    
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
    
    def verify_interface(self, interface_name: str) -> dict:
        """验证单个接口"""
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
            'csv_rows': 0,
            'db_rows': 0,
            'match': False,
            'status': 'unknown'
        }
        
        # 检查数据库
        if database_name == 'unknown':
            result['status'] = 'database_unknown'
            return result
        
        # 检查文件
        if not file_path.exists():
            result['status'] = 'file_not_found'
            return result
        
        # 读取CSV行数
        try:
            df = pd.read_csv(file_path)
            result['csv_rows'] = len(df)
        except Exception as e:
            result['status'] = 'csv_read_error'
            result['error'] = str(e)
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
                con.close()
                return result
            
            # 获取表行数
            db_result = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()
            result['db_rows'] = db_result[0] if db_result else 0
            
            con.close()
            
            # 比较行数
            if result['db_rows'] == 0:
                result['status'] = 'not_imported'
            elif result['db_rows'] == result['csv_rows']:
                result['status'] = 'perfect_match'
                result['match'] = True
            elif abs(result['db_rows'] - result['csv_rows']) <= result['csv_rows'] * 0.01:  # 1%误差
                result['status'] = 'close_match'
                result['match'] = True
            else:
                result['status'] = 'row_count_mismatch'
            
        except Exception as e:
            result['status'] = 'database_error'
            result['error'] = str(e)
        
        return result
    
    def verify_all(self, frequency: str = None):
        """验证所有接口"""
        interfaces = list(self.interface_mapping.keys())
        
        if frequency:
            interfaces = [
                name for name in interfaces
                if self.interface_mapping[name].get('frequency') == frequency
            ]
        
        logger.info(f"开始验证 {len(interfaces)} 个接口...")
        
        results = {
            'perfect_match': [],
            'close_match': [],
            'not_imported': [],
            'row_count_mismatch': [],
            'table_not_found': [],
            'database_unknown': [],
            'other_errors': []
        }
        
        for i, interface_name in enumerate(interfaces, 1):
            if i % 50 == 0:
                logger.info(f"进度: {i}/{len(interfaces)}")
            
            result = self.verify_interface(interface_name)
            status = result['status']
            
            if status == 'perfect_match':
                results['perfect_match'].append(result)
            elif status == 'close_match':
                results['close_match'].append(result)
            elif status == 'not_imported':
                results['not_imported'].append(result)
            elif status == 'row_count_mismatch':
                results['row_count_mismatch'].append(result)
            elif status == 'table_not_found':
                results['table_not_found'].append(result)
            elif status == 'database_unknown':
                results['database_unknown'].append(result)
            else:
                results['other_errors'].append(result)
        
        self._print_summary(results)
        self._save_report(results, frequency)
        
        return results
    
    def _print_summary(self, results: dict):
        """打印摘要"""
        logger.info(f"\n{'='*60}")
        logger.info("验证摘要")
        logger.info(f"{'='*60}")
        
        total = sum(len(v) for v in results.values())
        
        logger.info(f"总接口数: {total}")
        logger.info(f"✅ 完全匹配: {len(results['perfect_match'])}")
        logger.info(f"✅ 接近匹配: {len(results['close_match'])}")
        logger.info(f"⚠️  未导入: {len(results['not_imported'])}")
        logger.info(f"❌ 行数不匹配: {len(results['row_count_mismatch'])}")
        logger.info(f"❌ 表不存在: {len(results['table_not_found'])}")
        logger.info(f"⚠️  数据库未知: {len(results['database_unknown'])}")
        logger.info(f"❌ 其他错误: {len(results['other_errors'])}")
        
        # 详细信息
        if results['row_count_mismatch']:
            logger.info(f"\n行数不匹配的接口 ({len(results['row_count_mismatch'])}个):")
            for item in results['row_count_mismatch'][:10]:
                diff = item['db_rows'] - item['csv_rows']
                logger.info(f"  - {item['interface']}: CSV={item['csv_rows']}, DB={item['db_rows']}, 差异={diff}")
            if len(results['row_count_mismatch']) > 10:
                logger.info(f"  ... 还有 {len(results['row_count_mismatch']) - 10} 个")
        
        # 统计总行数
        total_csv_rows = sum(item['csv_rows'] for item in results['perfect_match'] + results['close_match'])
        total_db_rows = sum(item['db_rows'] for item in results['perfect_match'] + results['close_match'])
        
        logger.info(f"\n成功导入统计:")
        logger.info(f"  CSV总行数: {total_csv_rows:,}")
        logger.info(f"  DB总行数: {total_db_rows:,}")
        logger.info(f"  匹配率: {total_db_rows/total_csv_rows*100:.2f}%" if total_csv_rows > 0 else "  匹配率: N/A")
    
    def _save_report(self, results: dict, frequency: str = None):
        """保存报告"""
        report_dir = Path("reports")
        report_dir.mkdir(exist_ok=True)
        
        freq_suffix = f"_{frequency}" if frequency else ""
        report_file = report_dir / f"import_verification{freq_suffix}.json"
        
        with open(report_file, 'w', encoding='utf-8') as f:
            json.dump(results, f, indent=2, ensure_ascii=False)
        
        logger.info(f"\n详细报告已保存: {report_file}")


def main():
    """主程序"""
    import argparse
    
    parser = argparse.ArgumentParser(description='验证导入结果')
    parser.add_argument('--frequency', type=str, help='验证特定频率')
    parser.add_argument('--interface', type=str, help='验证单个接口')
    
    args = parser.parse_args()
    
    verifier = ImportVerifier()
    
    if args.interface:
        result = verifier.verify_interface(args.interface)
        print(json.dumps(result, indent=2, ensure_ascii=False))
    else:
        verifier.verify_all(frequency=args.frequency)


if __name__ == '__main__':
    main()
