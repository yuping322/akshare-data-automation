#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
查看更新日志 - 从各个数据库的update_log表查询更新记录
"""

import duckdb
import argparse
from pathlib import Path
from typing import List

def view_update_log(database_name: str = None, db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb"):
    """
    查看更新日志
    
    Args:
        database_name: 数据库名称，如果为None则查看所有数据库
        db_dir: 数据库目录
    """
    db_path = Path(db_dir)
    
    # 确定要查询的数据库列表
    if database_name:
        databases = [database_name]
    else:
        databases = ['stock', 'macro', 'fund_public', 'fund_private', 
                    'index', 'bond', 'futures', 'qdii']
    
    all_logs = []
    
    for db_name in databases:
        db_file = db_path / f"{db_name}.duckdb"
        
        if not db_file.exists():
            print(f"⚠️  数据库文件不存在: {db_file}")
            continue
        
        try:
            con = duckdb.connect(str(db_file), read_only=True)
            
            # 检查update_log表是否存在
            tables = con.execute("SHOW TABLES").fetchall()
            table_names = [t[0] for t in tables]
            
            if 'update_log' not in table_names:
                print(f"⚠️  数据库 {db_name} 没有update_log表")
                con.close()
                continue
            
            # 查询update_log
            result = con.execute("""
                SELECT 
                    interface,
                    database,
                    last_date,
                    new_rows,
                    strftime(update_time, '%Y-%m-%d %H:%M:%S') as update_time,
                    status,
                    error_message
                FROM update_log
                ORDER BY update_time DESC
            """).fetchall()
            
            all_logs.extend(result)
            con.close()
            
        except Exception as e:
            print(f"❌ 查询数据库 {db_name} 失败: {e}")
    
    if not all_logs:
        print("没有找到更新日志记录")
        return
    
    # 显示日志
    print(f"\n{'='*120}")
    print(f"更新日志记录 (共 {len(all_logs)} 条)")
    print(f"{'='*120}\n")
    
    for log in all_logs:
        interface, database, last_date, new_rows, update_time, status, error_msg = log
        
        # 状态图标
        status_icon = {
            'success': '✅',
            'failed': '❌',
            'skipped': '⏭️'
        }.get(status, '❓')
        
        print(f"{status_icon} {interface} ({database})")
        print(f"   最新日期: {last_date or 'N/A'}")
        print(f"   新增行数: {new_rows}")
        print(f"   更新时间: {update_time}")
        print(f"   状态: {status}")
        if error_msg:
            print(f"   错误: {error_msg}")
        print()
    
    # 统计信息
    print(f"{'='*120}")
    print("统计信息")
    print(f"{'='*120}\n")
    
    # 按状态统计
    status_stats = {}
    total_new_rows = 0
    
    for log in all_logs:
        status = log[5]
        new_rows = log[3]
        
        if status not in status_stats:
            status_stats[status] = {'count': 0, 'new_rows': 0}
        
        status_stats[status]['count'] += 1
        status_stats[status]['new_rows'] += new_rows
        total_new_rows += new_rows
    
    for status, stats in sorted(status_stats.items()):
        status_icon = {
            'success': '✅',
            'failed': '❌',
            'skipped': '⏭️'
        }.get(status, '❓')
        
        print(f"{status_icon} {status}: {stats['count']} 次, 新增 {stats['new_rows']} 行")
    
    print(f"\n总新增行数: {total_new_rows}")


def main():
    """主函数"""
    parser = argparse.ArgumentParser(description='查看更新日志')
    parser.add_argument('--database', type=str, default=None,
                       help='数据库名称 (不指定则查看所有数据库)')
    parser.add_argument('--db-dir', type=str, 
                       default='/Users/yuping/Downloads/ossdata/duckdb',
                       help='数据库目录')
    
    args = parser.parse_args()
    
    view_update_log(args.database, args.db_dir)


if __name__ == '__main__':
    main()
