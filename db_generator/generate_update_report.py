#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
生成更新状态报告 - 汇总各数据库的更新日志，生成每日更新报告

功能:
1. 从各数据库的update_log表读取更新记录
2. 按数据库、状态、时间等维度统计
3. 生成Markdown格式的详细报告
4. 生成JSON格式的统计数据

使用方法:
    # 生成今日更新报告
    python db_generator/generate_update_report.py
    
    # 生成指定日期的报告
    python db_generator/generate_update_report.py --date 2024-02-19
    
    # 生成最近7天的报告
    python db_generator/generate_update_report.py --days 7
    
    # 指定输出目录
    python db_generator/generate_update_report.py --output reports/
"""

import duckdb
import argparse
import json
from pathlib import Path
from typing import Dict, List, Optional, Tuple
from datetime import datetime, timedelta
from collections import defaultdict

class UpdateReportGenerator:
    """更新报告生成器"""
    
    def __init__(
        self,
        db_dir: str = "/Users/yuping/Downloads/ossdata/duckdb",
        output_dir: str = "reports"
    ):
        """
        初始化报告生成器
        
        Args:
            db_dir: 数据库目录
            output_dir: 报告输出目录
        """
        self.db_dir = Path(db_dir)
        self.output_dir = Path(output_dir)
        
        # 创建输出目录
        self.output_dir.mkdir(parents=True, exist_ok=True)
        
        # 数据库列表
        self.databases = [
            'stock', 'macro', 'fund_public', 'fund_private',
            'index', 'bond', 'futures', 'qdii'
        ]
        
        # 统计数据
        self.stats = {
            'total_updates': 0,
            'successful_updates': 0,
            'failed_updates': 0,
            'skipped_updates': 0,
            'total_new_rows': 0,
            'by_database': {},
            'by_status': defaultdict(int),
            'errors': [],
            'top_interfaces': []
        }
    
    def _collect_update_logs(
        self,
        start_date: Optional[str] = None,
        end_date: Optional[str] = None
    ) -> List[Tuple]:
        """
        从所有数据库收集更新日志
        
        Args:
            start_date: 开始日期 (YYYY-MM-DD)
            end_date: 结束日期 (YYYY-MM-DD)
        
        Returns:
            更新日志列表
        """
        all_logs = []
        
        for db_name in self.databases:
            db_file = self.db_dir / f"{db_name}.duckdb"
            
            if not db_file.exists():
                continue
            
            try:
                con = duckdb.connect(str(db_file), read_only=True)
                
                # 检查update_log表是否存在
                tables = con.execute("SHOW TABLES").fetchall()
                table_names = [t[0] for t in tables]
                
                if 'update_log' not in table_names:
                    con.close()
                    continue
                
                # 构建查询条件
                where_clause = ""
                if start_date and end_date:
                    where_clause = f"WHERE DATE(update_time) BETWEEN '{start_date}' AND '{end_date}'"
                elif start_date:
                    where_clause = f"WHERE DATE(update_time) >= '{start_date}'"
                elif end_date:
                    where_clause = f"WHERE DATE(update_time) <= '{end_date}'"
                
                # 查询update_log
                query = f"""
                    SELECT 
                        interface,
                        database,
                        last_date,
                        new_rows,
                        update_time,
                        status,
                        error_message
                    FROM update_log
                    {where_clause}
                    ORDER BY update_time DESC
                """
                
                result = con.execute(query).fetchall()
                all_logs.extend(result)
                con.close()
                
            except Exception as e:
                print(f"⚠️  查询数据库 {db_name} 失败: {e}")
        
        return all_logs
    
    def _analyze_logs(self, logs: List[Tuple]):
        """
        分析更新日志，生成统计数据
        
        Args:
            logs: 更新日志列表
        """
        # 重置统计数据
        self.stats = {
            'total_updates': len(logs),
            'successful_updates': 0,
            'failed_updates': 0,
            'skipped_updates': 0,
            'total_new_rows': 0,
            'by_database': {},
            'by_status': defaultdict(int),
            'errors': [],
            'top_interfaces': []
        }
        
        # 按数据库统计
        db_stats = defaultdict(lambda: {
            'total': 0,
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'new_rows': 0
        })
        
        # 按接口统计新增行数
        interface_rows = defaultdict(int)
        
        for log in logs:
            interface, database, last_date, new_rows, update_time, status, error_msg = log
            
            # 总体统计
            self.stats['by_status'][status] += 1
            self.stats['total_new_rows'] += new_rows
            
            if status == 'success':
                self.stats['successful_updates'] += 1
            elif status == 'failed':
                self.stats['failed_updates'] += 1
                if error_msg:
                    self.stats['errors'].append({
                        'interface': interface,
                        'database': database,
                        'error': error_msg,
                        'time': str(update_time)
                    })
            elif status == 'skipped':
                self.stats['skipped_updates'] += 1
            
            # 按数据库统计
            db_stats[database]['total'] += 1
            db_stats[database][status] += 1
            db_stats[database]['new_rows'] += new_rows
            
            # 按接口统计
            if new_rows > 0:
                interface_rows[f"{database}.{interface}"] += new_rows
        
        # 转换为普通字典
        self.stats['by_database'] = dict(db_stats)
        
        # 获取新增行数最多的前10个接口
        self.stats['top_interfaces'] = sorted(
            interface_rows.items(),
            key=lambda x: x[1],
            reverse=True
        )[:10]
    
    def _generate_markdown_report(
        self,
        logs: List[Tuple],
        output_file: str
    ):
        """
        生成Markdown格式的报告
        
        Args:
            logs: 更新日志列表
            output_file: 输出文件路径
        """
        report_lines = []
        
        # 标题
        report_lines.append("# 数据更新状态报告\n")
        report_lines.append(f"**生成时间**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")
        
        if logs:
            first_time = logs[-1][4]  # 最早的更新时间
            last_time = logs[0][4]    # 最晚的更新时间
            report_lines.append(f"**时间范围**: {first_time} ~ {last_time}\n")
        
        report_lines.append("\n---\n")
        
        # 总体统计
        report_lines.append("\n## 📊 总体统计\n")
        report_lines.append(f"- **总更新次数**: {self.stats['total_updates']}\n")
        report_lines.append(f"- **成功**: {self.stats['successful_updates']} ✅\n")
        report_lines.append(f"- **失败**: {self.stats['failed_updates']} ❌\n")
        report_lines.append(f"- **跳过**: {self.stats['skipped_updates']} ⏭️\n")
        report_lines.append(f"- **总新增行数**: {self.stats['total_new_rows']:,}\n")
        
        # 计算成功率
        if self.stats['total_updates'] > 0:
            success_rate = (self.stats['successful_updates'] / self.stats['total_updates']) * 100
            report_lines.append(f"- **成功率**: {success_rate:.1f}%\n")
        
        # 按数据库统计
        if self.stats['by_database']:
            report_lines.append("\n## 📁 按数据库统计\n")
            report_lines.append("\n| 数据库 | 总数 | 成功 | 失败 | 跳过 | 新增行数 |\n")
            report_lines.append("|--------|------|------|------|------|----------|\n")
            
            for db_name in sorted(self.stats['by_database'].keys()):
                db_stat = self.stats['by_database'][db_name]
                report_lines.append(
                    f"| {db_name} | {db_stat['total']} | "
                    f"{db_stat['success']} | {db_stat['failed']} | "
                    f"{db_stat['skipped']} | {db_stat['new_rows']:,} |\n"
                )
        
        # 新增行数最多的接口
        if self.stats['top_interfaces']:
            report_lines.append("\n## 🏆 新增数据最多的接口 (Top 10)\n")
            report_lines.append("\n| 排名 | 接口 | 新增行数 |\n")
            report_lines.append("|------|------|----------|\n")
            
            for i, (interface, rows) in enumerate(self.stats['top_interfaces'], 1):
                report_lines.append(f"| {i} | {interface} | {rows:,} |\n")
        
        # 失败详情
        if self.stats['errors']:
            report_lines.append("\n## ❌ 失败详情\n")
            
            for error in self.stats['errors']:
                report_lines.append(f"\n### {error['database']}.{error['interface']}\n")
                report_lines.append(f"- **时间**: {error['time']}\n")
                report_lines.append(f"- **错误**: {error['error']}\n")
        
        # 最近更新记录
        if logs:
            report_lines.append("\n## 📝 最近更新记录 (最新20条)\n")
            report_lines.append("\n| 时间 | 数据库 | 接口 | 状态 | 新增行数 |\n")
            report_lines.append("|------|--------|------|------|----------|\n")
            
            for log in logs[:20]:
                interface, database, last_date, new_rows, update_time, status, error_msg = log
                
                # 状态图标
                status_icon = {
                    'success': '✅',
                    'failed': '❌',
                    'skipped': '⏭️'
                }.get(status, '❓')
                
                time_str = str(update_time).split('.')[0]  # 去掉微秒
                report_lines.append(
                    f"| {time_str} | {database} | {interface} | "
                    f"{status_icon} {status} | {new_rows:,} |\n"
                )
        
        # 写入文件
        output_path = self.output_dir / output_file
        with open(output_path, 'w', encoding='utf-8') as f:
            f.writelines(report_lines)
        
        print(f"✅ Markdown报告已生成: {output_path}")
    
    def _generate_json_report(
        self,
        logs: List[Tuple],
        output_file: str
    ):
        """
        生成JSON格式的报告
        
        Args:
            logs: 更新日志列表
            output_file: 输出文件路径
        """
        # 构建JSON数据
        json_data = {
            'generated_at': datetime.now().isoformat(),
            'summary': {
                'total_updates': self.stats['total_updates'],
                'successful_updates': self.stats['successful_updates'],
                'failed_updates': self.stats['failed_updates'],
                'skipped_updates': self.stats['skipped_updates'],
                'total_new_rows': self.stats['total_new_rows'],
                'success_rate': (
                    (self.stats['successful_updates'] / self.stats['total_updates'] * 100)
                    if self.stats['total_updates'] > 0 else 0
                )
            },
            'by_database': self.stats['by_database'],
            'by_status': dict(self.stats['by_status']),
            'top_interfaces': [
                {'interface': iface, 'new_rows': rows}
                for iface, rows in self.stats['top_interfaces']
            ],
            'errors': self.stats['errors'],
            'recent_updates': [
                {
                    'interface': log[0],
                    'database': log[1],
                    'last_date': str(log[2]) if log[2] else None,
                    'new_rows': log[3],
                    'update_time': str(log[4]),
                    'status': log[5],
                    'error_message': log[6]
                }
                for log in logs[:50]  # 最近50条
            ]
        }
        
        # 写入文件
        output_path = self.output_dir / output_file
        with open(output_path, 'w', encoding='utf-8') as f:
            json.dump(json_data, f, ensure_ascii=False, indent=2)
        
        print(f"✅ JSON报告已生成: {output_path}")
    
    def generate_report(
        self,
        start_date: Optional[str] = None,
        end_date: Optional[str] = None,
        days: Optional[int] = None
    ):
        """
        生成更新报告
        
        Args:
            start_date: 开始日期 (YYYY-MM-DD)
            end_date: 结束日期 (YYYY-MM-DD)
            days: 最近N天
        """
        # 处理日期参数
        if days:
            end_date = datetime.now().strftime('%Y-%m-%d')
            start_date = (datetime.now() - timedelta(days=days)).strftime('%Y-%m-%d')
        elif not start_date and not end_date:
            # 默认今天
            start_date = datetime.now().strftime('%Y-%m-%d')
            end_date = start_date
        
        print(f"\n{'='*80}")
        print(f"生成更新报告")
        print(f"{'='*80}")
        
        if start_date and end_date:
            print(f"时间范围: {start_date} ~ {end_date}")
        elif start_date:
            print(f"开始日期: {start_date}")
        elif end_date:
            print(f"结束日期: {end_date}")
        
        # 收集更新日志
        print("\n正在收集更新日志...")
        logs = self._collect_update_logs(start_date, end_date)
        
        if not logs:
            print("⚠️  未找到更新日志记录")
            return
        
        print(f"找到 {len(logs)} 条更新记录")
        
        # 分析日志
        print("\n正在分析日志...")
        self._analyze_logs(logs)
        
        # 生成报告文件名
        if start_date == end_date:
            date_suffix = start_date
        else:
            date_suffix = f"{start_date}_to_{end_date}"
        
        md_file = f"update_report_{date_suffix}.md"
        json_file = f"update_report_{date_suffix}.json"
        
        # 生成Markdown报告
        print("\n正在生成Markdown报告...")
        self._generate_markdown_report(logs, md_file)
        
        # 生成JSON报告
        print("\n正在生成JSON报告...")
        self._generate_json_report(logs, json_file)
        
        # 打印摘要
        print(f"\n{'='*80}")
        print("报告摘要")
        print(f"{'='*80}")
        print(f"总更新次数: {self.stats['total_updates']}")
        print(f"成功: {self.stats['successful_updates']} ✅")
        print(f"失败: {self.stats['failed_updates']} ❌")
        print(f"跳过: {self.stats['skipped_updates']} ⏭️")
        print(f"总新增行数: {self.stats['total_new_rows']:,}")
        
        if self.stats['total_updates'] > 0:
            success_rate = (self.stats['successful_updates'] / self.stats['total_updates']) * 100
            print(f"成功率: {success_rate:.1f}%")


def main():
    """主函数"""
    parser = argparse.ArgumentParser(
        description='生成更新状态报告 - 汇总各数据库的更新日志',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
示例:
  # 生成今日更新报告
  python db_generator/generate_update_report.py
  
  # 生成指定日期的报告
  python db_generator/generate_update_report.py --date 2024-02-19
  
  # 生成最近7天的报告
  python db_generator/generate_update_report.py --days 7
  
  # 生成指定日期范围的报告
  python db_generator/generate_update_report.py --start-date 2024-02-01 --end-date 2024-02-19
  
  # 指定输出目录
  python db_generator/generate_update_report.py --output reports/
        """
    )
    
    parser.add_argument(
        '--date',
        type=str,
        help='指定日期 (YYYY-MM-DD)，生成该日期的报告'
    )
    parser.add_argument(
        '--start-date',
        type=str,
        help='开始日期 (YYYY-MM-DD)'
    )
    parser.add_argument(
        '--end-date',
        type=str,
        help='结束日期 (YYYY-MM-DD)'
    )
    parser.add_argument(
        '--days',
        type=int,
        help='最近N天'
    )
    parser.add_argument(
        '--db-dir',
        type=str,
        default='/Users/yuping/Downloads/ossdata/duckdb',
        help='数据库目录 (默认: /Users/yuping/Downloads/ossdata/duckdb)'
    )
    parser.add_argument(
        '--output',
        type=str,
        default='reports',
        help='报告输出目录 (默认: reports)'
    )
    
    args = parser.parse_args()
    
    # 处理日期参数
    start_date = args.start_date
    end_date = args.end_date
    days = args.days
    
    if args.date:
        start_date = args.date
        end_date = args.date
    
    # 创建报告生成器
    generator = UpdateReportGenerator(
        db_dir=args.db_dir,
        output_dir=args.output
    )
    
    # 生成报告
    try:
        generator.generate_report(
            start_date=start_date,
            end_date=end_date,
            days=days
        )
        return 0
    except Exception as e:
        print(f"❌ 生成报告失败: {e}")
        import traceback
        traceback.print_exc()
        return 1


if __name__ == '__main__':
    exit(main())
