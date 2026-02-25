#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
测试CodeListManager类的基本功能
"""

import sys
import os
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from db_generator.parameterized_updater import CodeListManager


def test_code_list_manager():
    """测试CodeListManager的基本功能"""
    print("=" * 80)
    print("测试CodeListManager类")
    print("=" * 80)
    
    manager = CodeListManager()
    
    # 测试获取股票代码
    print("\n1. 测试获取股票代码...")
    try:
        stock_codes = manager.get_stock_codes()
        print(f"   ✓ 成功获取 {len(stock_codes)} 个股票代码")
        print(f"   示例代码: {stock_codes[:5]}")
        assert len(stock_codes) > 0, "股票代码列表不应为空"
    except Exception as e:
        print(f"   ✗ 失败: {e}")
        return False
    
    # 测试缓存机制
    print("\n2. 测试缓存机制...")
    try:
        stock_codes_2 = manager.get_stock_codes()
        assert stock_codes == stock_codes_2, "缓存的代码列表应该相同"
        print(f"   ✓ 缓存工作正常")
    except Exception as e:
        print(f"   ✗ 失败: {e}")
        return False
    
    # 测试获取基金代码
    print("\n3. 测试获取基金代码...")
    try:
        fund_codes = manager.get_fund_codes()
        print(f"   ✓ 成功获取 {len(fund_codes)} 个基金代码")
        print(f"   示例代码: {fund_codes[:5]}")
        assert len(fund_codes) > 0, "基金代码列表不应为空"
    except Exception as e:
        print(f"   ✗ 失败: {e}")
        return False
    
    # 测试获取债券代码
    print("\n4. 测试获取债券代码...")
    try:
        bond_codes = manager.get_bond_codes()
        print(f"   ✓ 成功获取 {len(bond_codes)} 个债券代码")
        print(f"   示例代码: {bond_codes[:5]}")
        assert len(bond_codes) > 0, "债券代码列表不应为空"
    except Exception as e:
        print(f"   ✗ 失败: {e}")
        return False
    
    # 测试get_codes_by_type方法
    print("\n5. 测试get_codes_by_type方法...")
    try:
        codes_stock = manager.get_codes_by_type('stock')
        assert codes_stock == stock_codes, "通过类型获取的股票代码应该相同"
        
        codes_fund = manager.get_codes_by_type('FUND')  # 测试大小写不敏感
        assert codes_fund == fund_codes, "通过类型获取的基金代码应该相同"
        
        codes_bond = manager.get_codes_by_type('Bond')
        assert codes_bond == bond_codes, "通过类型获取的债券代码应该相同"
        
        print(f"   ✓ get_codes_by_type方法工作正常")
    except Exception as e:
        print(f"   ✗ 失败: {e}")
        return False
    
    # 测试无效的代码类型
    print("\n6. 测试无效的代码类型...")
    try:
        manager.get_codes_by_type('invalid')
        print(f"   ✗ 应该抛出ValueError异常")
        return False
    except ValueError as e:
        print(f"   ✓ 正确抛出异常: {e}")
    except Exception as e:
        print(f"   ✗ 错误的异常类型: {e}")
        return False
    
    print("\n" + "=" * 80)
    print("所有测试通过！")
    print("=" * 80)
    return True


if __name__ == '__main__':
    success = test_code_list_manager()
    sys.exit(0 if success else 1)
