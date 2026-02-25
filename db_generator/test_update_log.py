#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
测试更新日志记录功能
"""

import duckdb
from pathlib import Path
from datetime import datetime

def test_update_log_table():
    """测试update_log表的创建和使用"""
    
    # 创建临时测试数据库
    test_db = Path("/tmp/test_update_log.duckdb")
    if test_db.exists():
        test_db.unlink()
    
    con = duckdb.connect(str(test_db))
    
    # 创建update_log表
    print("创建update_log表...")
    con.execute("""
        CREATE TABLE IF NOT EXISTS update_log (
            interface VARCHAR,
            database VARCHAR,
            last_date DATE,
            new_rows INTEGER,
            update_time TIMESTAMP,
            status VARCHAR,
            error_message VARCHAR
        )
    """)
    
    # 插入测试数据
    print("插入测试数据...")
    con.execute("""
        INSERT INTO update_log 
        (interface, database, last_date, new_rows, update_time, status, error_message)
        VALUES (?, ?, ?, ?, ?, ?, ?)
    """, [
        'stock_zh_a_spot_em', 'stock', '2024-02-20', 100, 
        datetime.now(), 'success', None
    ])
    
    con.execute("""
        INSERT INTO update_log 
        (interface, database, last_date, new_rows, update_time, status, error_message)
        VALUES (?, ?, ?, ?, ?, ?, ?)
    """, [
        'stock_zh_a_hist', 'stock', '2024-02-20', 0, 
        datetime.now(), 'skipped', None
    ])
    
    con.execute("""
        INSERT INTO update_log 
        (interface, database, last_date, new_rows, update_time, status, error_message)
        VALUES (?, ?, ?, ?, ?, ?, ?)
    """, [
        'stock_failed_test', 'stock', None, 0, 
        datetime.now(), 'failed', 'API调用失败'
    ])
    
    # 查询数据
    print("\n查询update_log表:")
    print("-" * 100)
    result = con.execute("""
        SELECT interface, database, last_date, new_rows, 
               strftime(update_time, '%Y-%m-%d %H:%M:%S') as update_time, 
               status, error_message
        FROM update_log
        ORDER BY update_time DESC
    """).fetchall()
    
    for row in result:
        print(f"接口: {row[0]}")
        print(f"  数据库: {row[1]}")
        print(f"  最新日期: {row[2]}")
        print(f"  新增行数: {row[3]}")
        print(f"  更新时间: {row[4]}")
        print(f"  状态: {row[5]}")
        print(f"  错误信息: {row[6]}")
        print()
    
    # 统计信息
    print("统计信息:")
    print("-" * 100)
    stats = con.execute("""
        SELECT 
            status,
            COUNT(*) as count,
            SUM(new_rows) as total_new_rows
        FROM update_log
        GROUP BY status
        ORDER BY status
    """).fetchall()
    
    for row in stats:
        print(f"状态: {row[0]}, 数量: {row[1]}, 新增行数: {row[2]}")
    
    # 清理
    con.close()
    test_db.unlink()
    
    print("\n✅ 测试通过！update_log表功能正常")

if __name__ == '__main__':
    test_update_log_table()
