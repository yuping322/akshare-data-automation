#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
分析已下载数据
生成接口映射配置
"""

import os
import json
from pathlib import Path
from collections import defaultdict

def analyze_data_directory():
    """分析数据目录"""
    data_dir = Path("/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data")
    
    if not data_dir.exists():
        print(f"❌ 数据目录不存在: {data_dir}")
        return
    
    print("\n" + "="*70)
    print("已下载数据分析")
    print("="*70)
    
    # 统计信息
    stats = {
        'total_files': 0,
        'total_size': 0,
        'by_frequency': defaultdict(lambda: {'count': 0, 'size': 0, 'files': []})
    }
    
    # 接口映射
    interface_mapping = {}
    
    # 遍历频率目录
    for freq_dir in sorted(data_dir.iterdir()):
        if not freq_dir.is_dir():
            continue
        
        frequency = freq_dir.name
        print(f"\n📁 {frequency}/")
        
        csv_files = list(freq_dir.glob("*.csv"))
        
        for csv_file in sorted(csv_files)[:5]:  # 只显示前5个
            file_size = csv_file.stat().st_size
            size_mb = file_size / (1024 * 1024)
            
            interface_name = csv_file.stem
            
            print(f"  - {csv_file.name:50s} {size_mb:8.2f} MB")
            
            # 统计
            stats['total_files'] += 1
            stats['total_size'] += file_size
            stats['by_frequency'][frequency]['count'] += 1
            stats['by_frequency'][frequency]['size'] += file_size
            stats['by_frequency'][frequency]['files'].append(interface_name)
            
            # 生成映射
            interface_mapping[interface_name] = {
                "frequency": frequency,
                "file_path": str(csv_file.relative_to(data_dir.parent)),
                "file_size_mb": round(size_mb, 2),
                "database": determine_database(interface_name),
                "table": interface_name
            }
        
        if len(csv_files) > 5:
            print(f"  ... 还有 {len(csv_files) - 5} 个文件")
        
        # 更新总数
        stats['by_frequency'][frequency]['count'] = len(csv_files)
        stats['by_frequency'][frequency]['size'] = sum(
            f.stat().st_size for f in csv_files
        )
    
    # 打印统计信息
    print("\n" + "="*70)
    print("统计信息")
    print("="*70)
    print(f"总文件数: {stats['total_files']}")
    print(f"总大小: {stats['total_size'] / (1024**3):.2f} GB")
    
    print("\n按频率统计:")
    for freq, info in sorted(stats['by_frequency'].items()):
        size_mb = info['size'] / (1024 * 1024)
        print(f"  {freq:12s}: {info['count']:4d} 个文件, {size_mb:8.2f} MB")
    
    # 保存映射配置
    output_file = Path(__file__).parent / "config" / "interface_file_mapping.json"
    output_file.parent.mkdir(exist_ok=True)
    
    with open(output_file, 'w', encoding='utf-8') as f:
        json.dump(interface_mapping, f, ensure_ascii=False, indent=2)
    
    print(f"\n✅ 接口映射已保存到: {output_file}")
    
    # 生成数据库分布统计
    db_stats = defaultdict(int)
    for interface, config in interface_mapping.items():
        db_stats[config['database']] += 1
    
    print("\n按数据库统计:")
    for db, count in sorted(db_stats.items()):
        print(f"  {db:20s}: {count:4d} 个接口")
    
    return interface_mapping


def determine_database(interface_name: str) -> str:
    """根据接口名称确定数据库"""
    name_lower = interface_name.lower()
    
    if name_lower.startswith('stock_'):
        return 'stock'
    elif name_lower.startswith('index_'):
        return 'index'
    elif name_lower.startswith('fund_'):
        if 'private' in name_lower or 'amac' in name_lower:
            return 'fund_private'
        else:
            return 'fund_public'
    elif name_lower.startswith('bond_'):
        return 'bond'
    elif name_lower.startswith('futures_'):
        return 'futures'
    elif name_lower.startswith('macro_'):
        return 'macro'
    elif name_lower.startswith('qdii_'):
        return 'qdii'
    else:
        # 根据关键词判断
        if 'stock' in name_lower or 'equity' in name_lower:
            return 'stock'
        elif 'index' in name_lower:
            return 'index'
        elif 'fund' in name_lower:
            return 'fund_public'
        elif 'bond' in name_lower:
            return 'bond'
        elif 'futures' in name_lower or 'option' in name_lower:
            return 'futures'
        elif 'macro' in name_lower or 'economy' in name_lower:
            return 'macro'
        else:
            return 'unknown'


def main():
    """主函数"""
    try:
        interface_mapping = analyze_data_directory()
        
        if interface_mapping:
            print("\n" + "="*70)
            print("示例接口映射:")
            print("="*70)
            
            # 显示几个示例
            for i, (interface, config) in enumerate(list(interface_mapping.items())[:5]):
                print(f"\n{interface}:")
                print(f"  频率: {config['frequency']}")
                print(f"  数据库: {config['database']}")
                print(f"  表名: {config['table']}")
                print(f"  文件: {config['file_path']}")
                print(f"  大小: {config['file_size_mb']} MB")
        
    except Exception as e:
        print(f"\n❌ 错误: {e}")
        import traceback
        traceback.print_exc()


if __name__ == '__main__':
    main()
