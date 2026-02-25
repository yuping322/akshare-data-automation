#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
数据库使用示例
演示如何连接和查询生成的DuckDB数据库
"""

import duckdb
import os


def example_1_list_all_databases():
    """示例1: 列出所有数据库和表"""
    print("\n" + "="*70)
    print("示例1: 列出所有数据库和表")
    print("="*70)
    
    db_dir = "/Users/yuping/Downloads/ossdata/duckdb"
    databases = ['stock', 'index', 'fund_public', 'macro']
    
    for db_name in databases:
        db_file = os.path.join(db_dir, f"{db_name}.duckdb")
        if not os.path.exists(db_file):
            continue
        
        con = duckdb.connect(db_file, read_only=True)
        tables = con.execute("SHOW TABLES").fetchall()
        print(f"\n{db_name}.duckdb: {len(tables)} 张表")
        
        # 显示前5张表
        for i, (table_name,) in enumerate(tables[:5]):
            print(f"  {i+1}. {table_name}")
        
        if len(tables) > 5:
            print(f"  ... 还有 {len(tables) - 5} 张表")
        
        con.close()


def example_2_inspect_table_structure():
    """示例2: 查看表结构"""
    print("\n" + "="*70)
    print("示例2: 查看表结构")
    print("="*70)
    
    db_file = "/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb"
    con = duckdb.connect(db_file, read_only=True)
    
    # 查看股票实时行情表结构
    table_name = "stock_zh_a_spot_em"
    print(f"\n表名: {table_name}")
    print(f"说明: 东方财富网-沪深京A股-实时行情")
    
    schema = con.execute(f"DESCRIBE {table_name}").fetchall()
    print(f"\n字段列表 (共{len(schema)}个):")
    for col_name, col_type, null, key, default, extra in schema[:10]:
        print(f"  {col_name:20s} {col_type:15s}")
    
    if len(schema) > 10:
        print(f"  ... 还有 {len(schema) - 10} 个字段")
    
    con.close()


def example_3_query_with_chinese_columns():
    """示例3: 查询中文列名的表"""
    print("\n" + "="*70)
    print("示例3: 查询中文列名的表")
    print("="*70)
    
    db_file = "/Users/yuping/Downloads/ossdata/duckdb/index.duckdb"
    con = duckdb.connect(db_file, read_only=True)
    
    # 注意：中文列名需要使用双引号
    query = """
    SELECT * FROM stock_zh_index_daily 
    LIMIT 0
    """
    
    result = con.execute(query).fetchall()
    columns = [desc[0] for desc in con.execute(query).description]
    
    print("\n表: stock_zh_index_daily")
    print(f"列名: {columns}")
    print("\n提示: 查询中文列名时需要使用双引号，例如:")
    print('  SELECT "date", "open", "close" FROM stock_zh_index_daily')
    
    con.close()


def example_4_database_statistics():
    """示例4: 数据库统计信息"""
    print("\n" + "="*70)
    print("示例4: 数据库统计信息")
    print("="*70)
    
    db_file = "/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb"
    con = duckdb.connect(db_file, read_only=True)
    
    # 统计所有表的行数
    tables = con.execute("SHOW TABLES").fetchall()
    
    print(f"\n数据库: stock.duckdb")
    print(f"表数量: {len(tables)}")
    
    total_rows = 0
    non_empty_tables = 0
    
    print("\n表统计 (前10张):")
    for i, (table_name,) in enumerate(tables[:10]):
        try:
            row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
            col_count = len(con.execute(f"PRAGMA table_info('{table_name}')").fetchall())
            
            total_rows += row_count
            if row_count > 0:
                non_empty_tables += 1
            
            status = "✅" if row_count > 0 else "⚪"
            print(f"  {status} {table_name:40s} {col_count:3d}列 {row_count:8d}行")
        except Exception as e:
            print(f"  ❌ {table_name:40s} 查询失败")
    
    print(f"\n总行数: {total_rows:,}")
    print(f"非空表: {non_empty_tables}/{len(tables)}")
    
    con.close()


def example_5_cross_database_query():
    """示例5: 跨数据库查询（演示概念）"""
    print("\n" + "="*70)
    print("示例5: 跨数据库查询")
    print("="*70)
    
    print("\nDuckDB支持在一个连接中查询多个数据库:")
    print("""
    con = duckdb.connect()
    con.execute("ATTACH '/path/to/stock.duckdb' AS stock_db")
    con.execute("ATTACH '/path/to/index.duckdb' AS index_db")
    
    # 跨数据库查询
    result = con.execute('''
        SELECT s.*, i.*
        FROM stock_db.stock_zh_a_spot_em s
        JOIN index_db.stock_zh_index_daily i
        ON s.代码 = i.symbol
    ''').fetchall()
    """)


def example_6_export_to_csv():
    """示例6: 导出数据到CSV"""
    print("\n" + "="*70)
    print("示例6: 导出数据到CSV")
    print("="*70)
    
    print("\n导出表数据到CSV文件:")
    print("""
    con = duckdb.connect('/path/to/stock.duckdb')
    
    # 导出整张表
    con.execute("COPY stock_zh_a_spot_em TO 'output.csv' (HEADER, DELIMITER ',')")
    
    # 导出查询结果
    con.execute('''
        COPY (
            SELECT * FROM stock_zh_a_spot_em 
            WHERE 涨跌幅 > 5
        ) TO 'rising_stocks.csv' (HEADER, DELIMITER ',')
    ''')
    """)


def main():
    """运行所有示例"""
    print("\n" + "="*70)
    print("DuckDB数据库使用示例")
    print("="*70)
    
    try:
        example_1_list_all_databases()
        example_2_inspect_table_structure()
        example_3_query_with_chinese_columns()
        example_4_database_statistics()
        example_5_cross_database_query()
        example_6_export_to_csv()
        
        print("\n" + "="*70)
        print("所有示例运行完成！")
        print("="*70 + "\n")
        
    except Exception as e:
        print(f"\n❌ 错误: {str(e)}")


if __name__ == '__main__':
    main()
