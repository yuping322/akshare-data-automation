#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
测试更新报告生成器
"""

import os
import sys
import json
from pathlib import Path
from datetime import datetime, timedelta

# 添加项目根目录到路径
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from db_generator.generate_update_report import UpdateReportGenerator


def test_report_generation():
    """测试报告生成功能"""
    print("="*80)
    print("测试更新报告生成器")
    print("="*80)
    
    # 创建报告生成器
    generator = UpdateReportGenerator(
        db_dir="/Users/yuping/Downloads/ossdata/duckdb",
        output_dir="reports/test"
    )
    
    # 测试1: 生成今日报告
    print("\n测试1: 生成今日报告")
    today = datetime.now().strftime('%Y-%m-%d')
    try:
        generator.generate_report(start_date=today, end_date=today)
        print("✅ 测试1通过")
    except Exception as e:
        print(f"❌ 测试1失败: {e}")
        return False
    
    # 测试2: 生成最近7天报告
    print("\n测试2: 生成最近7天报告")
    try:
        generator.generate_report(days=7)
        print("✅ 测试2通过")
    except Exception as e:
        print(f"❌ 测试2失败: {e}")
        return False
    
    # 测试3: 验证报告文件存在
    print("\n测试3: 验证报告文件存在")
    report_dir = Path("reports/test")
    md_files = list(report_dir.glob("*.md"))
    json_files = list(report_dir.glob("*.json"))
    
    if md_files and json_files:
        print(f"✅ 测试3通过 - 找到 {len(md_files)} 个Markdown文件和 {len(json_files)} 个JSON文件")
    else:
        print(f"❌ 测试3失败 - Markdown文件: {len(md_files)}, JSON文件: {len(json_files)}")
        return False
    
    # 测试4: 验证JSON格式
    print("\n测试4: 验证JSON格式")
    try:
        with open(json_files[0], 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        # 检查必需的字段
        required_fields = ['generated_at', 'summary', 'by_database', 'by_status']
        missing_fields = [field for field in required_fields if field not in data]
        
        if missing_fields:
            print(f"❌ 测试4失败 - 缺少字段: {missing_fields}")
            return False
        
        # 检查summary字段
        summary_fields = ['total_updates', 'successful_updates', 'failed_updates', 
                         'skipped_updates', 'total_new_rows', 'success_rate']
        missing_summary = [field for field in summary_fields if field not in data['summary']]
        
        if missing_summary:
            print(f"❌ 测试4失败 - summary缺少字段: {missing_summary}")
            return False
        
        print("✅ 测试4通过 - JSON格式正确")
        print(f"   总更新次数: {data['summary']['total_updates']}")
        print(f"   成功率: {data['summary']['success_rate']:.1f}%")
        
    except Exception as e:
        print(f"❌ 测试4失败: {e}")
        return False
    
    # 测试5: 验证Markdown格式
    print("\n测试5: 验证Markdown格式")
    try:
        with open(md_files[0], 'r', encoding='utf-8') as f:
            content = f.read()
        
        # 检查必需的章节
        required_sections = [
            '# 数据更新状态报告',
            '## 📊 总体统计',
            '## 📁 按数据库统计',
            '## 📝 最近更新记录'
        ]
        
        missing_sections = [section for section in required_sections if section not in content]
        
        if missing_sections:
            print(f"❌ 测试5失败 - 缺少章节: {missing_sections}")
            return False
        
        print("✅ 测试5通过 - Markdown格式正确")
        
    except Exception as e:
        print(f"❌ 测试5失败: {e}")
        return False
    
    print("\n" + "="*80)
    print("所有测试通过! ✅")
    print("="*80)
    
    return True


def test_edge_cases():
    """测试边界情况"""
    print("\n" + "="*80)
    print("测试边界情况")
    print("="*80)
    
    generator = UpdateReportGenerator(
        db_dir="/Users/yuping/Downloads/ossdata/duckdb",
        output_dir="reports/test"
    )
    
    # 测试1: 未来日期（应该没有数据）
    print("\n测试1: 未来日期")
    future_date = (datetime.now() + timedelta(days=30)).strftime('%Y-%m-%d')
    try:
        generator.generate_report(start_date=future_date, end_date=future_date)
        print("✅ 测试1通过 - 正确处理未来日期")
    except Exception as e:
        print(f"⚠️  测试1: {e}")
    
    # 测试2: 很久以前的日期（应该没有数据）
    print("\n测试2: 很久以前的日期")
    old_date = "2020-01-01"
    try:
        generator.generate_report(start_date=old_date, end_date=old_date)
        print("✅ 测试2通过 - 正确处理旧日期")
    except Exception as e:
        print(f"⚠️  测试2: {e}")
    
    print("\n边界情况测试完成")


if __name__ == '__main__':
    # 运行测试
    success = test_report_generation()
    
    if success:
        test_edge_cases()
        print("\n✅ 所有测试完成!")
        sys.exit(0)
    else:
        print("\n❌ 测试失败!")
        sys.exit(1)
