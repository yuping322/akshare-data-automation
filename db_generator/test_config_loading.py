#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
配置加载测试
测试参数化接口配置的加载和验证逻辑
"""

import pytest
import json
import tempfile
from pathlib import Path
from parameterized_updater import ParameterizedUpdater


class TestConfigLoading:
    """测试配置加载逻辑"""
    
    def test_stock_zh_a_hist_excluded(self):
        """测试stock_zh_a_hist被排除"""
        # 创建临时配置文件
        config = {
            "excluded_interfaces": ["stock_zh_a_hist"],
            "parameterized_interfaces": [
                {
                    "interface_name": "stock_zh_a_hist",
                    "parameter_type": "stock_code",
                    "parameter_name": "symbol",
                    "database": "stock",
                    "table": "stock_zh_a_hist"
                },
                {
                    "interface_name": "stock_individual_fund_flow",
                    "parameter_type": "stock_code",
                    "parameter_name": "stock",
                    "database": "stock",
                    "table": "stock_individual_fund_flow"
                }
            ]
        }
        
        with tempfile.NamedTemporaryFile(mode='w', suffix='.json', delete=False) as f:
            json.dump(config, f)
            config_path = f.name
        
        try:
            # 创建更新器实例
            updater = ParameterizedUpdater(
                config_path=config_path,
                db_dir='/tmp/test_db',
                checkpoint_file='/tmp/test_checkpoint.json'
            )
            
            # 加载配置
            interfaces = updater._load_parameterized_interfaces()
            
            # 验证stock_zh_a_hist被排除
            interface_names = [i['interface_name'] for i in interfaces]
            assert 'stock_zh_a_hist' not in interface_names
            assert 'stock_individual_fund_flow' in interface_names
            
        finally:
            Path(config_path).unlink()
    
    def test_index_hist_interfaces_excluded(self):
        """测试指数历史接口被排除"""
        # 创建临时配置文件
        config = {
            "excluded_interfaces": ["index_zh_a_hist", "index_zh_a_hist_min_em"],
            "parameterized_interfaces": [
                {
                    "interface_name": "index_zh_a_hist",
                    "parameter_type": "stock_code",
                    "parameter_name": "symbol",
                    "database": "index",
                    "table": "index_zh_a_hist"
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
        }
        
        with tempfile.NamedTemporaryFile(mode='w', suffix='.json', delete=False) as f:
            json.dump(config, f)
            config_path = f.name
        
        try:
            # 创建更新器实例
            updater = ParameterizedUpdater(
                config_path=config_path,
                db_dir='/tmp/test_db',
                checkpoint_file='/tmp/test_checkpoint.json'
            )
            
            # 加载配置
            interfaces = updater._load_parameterized_interfaces()
            
            # 验证指数历史接口被排除
            interface_names = [i['interface_name'] for i in interfaces]
            assert 'index_zh_a_hist' not in interface_names
            assert 'index_zh_a_hist_min_em' not in interface_names
            assert 'stock_individual_fund_flow' in interface_names
            
        finally:
            Path(config_path).unlink()
    
    def test_config_file_not_found(self):
        """测试配置文件不存在时抛出异常"""
        updater = ParameterizedUpdater(
            config_path='/nonexistent/config.json',
            db_dir='/tmp/test_db',
            checkpoint_file='/tmp/test_checkpoint.json'
        )
        
        with pytest.raises(FileNotFoundError):
            updater._load_parameterized_interfaces()
    
    def test_invalid_json_format(self):
        """测试无效的JSON格式"""
        with tempfile.NamedTemporaryFile(mode='w', suffix='.json', delete=False) as f:
            f.write("{ invalid json }")
            config_path = f.name
        
        try:
            updater = ParameterizedUpdater(
                config_path=config_path,
                db_dir='/tmp/test_db',
                checkpoint_file='/tmp/test_checkpoint.json'
            )
            
            with pytest.raises(ValueError, match="JSON格式错误"):
                updater._load_parameterized_interfaces()
                
        finally:
            Path(config_path).unlink()
    
    def test_missing_parameterized_interfaces_field(self):
        """测试缺少parameterized_interfaces字段"""
        config = {
            "excluded_interfaces": []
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
            
            with pytest.raises(ValueError, match="parameterized_interfaces"):
                updater._load_parameterized_interfaces()
                
        finally:
            Path(config_path).unlink()
    
    def test_interface_validation(self):
        """测试接口配置验证"""
        # 创建包含无效接口配置的文件
        config = {
            "excluded_interfaces": [],
            "parameterized_interfaces": [
                {
                    # 缺少必需字段
                    "interface_name": "test_interface"
                },
                {
                    # 完整的配置
                    "interface_name": "stock_individual_fund_flow",
                    "parameter_type": "stock_code",
                    "parameter_name": "stock",
                    "database": "stock",
                    "table": "stock_individual_fund_flow"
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
                checkpoint_file='/tmp/test_checkpoint.json'
            )
            
            # 加载配置 - 无效的接口应该被跳过
            interfaces = updater._load_parameterized_interfaces()
            
            # 只有有效的接口被加载
            assert len(interfaces) == 1
            assert interfaces[0]['interface_name'] == 'stock_individual_fund_flow'
            
        finally:
            Path(config_path).unlink()


if __name__ == '__main__':
    pytest.main([__file__, '-v'])
