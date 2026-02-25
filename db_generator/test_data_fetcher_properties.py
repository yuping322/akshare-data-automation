#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
DataFetcher的基于属性的测试
使用hypothesis库进行属性测试
"""

import sys
import os
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

import pytest
from hypothesis import given, strategies as st, settings, assume
from unittest.mock import Mock, patch, MagicMock
import pandas as pd

from db_generator.parameterized_updater import DataFetcher, RateLimiter


# 定义测试策略
@st.composite
def code_list_strategy(draw):
    """生成代码列表"""
    size = draw(st.integers(min_value=1, max_value=50))
    return [f"{i:06d}" for i in range(size)]


@given(codes=code_list_strategy())
@settings(max_examples=100, deadline=None)
def test_property_4_code_traversal_completeness(codes):
    """
    **Feature: parameterized-interface-support, Property 4: 代码遍历完整性**
    **Validates: Requirements 2.1, 2.2**
    
    属性：对任意接口和代码列表，处理完成后，每个代码都应该被尝试处理（成功或失败）
    
    验证：
    - 每个代码都应该被调用一次
    - 参数应该正确传递
    """
    # 创建限流器和数据获取器
    rate_limiter = RateLimiter(min_sleep=0.01, max_sleep=0.1, initial_sleep=0.01)
    fetcher = DataFetcher(rate_limiter)
    
    # 记录被调用的代码
    called_codes = []
    
    def mock_fetch_single(interface_name, code, param_name, additional_params=None):
        """模拟单个代码获取"""
        called_codes.append(code)
        return pd.DataFrame({'code': [code], 'value': [100.0]})
    
    # 使用patch模拟_fetch_single_code方法
    with patch.object(fetcher, '_fetch_single_code', side_effect=mock_fetch_single):
        # 调用fetch_with_codes
        result = fetcher.fetch_with_codes(
            interface_name='test_interface',
            codes=codes,
            param_name='symbol'
        )
        
        # 验证：每个代码都被调用了
        assert len(called_codes) == len(codes), (
            f"应该调用所有代码: 期望{len(codes)}次调用，实际{len(called_codes)}次"
        )
        
        # 验证：调用的代码与输入的代码列表匹配
        assert set(called_codes) == set(codes), (
            f"调用的代码应该与输入的代码列表匹配"
        )
        
        # 验证：结果不为空
        assert not result.empty, "结果不应为空"


@given(
    codes=code_list_strategy(),
    failure_rate=st.floats(min_value=0.1, max_value=0.9)
)
@settings(max_examples=50, deadline=None)
def test_property_5_error_isolation(codes, failure_rate):
    """
    **Feature: parameterized-interface-support, Property 5: 错误隔离性**
    **Validates: Requirements 2.3, 8.2**
    
    属性：对任意代码列表，如果某个代码处理失败，系统应该继续处理剩余代码
    
    验证：
    - 失败的代码不应该阻止其他代码的处理
    - 成功的代码应该返回数据
    """
    # 确保至少有2个代码
    assume(len(codes) >= 2)
    
    # 创建限流器和数据获取器
    rate_limiter = RateLimiter(min_sleep=0.01, max_sleep=0.1, initial_sleep=0.01)
    fetcher = DataFetcher(rate_limiter)
    
    # 确定哪些代码会失败
    num_failures = int(len(codes) * failure_rate)
    num_failures = max(1, min(num_failures, len(codes) - 1))  # 至少1个失败，至少1个成功
    
    failing_codes = set(codes[:num_failures])
    successful_codes = set(codes[num_failures:])
    
    # 记录调用
    called_codes = []
    
    def mock_fetch_single(interface_name, code, param_name, additional_params=None):
        """模拟接口调用，部分失败"""
        called_codes.append(code)
        if code in failing_codes:
            raise Exception(f"模拟错误: 代码 {code} 失败")
        return pd.DataFrame({'code': [code], 'value': [100.0]})
    
    # 使用patch模拟_fetch_single_code方法
    with patch.object(fetcher, '_fetch_single_code', side_effect=mock_fetch_single):
        # 调用fetch_with_codes
        result = fetcher.fetch_with_codes(
            interface_name='test_interface',
            codes=codes,
            param_name='symbol'
        )
        
        # 验证：所有代码都被尝试了（包括失败的）
        assert len(called_codes) == len(codes), (
            f"应该尝试所有代码: 期望{len(codes)}次调用，实际{len(called_codes)}次"
        )
        
        # 验证：成功的代码返回了数据
        if successful_codes:
            assert not result.empty, "成功的代码应该返回数据"
            result_codes = set(result['code'].unique())
            assert result_codes == successful_codes, (
                f"结果应该只包含成功的代码"
            )


@given(
    num_codes=st.integers(min_value=2, max_value=20),
    rows_per_code=st.integers(min_value=1, max_value=10)
)
@settings(max_examples=100, deadline=None)
def test_property_6_data_merge_completeness(num_codes, rows_per_code):
    """
    **Feature: parameterized-interface-support, Property 6: 数据合并完整性**
    **Validates: Requirements 2.4**
    
    属性：对任意成功获取的数据列表，合并后的DataFrame应该包含所有成功获取的数据行
    
    验证：
    - 合并后的行数应该等于所有成功获取的数据行数之和
    - 不应该丢失数据
    """
    # 创建限流器和数据获取器
    rate_limiter = RateLimiter(min_sleep=0.01, max_sleep=0.1, initial_sleep=0.01)
    fetcher = DataFetcher(rate_limiter)
    
    # 生成代码列表
    codes = [f"{i:06d}" for i in range(num_codes)]
    
    # 期望的总行数
    expected_total_rows = num_codes * rows_per_code
    
    def mock_fetch_single(interface_name, code, param_name, additional_params=None):
        """模拟接口调用，每个代码返回固定行数"""
        return pd.DataFrame({
            'code': [code] * rows_per_code,
            'value': list(range(rows_per_code))
        })
    
    # 使用patch模拟_fetch_single_code方法
    with patch.object(fetcher, '_fetch_single_code', side_effect=mock_fetch_single):
        # 调用fetch_with_codes
        result = fetcher.fetch_with_codes(
            interface_name='test_interface',
            codes=codes,
            param_name='symbol'
        )
        
        # 验证：合并后的行数正确
        assert len(result) == expected_total_rows, (
            f"合并后的行数应该等于所有数据行数之和: "
            f"期望{expected_total_rows}行，实际{len(result)}行"
        )
        
        # 验证：每个代码的数据都存在
        result_codes = result['code'].unique()
        assert len(result_codes) == num_codes, (
            f"应该包含所有代码的数据: 期望{num_codes}个代码，实际{len(result_codes)}个"
        )


@given(codes=code_list_strategy())
@settings(max_examples=100, deadline=None)
def test_property_7_code_field_existence(codes):
    """
    **Feature: parameterized-interface-support, Property 7: 代码字段存在性**
    **Validates: Requirements 2.5**
    
    属性：对任意合并后的数据，应该包含代码字段，且每行的代码字段非空
    
    验证：
    - 结果DataFrame应该包含代码字段
    - 代码字段的每个值都非空
    """
    # 创建限流器和数据获取器
    rate_limiter = RateLimiter(min_sleep=0.01, max_sleep=0.1, initial_sleep=0.01)
    fetcher = DataFetcher(rate_limiter)
    
    # 创建包含代码字段的DataFrame列表（模拟_fetch_single_code的输出）
    dfs = []
    for code in codes:
        # 模拟_fetch_single_code添加code字段后的结果
        df = pd.DataFrame({
            'code': [code, code],
            'value': [100.0, 200.0]
        })
        dfs.append(df)
    
    # 测试_merge_dataframes方法
    result = fetcher._merge_dataframes(dfs)
    
    # 验证：结果不为空
    if not result.empty:
        # 验证：应该包含代码字段
        assert 'code' in result.columns, (
            f"结果应该包含代码字段，实际列: {result.columns.tolist()}"
        )
        
        # 验证：代码字段的每个值都非空
        assert result['code'].notna().all(), (
            f"代码字段的每个值都应该非空"
        )
        
        # 验证：代码字段的值应该来自输入的代码列表
        result_codes = set(result['code'].unique())
        input_codes = set(codes)
        assert result_codes == input_codes, (
            f"代码字段的值应该与输入的代码列表匹配"
        )


if __name__ == '__main__':
    # 运行测试
    pytest.main([__file__, '-v', '--tb=short'])
