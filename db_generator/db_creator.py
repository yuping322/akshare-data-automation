#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
数据库创建器
读取生成的SQL文件，创建DuckDB数据库和表结构
"""

import os
import duckdb
import logging
from typing import List, Dict

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class DatabaseCreator:
    """数据库创建器"""
    
    def __init__(
        self,
        schema_dir: str = "/Users/yuping/Downloads/ossdata/db_generator/schemas",
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb"
    ):
        self.schema_dir = schema_dir
        self.db_dir = db_dir
        os.makedirs(db_dir, exist_ok=True)
    
    def create_database(self, db_name: str) -> bool:
        """创建单个数据库"""
        schema_file = os.path.join(self.schema_dir, f"{db_name}_schema.sql")
        db_file = os.path.join(self.db_dir, f"{db_name}.duckdb")
        
        if not os.path.exists(schema_file):
            logger.error(f"Schema文件不存在: {schema_file}")
            return False
        
        logger.info(f"创建数据库: {db_name}")
        logger.info(f"  Schema文件: {schema_file}")
        logger.info(f"  数据库文件: {db_file}")
        
        try:
            # 读取SQL文件
            with open(schema_file, 'r', encoding='utf-8') as f:
                sql_content = f.read()
            
            # 连接数据库
            con = duckdb.connect(db_file)
            
            # 分割SQL语句并执行
            statements = self.split_sql_statements(sql_content)
            table_count = 0
            
            for stmt in statements:
                if stmt.strip():
                    try:
                        con.execute(stmt)
                        if 'CREATE TABLE' in stmt.upper():
                            table_count += 1
                    except Exception as e:
                        logger.warning(f"执行SQL失败: {str(e)[:100]}")
            
            # 验证表创建
            tables = con.execute("SELECT table_name FROM information_schema.tables WHERE table_schema='main'").fetchall()
            logger.info(f"  成功创建 {len(tables)} 张表")
            
            con.close()
            return True
            
        except Exception as e:
            logger.error(f"创建数据库失败: {str(e)}")
            return False
    
    def split_sql_statements(self, sql_content: str) -> List[str]:
        """分割SQL语句"""
        # 移除注释
        lines = []
        for line in sql_content.split('\n'):
            if not line.strip().startswith('--'):
                lines.append(line)
        
        content = '\n'.join(lines)
        
        # 按分号分割
        statements = content.split(';')
        return [s.strip() for s in statements if s.strip()]
    
    def create_all_databases(self):
        """创建所有数据库"""
        schema_files = [f for f in os.listdir(self.schema_dir) if f.endswith('_schema.sql')]
        
        logger.info(f"找到 {len(schema_files)} 个schema文件")
        
        success_count = 0
        for schema_file in schema_files:
            db_name = schema_file.replace('_schema.sql', '')
            if self.create_database(db_name):
                success_count += 1
        
        logger.info(f"\n完成！成功创建 {success_count}/{len(schema_files)} 个数据库")
    
    def verify_database(self, db_name: str):
        """验证数据库结构"""
        db_file = os.path.join(self.db_dir, f"{db_name}.duckdb")
        
        if not os.path.exists(db_file):
            logger.error(f"数据库文件不存在: {db_file}")
            return
        
        logger.info(f"\n验证数据库: {db_name}")
        
        try:
            con = duckdb.connect(db_file, read_only=True)
            
            # 获取所有表
            tables = con.execute("""
                SELECT table_name 
                FROM information_schema.tables 
                WHERE table_schema='main'
                ORDER BY table_name
            """).fetchall()
            
            logger.info(f"  表数量: {len(tables)}")
            
            # 显示前5张表的结构
            for i, (table_name,) in enumerate(tables[:5]):
                columns = con.execute(f"""
                    SELECT column_name, data_type 
                    FROM information_schema.columns 
                    WHERE table_name='{table_name}'
                """).fetchall()
                
                logger.info(f"\n  表 {i+1}: {table_name}")
                logger.info(f"    字段数: {len(columns)}")
                for col_name, col_type in columns[:3]:
                    logger.info(f"      - {col_name}: {col_type}")
            
            if len(tables) > 5:
                logger.info(f"\n  ... 还有 {len(tables) - 5} 张表")
            
            con.close()
            
        except Exception as e:
            logger.error(f"验证失败: {str(e)}")


def main():
    """主函数"""
    creator = DatabaseCreator()
    
    # 创建所有数据库
    creator.create_all_databases()
    
    # 验证几个主要数据库
    logger.info("\n" + "="*60)
    logger.info("验证数据库结构")
    logger.info("="*60)
    
    for db_name in ['stock', 'index', 'fund_public']:
        creator.verify_database(db_name)


if __name__ == '__main__':
    main()
