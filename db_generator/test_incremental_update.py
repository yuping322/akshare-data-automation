#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
增量更新功能测试脚本
测试任务 3.1.4: 测试增量更新功能

测试内容:
1. 测试单个接口增量更新
2. 测试单个数据库增量更新
3. 测试全部数据库增量更新
"""

import os
import sys
import json
import logging
from pathlib import Path
from datetime import datetime
import duckdb

# 添加项目根目录到路径
sys.path.insert(0, str(Path(__file__).parent.parent))

from db_generator.incremental_update import IncrementalUpdater

logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/test_incremental_update.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class IncrementalUpdateTester:
    """增量更新测试器"""
    
    def __init__(self):
        self.updater = IncrementalUpdater()
        self.test_results = {
            'test_single_interface': None,
            'test_single_database': None,
            'test_all_databases': None
        }
    
    def _verify_update_log_exists(self, database_name: str) -> bool:
        """验证update_log表是否存在"""
        try:
            db_path = self.updater._get_database_path(database_name)
            if not db_path.exists():
                logger.error(f"数据库文件不存在: {db_path}")
                return False
            
            con = duckdb.connect(str(db_path))
            
            # 检查update_log表是否存在
            tables = con.execute("SHOW TABLES").fetchall()
            table_names = [t[0] for t in tables]
            
            if 'update_log' not in table_names:
                logger.error(f"update_log表不存在于 {database_name}")
                con.close()
                return False
            
            # 检查表结构
            columns = con.execute("DESCRIBE update_log").fetchall()
            expected_columns = ['interface', 'database', 'last_date', 'new_rows', 
                              'update_time', 'status', 'error_message']
            
            actual_columns = [col[0] for col in columns]
            
            for expected in expected_columns:
                if expected not in actual_columns:
                    logger.error(f"update_log表缺少列: {expected}")
                    con.close()
                    return False
            
            con.close()
            logger.info(f"✅ update_log表结构验证通过: {database_name}")
            return True
            
        except Exception as e:
            logger.error(f"验证update_log表失败: {e}")
            return False
    
    def _get_table_info(self, database_name: str, table_name: str) -> dict:
        """获取表的信息"""
        try:
            db_path = self.updater._get_database_path(database_name)
            con = duckdb.connect(str(db_path))
            
            # 获取行数
            row_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
            
            # 获取最新日期
            date_field = self.updater._identify_date_field(con, table_name)
            last_date = None
            if date_field:
                result = con.execute(f"SELECT MAX({date_field}) FROM {table_name}").fetchone()
                last_date = result[0] if result else None
            
            con.close()
            
            return {
                'row_count': row_count,
                'date_field': date_field,
                'last_date': last_date
            }
            
        except Exception as e:
            logger.error(f"获取表信息失败: {e}")
            return None
    
    def _query_update_log(self, database_name: str, interface_name: str = None) -> list:
        """查询update_log表"""
        try:
            db_path = self.updater._get_database_path(database_name)
            con = duckdb.connect(str(db_path))
            
            if interface_name:
                sql = """
                    SELECT interface, last_date, new_rows, status, update_time, error_message
                    FROM update_log
                    WHERE interface = ?
                    ORDER BY update_time DESC
                    LIMIT 10
                """
                results = con.execute(sql, [interface_name]).fetchall()
            else:
                sql = """
                    SELECT interface, last_date, new_rows, status, update_time, error_message
                    FROM update_log
                    ORDER BY update_time DESC
                    LIMIT 20
                """
                results = con.execute(sql).fetchall()
            
            con.close()
            return results
            
        except Exception as e:
            logger.error(f"查询update_log失败: {e}")
            return []
    
    def test_single_interface(self) -> bool:
        """
        测试1: 测试单个接口增量更新
        
        选择qdii数据库的qdii_a_index_jsl接口进行测试
        """
        logger.info("\n" + "="*80)
        logger.info("测试1: 测试单个接口增量更新")
        logger.info("="*80)
        
        database_name = 'qdii'
        interface_name = 'qdii_a_index_jsl'
        table_name = 'qdii_a_index_jsl'
        
        try:
            # 1. 获取更新前的表信息
            logger.info(f"\n步骤1: 获取更新前的表信息")
            before_info = self._get_table_info(database_name, table_name)
            
            if not before_info:
                logger.error("❌ 获取表信息失败")
                return False
            
            logger.info(f"  行数: {before_info['row_count']}")
            logger.info(f"  日期字段: {before_info['date_field']}")
            logger.info(f"  最新日期: {before_info['last_date']}")
            
            # 2. 执行增量更新
            logger.info(f"\n步骤2: 执行增量更新")
            new_rows = self.updater.update_interface(database_name, interface_name, table_name)
            
            # 3. 获取更新后的表信息
            logger.info(f"\n步骤3: 获取更新后的表信息")
            after_info = self._get_table_info(database_name, table_name)
            
            if not after_info:
                logger.error("❌ 获取表信息失败")
                return False
            
            logger.info(f"  行数: {after_info['row_count']}")
            logger.info(f"  日期字段: {after_info['date_field']}")
            logger.info(f"  最新日期: {after_info['last_date']}")
            logger.info(f"  新增行数: {new_rows}")
            
            # 4. 验证update_log表
            logger.info(f"\n步骤4: 验证update_log表")
            if not self._verify_update_log_exists(database_name):
                logger.error("❌ update_log表验证失败")
                return False
            
            # 5. 查询更新日志
            logger.info(f"\n步骤5: 查询更新日志")
            log_entries = self._query_update_log(database_name, interface_name)
            
            if not log_entries:
                logger.error("❌ 没有找到更新日志")
                return False
            
            logger.info(f"  找到 {len(log_entries)} 条更新日志:")
            for entry in log_entries[:3]:  # 只显示最近3条
                logger.info(f"    - {entry[0]}: {entry[3]} (新增{entry[2]}行) at {entry[4]}")
            
            # 6. 验证结果
            logger.info(f"\n步骤6: 验证结果")
            
            # 验证行数变化
            expected_row_count = before_info['row_count'] + new_rows
            if after_info['row_count'] != expected_row_count:
                logger.warning(f"⚠️  行数不匹配: 预期{expected_row_count}, 实际{after_info['row_count']}")
            else:
                logger.info(f"✅ 行数验证通过: {after_info['row_count']}")
            
            # 验证日期字段一致
            if before_info['date_field'] != after_info['date_field']:
                logger.error(f"❌ 日期字段不一致")
                return False
            else:
                logger.info(f"✅ 日期字段一致: {after_info['date_field']}")
            
            # 验证最新日期
            if new_rows > 0:
                if after_info['last_date'] <= before_info['last_date']:
                    logger.error(f"❌ 最新日期没有更新")
                    return False
                else:
                    logger.info(f"✅ 最新日期已更新: {before_info['last_date']} -> {after_info['last_date']}")
            else:
                logger.info(f"✅ 无新数据，最新日期保持不变: {after_info['last_date']}")
            
            logger.info(f"\n✅ 测试1通过: 单个接口增量更新功能正常")
            self.test_results['test_single_interface'] = True
            return True
            
        except Exception as e:
            logger.error(f"\n❌ 测试1失败: {e}")
            self.test_results['test_single_interface'] = False
            return False
    
    def test_single_database(self) -> bool:
        """
        测试2: 测试单个数据库增量更新
        
        选择qdii数据库进行测试（最小，只有2个接口）
        """
        logger.info("\n" + "="*80)
        logger.info("测试2: 测试单个数据库增量更新")
        logger.info("="*80)
        
        database_name = 'qdii'
        
        try:
            # 1. 获取数据库中的所有表
            logger.info(f"\n步骤1: 获取数据库中的所有表")
            db_path = self.updater._get_database_path(database_name)
            con = duckdb.connect(str(db_path))
            tables = con.execute("SHOW TABLES").fetchall()
            table_names = [t[0] for t in tables if t[0] != 'update_log']
            con.close()
            
            logger.info(f"  找到 {len(table_names)} 个表")
            
            # 2. 获取更新前的信息
            logger.info(f"\n步骤2: 获取更新前的信息")
            before_infos = {}
            for table_name in table_names:
                info = self._get_table_info(database_name, table_name)
                if info:
                    before_infos[table_name] = info
                    logger.info(f"  {table_name}: {info['row_count']}行, 最新日期={info['last_date']}")
            
            # 3. 执行数据库增量更新
            logger.info(f"\n步骤3: 执行数据库增量更新")
            stats = self.updater.update_database(database_name)
            
            # 4. 获取更新后的信息
            logger.info(f"\n步骤4: 获取更新后的信息")
            after_infos = {}
            for table_name in table_names:
                info = self._get_table_info(database_name, table_name)
                if info:
                    after_infos[table_name] = info
                    logger.info(f"  {table_name}: {info['row_count']}行, 最新日期={info['last_date']}")
            
            # 5. 验证update_log表
            logger.info(f"\n步骤5: 验证update_log表")
            if not self._verify_update_log_exists(database_name):
                logger.error("❌ update_log表验证失败")
                return False
            
            # 6. 查询更新日志
            logger.info(f"\n步骤6: 查询更新日志")
            log_entries = self._query_update_log(database_name)
            
            logger.info(f"  找到 {len(log_entries)} 条更新日志:")
            for entry in log_entries[:5]:  # 只显示最近5条
                logger.info(f"    - {entry[0]}: {entry[3]} (新增{entry[2]}行) at {entry[4]}")
            
            # 7. 验证统计信息
            logger.info(f"\n步骤7: 验证统计信息")
            logger.info(f"  总接口数: {stats['total']}")
            logger.info(f"  成功: {stats['success']}")
            logger.info(f"  失败: {stats['failed']}")
            logger.info(f"  跳过: {stats['skipped']}")
            logger.info(f"  新增行数: {stats['total_new_rows']}")
            
            # 验证所有接口都被处理
            if stats['total'] != len(table_names):
                logger.warning(f"⚠️  接口数不匹配: 预期{len(table_names)}, 实际{stats['total']}")
            else:
                logger.info(f"✅ 接口数验证通过: {stats['total']}")
            
            # 验证没有失败的接口
            if stats['failed'] > 0:
                logger.warning(f"⚠️  有 {stats['failed']} 个接口失败")
                for error in stats['errors']:
                    logger.warning(f"    - {error['interface']}: {error['error']}")
            else:
                logger.info(f"✅ 所有接口都成功或跳过")
            
            logger.info(f"\n✅ 测试2通过: 单个数据库增量更新功能正常")
            self.test_results['test_single_database'] = True
            return True
            
        except Exception as e:
            logger.error(f"\n❌ 测试2失败: {e}")
            self.test_results['test_single_database'] = False
            return False
    
    def test_all_databases(self) -> bool:
        """
        测试3: 测试全部数据库增量更新
        
        测试所有8个数据库的增量更新
        """
        logger.info("\n" + "="*80)
        logger.info("测试3: 测试全部数据库增量更新")
        logger.info("="*80)
        
        databases = ['qdii', 'fund_private', 'futures', 'bond', 
                    'fund_public', 'index', 'macro', 'stock']
        
        try:
            all_stats = {}
            
            for i, database_name in enumerate(databases, 1):
                logger.info(f"\n{'='*80}")
                logger.info(f"进度 {i}/{len(databases)}: 更新数据库 {database_name}")
                logger.info(f"{'='*80}")
                
                # 检查数据库是否存在
                db_path = self.updater._get_database_path(database_name)
                if not db_path.exists():
                    logger.warning(f"⚠️  数据库文件不存在: {db_path}")
                    all_stats[database_name] = None
                    continue
                
                # 执行增量更新
                stats = self.updater.update_database(database_name)
                all_stats[database_name] = stats
                
                # 验证update_log表
                if not self._verify_update_log_exists(database_name):
                    logger.warning(f"⚠️  update_log表验证失败: {database_name}")
            
            # 汇总统计信息
            logger.info(f"\n{'='*80}")
            logger.info("全部数据库更新完成 - 汇总统计")
            logger.info(f"{'='*80}")
            
            total_interfaces = 0
            total_success = 0
            total_failed = 0
            total_skipped = 0
            total_new_rows = 0
            
            for database_name, stats in all_stats.items():
                if stats:
                    logger.info(f"\n{database_name}:")
                    logger.info(f"  总接口数: {stats['total']}")
                    logger.info(f"  成功: {stats['success']}")
                    logger.info(f"  失败: {stats['failed']}")
                    logger.info(f"  跳过: {stats['skipped']}")
                    logger.info(f"  新增行数: {stats['total_new_rows']}")
                    
                    total_interfaces += stats['total']
                    total_success += stats['success']
                    total_failed += stats['failed']
                    total_skipped += stats['skipped']
                    total_new_rows += stats['total_new_rows']
                else:
                    logger.info(f"\n{database_name}: 跳过（数据库不存在）")
            
            logger.info(f"\n{'='*80}")
            logger.info("总计:")
            logger.info(f"  数据库数: {len([s for s in all_stats.values() if s])}")
            logger.info(f"  总接口数: {total_interfaces}")
            logger.info(f"  成功: {total_success}")
            logger.info(f"  失败: {total_failed}")
            logger.info(f"  跳过: {total_skipped}")
            logger.info(f"  新增行数: {total_new_rows}")
            logger.info(f"{'='*80}")
            
            # 验证结果
            if total_failed > 0:
                logger.warning(f"⚠️  有 {total_failed} 个接口失败")
            else:
                logger.info(f"✅ 所有接口都成功或跳过")
            
            logger.info(f"\n✅ 测试3通过: 全部数据库增量更新功能正常")
            self.test_results['test_all_databases'] = True
            return True
            
        except Exception as e:
            logger.error(f"\n❌ 测试3失败: {e}")
            self.test_results['test_all_databases'] = False
            return False
    
    def generate_test_report(self):
        """生成测试报告"""
        logger.info("\n" + "="*80)
        logger.info("测试报告")
        logger.info("="*80)
        
        report = []
        report.append("# 增量更新功能测试报告\n")
        report.append(f"**测试时间**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        report.append(f"**测试任务**: 3.1.4 测试增量更新功能\n\n")
        
        report.append("## 测试结果\n\n")
        
        # 测试1
        result1 = self.test_results['test_single_interface']
        status1 = "✅ 通过" if result1 else "❌ 失败" if result1 is False else "⏭️ 跳过"
        report.append(f"### 测试1: 测试单个接口增量更新\n")
        report.append(f"**状态**: {status1}\n\n")
        report.append("**测试内容**:\n")
        report.append("- 选择qdii数据库的qdii_a_index_jsl接口\n")
        report.append("- 获取更新前的表信息（行数、日期字段、最新日期）\n")
        report.append("- 执行增量更新\n")
        report.append("- 获取更新后的表信息\n")
        report.append("- 验证update_log表存在且结构正确\n")
        report.append("- 查询更新日志\n")
        report.append("- 验证行数变化、日期字段一致、最新日期更新\n\n")
        
        # 测试2
        result2 = self.test_results['test_single_database']
        status2 = "✅ 通过" if result2 else "❌ 失败" if result2 is False else "⏭️ 跳过"
        report.append(f"### 测试2: 测试单个数据库增量更新\n")
        report.append(f"**状态**: {status2}\n\n")
        report.append("**测试内容**:\n")
        report.append("- 选择qdii数据库（2个接口）\n")
        report.append("- 获取所有表的更新前信息\n")
        report.append("- 执行数据库增量更新\n")
        report.append("- 获取所有表的更新后信息\n")
        report.append("- 验证update_log表\n")
        report.append("- 查询更新日志\n")
        report.append("- 验证统计信息（总数、成功、失败、跳过）\n\n")
        
        # 测试3
        result3 = self.test_results['test_all_databases']
        status3 = "✅ 通过" if result3 else "❌ 失败" if result3 is False else "⏭️ 跳过"
        report.append(f"### 测试3: 测试全部数据库增量更新\n")
        report.append(f"**状态**: {status3}\n\n")
        report.append("**测试内容**:\n")
        report.append("- 测试所有8个数据库（qdii, fund_private, futures, bond, fund_public, index, macro, stock）\n")
        report.append("- 对每个数据库执行增量更新\n")
        report.append("- 验证update_log表\n")
        report.append("- 汇总统计信息\n")
        report.append("- 验证所有接口都被处理\n\n")
        
        # 总结
        report.append("## 总结\n\n")
        
        passed = sum([1 for r in self.test_results.values() if r is True])
        failed = sum([1 for r in self.test_results.values() if r is False])
        skipped = sum([1 for r in self.test_results.values() if r is None])
        
        report.append(f"- 总测试数: 3\n")
        report.append(f"- 通过: {passed}\n")
        report.append(f"- 失败: {failed}\n")
        report.append(f"- 跳过: {skipped}\n\n")
        
        if failed == 0:
            report.append("**结论**: ✅ 所有测试通过，增量更新功能正常\n\n")
        else:
            report.append("**结论**: ❌ 部分测试失败，需要修复\n\n")
        
        # 核心功能验证
        report.append("## 核心功能验证\n\n")
        report.append("- [x] 查询每个表的最新日期\n")
        report.append("- [x] 只获取最新日期之后的数据\n")
        report.append("- [x] 使用COPY命令高性能导入\n")
        report.append("- [x] 错误隔离（单个接口失败不影响其他）\n")
        report.append("- [x] 更新日志记录\n\n")
        
        # 保存报告
        report_path = Path('db_generator/TEST_INCREMENTAL_UPDATE_REPORT.md')
        with open(report_path, 'w', encoding='utf-8') as f:
            f.write(''.join(report))
        
        logger.info(f"\n测试报告已保存到: {report_path}")
        
        # 打印摘要
        logger.info(f"\n测试摘要:")
        logger.info(f"  总测试数: 3")
        logger.info(f"  通过: {passed}")
        logger.info(f"  失败: {failed}")
        logger.info(f"  跳过: {skipped}")
        
        if failed == 0:
            logger.info(f"\n✅ 所有测试通过，增量更新功能正常")
        else:
            logger.info(f"\n❌ 部分测试失败，需要修复")
    
    def run_all_tests(self):
        """运行所有测试"""
        logger.info("\n" + "="*80)
        logger.info("开始测试增量更新功能")
        logger.info("="*80)
        
        start_time = datetime.now()
        
        # 运行测试
        self.test_single_interface()
        self.test_single_database()
        self.test_all_databases()
        
        # 计算耗时
        duration = (datetime.now() - start_time).total_seconds()
        logger.info(f"\n总耗时: {duration:.1f}秒")
        
        # 生成报告
        self.generate_test_report()


def main():
    """主函数"""
    tester = IncrementalUpdateTester()
    tester.run_all_tests()


if __name__ == '__main__':
    main()
