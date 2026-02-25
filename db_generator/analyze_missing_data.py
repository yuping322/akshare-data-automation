#!/usr/bin/env python3
"""
分析未导入数据的原因
"""
import json
import os
from pathlib import Path
from collections import defaultdict

# 配置路径
DATA_DIR = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data"
CONFIG_FILE = "db_generator/config/interface_file_mapping.json"
DB_DIR = "/Users/yuping/Downloads/ossdata/duckdb"

def analyze_missing_data():
    """分析未导入数据的原因"""
    
    # 1. 读取配置文件
    with open(CONFIG_FILE, 'r', encoding='utf-8') as f:
        config = json.load(f)
    
    print("=" * 80)
    print("数据导入情况分析")
    print("=" * 80)
    print()
    
    # 2. 扫描所有CSV文件
    all_csv_files = []
    for root, dirs, files in os.walk(DATA_DIR):
        for file in files:
            if file.endswith('.csv'):
                full_path = os.path.join(root, file)
                rel_path = os.path.relpath(full_path, DATA_DIR)
                all_csv_files.append(rel_path)
    
    print(f"📁 数据目录: {DATA_DIR}")
    print(f"📊 总CSV文件数: {len(all_csv_files)}")
    print()
    
    # 3. 按频率分类文件
    files_by_freq = defaultdict(list)
    for csv_file in all_csv_files:
        freq = csv_file.split('/')[0] if '/' in csv_file else 'unknown'
        files_by_freq[freq].append(csv_file)
    
    print("按频率分类的文件数:")
    for freq in ['static', 'daily', 'weekly', 'monthly', 'quarterly', 'yearly', 'realtime']:
        count = len(files_by_freq.get(freq, []))
        print(f"  {freq:12s}: {count:4d} 个文件")
    print()
    
    # 4. 分析配置文件
    print(f"📋 配置文件: {CONFIG_FILE}")
    print(f"📊 配置接口数: {len(config)}")
    print()
    
    config_by_freq = defaultdict(list)
    config_by_db = defaultdict(list)
    
    for interface, info in config.items():
        freq = info.get('frequency', 'unknown')
        db = info.get('database', 'unknown')
        config_by_freq[freq].append(interface)
        config_by_db[db].append(interface)
    
    print("配置文件中的接口分布:")
    print("\n按频率:")
    for freq in ['static', 'daily', 'weekly', 'monthly', 'quarterly', 'yearly', 'realtime']:
        count = len(config_by_freq.get(freq, []))
        print(f"  {freq:12s}: {count:4d} 个接口")
    
    print("\n按数据库:")
    for db, interfaces in sorted(config_by_db.items(), key=lambda x: -len(x[1])):
        print(f"  {db:15s}: {len(interfaces):4d} 个接口")
    print()
    
    # 5. 找出未导入的原因
    print("=" * 80)
    print("未导入数据分析")
    print("=" * 80)
    print()
    
    # 5.1 数据库为unknown的接口
    unknown_db_interfaces = config_by_db.get('unknown', [])
    print(f"❌ 数据库未知的接口: {len(unknown_db_interfaces)} 个")
    if unknown_db_interfaces:
        print("\n前20个示例:")
        for i, interface in enumerate(unknown_db_interfaces[:20], 1):
            freq = config[interface].get('frequency', 'unknown')
            print(f"  {i:2d}. {interface:50s} ({freq})")
    print()
    
    # 5.2 配置中有但文件不存在的接口
    missing_files = []
    for interface, info in config.items():
        freq = info.get('frequency', 'unknown')
        filename = info.get('filename', f"{interface}.csv")
        expected_path = f"{freq}/{filename}"
        
        if expected_path not in all_csv_files:
            missing_files.append((interface, expected_path))
    
    print(f"❌ 配置中有但文件不存在: {len(missing_files)} 个")
    if missing_files:
        print("\n前20个示例:")
        for i, (interface, path) in enumerate(missing_files[:20], 1):
            print(f"  {i:2d}. {interface:50s} -> {path}")
    print()
    
    # 5.3 文件存在但配置中没有的文件
    configured_files = set()
    for interface, info in config.items():
        freq = info.get('frequency', 'unknown')
        filename = info.get('filename', f"{interface}.csv")
        configured_files.add(f"{freq}/{filename}")
    
    unconfigured_files = [f for f in all_csv_files if f not in configured_files]
    print(f"❌ 文件存在但配置中没有: {len(unconfigured_files)} 个")
    if unconfigured_files:
        print("\n前20个示例:")
        for i, file in enumerate(unconfigured_files[:20], 1):
            print(f"  {i:2d}. {file}")
    print()
    
    # 6. 统计可以导入的数据
    print("=" * 80)
    print("可导入数据统计")
    print("=" * 80)
    print()
    
    importable = 0
    importable_by_db = defaultdict(int)
    
    for interface, info in config.items():
        db = info.get('database', 'unknown')
        freq = info.get('frequency', 'unknown')
        filename = info.get('filename', f"{interface}.csv")
        expected_path = f"{freq}/{filename}"
        
        if db != 'unknown' and expected_path in all_csv_files:
            importable += 1
            importable_by_db[db] += 1
    
    print(f"✅ 可以导入的接口: {importable} 个")
    print("\n按数据库分布:")
    for db, count in sorted(importable_by_db.items(), key=lambda x: -x[1]):
        print(f"  {db:15s}: {count:4d} 个接口")
    print()
    
    # 7. 总结
    print("=" * 80)
    print("总结")
    print("=" * 80)
    print()
    
    total_files = len(all_csv_files)
    total_config = len(config)
    
    print(f"📊 数据文件总数: {total_files}")
    print(f"📋 配置接口总数: {total_config}")
    print(f"✅ 可导入接口数: {importable}")
    print(f"❌ 数据库未知: {len(unknown_db_interfaces)} ({len(unknown_db_interfaces)/total_config*100:.1f}%)")
    print(f"❌ 文件缺失: {len(missing_files)} ({len(missing_files)/total_config*100:.1f}%)")
    print(f"❌ 未配置文件: {len(unconfigured_files)} ({len(unconfigured_files)/total_files*100:.1f}%)")
    print()
    
    # 8. 建议
    print("=" * 80)
    print("建议")
    print("=" * 80)
    print()
    
    print("1. 处理数据库未知的接口 (221个)")
    print("   - 这些接口主要是: option, crypto, energy, car, movie, air_quality等")
    print("   - 建议: 决定是否需要这些数据，如需要则创建新数据库或映射到现有数据库")
    print()
    
    print("2. 处理未配置的文件 ({}个)".format(len(unconfigured_files)))
    print("   - 这些文件存在但配置中没有")
    print("   - 建议: 检查这些文件是否需要导入，如需要则添加到配置文件")
    print()
    
    print("3. 处理文件缺失的接口 ({}个)".format(len(missing_files)))
    print("   - 这些接口在配置中但文件不存在")
    print("   - 建议: 检查文件名是否正确，或者从akshare重新下载")
    print()
    
    # 9. 详细分析unknown数据库的接口
    print("=" * 80)
    print("Unknown数据库接口详细分析")
    print("=" * 80)
    print()
    
    unknown_by_prefix = defaultdict(list)
    for interface in unknown_db_interfaces:
        prefix = interface.split('_')[0]
        unknown_by_prefix[prefix].append(interface)
    
    print("按前缀分类:")
    for prefix, interfaces in sorted(unknown_by_prefix.items(), key=lambda x: -len(x[1])):
        print(f"  {prefix:20s}: {len(interfaces):3d} 个接口")
    print()
    
    # 保存详细报告
    report = {
        "total_files": total_files,
        "total_config": total_config,
        "importable": importable,
        "unknown_db": len(unknown_db_interfaces),
        "missing_files": len(missing_files),
        "unconfigured_files": len(unconfigured_files),
        "unknown_db_interfaces": unknown_db_interfaces,
        "missing_files_list": [{"interface": i, "path": p} for i, p in missing_files],
        "unconfigured_files_list": unconfigured_files,
        "unknown_by_prefix": {k: len(v) for k, v in unknown_by_prefix.items()}
    }
    
    with open('db_generator/reports/missing_data_analysis.json', 'w', encoding='utf-8') as f:
        json.dump(report, f, ensure_ascii=False, indent=2)
    
    print("详细报告已保存到: db_generator/reports/missing_data_analysis.json")

if __name__ == "__main__":
    analyze_missing_data()
