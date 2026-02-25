#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
字段映射器
根据 unified_field_config.json 统一字段名
"""

import json
import logging
from typing import Dict, List
import pandas as pd

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class FieldMapper:
    """字段映射器"""
    
    def __init__(self, config_path: str = "/Users/yuping/Downloads/ossdata/data_config/unified_field_config.json"):
        """
        初始化字段映射器
        
        Args:
            config_path: 统一字段配置文件路径
        """
        self.config_path = config_path
        self.field_config = self._load_config()
        self.field_map = self._build_field_map()
    
    def _load_config(self) -> Dict:
        """加载配置文件"""
        try:
            with open(self.config_path, 'r', encoding='utf-8') as f:
                return json.load(f)
        except Exception as e:
            logger.error(f"加载配置文件失败: {e}")
            return {}
    
    def _build_field_map(self) -> Dict[str, str]:
        """
        构建字段映射表
        将所有原始字段名映射到标准字段名
        
        Returns:
            {原始字段名: 标准字段名}
        """
        field_map = {}
        
        if 'field_equivalents' not in self.field_config:
            return field_map
        
        for standard_name, variants in self.field_config['field_equivalents'].items():
            for variant in variants:
                field_map[variant] = standard_name
        
        logger.info(f"构建字段映射表完成，共 {len(field_map)} 个映射")
        return field_map
    
    def map_columns(self, df: pd.DataFrame, interface_name: str = None) -> pd.DataFrame:
        """
        映射DataFrame的列名到标准字段名
        
        Args:
            df: 原始DataFrame
            interface_name: 接口名称（用于日志）
        
        Returns:
            映射后的DataFrame
        """
        if df is None or df.empty:
            return df
        
        original_columns = df.columns.tolist()
        mapped_columns = []
        mapping_log = []
        
        for col in original_columns:
            # 查找映射
            if col in self.field_map:
                standard_name = self.field_map[col]
                mapped_columns.append(standard_name)
                mapping_log.append(f"{col} -> {standard_name}")
            else:
                # 保持原名
                mapped_columns.append(col)
        
        # 应用映射
        df.columns = mapped_columns
        
        # 处理重复列名：如果有重复，保留第一个，删除后续的
        if len(df.columns) != len(set(df.columns)):
            # 找出重复的列
            seen = set()
            cols_to_keep = []
            for i, col in enumerate(df.columns):
                if col not in seen:
                    seen.add(col)
                    cols_to_keep.append(i)
                else:
                    logger.warning(f"接口 {interface_name}: 删除重复列 {col}")
            
            df = df.iloc[:, cols_to_keep]
        
        # 记录日志
        if mapping_log:
            logger.info(f"接口 {interface_name}: 映射了 {len(mapping_log)} 个字段")
            for log in mapping_log[:5]:  # 只显示前5个
                logger.debug(f"  {log}")
            if len(mapping_log) > 5:
                logger.debug(f"  ... 还有 {len(mapping_log) - 5} 个字段")
        
        return df
    
    def get_standard_name(self, field_name: str) -> str:
        """
        获取字段的标准名称
        
        Args:
            field_name: 原始字段名
        
        Returns:
            标准字段名（如果没有映射则返回原名）
        """
        return self.field_map.get(field_name, field_name)
    
    def is_date_field(self, field_name: str) -> bool:
        """判断是否为日期字段"""
        standard_name = self.get_standard_name(field_name)
        return standard_name == 'date'
    
    def is_symbol_field(self, field_name: str) -> bool:
        """判断是否为代码字段"""
        standard_name = self.get_standard_name(field_name)
        return standard_name == 'symbol'
    
    def is_numeric_field(self, field_name: str) -> bool:
        """判断是否为数值字段"""
        standard_name = self.get_standard_name(field_name)
        numeric_fields = [
            'close', 'open', 'high', 'low', 'volume', 'amount',
            'change_pct', 'change_amount', 'market_cap', 'float_market_cap',
            'pe_ratio', 'pb_ratio', 'turnover_rate', 'net_value',
            'value', 'amplitude', 'volume_ratio', 'avg_price'
        ]
        return standard_name in numeric_fields
    
    def get_field_type(self, field_name: str) -> str:
        """
        获取字段类型
        
        Returns:
            'date', 'symbol', 'numeric', 'text'
        """
        if self.is_date_field(field_name):
            return 'date'
        elif self.is_symbol_field(field_name):
            return 'symbol'
        elif self.is_numeric_field(field_name):
            return 'numeric'
        else:
            return 'text'
    
    def get_mapping_stats(self) -> Dict:
        """获取映射统计信息"""
        stats = {
            'total_mappings': len(self.field_map),
            'standard_fields': len(self.field_config.get('field_equivalents', {})),
            'by_type': {}
        }
        
        # 按类型统计
        for standard_name, variants in self.field_config.get('field_equivalents', {}).items():
            field_type = self.get_field_type(standard_name)
            if field_type not in stats['by_type']:
                stats['by_type'][field_type] = 0
            stats['by_type'][field_type] += len(variants)
        
        return stats


def main():
    """测试字段映射器"""
    mapper = FieldMapper()
    
    # 打印统计信息
    stats = mapper.get_mapping_stats()
    print("\n" + "="*60)
    print("字段映射器统计信息")
    print("="*60)
    print(f"总映射数: {stats['total_mappings']}")
    print(f"标准字段数: {stats['standard_fields']}")
    print("\n按类型统计:")
    for field_type, count in stats['by_type'].items():
        print(f"  {field_type}: {count}")
    
    # 测试映射
    print("\n" + "="*60)
    print("字段映射测试")
    print("="*60)
    
    test_data = pd.DataFrame({
        '日期': ['2024-01-01', '2024-01-02'],
        '代码': ['000001', '000002'],
        '名称': ['平安银行', '万科A'],
        '最新价': [10.5, 8.3],
        '涨跌幅': [1.5, -0.8],
        '成交量': [1000000, 800000],
    })
    
    print("\n原始数据:")
    print(test_data)
    
    mapped_data = mapper.map_columns(test_data, 'test_interface')
    
    print("\n映射后数据:")
    print(mapped_data)
    
    print("\n字段类型:")
    for col in mapped_data.columns:
        field_type = mapper.get_field_type(col)
        print(f"  {col}: {field_type}")


if __name__ == '__main__':
    main()
