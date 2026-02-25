#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
数据导入器
批量导入已下载的CSV数据到DuckDB数据库
"""

import os
import json
import logging
from pathlib import Path
from typing import Dict, Optional, List
import pandas as pd
import duckdb

from field_mapper import FieldMapper
from data_cleaner import DataCleaner

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class DataImporter:
    """数据导入器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        data_dir: str = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data",
        config_path: str = "config/interface_file_mapping.json"
    ):
        """
        初始化数据导入器
        
        Args:
            db_dir: 数据库目录
            data_dir: 数据文件目录
            config_path: 接口映射配置文件路径
        """
        self.db_dir = Path(db_dir)
        self.data_dir = Path(data_dir)
        self.config_path = Path(config_path)
        
        # 初始化字段映射器和数据清洗器
        self.field_mapper = FieldMapper()
        self.data_cleaner = DataCleaner()
        
        # 加载接口映射配置
        self.interface_mapping = self._load_interface_mapping()
        
        # 统计信息
        self.stats = {
            'total_files': 0,
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'total_rows': 0
        }
    
    def _load_interface_mapping(self) -> Dict:
        """加载接口映射配置"""
        try:
            with open(self.config_path, 'r', encoding='utf-8') as f:
                return json.load(f)
        except Exception as e:
            logger.error(f"加载接口映射配置失败: {e}")
            return {}
    
    def _get_database_path(self, database_name: str) -> Path:
        """获取数据库文件路径"""
        return self.db_dir / f"{database_name}.duckdb"
    
    def _normalize_column_name(self, col_name: str) -> str:
        """
        标准化列名，处理特殊字符
        
        Args:
            col_name: 原始列名
        
        Returns:
            标准化后的列名
        """
        # 替换特殊字符
        normalized = col_name
        normalized = normalized.replace('/', '_')
        normalized = normalized.replace('(', '_')
        normalized = normalized.replace(')', '_')
        normalized = normalized.replace('（', '_')
        normalized = normalized.replace('）', '_')
        normalized = normalized.replace(' ', '_')
        normalized = normalized.replace('-', '_')
        
        # 移除连续的下划线
        while '__' in normalized:
            normalized = normalized.replace('__', '_')
        
        # 移除首尾的下划线
        normalized = normalized.strip('_')
        
        return normalized
    
    def _read_csv_file(self, file_path: Path) -> Optional[pd.DataFrame]:
        """
        读取CSV文件
        
        Args:
            file_path: CSV文件路径
        
        Returns:
            DataFrame或None
        """
        try:
            # 尝试不同的编码
            encodings = ['utf-8', 'gbk', 'gb18030', 'latin1']
            
            for encoding in encodings:
                try:
                    df = pd.read_csv(file_path, encoding=encoding)
                    logger.debug(f"成功读取文件 {file_path.name} (编码: {encoding})")
                    return df
                except UnicodeDecodeError:
                    continue
            
            logger.error(f"无法读取文件 {file_path.name}: 所有编码都失败")
            return None
            
        except Exception as e:
            logger.error(f"读取文件 {file_path.name} 失败: {e}")
            return None
    
    def import_interface(
        self,
        interface_name: str,
        force: bool = False
    ) -> bool:
        """
        导入单个接口数据
        
        Args:
            interface_name: 接口名称
            force: 是否强制导入（覆盖已有数据）
        
        Returns:
            是否成功
        """
        # 获取接口配置
        if interface_name not in self.interface_mapping:
            logger.warning(f"接口 {interface_name} 不在映射配置中")
            self.stats['skipped'] += 1
            return False
        
        config = self.interface_mapping[interface_name]
        database_name = config.get('database', 'unknown')
        table_name = config.get('table', interface_name)
        file_path = self.data_dir.parent / config['file_path']
        
        # 检查数据库
        if database_name == 'unknown':
            logger.warning(f"接口 {interface_name} 的数据库未知，跳过")
            self.stats['skipped'] += 1
            return False
        
        # 检查文件是否存在
        if not file_path.exists():
            logger.warning(f"数据文件不存在: {file_path}")
            self.stats['skipped'] += 1
            return False
        
        logger.info(f"开始导入: {interface_name} -> {database_name}.{table_name}")
        
        try:
            # 1. 读取CSV文件
            df = self._read_csv_file(file_path)
            if df is None or df.empty:
                logger.warning(f"文件为空或读取失败: {file_path.name}")
                self.stats['skipped'] += 1
                return False
            
            original_rows = len(df)
            logger.info(f"  读取 {original_rows} 行数据")
            
            # 1.5 标准化列名（处理特殊字符）
            df.columns = [self._normalize_column_name(col) for col in df.columns]
            
            # 2. 连接数据库，获取表结构
            db_path = self._get_database_path(database_name)
            con = duckdb.connect(str(db_path))
            
            # 3. 检查表是否存在
            try:
                result = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()
                existing_rows = result[0] if result else 0
                
                if existing_rows > 0 and not force:
                    logger.info(f"  表 {table_name} 已有 {existing_rows} 行数据，跳过导入（使用 --force 强制导入）")
                    con.close()
                    self.stats['skipped'] += 1
                    return False
                
                if existing_rows > 0 and force:
                    logger.info(f"  清空表 {table_name} (原有 {existing_rows} 行)")
                    con.execute(f"DELETE FROM {table_name}")
            except:
                # 表不存在或其他错误
                logger.error(f"  表 {table_name} 不存在或无法访问")
                con.close()
                self.stats['failed'] += 1
                return False
            
            # 4. 获取表的列名
            table_info = con.execute(f"DESCRIBE {table_name}").fetchall()
            db_columns = [col[0] for col in table_info]
            
            # 5. 字段映射（只在需要时）
            # 检查CSV列名是否已经和数据库匹配
            csv_columns = df.columns.tolist()
            columns_match = set(csv_columns) & set(db_columns)
            
            if len(columns_match) < len(csv_columns) * 0.5:  # 如果匹配度低于50%，尝试映射
                logger.debug(f"  列名匹配度低，尝试字段映射")
                df = self.field_mapper.map_columns(df, interface_name)
                
                # 6. 获取字段类型并清洗
                field_types = {}
                for col in df.columns:
                    field_types[col] = self.field_mapper.get_field_type(col)
                
                # 7. 数据清洗
                df = self.data_cleaner.clean_dataframe(df, field_types)
            else:
                logger.debug(f"  列名已匹配，跳过字段映射")
            
            # 8. 删除全为空的行
            df = df.dropna(how='all')
            cleaned_rows = len(df)
            
            if cleaned_rows == 0:
                logger.warning(f"清洗后数据为空: {interface_name}")
                con.close()
                self.stats['skipped'] += 1
                return False
            
            logger.info(f"  清洗后 {cleaned_rows} 行数据 (删除 {original_rows - cleaned_rows} 行)")
            
            # 9. 只选择表中存在的列
            common_columns = [col for col in df.columns if col in db_columns]
            
            if len(common_columns) == 0:
                logger.warning(f"  没有匹配的列，跳过导入")
                con.close()
                self.stats['skipped'] += 1
                return False
            
            if len(common_columns) < len(df.columns):
                missing_cols = [col for col in df.columns if col not in db_columns]
                logger.warning(f"  CSV中有 {len(missing_cols)} 列不在表中: {missing_cols[:3]}")
            
            if len(common_columns) < len(db_columns):
                extra_cols = [col for col in db_columns if col not in df.columns]
                logger.warning(f"  表中有 {len(extra_cols)} 列不在CSV中: {extra_cols[:3]}")
            
            # 10. 只导入匹配的列
            df_to_import = df[common_columns]
            
            # 11. 导入数据
            con.execute(f"INSERT INTO {table_name} SELECT * FROM df_to_import")
            con.close()
            
            logger.info(f"  ✅ 成功导入 {cleaned_rows} 行到 {database_name}.{table_name}")
            
            self.stats['success'] += 1
            self.stats['total_rows'] += cleaned_rows
            return True
            
        except Exception as e:
            logger.error(f"  ❌ 导入失败: {e}")
            self.stats['failed'] += 1
            return False
    
    def import_by_frequency(
        self,
        frequency: str,
        force: bool = False,
        limit: Optional[int] = None
    ) -> Dict:
        """
        按频率批量导入数据
        
        Args:
            frequency: 数据频率 (static/yearly/quarterly/monthly/weekly/daily/realtime)
            force: 是否强制导入
            limit: 限制导入数量（用于测试）
        
        Returns:
            导入统计信息
        """
        logger.info(f"\n{'='*60}")
        logger.info(f"开始导入 {frequency} 数据")
        logger.info(f"{'='*60}")
        
        # 筛选该频率的接口
        interfaces = [
            name for name, config in self.interface_mapping.items()
            if config.get('frequency') == frequency
        ]
        
        if limit:
            interfaces = interfaces[:limit]
        
        logger.info(f"找到 {len(interfaces)} 个 {frequency} 接口")
        
        # 重置统计
        self.stats = {
            'total_files': len(interfaces),
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'total_rows': 0
        }
        
        # 逐个导入
        for i, interface_name in enumerate(interfaces, 1):
            logger.info(f"\n[{i}/{len(interfaces)}] {interface_name}")
            self.import_interface(interface_name, force=force)
        
        # 打印统计
        logger.info(f"\n{'='*60}")
        logger.info(f"{frequency} 数据导入完成")
        logger.info(f"{'='*60}")
        logger.info(f"总文件数: {self.stats['total_files']}")
        logger.info(f"成功: {self.stats['success']}")
        logger.info(f"失败: {self.stats['failed']}")
        logger.info(f"跳过: {self.stats['skipped']}")
        logger.info(f"总行数: {self.stats['total_rows']}")
        
        return self.stats.copy()
    
    def import_all(
        self,
        force: bool = False,
        limit_per_frequency: Optional[int] = None
    ) -> Dict:
        """
        导入所有数据
        
        Args:
            force: 是否强制导入
            limit_per_frequency: 每个频率限制导入数量（用于测试）
        
        Returns:
            总体统计信息
        """
        frequencies = ['static', 'yearly', 'quarterly', 'monthly', 'weekly', 'daily', 'realtime']
        
        total_stats = {
            'total_files': 0,
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'total_rows': 0
        }
        
        for frequency in frequencies:
            stats = self.import_by_frequency(frequency, force=force, limit=limit_per_frequency)
            
            total_stats['total_files'] += stats['total_files']
            total_stats['success'] += stats['success']
            total_stats['failed'] += stats['failed']
            total_stats['skipped'] += stats['skipped']
            total_stats['total_rows'] += stats['total_rows']
        
        # 打印总体统计
        logger.info(f"\n{'='*60}")
        logger.info(f"全部数据导入完成")
        logger.info(f"{'='*60}")
        logger.info(f"总文件数: {total_stats['total_files']}")
        logger.info(f"成功: {total_stats['success']}")
        logger.info(f"失败: {total_stats['failed']}")
        logger.info(f"跳过: {total_stats['skipped']}")
        logger.info(f"总行数: {total_stats['total_rows']}")
        
        return total_stats


def main():
    """测试数据导入器"""
    import argparse
    
    parser = argparse.ArgumentParser(description='数据导入器')
    parser.add_argument('--frequency', type=str, help='数据频率')
    parser.add_argument('--interface', type=str, help='接口名称')
    parser.add_argument('--all', action='store_true', help='导入所有数据')
    parser.add_argument('--force', action='store_true', help='强制导入（覆盖已有数据）')
    parser.add_argument('--limit', type=int, help='限制导入数量（测试用）')
    parser.add_argument('--test', action='store_true', help='测试模式（每个频率导入5个）')
    
    args = parser.parse_args()
    
    importer = DataImporter()
    
    if args.test:
        # 测试模式：每个频率导入5个
        logger.info("测试模式：每个频率导入5个接口")
        importer.import_all(force=args.force, limit_per_frequency=5)
    elif args.all:
        # 导入所有数据
        importer.import_all(force=args.force, limit_per_frequency=args.limit)
    elif args.frequency:
        # 按频率导入
        importer.import_by_frequency(args.frequency, force=args.force, limit=args.limit)
    elif args.interface:
        # 导入单个接口
        importer.import_interface(args.interface, force=args.force)
    else:
        parser.print_help()


if __name__ == '__main__':
    main()
