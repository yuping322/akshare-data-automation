#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
迁移 update_log 表到新的 schema
从旧版本 (table_name, last_date_before, last_date_after) 
迁移到新版本 (database, last_date)
"""

import duckdb
from pathlib import Path
import argparse

def migrate_update_log(database_name: str, db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb"):
    """
    迁移 update_log 表
    
    Args:
        database_name: 数据库名称
        db_dir: 数据库目录
    """
    db_path = Path(db_dir) / f"{database_name}.duckdb"
    
    if not db_path.exists():
        print(f"❌ 数据库文件不存在: {db_path}")
        return False
    
    print(f"迁移数据库: {db_path}")
    print("=" * 80)
    
    try:
        con = duckdb.connect(str(db_path))
        
        # 1. 检查是否存在旧的 update_log 表
        tables = con.execute("SHOW TABLES").fetchall()
        table_names = [t[0] for t in tables]
        
        if 'update_log' not in table_names:
            print("✅ 数据库中没有 update_log 表，无需迁移")
            con.close()
            return True
        
        # 2. 检查表结构
        columns = con.execute("DESCRIBE update_log").fetchall()
        column_names = [col[0] for col in columns]
        
        print(f"\n当前表结构: {column_names}")
        
        # 3. 判断是否需要迁移
        if 'database' in column_names and 'last_date' in column_names:
            print("✅ 表结构已是新版本，无需迁移")
            con.close()
            return True
        
        if 'table_name' not in column_names:
            print("⚠️  表结构未知，跳过迁移")
            con.close()
            return False
        
        # 4. 备份旧数据
        print("\n备份旧数据...")
        old_data = con.execute("SELECT * FROM update_log").fetchall()
        print(f"备份了 {len(old_data)} 条记录")
        
        # 5. 删除旧表
        print("\n删除旧表...")
        con.execute("DROP TABLE update_log")
        print("✅ 旧表已删除")
        
        # 6. 创建新表
        print("\n创建新表...")
        con.execute("""
            CREATE TABLE update_log (
                interface VARCHAR,
                database VARCHAR,
                last_date DATE,
                new_rows INTEGER,
                update_time TIMESTAMP,
                status VARCHAR,
                error_message VARCHAR
            )
        """)
        print("✅ 新表已创建")
        
        # 7. 迁移数据
        if old_data:
            print(f"\n迁移 {len(old_data)} 条记录...")
            
            for row in old_data:
                # 旧格式: interface, table_name, last_date_before, last_date_after, 
                #         new_rows, update_time, status, error_message
                interface = row[0]
                # table_name = row[1]  # 不再使用
                # last_date_before = row[2]  # 不再使用
                last_date_after = row[3]  # 使用 last_date_after 作为 last_date
                new_rows = row[4]
                update_time = row[5]
                status = row[6]
                error_message = row[7] if len(row) > 7 else None
                
                # 插入新表
                con.execute("""
                    INSERT INTO update_log 
                    (interface, database, last_date, new_rows, update_time, status, error_message)
                    VALUES (?, ?, ?, ?, ?, ?, ?)
                """, [
                    interface, database_name, last_date_after, new_rows,
                    update_time, status, error_message
                ])
            
            print(f"✅ 成功迁移 {len(old_data)} 条记录")
        
        # 8. 验证
        print("\n验证迁移结果...")
        new_count = con.execute("SELECT COUNT(*) FROM update_log").fetchone()[0]
        print(f"新表记录数: {new_count}")
        
        if new_count == len(old_data):
            print("✅ 记录数匹配")
        else:
            print(f"⚠️  记录数不匹配: 旧表 {len(old_data)}, 新表 {new_count}")
        
        con.close()
        
        print("\n" + "=" * 80)
        print("✅ 迁移完成！")
        return True
        
    except Exception as e:
        print(f"\n❌ 迁移失败: {e}")
        import traceback
        traceback.print_exc()
        return False


def migrate_all_databases(db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb"):
    """迁移所有数据库的 update_log 表"""
    databases = ['stock', 'macro', 'fund_public', 'fund_private', 
                'index', 'bond', 'futures', 'qdii']
    
    print("开始迁移所有数据库的 update_log 表")
    print("=" * 80)
    
    success_count = 0
    for db_name in databases:
        print(f"\n处理数据库: {db_name}")
        if migrate_update_log(db_name, db_dir):
            success_count += 1
        print()
    
    print("=" * 80)
    print(f"迁移完成: {success_count}/{len(databases)} 个数据库")


def main():
    """主函数"""
    parser = argparse.ArgumentParser(description='迁移 update_log 表到新 schema')
    parser.add_argument('--database', type=str, default=None,
                       help='数据库名称 (不指定则迁移所有数据库)')
    parser.add_argument('--db-dir', type=str, 
                       default='/Users/yuping/Downloads/ossdata/duckdb',
                       help='数据库目录')
    
    args = parser.parse_args()
    
    if args.database:
        success = migrate_update_log(args.database, args.db_dir)
        exit(0 if success else 1)
    else:
        migrate_all_databases(args.db_dir)


if __name__ == '__main__':
    main()
