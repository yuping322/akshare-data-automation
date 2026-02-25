#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
并行更新性能测试脚本
功能: 测试8个数据库并行更新的性能

测试目标:
- 8个数据库并行更新
- 预期完成时间: 30-60分钟
- 记录详细的性能指标

使用方法:
    python3 db_generator/test_parallel_update.py
    python3 db_generator/test_parallel_update.py --dry-run  # 模拟运行，不实际更新
"""

import os
import sys
import json
import logging
import argparse
import subprocess
from pathlib import Path
from datetime import datetime
from typing import Dict, List
import time
import concurrent.futures

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/test_parallel_update.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class ParallelUpdateTester:
    """并行更新性能测试器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        config_path: str = "db_generator/config/interface_file_mapping.json",
        dry_run: bool = False
    ):
        """
        初始化测试器
        
        Args:
            db_dir: 数据库目录
            config_path: 接口映射配置文件路径
            dry_run: 是否模拟运行（不实际更新）
        """
        self.db_dir = Path(db_dir)
        self.config_path = Path(config_path)
        self.dry_run = dry_run
        
        # 创建日志目录
        Path('db_generator/logs').mkdir(parents=True, exist_ok=True)
        
        # 加载接口映射配置
        self.interface_mapping = self._load_interface_mapping()
        
        # 8个数据库列表
        self.databases = [
            'stock',
            'macro',
            'fund_public',
            'fund_private',
            'index',
            'bond',
            'futures',
            'qdii'
        ]
        
        # 测试结果
        self.results = {}
        
    def _load_interface_mapping(self) -> Dict:
        """加载接口映射配置"""
        try:
            with open(self.config_path, 'r', encoding='utf-8') as f:
                return json.load(f)
        except Exception as e:
            logger.error(f"加载接口映射配置失败: {e}")
            return {}
    
    def _count_interfaces(self, database: str) -> int:
        """统计数据库的接口数量"""
        count = sum(
            1 for config in self.interface_mapping.values()
            if config.get('database') == database
        )
        return count
    
    def _update_database(self, database: str) -> Dict:
        """
        更新单个数据库
        
        Args:
            database: 数据库名称
        
        Returns:
            更新结果统计
        """
        logger.info(f"开始更新数据库: {database}")
        
        start_time = datetime.now()
        
        if self.dry_run:
            # 模拟运行：随机等待5-15秒
            import random
            wait_time = random.uniform(5, 15)
            logger.info(f"  [模拟] 等待 {wait_time:.1f} 秒...")
            time.sleep(wait_time)
            
            result = {
                'database': database,
                'status': 'success',
                'start_time': start_time.isoformat(),
                'end_time': datetime.now().isoformat(),
                'duration_seconds': wait_time,
                'interface_count': self._count_interfaces(database),
                'success_count': self._count_interfaces(database),
                'failed_count': 0,
                'skipped_count': 0,
                'new_rows': random.randint(100, 1000),
                'dry_run': True
            }
        else:
            # 实际运行：调用update_by_database.py
            try:
                cmd = [
                    'python3',
                    'db_generator/update_by_database.py',
                    '--database', database,
                    '--db-dir', str(self.db_dir)
                ]
                
                logger.info(f"  执行命令: {' '.join(cmd)}")
                
                # 执行命令并捕获输出
                process = subprocess.Popen(
                    cmd,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.STDOUT,
                    text=True,
                    bufsize=1
                )
                
                # 实时输出日志
                output_lines = []
                for line in process.stdout:
                    line = line.rstrip()
                    output_lines.append(line)
                    logger.info(f"  [{database}] {line}")
                
                # 等待进程完成
                return_code = process.wait()
                
                end_time = datetime.now()
                duration = (end_time - start_time).total_seconds()
                
                # 解析输出，提取统计信息
                stats = self._parse_output(output_lines)
                
                result = {
                    'database': database,
                    'status': 'success' if return_code == 0 else 'failed',
                    'return_code': return_code,
                    'start_time': start_time.isoformat(),
                    'end_time': end_time.isoformat(),
                    'duration_seconds': duration,
                    'interface_count': stats.get('total', 0),
                    'success_count': stats.get('success', 0),
                    'failed_count': stats.get('failed', 0),
                    'skipped_count': stats.get('skipped', 0),
                    'new_rows': stats.get('new_rows', 0),
                    'dry_run': False
                }
                
            except Exception as e:
                end_time = datetime.now()
                duration = (end_time - start_time).total_seconds()
                
                logger.error(f"  更新失败: {e}")
                
                result = {
                    'database': database,
                    'status': 'error',
                    'error': str(e),
                    'start_time': start_time.isoformat(),
                    'end_time': end_time.isoformat(),
                    'duration_seconds': duration,
                    'dry_run': False
                }
        
        logger.info(f"完成更新数据库: {database}, 耗时: {result['duration_seconds']:.1f}秒")
        
        return result
    
    def _parse_output(self, output_lines: List[str]) -> Dict:
        """
        解析命令输出，提取统计信息
        
        Args:
            output_lines: 输出行列表
        
        Returns:
            统计信息字典
        """
        stats = {
            'total': 0,
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'new_rows': 0
        }
        
        for line in output_lines:
            if '总接口数:' in line:
                try:
                    stats['total'] = int(line.split(':')[1].strip())
                except:
                    pass
            elif '成功:' in line:
                try:
                    stats['success'] = int(line.split(':')[1].strip())
                except:
                    pass
            elif '失败:' in line:
                try:
                    stats['failed'] = int(line.split(':')[1].strip())
                except:
                    pass
            elif '跳过:' in line:
                try:
                    stats['skipped'] = int(line.split(':')[1].strip())
                except:
                    pass
            elif '新增行数:' in line:
                try:
                    stats['new_rows'] = int(line.split(':')[1].strip())
                except:
                    pass
        
        return stats
    
    def run_parallel(self) -> Dict:
        """
        并行运行所有数据库更新
        
        Returns:
            测试结果
        """
        logger.info(f"\n{'='*80}")
        logger.info(f"开始并行更新性能测试")
        logger.info(f"{'='*80}")
        logger.info(f"数据库数量: {len(self.databases)}")
        logger.info(f"模拟运行: {self.dry_run}")
        logger.info(f"开始时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        
        # 统计每个数据库的接口数量
        logger.info(f"\n数据库接口统计:")
        total_interfaces = 0
        for db in self.databases:
            count = self._count_interfaces(db)
            total_interfaces += count
            logger.info(f"  {db}: {count} 个接口")
        logger.info(f"  总计: {total_interfaces} 个接口")
        
        # 记录开始时间
        overall_start = datetime.now()
        
        # 使用ThreadPoolExecutor并行执行
        with concurrent.futures.ThreadPoolExecutor(max_workers=8) as executor:
            # 提交所有任务
            future_to_db = {
                executor.submit(self._update_database, db): db
                for db in self.databases
            }
            
            # 等待所有任务完成
            for future in concurrent.futures.as_completed(future_to_db):
                db = future_to_db[future]
                try:
                    result = future.result()
                    self.results[db] = result
                except Exception as e:
                    logger.error(f"数据库 {db} 更新异常: {e}")
                    self.results[db] = {
                        'database': db,
                        'status': 'exception',
                        'error': str(e)
                    }
        
        # 记录结束时间
        overall_end = datetime.now()
        overall_duration = (overall_end - overall_start).total_seconds()
        
        # 生成测试报告
        report = self._generate_report(overall_start, overall_end, overall_duration)
        
        # 保存测试结果
        self._save_results(report)
        
        # 打印测试报告
        self._print_report(report)
        
        return report
    
    def _generate_report(self, start_time: datetime, end_time: datetime, duration: float) -> Dict:
        """
        生成测试报告
        
        Args:
            start_time: 开始时间
            end_time: 结束时间
            duration: 总耗时（秒）
        
        Returns:
            测试报告
        """
        # 统计信息
        total_databases = len(self.databases)
        success_databases = sum(1 for r in self.results.values() if r.get('status') == 'success')
        failed_databases = sum(1 for r in self.results.values() if r.get('status') in ['failed', 'error', 'exception'])
        
        total_interfaces = sum(r.get('interface_count', 0) for r in self.results.values())
        total_success = sum(r.get('success_count', 0) for r in self.results.values())
        total_failed = sum(r.get('failed_count', 0) for r in self.results.values())
        total_skipped = sum(r.get('skipped_count', 0) for r in self.results.values())
        total_new_rows = sum(r.get('new_rows', 0) for r in self.results.values())
        
        # 计算最长和最短耗时
        durations = [r.get('duration_seconds', 0) for r in self.results.values() if 'duration_seconds' in r]
        max_duration = max(durations) if durations else 0
        min_duration = min(durations) if durations else 0
        avg_duration = sum(durations) / len(durations) if durations else 0
        
        # 找出最慢和最快的数据库
        slowest_db = max(self.results.items(), key=lambda x: x[1].get('duration_seconds', 0))[0] if self.results else None
        fastest_db = min(self.results.items(), key=lambda x: x[1].get('duration_seconds', float('inf')))[0] if self.results else None
        
        # 性能评估
        duration_minutes = duration / 60
        if duration_minutes <= 30:
            performance_rating = "优秀"
            performance_comment = "性能超出预期，更新速度非常快"
        elif duration_minutes <= 60:
            performance_rating = "良好"
            performance_comment = "性能符合预期，在目标时间范围内"
        elif duration_minutes <= 90:
            performance_rating = "一般"
            performance_comment = "性能略低于预期，建议优化"
        else:
            performance_rating = "较差"
            performance_comment = "性能明显低于预期，需要优化"
        
        report = {
            'test_info': {
                'start_time': start_time.isoformat(),
                'end_time': end_time.isoformat(),
                'duration_seconds': duration,
                'duration_minutes': duration_minutes,
                'dry_run': self.dry_run
            },
            'summary': {
                'total_databases': total_databases,
                'success_databases': success_databases,
                'failed_databases': failed_databases,
                'total_interfaces': total_interfaces,
                'total_success': total_success,
                'total_failed': total_failed,
                'total_skipped': total_skipped,
                'total_new_rows': total_new_rows
            },
            'performance': {
                'max_duration_seconds': max_duration,
                'min_duration_seconds': min_duration,
                'avg_duration_seconds': avg_duration,
                'slowest_database': slowest_db,
                'fastest_database': fastest_db,
                'rating': performance_rating,
                'comment': performance_comment
            },
            'database_results': self.results
        }
        
        return report
    
    def _save_results(self, report: Dict):
        """
        保存测试结果到JSON文件
        
        Args:
            report: 测试报告
        """
        try:
            # 创建报告目录
            report_dir = Path('db_generator/reports')
            report_dir.mkdir(parents=True, exist_ok=True)
            
            # 生成文件名
            timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
            filename = f"parallel_update_test_{timestamp}.json"
            filepath = report_dir / filename
            
            # 保存JSON
            with open(filepath, 'w', encoding='utf-8') as f:
                json.dump(report, f, indent=2, ensure_ascii=False)
            
            logger.info(f"\n测试结果已保存到: {filepath}")
            
        except Exception as e:
            logger.error(f"保存测试结果失败: {e}")
    
    def _print_report(self, report: Dict):
        """
        打印测试报告
        
        Args:
            report: 测试报告
        """
        logger.info(f"\n{'='*80}")
        logger.info(f"并行更新性能测试报告")
        logger.info(f"{'='*80}")
        
        # 测试信息
        test_info = report['test_info']
        logger.info(f"\n测试信息:")
        logger.info(f"  开始时间: {test_info['start_time']}")
        logger.info(f"  结束时间: {test_info['end_time']}")
        logger.info(f"  总耗时: {test_info['duration_seconds']:.1f}秒 ({test_info['duration_minutes']:.1f}分钟)")
        logger.info(f"  模拟运行: {'是' if test_info['dry_run'] else '否'}")
        
        # 汇总统计
        summary = report['summary']
        logger.info(f"\n汇总统计:")
        logger.info(f"  数据库总数: {summary['total_databases']}")
        logger.info(f"  成功: {summary['success_databases']}")
        logger.info(f"  失败: {summary['failed_databases']}")
        logger.info(f"  接口总数: {summary['total_interfaces']}")
        logger.info(f"  成功接口: {summary['total_success']}")
        logger.info(f"  失败接口: {summary['total_failed']}")
        logger.info(f"  跳过接口: {summary['total_skipped']}")
        logger.info(f"  新增行数: {summary['total_new_rows']}")
        
        # 性能指标
        perf = report['performance']
        logger.info(f"\n性能指标:")
        logger.info(f"  最长耗时: {perf['max_duration_seconds']:.1f}秒 ({perf['max_duration_seconds']/60:.1f}分钟) - {perf['slowest_database']}")
        logger.info(f"  最短耗时: {perf['min_duration_seconds']:.1f}秒 ({perf['min_duration_seconds']/60:.1f}分钟) - {perf['fastest_database']}")
        logger.info(f"  平均耗时: {perf['avg_duration_seconds']:.1f}秒 ({perf['avg_duration_seconds']/60:.1f}分钟)")
        logger.info(f"  性能评级: {perf['rating']}")
        logger.info(f"  评价: {perf['comment']}")
        
        # 各数据库详情
        logger.info(f"\n各数据库详情:")
        for db in self.databases:
            result = report['database_results'].get(db, {})
            status = result.get('status', 'unknown')
            duration = result.get('duration_seconds', 0)
            interface_count = result.get('interface_count', 0)
            success_count = result.get('success_count', 0)
            new_rows = result.get('new_rows', 0)
            
            status_icon = '✅' if status == 'success' else '❌'
            logger.info(f"  {status_icon} {db}:")
            logger.info(f"     状态: {status}")
            logger.info(f"     耗时: {duration:.1f}秒 ({duration/60:.1f}分钟)")
            logger.info(f"     接口: {success_count}/{interface_count}")
            logger.info(f"     新增: {new_rows}行")
        
        # 结论
        logger.info(f"\n{'='*80}")
        logger.info(f"测试结论:")
        logger.info(f"{'='*80}")
        
        if test_info['duration_minutes'] <= 60:
            logger.info(f"✅ 测试通过！")
            logger.info(f"   并行更新在 {test_info['duration_minutes']:.1f} 分钟内完成")
            logger.info(f"   符合预期目标（30-60分钟）")
        else:
            logger.info(f"⚠️  测试未达到预期")
            logger.info(f"   并行更新耗时 {test_info['duration_minutes']:.1f} 分钟")
            logger.info(f"   超出预期目标（30-60分钟）")
            logger.info(f"   建议优化API调用延迟或检查网络状况")


def main():
    """主函数"""
    parser = argparse.ArgumentParser(
        description='并行更新性能测试脚本',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
示例:
  # 实际运行测试
  python3 db_generator/test_parallel_update.py
  
  # 模拟运行测试（不实际更新数据）
  python3 db_generator/test_parallel_update.py --dry-run
        """
    )
    
    parser.add_argument(
        '--dry-run',
        action='store_true',
        help='模拟运行，不实际更新数据'
    )
    parser.add_argument(
        '--db-dir',
        type=str,
        default='/Users/yuping/Downloads/ossdata/duckdb',
        help='数据库目录 (默认: /Users/yuping/Downloads/ossdata/duckdb)'
    )
    
    args = parser.parse_args()
    
    # 创建测试器
    tester = ParallelUpdateTester(
        db_dir=args.db_dir,
        dry_run=args.dry_run
    )
    
    # 运行测试
    try:
        report = tester.run_parallel()
        
        # 根据结果返回退出码
        if report['summary']['failed_databases'] > 0:
            return 1
        return 0
        
    except Exception as e:
        logger.error(f"测试执行失败: {e}")
        import traceback
        traceback.print_exc()
        return 1


if __name__ == '__main__':
    exit(main())
