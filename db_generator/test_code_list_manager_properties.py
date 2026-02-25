#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
CodeListManager的基于属性的测试
使用hypothesis库进行属性测试
"""

import sys
import os
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

import pytest
from hypothesis import given, strategies as st, settings, assume
from unittest.mock import Mock, patch, MagicMock
import pandas as pd

from db_generator.parameterized_updater import CodeListManager


# 定义代码类型策略
code_types = st.sampled_from(['stock', 'fund', 'bond'])


@given(code_type=code_types)
@settings(max_examples=100)
def test_property_1_code_type_to_interface_mapping(code_type):
    """
    **Feature: parameterized-interface-support, Property 1: 代码类型到接口的正确映射**
    **Validates: Requirements 1.1, 1.2, 1.3**
    
    属性：对任意代码类型（stock、fund、bond），系统应该调用对应的正确接口获取代码列表
    
    验证：
    - stock类型应该调用stock_zh_a_spot_em接口
    - fund类型应该调用fund_etf_spot_em接口
    - bond类型应该调用bond_zh_cov接口
    """
    manager = CodeListManager()
    
    # 定义每种类型对应的接口和返回字段
    interface_mapping = {
        'stock': ('stock_zh_a_spot_em', '代码'),
        'fund': ('fund_etf_spot_em', '代码'),
        'bond': ('bond_zh_cov', '债券代码')
    }
    
    interface_name, field_name = interface_mapping[code_type]
    
    # 创建模拟数据
    mock_codes = [f"{i:06d}" for i in range(1, 11)]
    mock_df = pd.DataFrame({field_name: mock_codes})
    
    # 使用patch模拟akshare接口调用
    with patch(f'akshare.{interface_name}', return_value=mock_df) as mock_interface:
        # 调用get_codes_by_type方法
        codes = manager.get_codes_by_type(code_type)
        
        # 验证：正确的接口被调用了
        mock_interface.assert_called_once()
        
        # 验证：返回的代码列表正确
        assert codes == mock_codes, f"返回的代码列表应该与模拟数据匹配"
        
        # 验证：代码列表非空
        assert len(codes) > 0, f"{code_type}类型的代码列表不应为空"


@given(code_type=code_types)
@settings(max_examples=100)
def test_property_2_code_list_non_empty(code_type):
    """
    **Feature: parameterized-interface-support, Property 2: 代码列表非空性**
    **Validates: Requirements 1.4**
    
    属性：对任意代码类型，获取的代码列表应该非空（长度大于0）
    
    验证：
    - 返回的代码列表长度应该大于0
    - 代码列表不应该是None
    """
    manager = CodeListManager()
    
    # 定义每种类型对应的接口和返回字段
    interface_mapping = {
        'stock': ('stock_zh_a_spot_em', '代码'),
        'fund': ('fund_etf_spot_em', '代码'),
        'bond': ('bond_zh_cov', '债券代码')
    }
    
    interface_name, field_name = interface_mapping[code_type]
    
    # 创建模拟数据 - 至少包含一个代码
    mock_codes = [f"{i:06d}" for i in range(1, 11)]
    mock_df = pd.DataFrame({field_name: mock_codes})
    
    # 使用patch模拟akshare接口调用
    with patch(f'akshare.{interface_name}', return_value=mock_df):
        # 调用get_codes_by_type方法
        codes = manager.get_codes_by_type(code_type)
        
        # 验证：代码列表不为None
        assert codes is not None, f"{code_type}类型的代码列表不应为None"
        
        # 验证：代码列表非空
        assert len(codes) > 0, f"{code_type}类型的代码列表应该非空（长度大于0）"
        
        # 验证：代码列表是一个列表
        assert isinstance(codes, list), f"{code_type}类型的代码列表应该是list类型"


@given(code_type=code_types)
@settings(max_examples=100)
def test_property_3_code_list_cache_idempotency(code_type):
    """
    **Feature: parameterized-interface-support, Property 3: 代码列表缓存幂等性**
    **Validates: Requirements 1.5**
    
    属性：对任意代码类型，连续两次获取代码列表应该返回相同的结果，且第二次调用使用缓存
    
    验证：
    - 第一次调用应该调用akshare接口
    - 第二次调用应该使用缓存，不调用akshare接口
    - 两次调用返回的代码列表应该相同
    """
    manager = CodeListManager()
    
    # 定义每种类型对应的接口和返回字段
    interface_mapping = {
        'stock': ('stock_zh_a_spot_em', '代码'),
        'fund': ('fund_etf_spot_em', '代码'),
        'bond': ('bond_zh_cov', '债券代码')
    }
    
    interface_name, field_name = interface_mapping[code_type]
    
    # 创建模拟数据
    mock_codes = [f"{i:06d}" for i in range(1, 11)]
    mock_df = pd.DataFrame({field_name: mock_codes})
    
    # 使用patch模拟akshare接口调用
    with patch(f'akshare.{interface_name}', return_value=mock_df) as mock_interface:
        # 第一次调用 - 应该调用akshare接口
        codes_first = manager.get_codes_by_type(code_type)
        
        # 验证：第一次调用了接口
        assert mock_interface.call_count == 1, "第一次调用应该调用akshare接口"
        
        # 第二次调用 - 应该使用缓存
        codes_second = manager.get_codes_by_type(code_type)
        
        # 验证：第二次没有调用接口（仍然是1次）
        assert mock_interface.call_count == 1, "第二次调用应该使用缓存，不调用akshare接口"
        
        # 验证：两次返回的结果相同
        assert codes_first == codes_second, "两次调用应该返回相同的代码列表"
        
        # 验证：返回的是同一个对象（缓存）
        assert codes_first is codes_second, "第二次调用应该返回缓存的同一个对象"


if __name__ == '__main__':
    # 运行测试
    pytest.main([__file__, '-v', '--tb=short'])
