#!/usr/bin/env python3
"""
自动化配置验证脚本
验证所有crontab任务、监控脚本、日志目录和脚本权限
"""

import os
import subprocess
import sys
from pathlib import Path
from datetime import datetime

class AutomationVerifier:
    def __init__(self):
        self.base_dir = Path("/Users/yuping/Downloads/ossdata")
        self.results = {
            'crontab_entries': [],
            'monitoring_scripts': [],
            'log_directories': [],
            'script_permissions': [],
            'issues': []
        }
        
    def verify_crontab_entries(self):
        """验证crontab条目"""
        print("\n" + "="*80)
        print("1. 验证Crontab条目")
        print("="*80)
        
        try:
            result = subprocess.run(['crontab', '-l'], 
                                  capture_output=True, 
                                  text=True, 
                                  check=True)
            crontab_content = result.stdout
            
            # 期望的8个数据库更新任务
            expected_databases = ['stock', 'macro', 'fund_public', 'fund_private', 
                                'index', 'bond', 'futures', 'qdii']
            
            # 期望的监控任务
            expected_monitoring = [
                'check_data_freshness.py',
                'check_data_integrity.py', 
                'generate_update_report.py'
            ]
            
            # 期望的日志轮转任务
            expected_log_rotation = 'rotate_logs.sh'
            
            print("\n检查数据库更新任务:")
            for db in expected_databases:
                pattern = f"update_by_database.py --database {db}"
                if pattern in crontab_content:
                    print(f"  ✅ {db}数据库更新任务已配置")
                    self.results['crontab_entries'].append({
                        'type': 'database_update',
                        'database': db,
                        'status': 'configured'
                    })
                else:
                    print(f"  ❌ {db}数据库更新任务未配置")
                    self.results['issues'].append(f"缺少{db}数据库更新任务")
                    self.results['crontab_entries'].append({
                        'type': 'database_update',
                        'database': db,
                        'status': 'missing'
                    })
            
            print("\n检查监控任务:")
            for script in expected_monitoring:
                if script in crontab_content:
                    print(f"  ✅ {script}监控任务已配置")
                    self.results['crontab_entries'].append({
                        'type': 'monitoring',
                        'script': script,
                        'status': 'configured'
                    })
                else:
                    print(f"  ❌ {script}监控任务未配置")
                    self.results['issues'].append(f"缺少{script}监控任务")
                    self.results['crontab_entries'].append({
                        'type': 'monitoring',
                        'script': script,
                        'status': 'missing'
                    })
            
            print("\n检查日志轮转任务:")
            if expected_log_rotation in crontab_content:
                print(f"  ✅ {expected_log_rotation}日志轮转任务已配置")
                self.results['crontab_entries'].append({
                    'type': 'log_rotation',
                    'script': expected_log_rotation,
                    'status': 'configured'
                })
            else:
                print(f"  ⚠️  {expected_log_rotation}日志轮转任务未配置（可选）")
                self.results['crontab_entries'].append({
                    'type': 'log_rotation',
                    'script': expected_log_rotation,
                    'status': 'optional_missing'
                })
            
            # 检查crontab语法
            print("\n检查Crontab语法:")
            lines = crontab_content.strip().split('\n')
            syntax_errors = 0
            for i, line in enumerate(lines, 1):
                if line.strip() and not line.strip().startswith('#'):
                    parts = line.split()
                    if len(parts) >= 6:
                        # 检查时间字段
                        try:
                            minute, hour, day, month, weekday = parts[:5]
                            # 简单验证
                            if minute != '*':
                                int(minute)
                            if hour != '*':
                                int(hour)
                            print(f"  ✅ 第{i}行语法正确")
                        except ValueError:
                            print(f"  ❌ 第{i}行语法错误: {line[:50]}...")
                            syntax_errors += 1
                            self.results['issues'].append(f"Crontab第{i}行语法错误")
            
            if syntax_errors == 0:
                print(f"\n✅ 所有Crontab条目语法正确")
            else:
                print(f"\n❌ 发现{syntax_errors}个语法错误")
                
        except subprocess.CalledProcessError:
            print("❌ 无法读取crontab配置")
            self.results['issues'].append("无法读取crontab配置")
    
    def verify_monitoring_scripts(self):
        """验证监控脚本"""
        print("\n" + "="*80)
        print("2. 验证监控脚本")
        print("="*80)
        
        scripts = [
            'db_generator/check_data_freshness.py',
            'db_generator/check_data_integrity.py',
            'db_generator/generate_update_report.py',
            'db_generator/update_by_database.py',
            'db_generator/rotate_logs.sh',
            'db_generator/view_logs.sh'
        ]
        
        for script in scripts:
            script_path = self.base_dir / script
            if script_path.exists():
                # 检查是否可执行
                is_executable = os.access(script_path, os.X_OK)
                status = "可执行" if is_executable else "不可执行"
                icon = "✅" if is_executable else "⚠️"
                print(f"  {icon} {script}: 存在 ({status})")
                
                self.results['monitoring_scripts'].append({
                    'script': script,
                    'exists': True,
                    'executable': is_executable
                })
                
                if not is_executable:
                    self.results['issues'].append(f"{script}不可执行")
            else:
                print(f"  ❌ {script}: 不存在")
                self.results['monitoring_scripts'].append({
                    'script': script,
                    'exists': False,
                    'executable': False
                })
                self.results['issues'].append(f"{script}不存在")
    
    def verify_log_directories(self):
        """验证日志目录"""
        print("\n" + "="*80)
        print("3. 验证日志目录")
        print("="*80)
        
        log_dirs = [
            'logs',
            'db_generator/logs'
        ]
        
        for log_dir in log_dirs:
            dir_path = self.base_dir / log_dir
            if dir_path.exists():
                # 检查权限
                is_writable = os.access(dir_path, os.W_OK)
                status = "可写" if is_writable else "不可写"
                icon = "✅" if is_writable else "❌"
                
                # 统计日志文件数量
                log_files = list(dir_path.glob('*.log'))
                print(f"  {icon} {log_dir}: 存在 ({status}, {len(log_files)}个日志文件)")
                
                self.results['log_directories'].append({
                    'directory': log_dir,
                    'exists': True,
                    'writable': is_writable,
                    'log_count': len(log_files)
                })
                
                if not is_writable:
                    self.results['issues'].append(f"{log_dir}不可写")
            else:
                print(f"  ❌ {log_dir}: 不存在")
                self.results['log_directories'].append({
                    'directory': log_dir,
                    'exists': False,
                    'writable': False,
                    'log_count': 0
                })
                self.results['issues'].append(f"{log_dir}不存在")
    
    def verify_script_permissions(self):
        """验证脚本权限"""
        print("\n" + "="*80)
        print("4. 验证脚本权限")
        print("="*80)
        
        critical_scripts = [
            'db_generator/update_by_database.py',
            'db_generator/check_data_freshness.py',
            'db_generator/check_data_integrity.py',
            'db_generator/generate_update_report.py'
        ]
        
        for script in critical_scripts:
            script_path = self.base_dir / script
            if script_path.exists():
                # 获取权限
                stat_info = script_path.stat()
                mode = oct(stat_info.st_mode)[-3:]
                is_executable = os.access(script_path, os.X_OK)
                
                icon = "✅" if is_executable else "⚠️"
                print(f"  {icon} {script}: 权限 {mode} ({'可执行' if is_executable else '不可执行'})")
                
                self.results['script_permissions'].append({
                    'script': script,
                    'mode': mode,
                    'executable': is_executable
                })
                
                if not is_executable:
                    print(f"      建议: chmod +x {script_path}")
            else:
                print(f"  ❌ {script}: 不存在")
                self.results['issues'].append(f"{script}不存在")
    
    def generate_report(self):
        """生成验证报告"""
        print("\n" + "="*80)
        print("5. 生成验证报告")
        print("="*80)
        
        # 统计
        total_crontab = len(self.results['crontab_entries'])
        configured_crontab = sum(1 for e in self.results['crontab_entries'] 
                                if e['status'] == 'configured')
        
        total_scripts = len(self.results['monitoring_scripts'])
        existing_scripts = sum(1 for s in self.results['monitoring_scripts'] 
                              if s['exists'])
        
        total_dirs = len(self.results['log_directories'])
        existing_dirs = sum(1 for d in self.results['log_directories'] 
                           if d['exists'])
        
        print(f"\n总体统计:")
        print(f"  - Crontab条目: {configured_crontab}/{total_crontab} 已配置")
        print(f"  - 监控脚本: {existing_scripts}/{total_scripts} 存在")
        print(f"  - 日志目录: {existing_dirs}/{total_dirs} 存在")
        print(f"  - 发现问题: {len(self.results['issues'])}个")
        
        if self.results['issues']:
            print(f"\n⚠️  发现以下问题:")
            for i, issue in enumerate(self.results['issues'], 1):
                print(f"  {i}. {issue}")
        else:
            print(f"\n✅ 所有检查通过，自动化配置完整！")
        
        # 保存报告
        report_path = self.base_dir / 'db_generator' / 'AUTOMATION_VERIFICATION_REPORT.md'
        self.save_markdown_report(report_path)
        print(f"\n📄 详细报告已保存到: {report_path}")
        
        return len(self.results['issues']) == 0
    
    def save_markdown_report(self, report_path):
        """保存Markdown格式报告"""
        with open(report_path, 'w', encoding='utf-8') as f:
            f.write("# 自动化配置验证报告\n\n")
            f.write(f"**生成时间**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n\n")
            
            # 1. Crontab条目
            f.write("## 1. Crontab条目验证\n\n")
            f.write("### 数据库更新任务\n\n")
            f.write("| 数据库 | 状态 |\n")
            f.write("|--------|------|\n")
            for entry in self.results['crontab_entries']:
                if entry['type'] == 'database_update':
                    status_icon = "✅" if entry['status'] == 'configured' else "❌"
                    f.write(f"| {entry['database']} | {status_icon} {entry['status']} |\n")
            
            f.write("\n### 监控任务\n\n")
            f.write("| 脚本 | 状态 |\n")
            f.write("|------|------|\n")
            for entry in self.results['crontab_entries']:
                if entry['type'] == 'monitoring':
                    status_icon = "✅" if entry['status'] == 'configured' else "❌"
                    f.write(f"| {entry['script']} | {status_icon} {entry['status']} |\n")
            
            f.write("\n### 日志轮转任务\n\n")
            f.write("| 脚本 | 状态 |\n")
            f.write("|------|------|\n")
            for entry in self.results['crontab_entries']:
                if entry['type'] == 'log_rotation':
                    status_icon = "✅" if entry['status'] == 'configured' else "⚠️"
                    f.write(f"| {entry['script']} | {status_icon} {entry['status']} |\n")
            
            # 2. 监控脚本
            f.write("\n## 2. 监控脚本验证\n\n")
            f.write("| 脚本 | 存在 | 可执行 |\n")
            f.write("|------|------|--------|\n")
            for script in self.results['monitoring_scripts']:
                exists_icon = "✅" if script['exists'] else "❌"
                exec_icon = "✅" if script['executable'] else "⚠️"
                f.write(f"| {script['script']} | {exists_icon} | {exec_icon} |\n")
            
            # 3. 日志目录
            f.write("\n## 3. 日志目录验证\n\n")
            f.write("| 目录 | 存在 | 可写 | 日志文件数 |\n")
            f.write("|------|------|------|------------|\n")
            for dir_info in self.results['log_directories']:
                exists_icon = "✅" if dir_info['exists'] else "❌"
                write_icon = "✅" if dir_info['writable'] else "❌"
                f.write(f"| {dir_info['directory']} | {exists_icon} | {write_icon} | {dir_info['log_count']} |\n")
            
            # 4. 脚本权限
            f.write("\n## 4. 脚本权限验证\n\n")
            f.write("| 脚本 | 权限 | 可执行 |\n")
            f.write("|------|------|--------|\n")
            for perm in self.results['script_permissions']:
                exec_icon = "✅" if perm['executable'] else "⚠️"
                f.write(f"| {perm['script']} | {perm['mode']} | {exec_icon} |\n")
            
            # 5. 问题列表
            f.write("\n## 5. 发现的问题\n\n")
            if self.results['issues']:
                for i, issue in enumerate(self.results['issues'], 1):
                    f.write(f"{i}. {issue}\n")
            else:
                f.write("✅ 未发现问题\n")
            
            # 6. 建议
            f.write("\n## 6. 修复建议\n\n")
            if self.results['issues']:
                f.write("### 缺少Crontab任务\n\n")
                f.write("如果缺少数据库更新任务，请执行以下步骤:\n\n")
                f.write("```bash\n")
                f.write("# 1. 编辑crontab\n")
                f.write("crontab -e\n\n")
                f.write("# 2. 添加以下内容（参考CRONTAB_SETUP_GUIDE.md）\n")
                f.write("# 每天凌晨2点更新所有数据库\n")
                for db in ['stock', 'macro', 'fund_public', 'fund_private', 'index', 'bond', 'futures', 'qdii']:
                    f.write(f"0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database {db} >> logs/cron_{db}.log 2>&1\n")
                f.write("```\n\n")
                
                f.write("### 脚本权限问题\n\n")
                f.write("如果脚本不可执行，请执行:\n\n")
                f.write("```bash\n")
                for script in self.results['monitoring_scripts']:
                    if script['exists'] and not script['executable']:
                        f.write(f"chmod +x {script['script']}\n")
                f.write("```\n\n")
                
                f.write("### 日志目录问题\n\n")
                f.write("如果日志目录不存在，请执行:\n\n")
                f.write("```bash\n")
                for dir_info in self.results['log_directories']:
                    if not dir_info['exists']:
                        f.write(f"mkdir -p {dir_info['directory']}\n")
                f.write("```\n")
            else:
                f.write("✅ 所有配置正确，无需修复\n")
            
            # 7. 总结
            f.write("\n## 7. 验证总结\n\n")
            total_crontab = len(self.results['crontab_entries'])
            configured_crontab = sum(1 for e in self.results['crontab_entries'] 
                                    if e['status'] == 'configured')
            total_scripts = len(self.results['monitoring_scripts'])
            existing_scripts = sum(1 for s in self.results['monitoring_scripts'] 
                                  if s['exists'])
            total_dirs = len(self.results['log_directories'])
            existing_dirs = sum(1 for d in self.results['log_directories'] 
                               if d['exists'])
            
            f.write(f"- **Crontab条目**: {configured_crontab}/{total_crontab} 已配置\n")
            f.write(f"- **监控脚本**: {existing_scripts}/{total_scripts} 存在\n")
            f.write(f"- **日志目录**: {existing_dirs}/{total_dirs} 存在\n")
            f.write(f"- **发现问题**: {len(self.results['issues'])}个\n\n")
            
            if len(self.results['issues']) == 0:
                f.write("✅ **验证通过**: 所有自动化配置已正确完成！\n")
            else:
                f.write("⚠️ **验证未通过**: 请根据上述建议修复问题\n")
            
            f.write("\n---\n")
            f.write(f"**报告生成时间**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")

def main():
    print("="*80)
    print("自动化配置验证工具")
    print("="*80)
    print("本工具将验证以下内容:")
    print("  1. Crontab条目（8个数据库更新 + 3个监控任务）")
    print("  2. 监控脚本存在性和权限")
    print("  3. 日志目录存在性和权限")
    print("  4. 关键脚本的执行权限")
    
    verifier = AutomationVerifier()
    
    # 执行验证
    verifier.verify_crontab_entries()
    verifier.verify_monitoring_scripts()
    verifier.verify_log_directories()
    verifier.verify_script_permissions()
    
    # 生成报告
    success = verifier.generate_report()
    
    # 返回状态码
    sys.exit(0 if success else 1)

if __name__ == '__main__':
    main()
