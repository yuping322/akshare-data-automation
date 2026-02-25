#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
对比data_config配置和DuckDB实际数据
分析哪些接口已定义但未导入数据
"""

import os
import re
import json
import logging
from pathlib import Path
from typing import Dict, List, Tuple
import duckdb

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class ConfigDBComparator:
    """配置与数据库对比器"""
    
    def __init__(
        self,
        config_dir: str = "/Users/yuping/Downloads/ossdata/data_config",
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        data_dir: str = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data"
    ):
        self.config_dir = Path(config_dir)
        self.db_dir = Path(db_dir)
        self.data_dir = Path(data_dir)
        
        # 数据库映射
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
    
    def parse_config_file(self, config_file: Path) -> List[Dict]:
        """
        解析配置文件，提取所有接口定义
        
        Returns:
            接口列表，每个接口包含 {name, description, target_url}
        """
        interfaces = []
        
        try:
            with open(config_file, 'r', encoding='utf-8') as f:
                content = f.read()
            
            # 使用正则表达式提取接口信息
            # 匹配模式: 接口: interface_name
            pattern = r'接口:\s*(\w+)'
            matches = re.findall(pattern, content)
            
            for interface_name in matches:
                interfaces.append({
                    'name': interface_name,
                    'config_file': config_file.stem.replace('.md', '')
                })
            
            logger.info(f"从 {config_file.name} 解析出 {len(interfaces)} 个接口")
            
        except Exception as e:
            logger.error(f"解析配置文件 {config_file} 失败: {e}")
        
        return interfaces
    
    def get_all_config_interfaces(self) -> Dict[str, List[Dict]]:
        """
        获取所有配置文件中定义的接口
        
        Returns:
            {database_name: [interfaces]}
        """
        all_interfaces = {}
        
        # 遍历所有配置文件
        for config_file in self.config_dir.glob('*.md.txt'):
            db_name = config_file.stem.replace('.md', '')
            interfaces = self.parse_config_file(config_file)
            all_interfaces[db_name] = interfaces
        
        return all_interfaces
    
    def get_db_tables(self, db_name: str) -> Dict[str, int]:
        """
        获取数据库中的所有表及其行数
        
        Returns:
            {table_name: row_count}
        """
        tables = {}
        
        try:
            db_path = self.db_dir / self.db_mapping[db_name]
            if not db_path.exists():
                logger.warning(f"数据库文件不存在: {db_path}")
                return tables
            
            con = duckdb.connect(str(db_path))
            
            # 获取所有表
            result = con.execute(
                "SELECT table_name FROM information_schema.tables WHERE table_schema='main'"
            ).fetchall()
            
            for (table_name,) in result:
                # 获取行数
                count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
                tables[table_name] = count
            
            con.close()
            
        except Exception as e:
            logger.error(f"获取数据库 {db_name} 的表信息失败: {e}")
        
        return tables
    
    def check_csv_file(self, interface_name: str) -> Tuple[bool, int, str]:
        """
        检查CSV文件是否存在及其行数
        
        Returns:
            (exists, row_count, file_path)
        """
        # 在所有频率目录中查找
        frequencies = ['static', 'yearly', 'quarterly', 'monthly', 'weekly', 'daily', 'realtime']
        
        for freq in frequencies:
            csv_path = self.data_dir / freq / f"{interface_name}.csv"
            if csv_path.exists():
                try:
                    import pandas as pd
                    df = pd.read_csv(csv_path)
                    return True, len(df), str(csv_path)
                except Exception as e:
                    logger.warning(f"读取CSV文件失败 {csv_path}: {e}")
                    return True, -1, str(csv_path)
        
        return False, 0, ""
    
    def compare_all(self) -> Dict:
        """
        对比所有配置和数据库
        
        Returns:
            对比结果
        """
        logger.info("="*60)
        logger.info("开始对比配置文件和数据库")
        logger.info("="*60)
        
        # 获取所有配置接口
        config_interfaces = self.get_all_config_interfaces()
        
        results = {
            'summary': {
                'total_config_interfaces': 0,
                'total_db_tables': 0,
                'tables_with_data': 0,
                'tables_empty': 0,
                'interfaces_with_csv': 0,
                'interfaces_without_csv': 0
            },
            'by_database': {}
        }
        
        # 逐个数据库对比
        for db_name, interfaces in config_interfaces.items():
            logger.info(f"\n{'='*60}")
            logger.info(f"数据库: {db_name}")
            logger.info(f"{'='*60}")
            
            # 获取数据库中的表
            db_tables = self.get_db_tables(db_name)
            
            # 统计
            config_count = len(interfaces)
            db_table_count = len(db_tables)
            tables_with_data = sum(1 for count in db_tables.values() if count > 0)
            tables_empty = db_table_count - tables_with_data
            
            logger.info(f"配置文件定义接口数: {config_count}")
            logger.info(f"数据库表数: {db_table_count}")
            logger.info(f"有数据的表: {tables_with_data}")
            logger.info(f"空表: {tables_empty}")
            
            # 更新总计
            results['summary']['total_config_interfaces'] += config_count
            results['summary']['total_db_tables'] += db_table_count
            results['summary']['tables_with_data'] += tables_with_data
            results['summary']['tables_empty'] += tables_empty
            
            # 详细对比每个接口
            interface_details = []
            
            for interface in interfaces:
                interface_name = interface['name']
                
                # 检查表是否存在
                table_exists = interface_name in db_tables
                row_count = db_tables.get(interface_name, 0) if table_exists else 0
                
                # 检查CSV文件
                csv_exists, csv_rows, csv_path = self.check_csv_file(interface_name)
                
                if csv_exists:
                    results['summary']['interfaces_with_csv'] += 1
                else:
                    results['summary']['interfaces_without_csv'] += 1
                
                interface_details.append({
                    'interface_name': interface_name,
                    'table_exists': table_exists,
                    'db_row_count': row_count,
                    'csv_exists': csv_exists,
                    'csv_row_count': csv_rows,
                    'csv_path': csv_path,
                    'status': self._get_status(table_exists, row_count, csv_exists, csv_rows)
                })
            
            results['by_database'][db_name] = {
                'config_count': config_count,
                'db_table_count': db_table_count,
                'tables_with_data': tables_with_data,
                'tables_empty': tables_empty,
                'interfaces': interface_details
            }
        
        return results
    
    def _get_status(self, table_exists: bool, db_rows: int, csv_exists: bool, csv_rows: int) -> str:
        """判断接口状态"""
        if not table_exists:
            return "表不存在"
        elif db_rows == 0 and not csv_exists:
            return "空表且无CSV"
        elif db_rows == 0 and csv_exists:
            return "空表但有CSV"
        elif db_rows > 0 and csv_exists and db_rows == csv_rows:
            return "已导入且匹配"
        elif db_rows > 0 and csv_exists and db_rows != csv_rows:
            return "已导入但不匹配"
        elif db_rows > 0 and not csv_exists:
            return "已导入但无CSV"
        else:
            return "未知状态"
    
    def print_summary(self, results: Dict):
        """打印汇总信息"""
        logger.info(f"\n{'='*60}")
        logger.info("总体汇总")
        logger.info(f"{'='*60}")
        
        summary = results['summary']
        logger.info(f"配置文件定义接口总数: {summary['total_config_interfaces']}")
        logger.info(f"数据库表总数: {summary['total_db_tables']}")
        logger.info(f"有数据的表: {summary['tables_with_data']}")
        logger.info(f"空表: {summary['tables_empty']}")
        logger.info(f"有CSV文件的接口: {summary['interfaces_with_csv']}")
        logger.info(f"无CSV文件的接口: {summary['interfaces_without_csv']}")
        
        # 按数据库统计
        logger.info(f"\n{'='*60}")
        logger.info("按数据库统计")
        logger.info(f"{'='*60}")
        
        for db_name, db_data in results['by_database'].items():
            logger.info(f"\n{db_name}:")
            logger.info(f"  配置接口: {db_data['config_count']}")
            logger.info(f"  数据库表: {db_data['db_table_count']}")
            logger.info(f"  有数据: {db_data['tables_with_data']}")
            logger.info(f"  空表: {db_data['tables_empty']}")
            
            # 统计各种状态
            status_count = {}
            for interface in db_data['interfaces']:
                status = interface['status']
                status_count[status] = status_count.get(status, 0) + 1
            
            logger.info(f"  状态分布:")
            for status, count in sorted(status_count.items()):
                logger.info(f"    {status}: {count}")
    
    def save_detailed_report(self, results: Dict, output_file: str = "reports/config_db_comparison.json"):
        """保存详细报告"""
        output_path = Path(output_file)
        output_path.parent.mkdir(parents=True, exist_ok=True)
        
        with open(output_path, 'w', encoding='utf-8') as f:
            json.dump(results, f, ensure_ascii=False, indent=2)
        
        logger.info(f"\n详细报告已保存: {output_path}")
    
    def generate_markdown_report(self, results: Dict, output_file: str = "reports/config_db_comparison.md"):
        """生成Markdown格式的报告"""
        from datetime import datetime
        
        output_path = Path(output_file)
        output_path.parent.mkdir(parents=True, exist_ok=True)
        
        with open(output_path, 'w', encoding='utf-8') as f:
            f.write("# 配置文件与数据库对比报告\n\n")
            f.write(f"生成时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n\n")
            
            # 总体汇总
            f.write("## 总体汇总\n\n")
            summary = results['summary']
            f.write(f"- 配置文件定义接口总数: {summary['total_config_interfaces']}\n")
            f.write(f"- 数据库表总数: {summary['total_db_tables']}\n")
            f.write(f"- 有数据的表: {summary['tables_with_data']}\n")
            f.write(f"- 空表: {summary['tables_empty']}\n")
            f.write(f"- 有CSV文件的接口: {summary['interfaces_with_csv']}\n")
            f.write(f"- 无CSV文件的接口: {summary['interfaces_without_csv']}\n\n")
            
            # 按数据库详细信息
            f.write("## 按数据库详细信息\n\n")
            
            for db_name, db_data in results['by_database'].items():
                f.write(f"### {db_name}\n\n")
                f.write(f"- 配置接口数: {db_data['config_count']}\n")
                f.write(f"- 数据库表数: {db_data['db_table_count']}\n")
                f.write(f"- 有数据表数: {db_data['tables_with_data']}\n")
                f.write(f"- 空表数: {db_data['tables_empty']}\n\n")
                
                # 状态分布
                status_count = {}
                for interface in db_data['interfaces']:
                    status = interface['status']
                    status_count[status] = status_count.get(status, 0) + 1
                
                f.write("#### 状态分布\n\n")
                f.write("| 状态 | 数量 |\n")
                f.write("|------|------|\n")
                for status, count in sorted(status_count.items()):
                    f.write(f"| {status} | {count} |\n")
                f.write("\n")
                
                # 需要关注的接口（空表但有CSV）
                need_import = [i for i in db_data['interfaces'] if i['status'] == '空表但有CSV']
                if need_import:
                    f.write(f"#### 需要导入的接口 ({len(need_import)}个)\n\n")
                    f.write("| 接口名称 | CSV行数 | CSV路径 |\n")
                    f.write("|---------|---------|----------|\n")
                    for interface in need_import[:20]:  # 只显示前20个
                        f.write(f"| {interface['interface_name']} | {interface['csv_row_count']} | {Path(interface['csv_path']).name} |\n")
                    if len(need_import) > 20:
                        f.write(f"\n... 还有 {len(need_import) - 20} 个接口\n")
                    f.write("\n")
        
        logger.info(f"Markdown报告已保存: {output_path}")


def main():
    """主函数"""
    import pandas as pd
    
    comparator = ConfigDBComparator()
    
    # 执行对比
    results = comparator.compare_all()
    
    # 打印汇总
    comparator.print_summary(results)
    
    # 保存报告
    comparator.save_detailed_report(results)
    comparator.generate_markdown_report(results)


if __name__ == '__main__':
    main()
