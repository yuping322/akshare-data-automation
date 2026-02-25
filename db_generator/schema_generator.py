#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
SQL表结构生成器
根据接口定义生成DuckDB的CREATE TABLE语句
"""

import os
import re
from typing import Dict, List
import logging
from config_parser import ConfigParser

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class SchemaGenerator:
    """SQL表结构生成器"""
    
    # 类型映射表
    TYPE_MAPPING = {
        'int64': 'BIGINT',
        'int32': 'INTEGER',
        'int': 'INTEGER',
        'float64': 'DOUBLE',
        'float32': 'FLOAT',
        'float': 'DOUBLE',
        'object': 'VARCHAR',
        'str': 'VARCHAR',
        'string': 'VARCHAR',
        'bool': 'BOOLEAN',
        'datetime': 'TIMESTAMP',
        'date': 'DATE'
    }
    
    def __init__(self, output_dir: str = "/Users/yuping/Downloads/ossdata/db_generator/schemas"):
        self.output_dir = output_dir
        os.makedirs(output_dir, exist_ok=True)
    
    def map_type(self, akshare_type: str) -> str:
        """将AKShare类型映射到DuckDB类型"""
        akshare_type = akshare_type.lower().strip()
        return self.TYPE_MAPPING.get(akshare_type, 'VARCHAR')
    
    def sanitize_column_name(self, name: str) -> str:
        """清理列名，转换为合法的SQL标识符"""
        # 移除特殊字符，保留中文、字母、数字、下划线
        name = re.sub(r'[^\w\u4e00-\u9fff]', '_', name)
        # 如果以数字开头，添加前缀
        if name and name[0].isdigit():
            name = 'col_' + name
        return name or 'unknown_column'
    
    def generate_table_schema(self, interface: Dict) -> str:
        """为单个接口生成CREATE TABLE语句"""
        table_name = interface['name']
        params = interface['output_params']
        
        if not params:
            return ""
        
        # 生成列定义
        columns = []
        for param in params:
            col_name = self.sanitize_column_name(param['name'])
            col_type = self.map_type(param['type'])
            col_comment = param.get('description', '').replace("'", "''")
            
            columns.append(f"    {col_name} {col_type}")
        
        columns_str = ',\n'.join(columns)
        
        # 生成CREATE TABLE语句
        sql = f"""-- 接口: {interface['name']}
-- 描述: {interface['description']}
-- 目标地址: {interface['target_url']}

CREATE TABLE IF NOT EXISTS {table_name} (
{columns_str}
);

"""
        return sql
    
    def generate_db_schema(self, db_name: str, interfaces: List[Dict]) -> str:
        """为整个数据库生成所有表的CREATE TABLE语句"""
        import datetime
        current_time = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        sql_parts = [f"""-- ============================================
-- 数据库: {db_name}
-- 生成时间: {current_time}
-- 接口数量: {len(interfaces)}
-- ============================================

"""]
        
        for interface in interfaces:
            table_sql = self.generate_table_schema(interface)
            if table_sql:
                sql_parts.append(table_sql)
        
        return '\n'.join(sql_parts)
    
    def generate_all_schemas(self, interfaces_dict: Dict[str, List[Dict]]):
        """生成所有数据库的表结构SQL文件"""
        for db_name, interfaces in interfaces_dict.items():
            logger.info(f"生成 {db_name} 数据库的表结构...")
            
            sql_content = self.generate_db_schema(db_name, interfaces)
            output_file = os.path.join(self.output_dir, f"{db_name}_schema.sql")
            
            with open(output_file, 'w', encoding='utf-8') as f:
                f.write(sql_content)
            
            logger.info(f"  已生成: {output_file}")
            logger.info(f"  包含 {len(interfaces)} 张表")


def main():
    """主函数"""
    # 解析配置文件
    logger.info("开始解析配置文件...")
    parser = ConfigParser()
    interfaces = parser.parse_all_configs()
    
    # 生成SQL表结构
    logger.info("\n开始生成SQL表结构...")
    generator = SchemaGenerator()
    generator.generate_all_schemas(interfaces)
    
    logger.info("\n完成！所有SQL文件已生成到: /Users/yuping/Downloads/ossdata/db_generator/schemas/")


if __name__ == '__main__':
    main()
