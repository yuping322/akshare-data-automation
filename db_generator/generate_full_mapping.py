#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
自动生成完整的 interface_file_mapping.json
扫描所有CSV文件并匹配配置文件中的接口定义
"""

import os
import re
import json
import logging
from pathlib import Path
from typing import Dict, List, Set

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class MappingGenerator:
    """映射配置生成器"""
    
    def __init__(
        self,
        config_dir: str = "/Users/yuping/Downloads/ossdata/data_config",
        data_dir: str = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data",
        output_file: str = "config/interface_file_mapping_full.json"
    ):
        self.config_dir = Path(config_dir)
        self.data_dir = Path(data_dir)
        self.output_file = Path(output_file)
        
        # 数据库映射
        self.db_mapping = {
            'stock': 'stock',
            'index': 'index',
            'fund_public': 'fund_public',
            'fund_private': 'fund_private',
            'bond': 'bond',
            'futures': 'futures',
            'macro': 'macro',
            'qdii': 'qdii'
        }
    
    def parse_config_interfaces(self) -> Dict[str, str]:
        """
        解析配置文件，获取接口名称到数据库的映射
        
        Returns:
            {interface_name: database_name}
        """
        interface_to_db = {}
        
        for config_file in self.config_dir.glob('*.md.txt'):
            db_name = config_file.stem.replace('.md', '')
            
            try:
                with open(config_file, 'r', encoding='utf-8') as f:
                    content = f.read()
                
                # 提取接口名称
                pattern = r'接口:\s*(\w+)'
                matches = re.findall(pattern, content)
                
                for interface_name in matches:
                    interface_to_db[interface_name] = db_name
                
                logger.info(f"从 {config_file.name} 解析出 {len(matches)} 个接口")
                
            except Exception as e:
                logger.error(f"解析配置文件 {config_file} 失败: {e}")
        
        logger.info(f"总共解析出 {len(interface_to_db)} 个接口定义")
        return interface_to_db
    
    def scan_csv_files(self) -> Dict[str, Dict]:
        """
        扫描所有CSV文件
        
        Returns:
            {interface_name: {frequency, file_path, file_size_mb}}
        """
        csv_files = {}
        
        # 频率目录
        frequencies = ['static', 'yearly', 'quarterly', 'monthly', 'weekly', 'daily', 'realtime']
        
        for frequency in frequencies:
            freq_dir = self.data_dir / frequency
            if not freq_dir.exists():
                logger.warning(f"频率目录不存在: {freq_dir}")
                continue
            
            # 扫描该频率下的所有CSV文件
            csv_count = 0
            for csv_file in freq_dir.glob('*.csv'):
                interface_name = csv_file.stem
                file_size_mb = csv_file.stat().st_size / (1024 * 1024)
                
                csv_files[interface_name] = {
                    'frequency': frequency,
                    'file_path': f"downloaded_data/{frequency}/{csv_file.name}",
                    'file_size_mb': round(file_size_mb, 2)
                }
                csv_count += 1
            
            logger.info(f"频率 {frequency}: 找到 {csv_count} 个CSV文件")
        
        logger.info(f"总共找到 {len(csv_files)} 个CSV文件")
        return csv_files
    
    def generate_mapping(self) -> Dict:
        """
        生成完整的映射配置
        
        Returns:
            完整的映射配置字典
        """
        logger.info("="*60)
        logger.info("开始生成完整的映射配置")
        logger.info("="*60)
        
        # 1. 解析配置文件
        interface_to_db = self.parse_config_interfaces()
        
        # 2. 扫描CSV文件
        csv_files = self.scan_csv_files()
        
        # 3. 生成映射
        mapping = {}
        matched_count = 0
        unmatched_count = 0
        
        for interface_name, csv_info in csv_files.items():
            # 查找对应的数据库
            database = interface_to_db.get(interface_name, 'unknown')
            
            if database != 'unknown':
                matched_count += 1
            else:
                unmatched_count += 1
                logger.warning(f"接口 {interface_name} 在配置文件中未找到，设置为 unknown")
            
            mapping[interface_name] = {
                'frequency': csv_info['frequency'],
                'file_path': csv_info['file_path'],
                'file_size_mb': csv_info['file_size_mb'],
                'database': database,
                'table': interface_name
            }
        
        logger.info(f"\n{'='*60}")
        logger.info(f"映射生成完成")
        logger.info(f"{'='*60}")
        logger.info(f"总接口数: {len(mapping)}")
        logger.info(f"匹配到数据库: {matched_count}")
        logger.info(f"未匹配（unknown）: {unmatched_count}")
        
        # 按数据库统计
        db_stats = {}
        for interface_name, config in mapping.items():
            db = config['database']
            db_stats[db] = db_stats.get(db, 0) + 1
        
        logger.info(f"\n按数据库统计:")
        for db, count in sorted(db_stats.items()):
            logger.info(f"  {db}: {count}")
        
        return mapping
    
    def save_mapping(self, mapping: Dict):
        """保存映射配置"""
        self.output_file.parent.mkdir(parents=True, exist_ok=True)
        
        with open(self.output_file, 'w', encoding='utf-8') as f:
            json.dump(mapping, f, ensure_ascii=False, indent=2)
        
        logger.info(f"\n映射配置已保存: {self.output_file}")
        logger.info(f"文件大小: {self.output_file.stat().st_size / 1024:.2f} KB")
    
    def compare_with_old(self, old_file: str = "config/interface_file_mapping.json"):
        """对比新旧配置"""
        old_path = Path(old_file)
        if not old_path.exists():
            logger.warning(f"旧配置文件不存在: {old_path}")
            return
        
        with open(old_path, 'r', encoding='utf-8') as f:
            old_mapping = json.load(f)
        
        with open(self.output_file, 'r', encoding='utf-8') as f:
            new_mapping = json.load(f)
        
        logger.info(f"\n{'='*60}")
        logger.info(f"新旧配置对比")
        logger.info(f"{'='*60}")
        logger.info(f"旧配置接口数: {len(old_mapping)}")
        logger.info(f"新配置接口数: {len(new_mapping)}")
        logger.info(f"增加接口数: {len(new_mapping) - len(old_mapping)}")
        
        # 找出新增的接口
        old_interfaces = set(old_mapping.keys())
        new_interfaces = set(new_mapping.keys())
        added_interfaces = new_interfaces - old_interfaces
        
        if added_interfaces:
            logger.info(f"\n新增接口示例（前10个）:")
            for interface in list(added_interfaces)[:10]:
                db = new_mapping[interface]['database']
                freq = new_mapping[interface]['frequency']
                logger.info(f"  {interface} ({db}, {freq})")
            
            if len(added_interfaces) > 10:
                logger.info(f"  ... 还有 {len(added_interfaces) - 10} 个接口")


def main():
    """主函数"""
    generator = MappingGenerator()
    
    # 生成映射
    mapping = generator.generate_mapping()
    
    # 保存映射
    generator.save_mapping(mapping)
    
    # 对比新旧配置
    generator.compare_with_old()
    
    logger.info(f"\n{'='*60}")
    logger.info(f"完成！")
    logger.info(f"{'='*60}")
    logger.info(f"下一步:")
    logger.info(f"1. 检查生成的配置文件: config/interface_file_mapping_full.json")
    logger.info(f"2. 如果确认无误，替换旧配置:")
    logger.info(f"   mv config/interface_file_mapping.json config/interface_file_mapping.json.backup")
    logger.info(f"   mv config/interface_file_mapping_full.json config/interface_file_mapping.json")
    logger.info(f"3. 执行全量导入:")
    logger.info(f"   python3 import_manager.py --mode all --force")


if __name__ == '__main__':
    main()
