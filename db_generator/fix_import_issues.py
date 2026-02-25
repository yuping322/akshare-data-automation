#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
自动修复导入问题
"""

import json
import logging
from pathlib import Path
import duckdb
import pandas as pd

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class ImportFixer:
    """导入问题修复器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        config_path: str = "config/interface_file_mapping.json",
        diagnostics_path: str = "reports/import_diagnostics.json"
    ):
        self.db_dir = Path(db_dir)
        self.config_path = Path(config_path)
        self.diagnostics_path = Path(diagnostics_path)
        
        # 加载配置和诊断结果
        with open(self.config_path, 'r', encoding='utf-8') as f:
            self.interface_mapping = json.load(f)
        
        with open(self.diagnostics_path, 'r', encoding='utf-8') as f:
            self.diagnostics = json.load(f)
        
        # 获取所有数据库的表列表
        self.db_tables = self._get_all_tables()
    
    def _get_all_tables(self) -> dict:
        """获取所有数据库的表列表"""
        databases = ['stock', 'index', 'fund_public', 'fund_private', 'bond', 'futures', 'macro', 'qdii']
        db_tables = {}
        
        for db_name in databases:
            db_path = self.db_dir / f"{db_name}.duckdb"
            if not db_path.exists():
                continue
            
            try:
                con = duckdb.connect(str(db_path), read_only=True)
                tables = con.execute(
                    "SELECT table_name FROM information_schema.tables WHERE table_schema='main'"
                ).fetchall()
                db_tables[db_name] = [t[0] for t in tables]
                con.close()
            except Exception as e:
                logger.error(f"读取数据库 {db_name} 失败: {e}")
        
        return db_tables
    
    def fix_table_not_found(self):
        """修复表不存在问题"""
        logger.info("\n修复表不存在问题...")
        
        fixed_count = 0
        for item in self.diagnostics['table_not_found']:
            interface = item['interface']
            database = item['database']
            expected_table = item['table']
            
            # 在数据库中查找相似的表名
            if database in self.db_tables:
                tables = self.db_tables[database]
                
                # 精确匹配（忽略大小写）
                exact_match = [t for t in tables if t.lower() == interface.lower()]
                if exact_match:
                    new_table = exact_match[0]
                    logger.info(f"  {interface}: {expected_table} -> {new_table}")
                    self.interface_mapping[interface]['table'] = new_table
                    fixed_count += 1
                    continue
                
                # 模糊匹配
                fuzzy_match = [t for t in tables if interface.lower() in t.lower() or t.lower() in interface.lower()]
                if fuzzy_match:
                    new_table = fuzzy_match[0]
                    logger.info(f"  {interface}: {expected_table} -> {new_table} (模糊匹配)")
                    self.interface_mapping[interface]['table'] = new_table
                    fixed_count += 1
                    continue
            
            logger.warning(f"  {interface}: 未找到匹配的表")
        
        logger.info(f"修复了 {fixed_count} 个表名问题")
        return fixed_count
    
    def fix_database_unknown(self):
        """修复数据库未知问题"""
        logger.info("\n修复数据库未知问题...")
        
        fixed_count = 0
        for item in self.diagnostics['database_unknown']:
            interface = item['interface']
            
            # 根据接口名称前缀判断数据库
            if interface.startswith('stock_'):
                db = 'stock'
            elif interface.startswith('index_'):
                db = 'index'
            elif interface.startswith('fund_'):
                # 需要进一步判断是公募还是私募
                if 'etf' in interface.lower() or 'open' in interface.lower():
                    db = 'fund_public'
                else:
                    db = 'fund_public'  # 默认公募
            elif interface.startswith('bond_'):
                db = 'bond'
            elif interface.startswith('futures_') or interface.startswith('option_'):
                db = 'futures'
            elif interface.startswith('macro_'):
                db = 'macro'
            elif interface.startswith('amac_'):
                # AMAC相关，判断是基金还是管理人
                if 'fund' in interface.lower():
                    db = 'fund_public'
                elif 'manager' in interface.lower():
                    db = 'fund_private'  # 管理人信息放私募
                else:
                    db = 'fund_public'
            else:
                # 其他情况，尝试在所有数据库中查找
                found = False
                for db_name, tables in self.db_tables.items():
                    if interface in tables:
                        db = db_name
                        found = True
                        break
                
                if not found:
                    logger.warning(f"  {interface}: 无法判断数据库，跳过")
                    continue
            
            logger.info(f"  {interface}: unknown -> {db}")
            self.interface_mapping[interface]['database'] = db
            fixed_count += 1
        
        logger.info(f"修复了 {fixed_count} 个数据库未知问题")
        return fixed_count
    
    def fix_column_mismatch(self):
        """修复列不匹配问题"""
        logger.info("\n修复列不匹配问题...")
        
        # 这个问题比较复杂，需要手动处理
        # 这里只记录详细信息
        for item in self.diagnostics['column_mismatch']:
            interface = item['interface']
            database = item['database']
            table = item['table']
            
            logger.info(f"\n  {interface}:")
            logger.info(f"    数据库: {database}.{table}")
            logger.info(f"    CSV列数: {item['details']['csv_column_count']}")
            logger.info(f"    DB列数: {item['details']['db_column_count']}")
            
            if 'csv_only' in item['details'] and item['details']['csv_only']:
                logger.info(f"    CSV多出: {item['details']['csv_only']}")
            if 'db_only' in item['details'] and item['details']['db_only']:
                logger.info(f"    DB多出: {item['details']['db_only']}")
            
            # 对于列不匹配，我们可以在导入时动态处理
            logger.info(f"    建议: 在导入时只选择匹配的列")
        
        logger.info("\n列不匹配问题需要在导入器中动态处理")
        return 0
    
    def save_fixed_config(self):
        """保存修复后的配置"""
        backup_path = self.config_path.with_suffix('.json.backup')
        
        # 备份原配置
        with open(self.config_path, 'r', encoding='utf-8') as f:
            original = f.read()
        with open(backup_path, 'w', encoding='utf-8') as f:
            f.write(original)
        
        logger.info(f"\n原配置已备份到: {backup_path}")
        
        # 保存新配置
        with open(self.config_path, 'w', encoding='utf-8') as f:
            json.dump(self.interface_mapping, f, indent=2, ensure_ascii=False)
        
        logger.info(f"新配置已保存到: {self.config_path}")
    
    def run_fixes(self):
        """运行所有修复"""
        logger.info("="*60)
        logger.info("开始修复导入问题")
        logger.info("="*60)
        
        total_fixed = 0
        
        # 1. 修复数据库未知
        total_fixed += self.fix_database_unknown()
        
        # 2. 修复表不存在
        total_fixed += self.fix_table_not_found()
        
        # 3. 修复列不匹配（记录信息）
        self.fix_column_mismatch()
        
        # 保存配置
        if total_fixed > 0:
            self.save_fixed_config()
        
        logger.info(f"\n{'='*60}")
        logger.info(f"修复完成，共修复 {total_fixed} 个问题")
        logger.info(f"{'='*60}")
        
        return total_fixed


def main():
    """主程序"""
    fixer = ImportFixer()
    fixer.run_fixes()


if __name__ == '__main__':
    main()
