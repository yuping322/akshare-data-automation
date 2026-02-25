#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
集成测试 - 验证 update_log 表在实际数据库中的创建和使用
"""

import duckdb
from pathlib import Path

def test_update_log_in_database(database_name='qdii'):
    """
    测试 update_log 表在实际数据库中的功能
    
    Args:
        database_name: 数据库名称，默认使用 qdii (最小的数据库)
    """
    db_path = Path(f"/Users/yuping/Downloads/ossdata/duckdb/{database_name}.duckdb")
    
    if not db_path.exists():
        print(f"❌ 数据库文件不存在: {db_path}")
        return False
    
    print(f"测试数据库: {db_path}")
    print("=" * 80)
    
    try:
        con = duckdb.connect(str(db_path))
        
        # 1. 创建 update_log 表
        print("\n1. 创建 update_log 表...")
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
        print("✅ update_log 表创建成功")
        
        # 2. 检查表结构
        print("\n2. 检查表结构...")
        columns = con.execute("DESCRIBE update_log").fetchall()
        print("表结构:")
        for col in columns:
            print(f"  - {col[0]}: {col[1]}")
        
        # 3. 检查是否有现有记录
        print("\n3. 检查现有记录...")
        count = con.execute("SELECT COUNT(*) FROM update_log").fetchone()[0]
        print(f"现有记录数: {count}")
        
        if count > 0:
            print("\n最近的记录:")
            recent = con.execute("""
                SELECT interface, database, last_date, new_rows, 
                       strftime(update_time, '%Y-%m-%d %H:%M:%S') as update_time,
                       status
                FROM update_log
                ORDER BY update_time DESC
                LIMIT 5
            """).fetchall()
            
            for row in recent:
                print(f"  - {row[0]} ({row[1]}): {row[2]}, +{row[3]} 行, {row[4]}, {row[5]}")
        
        # 4. 测试插入
        print("\n4. 测试插入记录...")
        from datetime import datetime
        con.execute("""
            INSERT INTO update_log 
            (interface, database, last_date, new_rows, update_time, status, error_message)
            VALUES (?, ?, ?, ?, ?, ?, ?)
        """, [
            'test_interface', database_name, '2024-02-20', 100,
            datetime.now(), 'success', None
        ])
        print("✅ 测试记录插入成功")
        
        # 5. 验证插入
        print("\n5. 验证插入...")
        test_record = con.execute("""
            SELECT * FROM update_log 
            WHERE interface = 'test_interface'
        """).fetchone()
        
        if test_record:
            print("✅ 测试记录查询成功")
            print(f"  接口: {test_record[0]}")
            print(f"  数据库: {test_record[1]}")
            print(f"  最新日期: {test_record[2]}")
            print(f"  新增行数: {test_record[3]}")
            print(f"  状态: {test_record[5]}")
        
        # 6. 清理测试记录
        print("\n6. 清理测试记录...")
        con.execute("DELETE FROM update_log WHERE interface = 'test_interface'")
        print("✅ 测试记录已清理")
        
        con.close()
        
        print("\n" + "=" * 80)
        print("✅ 所有测试通过！update_log 表功能正常")
        return True
        
    except Exception as e:
        print(f"\n❌ 测试失败: {e}")
        import traceback
        traceback.print_exc()
        return False


if __name__ == '__main__':
    success = test_update_log_in_database('qdii')
    exit(0 if success else 1)
