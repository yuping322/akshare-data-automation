#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
导入管理器
管理批量数据导入流程，生成导入报告
"""

import os
import json
import logging
from datetime import datetime
from pathlib import Path
from typing import Dict, List
import duckdb

from data_importer import DataImporter

logging.basicConfig(level=logging.INFO, format='[%(asctime)s] %(levelname)s: %(message)s')
logger = logging.getLogger(__name__)


class ImportManager:
    """导入管理器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        report_dir: str = "reports"
    ):
        """
        初始化导入管理器
        
        Args:
            db_dir: 数据库目录
            report_dir: 报告目录
        """
        self.db_dir = Path(db_dir)
        self.report_dir = Path(report_dir)
        self.report_dir.mkdir(exist_ok=True)
        
        self.importer = DataImporter(db_dir=db_dir)
        
        # 导入历史
        self.import_history = []
    
    def run_import(
        self,
        mode: str = 'all',
        frequency: str = None,
        force: bool = False,
        test: bool = False
    ) -> Dict:
        """
        执行导入
        
        Args:
            mode: 导入模式 ('all', 'frequency')
            frequency: 数据频率（mode='frequency'时使用）
            force: 是否强制导入
            test: 是否测试模式
        
        Returns:
            导入统计信息
        """
        start_time = datetime.now()
        
        logger.info(f"\n{'='*60}")
        logger.info(f"导入管理器启动")
        logger.info(f"时间: {start_time.strftime('%Y-%m-%d %H:%M:%S')}")
        logger.info(f"模式: {mode}")
        if frequency:
            logger.info(f"频率: {frequency}")
        logger.info(f"强制导入: {force}")
        logger.info(f"测试模式: {test}")
        logger.info(f"{'='*60}\n")
        
        # 执行导入
        if mode == 'all':
            if test:
                stats = self.importer.import_all(force=force, limit_per_frequency=5)
            else:
                stats = self.importer.import_all(force=force)
        elif mode == 'frequency' and frequency:
            if test:
                stats = self.importer.import_by_frequency(frequency, force=force, limit=5)
            else:
                stats = self.importer.import_by_frequency(frequency, force=force)
        else:
            logger.error("无效的导入模式")
            return {}
        
        end_time = datetime.now()
        duration = (end_time - start_time).total_seconds()
        
        # 记录导入历史
        import_record = {
            'start_time': start_time.isoformat(),
            'end_time': end_time.isoformat(),
            'duration_seconds': duration,
            'mode': mode,
            'frequency': frequency,
            'force': force,
            'test': test,
            'stats': stats
        }
        self.import_history.append(import_record)
        
        # 生成报告
        self._generate_report(import_record)
        
        # 验证数据库
        self._verify_databases()
        
        logger.info(f"\n{'='*60}")
        logger.info(f"导入完成，耗时 {duration:.2f} 秒")
        logger.info(f"{'='*60}\n")
        
        return stats
    
    def _generate_report(self, import_record: Dict):
        """生成导入报告"""
        timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        report_file = self.report_dir / f"import_report_{timestamp}.md"
        
        with open(report_file, 'w', encoding='utf-8') as f:
            f.write("# 数据导入报告\n\n")
            
            # 基本信息
            f.write("## 基本信息\n\n")
            f.write(f"- 开始时间: {import_record['start_time']}\n")
            f.write(f"- 结束时间: {import_record['end_time']}\n")
            f.write(f"- 耗时: {import_record['duration_seconds']:.2f} 秒\n")
            f.write(f"- 模式: {import_record['mode']}\n")
            if import_record['frequency']:
                f.write(f"- 频率: {import_record['frequency']}\n")
            f.write(f"- 强制导入: {import_record['force']}\n")
            f.write(f"- 测试模式: {import_record['test']}\n\n")
            
            # 统计信息
            stats = import_record['stats']
            f.write("## 统计信息\n\n")
            f.write(f"- 总文件数: {stats['total_files']}\n")
            f.write(f"- 成功: {stats['success']}\n")
            f.write(f"- 失败: {stats['failed']}\n")
            f.write(f"- 跳过: {stats['skipped']}\n")
            f.write(f"- 总行数: {stats['total_rows']}\n\n")
            
            # 成功率
            if stats['total_files'] > 0:
                success_rate = stats['success'] / stats['total_files'] * 100
                f.write(f"- 成功率: {success_rate:.2f}%\n\n")
            
            # 性能指标
            if stats['total_rows'] > 0 and import_record['duration_seconds'] > 0:
                rows_per_second = stats['total_rows'] / import_record['duration_seconds']
                f.write("## 性能指标\n\n")
                f.write(f"- 导入速度: {rows_per_second:.2f} 行/秒\n\n")
        
        logger.info(f"导入报告已生成: {report_file}")
    
    def _verify_databases(self):
        """验证数据库状态"""
        logger.info(f"\n{'='*60}")
        logger.info("验证数据库状态")
        logger.info(f"{'='*60}\n")
        
        databases = [
            'stock', 'index', 'fund_public', 'fund_private',
            'bond', 'futures', 'macro', 'qdii'
        ]
        
        db_stats = []
        
        for db_name in databases:
            db_path = self.db_dir / f"{db_name}.duckdb"
            
            if not db_path.exists():
                logger.warning(f"数据库不存在: {db_name}")
                continue
            
            try:
                con = duckdb.connect(str(db_path), read_only=True)
                
                # 获取所有表
                tables = con.execute(
                    "SELECT table_name FROM information_schema.tables WHERE table_schema='main'"
                ).fetchall()
                
                total_tables = len(tables)
                total_rows = 0
                non_empty_tables = 0
                
                for (table_name,) in tables:
                    try:
                        result = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()
                        row_count = result[0] if result else 0
                        total_rows += row_count
                        if row_count > 0:
                            non_empty_tables += 1
                    except:
                        pass
                
                con.close()
                
                db_stat = {
                    'database': db_name,
                    'total_tables': total_tables,
                    'non_empty_tables': non_empty_tables,
                    'total_rows': total_rows
                }
                db_stats.append(db_stat)
                
                logger.info(f"{db_name:15s}: {non_empty_tables:3d}/{total_tables:3d} 表有数据, 共 {total_rows:,} 行")
                
            except Exception as e:
                logger.error(f"验证数据库 {db_name} 失败: {e}")
        
        # 保存验证报告
        timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        verify_file = self.report_dir / f"database_status_{timestamp}.json"
        
        with open(verify_file, 'w', encoding='utf-8') as f:
            json.dump(db_stats, f, indent=2, ensure_ascii=False)
        
        logger.info(f"\n数据库状态已保存: {verify_file}")
    
    def get_import_summary(self) -> Dict:
        """获取导入摘要"""
        if not self.import_history:
            return {}
        
        total_files = sum(record['stats']['total_files'] for record in self.import_history)
        total_success = sum(record['stats']['success'] for record in self.import_history)
        total_failed = sum(record['stats']['failed'] for record in self.import_history)
        total_skipped = sum(record['stats']['skipped'] for record in self.import_history)
        total_rows = sum(record['stats']['total_rows'] for record in self.import_history)
        total_duration = sum(record['duration_seconds'] for record in self.import_history)
        
        return {
            'total_imports': len(self.import_history),
            'total_files': total_files,
            'total_success': total_success,
            'total_failed': total_failed,
            'total_skipped': total_skipped,
            'total_rows': total_rows,
            'total_duration': total_duration
        }


