#!/usr/bin/env python3
"""
基本测试：验证DatabaseImporter类的实现
"""

import sys
import tempfile
from pathlib import Path
import pandas as pd
import duckdb

# 添加父目录到路径
sys.path.insert(0, str(Path(__file__).parent))

from parameterized_updater import DatabaseImporter


def test_database_importer_basic():
    """测试DatabaseImporter的基本功能"""
    
    # 创建临时目录和测试数据库
    with tempfile.TemporaryDirectory() as tmpdir:
        db_dir = Path(tmpdir)
        db_path = db_dir / "test.db"
        
        # 创建测试数据库和表
        con = duckdb.connect(str(db_path))
        con.execute("""
            CREATE TABLE test_table (
                code VARCHAR,
                name VARCHAR,
                value DOUBLE
            )
        """)
        con.close()
        
        # 创建测试数据
        test_data = pd.DataFrame({
            'code': ['000001', '000002', '000003'],
            'name': ['股票A', '股票B', '股票C'],
            'value': [10.5, 20.3, 15.8]
        })
        
        # 初始化导入器
        importer = DatabaseImporter(str(db_dir))
        
        # 测试导入数据
        rows_imported = importer.import_data(
            df=test_data,
            database_name='test',
            table_name='test_table',
            interface_name='test_interface'
        )
        
        print(f"✓ 成功导入 {rows_imported} 行")
        assert rows_imported == 3, f"期望导入3行，实际导入{rows_imported}行"
        
        # 验证数据已导入
        con = duckdb.connect(str(db_path))
        result = con.execute("SELECT COUNT(*) FROM test_table").fetchone()[0]
        print(f"✓ 数据库中有 {result} 行")
        assert result == 3, f"期望数据库中有3行，实际有{result}行"
        
        # 验证update_log表存在并有记录
        log_count = con.execute("SELECT COUNT(*) FROM update_log").fetchone()[0]
        print(f"✓ update_log表中有 {log_count} 条记录")
        assert log_count >= 1, "update_log表应该至少有1条记录"
        
        # 验证日志内容
        log_entry = con.execute("""
            SELECT interface, new_rows, status 
            FROM update_log 
            WHERE interface = 'test_interface'
        """).fetchone()
        print(f"✓ 日志记录: interface={log_entry[0]}, new_rows={log_entry[1]}, status={log_entry[2]}")
        assert log_entry[0] == 'test_interface'
        assert log_entry[1] == 3
        assert log_entry[2] == 'success'
        
        con.close()
        
        print("\n✓ 所有测试通过！")


def test_empty_dataframe():
    """测试空DataFrame的处理"""
    
    with tempfile.TemporaryDirectory() as tmpdir:
        db_dir = Path(tmpdir)
        db_path = db_dir / "test.db"
        
        # 创建测试数据库和表
        con = duckdb.connect(str(db_path))
        con.execute("""
            CREATE TABLE test_table (
                code VARCHAR,
                name VARCHAR
            )
        """)
        con.close()
        
        # 创建空DataFrame
        empty_df = pd.DataFrame(columns=['code', 'name'])
        
        # 初始化导入器
        importer = DatabaseImporter(str(db_dir))
        
        # 测试导入空数据
        rows_imported = importer.import_data(
            df=empty_df,
            database_name='test',
            table_name='test_table',
            interface_name='test_empty'
        )
        
        print(f"✓ 空DataFrame导入返回 {rows_imported} 行")
        assert rows_imported == 0, "空DataFrame应该返回0行"
        
        print("✓ 空DataFrame测试通过！")


if __name__ == '__main__':
    print("测试DatabaseImporter类的基本功能\n")
    print("=" * 60)
    
    print("\n测试1: 基本导入功能")
    print("-" * 60)
    test_database_importer_basic()
    
    print("\n测试2: 空DataFrame处理")
    print("-" * 60)
    test_empty_dataframe()
    
    print("\n" + "=" * 60)
    print("所有测试完成！")
