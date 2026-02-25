#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
数据清洗器
标准化数据格式（日期、代码、数值等）
"""

import re
import logging
from typing import Any, Optional
from datetime import datetime
import pandas as pd
import numpy as np

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class DataCleaner:
    """数据清洗器"""
    
    # 日期格式列表
    DATE_FORMATS = [
        '%Y-%m-%d',
        '%Y/%m/%d',
        '%Y%m%d',
        '%Y-%m-%d %H:%M:%S',
        '%Y/%m/%d %H:%M:%S',
        '%Y年%m月%d日',
        '%Y.%m.%d',
    ]
    
    def __init__(self):
        """初始化数据清洗器"""
        self.stats = {
            'date_cleaned': 0,
            'symbol_cleaned': 0,
            'numeric_cleaned': 0,
            'errors': 0
        }
    
    def clean_date(self, value: Any) -> Optional[str]:
        """
        统一日期格式为 YYYY-MM-DD
        
        Args:
            value: 原始日期值
        
        Returns:
            标准格式日期字符串，失败返回None
        """
        try:
            if pd.isna(value) or value is None or value == '':
                return None
        except (ValueError, TypeError):
            # Handle cases where pd.isna fails on certain types
            if value is None or value == '':
                return None
        
        # 如果已经是标准格式
        if isinstance(value, str) and re.match(r'^\d{4}-\d{2}-\d{2}$', value):
            self.stats['date_cleaned'] += 1
            return value
        
        # 转换为字符串
        value_str = str(value).strip()
        
        # 尝试各种日期格式
        for fmt in self.DATE_FORMATS:
            try:
                dt = datetime.strptime(value_str, fmt)
                self.stats['date_cleaned'] += 1
                return dt.strftime('%Y-%m-%d')
            except:
                continue
        
        # 尝试pandas的智能解析
        try:
            dt = pd.to_datetime(value)
            self.stats['date_cleaned'] += 1
            return dt.strftime('%Y-%m-%d')
        except:
            pass
        
        # 处理特殊格式: 20240101 -> 2024-01-01
        if re.match(r'^\d{8}$', value_str):
            try:
                self.stats['date_cleaned'] += 1
                return f"{value_str[:4]}-{value_str[4:6]}-{value_str[6:8]}"
            except:
                pass
        
        logger.warning(f"无法解析日期: {value}")
        self.stats['errors'] += 1
        return None
    
    def clean_symbol(self, value: Any, market: Optional[str] = None) -> Optional[str]:
        """
        统一代码格式
        
        Args:
            value: 原始代码值
            market: 市场标识 ('sh', 'sz', 'bj')
        
        Returns:
            标准格式代码，如 sh000001, sz399001
        """
        try:
            if pd.isna(value) or value is None or value == '':
                return None
        except (ValueError, TypeError):
            if value is None or value == '':
                return None
        
        value_str = str(value).strip()
        
        # 如果已有市场前缀
        if re.match(r'^(sh|sz|bj)\d{6}$', value_str.lower()):
            self.stats['symbol_cleaned'] += 1
            return value_str.lower()
        
        # 移除可能的前缀
        value_str = re.sub(r'^(SH|SZ|BJ|sh|sz|bj)', '', value_str)
        
        # 确保是6位数字
        if not re.match(r'^\d{6}$', value_str):
            # 尝试补齐
            if re.match(r'^\d+$', value_str):
                value_str = value_str.zfill(6)
            else:
                logger.warning(f"无法解析代码: {value}")
                self.stats['errors'] += 1
                return None
        
        # 如果指定了市场
        if market:
            self.stats['symbol_cleaned'] += 1
            return f"{market.lower()}{value_str}"
        
        # 根据代码判断市场
        if value_str.startswith('6'):
            prefix = 'sh'
        elif value_str.startswith(('0', '3')):
            prefix = 'sz'
        elif value_str.startswith(('4', '8')):
            prefix = 'bj'
        else:
            # 默认深圳
            prefix = 'sz'
        
        self.stats['symbol_cleaned'] += 1
        return f"{prefix}{value_str}"
    
    def clean_numeric(self, value: Any, decimal_places: int = 4) -> Optional[float]:
        """
        统一数值格式
        
        Args:
            value: 原始数值
            decimal_places: 小数位数
        
        Returns:
            标准格式数值
        """
        try:
            if pd.isna(value) or value is None or value == '':
                return None
        except (ValueError, TypeError):
            if value is None or value == '':
                return None
        
        try:
            # 转换为浮点数
            if isinstance(value, str):
                # 移除逗号、百分号等
                value = value.replace(',', '').replace('%', '').strip()
            
            num = float(value)
            
            # 处理无穷大和NaN
            if np.isinf(num) or np.isnan(num):
                return None
            
            # 四舍五入
            self.stats['numeric_cleaned'] += 1
            return round(num, decimal_places)
        except:
            logger.warning(f"无法解析数值: {value}")
            self.stats['errors'] += 1
            return None
    
    def clean_text(self, value: Any) -> Optional[str]:
        """
        清洗文本字段
        
        Args:
            value: 原始文本
        
        Returns:
            清洗后的文本
        """
        try:
            if pd.isna(value) or value is None:
                return None
        except (ValueError, TypeError):
            if value is None:
                return None
        
        text = str(value).strip()
        
        # 移除多余空格
        text = re.sub(r'\s+', ' ', text)
        
        return text if text else None
    
    def clean_dataframe(self, df: pd.DataFrame, field_types: dict) -> pd.DataFrame:
        """
        清洗整个DataFrame
        
        Args:
            df: 原始DataFrame
            field_types: 字段类型字典 {列名: 类型}
        
        Returns:
            清洗后的DataFrame
        """
        if df is None or df.empty:
            return df
        
        df_cleaned = df.copy()
        
        for col, field_type in field_types.items():
            if col not in df_cleaned.columns:
                continue
            
            if field_type == 'date':
                df_cleaned[col] = df_cleaned[col].apply(self.clean_date)
            elif field_type == 'symbol':
                df_cleaned[col] = df_cleaned[col].apply(self.clean_symbol)
            elif field_type == 'numeric':
                df_cleaned[col] = df_cleaned[col].apply(self.clean_numeric)
            elif field_type == 'text':
                df_cleaned[col] = df_cleaned[col].apply(self.clean_text)
        
        return df_cleaned
    
    def get_stats(self) -> dict:
        """获取清洗统计信息"""
        return self.stats.copy()
    
    def reset_stats(self):
        """重置统计信息"""
        self.stats = {
            'date_cleaned': 0,
            'symbol_cleaned': 0,
            'numeric_cleaned': 0,
            'errors': 0
        }


def main():
    """测试数据清洗器"""
    cleaner = DataCleaner()
    
    print("\n" + "="*60)
    print("数据清洗器测试")
    print("="*60)
    
    # 测试日期清洗
    print("\n1. 日期清洗测试:")
    test_dates = [
        '2024-01-01',
        '2024/01/01',
        '20240101',
        '2024年01月01日',
        '2024-01-01 10:30:00',
        None,
        ''
    ]
    for date in test_dates:
        cleaned = cleaner.clean_date(date)
        print(f"  {str(date):25s} -> {cleaned}")
    
    # 测试代码清洗
    print("\n2. 代码清洗测试:")
    test_symbols = [
        '000001',
        '600000',
        'SH600000',
        'sz000001',
        '430047',
        None
    ]
    for symbol in test_symbols:
        cleaned = cleaner.clean_symbol(symbol)
        print(f"  {str(symbol):15s} -> {cleaned}")
    
    # 测试数值清洗
    print("\n3. 数值清洗测试:")
    test_numbers = [
        '10.5',
        '1,234.56',
        '5.5%',
        10.123456,
        None,
        'N/A'
    ]
    for num in test_numbers:
        cleaned = cleaner.clean_numeric(num)
        print(f"  {str(num):15s} -> {cleaned}")
    
    # 测试DataFrame清洗
    print("\n4. DataFrame清洗测试:")
    test_df = pd.DataFrame({
        'date': ['2024-01-01', '20240102', '2024/01/03'],
        'symbol': ['000001', 'SH600000', '430047'],
        'name': ['平安银行', '  浦发银行  ', '东方碳素'],
        'close': ['10.5', '12,345.67', '8.3'],
        'change_pct': ['1.5%', '-0.8', '2.3'],
    })
    
    field_types = {
        'date': 'date',
        'symbol': 'symbol',
        'name': 'text',
        'close': 'numeric',
        'change_pct': 'numeric'
    }
    
    print("\n原始数据:")
    print(test_df)
    
    cleaned_df = cleaner.clean_dataframe(test_df, field_types)
    
    print("\n清洗后数据:")
    print(cleaned_df)
    
    # 打印统计信息
    print("\n清洗统计:")
    stats = cleaner.get_stats()
    for key, value in stats.items():
        print(f"  {key}: {value}")


if __name__ == '__main__':
    main()