def main():
    """主程序"""
    import argparse
    
    parser = argparse.ArgumentParser(description='导入管理器')
    parser.add_argument('--mode', type=str, default='all', choices=['all', 'frequency'],
                       help='导入模式')
    parser.add_argument('--frequency', type=str,
                       choices=['static', 'yearly', 'quarterly', 'monthly', 'weekly', 'daily', 'realtime'],
                       help='数据频率')
    parser.add_argument('--force', action='store_true', help='强制导入（覆盖已有数据）')
    parser.add_argument('--test', action='store_true', help='测试模式（每个频率导入5个）')
    
    args = parser.parse_args()
    
    # 验证参数
    if args.mode == 'frequency' and not args.frequency:
        parser.error("--mode frequency 需要指定 --frequency")
    
    # 创建导入管理器
    manager = ImportManager()
    
    # 执行导入
    manager.run_import(
        mode=args.mode,
        frequency=args.frequency,
        force=args.force,
        test=args.test
    )
    
    # 打印摘要
    summary = manager.get_import_summary()
    if summary:
        logger.info(f"\n{'='*60}")
        logger.info("导入摘要")
        logger.info(f"{'='*60}")
        logger.info(f"总导入次数: {summary['total_imports']}")
        logger.info(f"总文件数: {summary['total_files']}")
        logger.info(f"成功: {summary['total_success']}")
        logger.info(f"失败: {summary['total_failed']}")
        logger.info(f"跳过: {summary['total_skipped']}")
        logger.info(f"总行数: {summary['total_rows']:,}")
        logger.info(f"总耗时: {summary['total_duration']:.2f} 秒")


if __name__ == '__main__':
    main()
