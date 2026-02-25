#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
配置属性测试
使用基于属性的测试验证配置加载的正确性
"""

import pytest
import json
import tempfile
from pathlib import Path
from hypothesis import given, strategies as st, settings
from parameterized_updater import ParameterizedUpdater


class TestConfigProperties:
    """测试配置相关的属性"""
    
    @given(
        excluded_interfaces=st.lists(
            st.sampled_from([
                'stock_zh_a_hist',
                'index_zh_a_hist',
                'stock_zh_a_hist_min_em',
                'index_zh_a_hist_min_em'
            ]),
            min_size=1,
            max_size=4,
            unique=True
        )
    )
    @settings(max_examples=50)
    def test_property_19_excluded_interfaces_skipped(self, excluded_interfaces):
        """
        属性19：排除接口跳过
        验证需求：6.3, 6.4
        
        属性：配置中excluded_interfaces列表中的接口不应该出现在加载的接口列表中
        """
        # 创建包含排除接口的配置
        all_interfaces = [
            {
                "interface_name": "stock_zh_a_hist",
                "parameter_type": "stock_code",
                "parameter_name": "symbol",
                "database": "stock",
                "table": "stock_zh_a_hist"
            },
            {
                "interface_name": "index_zh_a_hist",
                "parameter_type": "stock_code",
                "parameter_name": "symbol",
                "database": "index",
                "table": "index_zh_a_hist"
            },
            {
                "interface_name": "stock_zh_a_hist_min_em",
                "parameter_type": "stock_code",
                "parameter_name": "symbol",
                "database": "stock",
                "table": "stock_zh_a_hist_min_em"
            },
            {
                "interface_name": "index_zh_a_hist_min_em",
                "parameter_type": "stock_code",
                "parameter_name": "symbol",
                "database": "index",
                "table": "index_zh_a_hist_min_em"
            },
            {
                "interface_name": "stock_individual_fund_flow",
                "parameter_type": "stock_code",
                "parameter_name": "stock",
                "database": "stock",
                "table": "stock_individual_fund_flow"
            }
        ]
        
        config = {
            "excluded_interfaces": excluded_interfaces,
            "parameterized_interfaces": all_interfaces
        }
        
        with tempfile.NamedTemporaryFile(mode='w', suffix='.json', delete=False) as f:
            json.dump(config, f)
            config_path = f.name
        
        try:
            updater = ParameterizedUpdater(
                config_path=config_path,
                db_dir='/tmp/test_db',
                checkpoint_file='/tmp/test_checkpoint.json'
            )
            
            # 加载配置
            interfaces = updater._load_parameterized_interfaces()
            loaded_interface_names = [i['interface_name'] for i in interfaces]
            
            # 验证：排除的接口不应该出现在加载的接口列表中
            for excluded_interface in excluded_interfaces:
                assert excluded_interface not in loaded_interface_names, \
                    f"排除的接口 {excluded_interface} 不应该被加载"
            
            # 验证：未排除的接口应该被加载
            for interface in all_interfaces:
                interface_name = interface['interface_name']
                if interface_name not in excluded_interfaces:
                    assert interface_name in loaded_interface_names, \
                        f"未排除的接口 {interface_name} 应该被加载"
                        
        finally:
            Path(config_path).unlink()
    
    @given(
        interface_configs=st.lists(
            st.fixed_dictionaries({
                'interface_name': st.text(min_size=1, max_size=50, alphabet=st.characters(whitelist_categories=('Lu', 'Ll', 'Nd'), whitelist_characters='_')),
                'parameter_type': st.sampled_from(['stock_code', 'fund_code', 'bond_code']),
                'parameter_name': st.sampled_from(['symbol', 'stock', 'code']),
                'database': st.sampled_from(['stock', 'fund_public', 'bond']),
                'table': st.text(min_size=1, max_size=50, alphabet=st.characters(whitelist_categories=('Lu', 'Ll', 'Nd'), whitelist_characters='_'))
            }),
            min_size=1,
            max_size=10
        )
    )
    @settings(max_examples=50)
    def test_property_19_valid_configs_loaded(self, interface_configs):
        """
        属性19：有效配置加载
        验证需求：6.3, 6.4
        
        属性：所有有效的接口配置都应该被正确加载
        """
        config = {
            "excluded_interfaces": [],
            "parameterized_interfaces": interface_configs
        }
        
        with tempfile.NamedTemporaryFile(mode='w', suffix='.json', delete=False) as f:
            json.dump(config, f)
            config_path = f.name
        
        try:
            updater = ParameterizedUpdater(
                config_path=config_path,
                db_dir='/tmp/test_db',
                checkpoint_file='/tmp/test_checkpoint.json'
            )
            
            # 加载配置
            interfaces = updater._load_parameterized_interfaces()
            
            # 验证：加载的接口数量应该等于配置中的接口数量
            assert len(interfaces) == len(interface_configs), \
                f"加载的接口数量 {len(interfaces)} 应该等于配置中的接口数量 {len(interface_configs)}"
            
            # 验证：所有接口名称都应该被加载
            loaded_names = {i['interface_name'] for i in interfaces}
            config_names = {i['interface_name'] for i in interface_configs}
            assert loaded_names == config_names, \
                f"加载的接口名称应该与配置中的接口名称一致"
                
        finally:
            Path(config_path).unlink()
    
    @given(
        interface_filter=st.one_of(
            st.none(),
            st.sampled_from([
                'stock_individual_fund_flow',
                'stock_financial_abstract',
                'fund_etf_hist_em'
            ])
        )
    )
    @settings(max_examples=30)
    def test_property_19_interface_filter(self, interface_filter):
        """
        属性19：接口过滤器
        验证需求：6.3, 6.4
        
        属性：当指定接口过滤器时，只有匹配的接口应该被加载
        """
        config = {
            "excluded_interfaces": [],
            "parameterized_interfaces": [
                {
                    "interface_name": "stock_individual_fund_flow",
                    "parameter_type": "stock_code",
                    "parameter_name": "stock",
                    "database": "stock",
                    "table": "stock_individual_fund_flow"
                },
                {
                    "interface_name": "stock_financial_abstract",
                    "parameter_type": "stock_code",
                    "parameter_name": "symbol",
                    "database": "stock",
                    "table": "stock_financial_abstract"
                },
                {
                    "interface_name": "fund_etf_hist_em",
                    "parameter_type": "fund_code",
                    "parameter_name": "symbol",
                    "database": "fund_public",
                    "table": "fund_etf_hist_em"
                }
            ]
        }
        
        with tempfile.NamedTemporaryFile(mode='w', suffix='.json', delete=False) as f:
            json.dump(config, f)
            config_path = f.name
        
        try:
            updater = ParameterizedUpdater(
                config_path=config_path,
                db_dir='/tmp/test_db',
                checkpoint_file='/tmp/test_checkpoint.json',
                interface_filter=interface_filter
            )
            
            # 加载配置
            interfaces = updater._load_parameterized_interfaces()
            
            if interface_filter is None:
                # 没有过滤器时，应该加载所有接口
                assert len(interfaces) == 3
            else:
                # 有过滤器时，只应该加载匹配的接口
                assert len(interfaces) == 1
                assert interfaces[0]['interface_name'] == interface_filter
                
        finally:
            Path(config_path).unlink()
    
    @given(
        code_type_filter=st.one_of(
            st.none(),
            st.sampled_from(['stock', 'fund', 'bond'])
        )
    )
    @settings(max_examples=30)
    def test_property_19_code_type_filter(self, code_type_filter):
        """
        属性19：代码类型过滤器
        验证需求：6.3, 6.4
        
        属性：当指定代码类型过滤器时，只有匹配类型的接口应该被加载
        """
        config = {
            "excluded_interfaces": [],
            "parameterized_interfaces": [
                {
                    "interface_name": "stock_individual_fund_flow",
                    "parameter_type": "stock_code",
                    "parameter_name": "stock",
                    "database": "stock",
                    "table": "stock_individual_fund_flow"
                },
                {
                    "interface_name": "stock_financial_abstract",
                    "parameter_type": "stock_code",
                    "parameter_name": "symbol",
                    "database": "stock",
                    "table": "stock_financial_abstract"
                },
                {
                    "interface_name": "fund_etf_hist_em",
                    "parameter_type": "fund_code",
                    "parameter_name": "symbol",
                    "database": "fund_public",
                    "table": "fund_etf_hist_em"
                },
                {
                    "interface_name": "bond_zh_hs_cov_daily",
                    "parameter_type": "bond_code",
                    "parameter_name": "symbol",
                    "database": "bond",
                    "table": "bond_zh_hs_cov_daily"
                }
            ]
        }
        
        with tempfile.NamedTemporaryFile(mode='w', suffix='.json', delete=False) as f:
            json.dump(config, f)
            config_path = f.name
        
        try:
            updater = ParameterizedUpdater(
                config_path=config_path,
                db_dir='/tmp/test_db',
                checkpoint_file='/tmp/test_checkpoint.json',
                code_type_filter=code_type_filter
            )
            
            # 加载配置
            interfaces = updater._load_parameterized_interfaces()
            
            if code_type_filter is None:
                # 没有过滤器时，应该加载所有接口
                assert len(interfaces) == 4
            else:
                # 有过滤器时，只应该加载匹配类型的接口
                for interface in interfaces:
                    parameter_type = interface['parameter_type']
                    assert code_type_filter in parameter_type, \
                        f"接口 {interface['interface_name']} 的类型 {parameter_type} 应该包含 {code_type_filter}"
                
                # 验证数量
                expected_count = {
                    'stock': 2,
                    'fund': 1,
                    'bond': 1
                }
                assert len(interfaces) == expected_count.get(code_type_filter, 0)
                
        finally:
            Path(config_path).unlink()


if __name__ == '__main__':
    pytest.main([__file__, '-v'])
