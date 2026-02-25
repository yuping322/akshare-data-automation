#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
配置文件解析器
解析data_config目录中的Markdown格式配置文件，提取接口定义
"""

import re
import os
from typing import Dict, List, Tuple
import logging

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class ConfigParser:
    """配置文件解析器"""
    
    def __init__(self, config_dir: str = "/Users/yuping/Downloads/ossdata/data_config"):
        self.config_dir = config_dir
        self.interfaces = {}
    
    def parse_all_configs(self) -> Dict[str, List[Dict]]:
        """解析所有配置文件"""
        config_files = [f for f in os.listdir(self.config_dir) if f.endswith('.md.txt')]
        
        for config_file in config_files:
            db_name = config_file.replace('.md.txt', '')
            file_path = os.path.join(self.config_dir, config_file)
            
            logger.info(f"解析配置文件: {config_file}")
            interfaces = self.parse_config_file(file_path)
            self.interfaces[db_name] = interfaces
            logger.info(f"  找到 {len(interfaces)} 个接口")
        
        return self.interfaces
    
    def parse_config_file(self, file_path: str) -> List[Dict]:
        """解析单个配置文件"""
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()
        
        interfaces = []
        
        # 使用正则表达式查找所有接口定义
        # 匹配模式: 接口: xxx 到下一个接口或文件结束
        pattern = r'接口:\s*(\w+)\s*\n(.*?)(?=接口:|$)'
        matches = re.finditer(pattern, content, re.DOTALL)
        
        for match in matches:
            interface_name = match.group(1).strip()
            interface_content = match.group(2)
            
            # 解析接口详情
            interface_info = self.parse_interface(interface_name, interface_content)
            if interface_info:
                interfaces.append(interface_info)
        
        return interfaces
    
    def parse_interface(self, name: str, content: str) -> Dict:
        """解析单个接口定义"""
        interface = {
            'name': name,
            'description': '',
            'target_url': '',
            'input_params': [],
            'output_params': []
        }
        
        # 提取目标地址
        url_match = re.search(r'目标地址:\s*(.+)', content)
        if url_match:
            interface['target_url'] = url_match.group(1).strip()
        
        # 提取描述
        desc_match = re.search(r'描述:\s*(.+)', content)
        if desc_match:
            interface['description'] = desc_match.group(1).strip()
        
        # 提取输出参数（最重要的部分）
        interface['output_params'] = self.parse_output_params(content)
        
        return interface if interface['output_params'] else None
    
    def parse_output_params(self, content: str) -> List[Dict]:
        """解析输出参数表格"""
        params = []
        
        # 查找输出参数表格
        # 匹配 "输出参数" 后面的表格
        output_section = re.search(r'输出参数[^\n]*\n\n(.*?)(?=\n\n|接口示例|$)', content, re.DOTALL)
        if not output_section:
            return params
        
        table_content = output_section.group(1)
        lines = table_content.strip().split('\n')
        
        # 跳过表头和分隔线
        data_lines = [line for line in lines if line.strip() and not line.strip().startswith('|---')]
        
        if len(data_lines) < 2:
            return params
        
        # 解析数据行
        for line in data_lines[1:]:  # 跳过表头
            parts = [p.strip() for p in line.split('|') if p.strip()]
            if len(parts) >= 2:
                param = {
                    'name': parts[0],
                    'type': parts[1] if len(parts) > 1 else 'object',
                    'description': parts[2] if len(parts) > 2 else ''
                }
                params.append(param)
        
        return params


def main():
    """测试配置解析器"""
    parser = ConfigParser()
    interfaces = parser.parse_all_configs()
    
    # 打印统计信息
    print("\n" + "="*60)
    print("配置文件解析结果")
    print("="*60)
    
    for db_name, db_interfaces in interfaces.items():
        print(f"\n数据库: {db_name}")
        print(f"接口数量: {len(db_interfaces)}")
        
        for interface in db_interfaces[:3]:  # 只显示前3个
            print(f"\n  接口: {interface['name']}")
            print(f"  描述: {interface['description']}")
            print(f"  字段数: {len(interface['output_params'])}")
            if interface['output_params']:
                print(f"  字段示例: {interface['output_params'][:3]}")


if __name__ == '__main__':
    main()
