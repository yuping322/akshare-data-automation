#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
数据库验证脚本
快速验证所有生成的数据库结构
"""

import os
import duckdb
import logging

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


def verify_all_databases():
    """验证所有数据库"""
    db_dir = "/Users/yuping/Downloads/ossdata/duckdb"
    
    # 需要验证的数据库列表
    databases = [
        'stock', 'index', 'fund_public', 'fund_private',
        'bond', 'futures', 'macro', 'qdii'
    ]
    
    print("\n" + "="*70)
    print("DuckDB数据库验证报告")
    print("="*70)
    
    total_tables = 0
    
    for db_name in databases:
        db_file = os.path.join(db_dir, f"{db_name}.duckdb")
        
        if not os.path.exists(db_file):
            logger.warning(f"❌ {db_name}: 数据库文件不存在")
            continue
        
        try:
            con = duckdb.connect(db_file, read_only=True)
            
            # 获取表数量
            tables = con.execute("""
                SELECT table_name 
                FROM information_schema.tables 
                WHERE table_schema='main'
            """).fetchall()
            
            table_count = len(tables)
            total_tables += table_count
            
            # 获取数据库大小
            file_size = os.path.getsize(db_file)
            size_mb = file_size / (1024 * 1024)
            
            print(f"\n✅ {db_name}.duckdb")
            print(f"   表数量: {table_count}")
            print(f"   文件大小: {size_mb:.2f} MB")
            
            # 显示前3张表的信息
            for i, (table_name,) in enumerate(tables[:3]):
                row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
                col_count = len(con.execute(f"PRAGMA table_info('{table_name}')").fetchall())
                print(f"   - {table_name}: {col_count}列, {row_count}行")
            
            if table_count > 3:
                print(f"   ... 还有 {table_count - 3} 张表")
            
            con.close()
            
        except Exception as e:
            logger.error(f"❌ {db_name}: 验证失败 - {str(e)}")
    
    print("\n" + "="*70)
    print(f"总计: {len(databases)} 个数据库, {total_tables} 张表")
    print("="*70 + "\n")


def check_sample_tables():
    """检查几个示例表的结构"""
    print("\n" + "="*70)
    print("示例表结构检查")
    print("="*70)
    
    samples = [
        ('stock', 'stock_zh_a_spot_em', '股票实时行情'),
        ('index', 'stock_zh_index_daily', '指数历史数据'),
        ('fund_public', 'fund_name_em', '基金基本信息'),
    ]
    
    for db_name, table_name, description in samples:
        db_file = f"/Users/yuping/Downloads/ossdata/duckdb/{db_name}.duckdb"
        
        try:
            con = duckdb.connect(db_file, read_only=True)
            
            # 获取表结构
            columns = con.execute(f"""
                SELECT column_name, data_type 
                FROM information_schema.columns 
                WHERE table_name='{table_name}'
            """).fetchall()
            
            print(f"\n📋 {description} ({db_name}.{table_name})")
            print(f"   字段数: {len(columns)}")
            for col_name, col_type in columns[:5]:
                print(f"   - {col_name}: {col_type}")
            
            if len(columns) > 5:
                print(f"   ... 还有 {len(columns) - 5} 个字段")
            
            con.close()
            
        except Exception as e:
            logger.error(f"❌ 检查失败: {str(e)}")


if __name__ == '__main__':
    verify_all_databases()
    check_sample_tables()
