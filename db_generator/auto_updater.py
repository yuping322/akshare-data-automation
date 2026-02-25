#!/usr/bin/env python3
"""
自动更新程序
定时从akshare获取数据并导入到数据库
"""
import os
import sys
import time
import logging
import argparse
import subprocess
from datetime import datetime, timedelta
from pathlib import Path
import json

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/auto_updater.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)

class AutoUpdater:
    """自动更新器"""
    
    def __init__(self):
        self.last_update = self.load_last_update()
    
    def load_last_update(self):
        """加载上次更新时间"""
        state_file = 'db_generator/logs/update_state.json'
        if os.path.exists(state_file):
            with open(state_file, 'r') as f:
                return json.load(f)
        return {}
    
    def save_last_update(self):
        """保存更新时间"""
        state_file = 'db_generator/logs/update_state.json'
        os.makedirs('db_generator/logs', exist_ok=True)
        with open(state_file, 'w') as f:
            json.dump(self.last_update, f, indent=2)
    
    def should_update(self, frequency):
        """
        判断是否需要更新
        
        Args:
            frequency: 频率 (static, daily, weekly, monthly, quarterly, yearly)
        
        Returns:
            bool
        """
        if frequency not in self.last_update:
            return True
        
        last_time = datetime.fromisoformat(self.last_update[frequency])
        now = datetime.now()
        
        # 判断是否需要更新
        if frequency == 'daily':
            # 每天更新一次
            return (now - last_time).days >= 1
        elif frequency == 'weekly':
            # 每周更新一次
            return (now - last_time).days >= 7
        elif frequency == 'monthly':
            # 每月更新一次
            return (now - last_time).days >= 30
        elif frequency == 'quarterly':
            # 每季度更新一次
            return (now - last_time).days >= 90
        elif frequency == 'yearly':
            # 每年更新一次
            return (now - last_time).days >= 365
        elif frequency == 'static':
            # 每月更新一次
            return (now - last_time).days >= 30
        
        return False
    
    def run_command(self, cmd):
        """
        运行命令
        
        Args:
            cmd: 命令列表
        
        Returns:
            bool: 是否成功
        """
        try:
            logger.info(f"执行命令: {' '.join(cmd)}")
            result = subprocess.run(
                cmd,
                capture_output=True,
                text=True,
                check=True
            )
            logger.info("命令执行成功")
            return True
        except subprocess.CalledProcessError as e:
            logger.error(f"命令执行失败: {e}")
            logger.error(f"输出: {e.stdout}")
            logger.error(f"错误: {e.stderr}")
            return False
    
    def update_frequency(self, frequency):
        """
        更新指定频率的数据
        
        Args:
            frequency: 频率
        
        Returns:
            bool: 是否成功
        """
        logger.info("=" * 80)
        logger.info(f"开始更新 {frequency} 数据")
        logger.info(f"时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        logger.info("=" * 80)
        
        # 1. 获取数据
        logger.info(f"\n步骤1: 从akshare获取 {frequency} 数据")
        fetch_cmd = [
            'python3',
            'db_generator/akshare_data_fetcher.py',
            '--mode', 'incremental',
            '--frequency', frequency
        ]
        
        if not self.run_command(fetch_cmd):
            logger.error(f"获取 {frequency} 数据失败")
            return False
        
        # 2. 导入数据库
        logger.info(f"\n步骤2: 导入 {frequency} 数据到数据库")
        import_cmd = [
            'python3',
            'db_generator/import_manager.py',
            '--mode', frequency,
            '--force'
        ]
        
        if not self.run_command(import_cmd):
            logger.error(f"导入 {frequency} 数据失败")
            return False
        
        # 3. 更新状态
        self.last_update[frequency] = datetime.now().isoformat()
        self.save_last_update()
        
        logger.info(f"\n{frequency} 数据更新完成")
        return True
    
    def run_once(self, frequency=None):
        """
        运行一次更新
        
        Args:
            frequency: 指定频率 (None表示检查所有频率)
        """
        logger.info("=" * 80)
        logger.info("自动更新程序启动")
        logger.info(f"时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        logger.info("=" * 80)
        
        frequencies = [frequency] if frequency else ['daily', 'weekly', 'monthly', 'static']
        
        for freq in frequencies:
            if self.should_update(freq):
                logger.info(f"\n{freq} 数据需要更新")
                self.update_frequency(freq)
            else:
                logger.info(f"\n{freq} 数据无需更新")
                last_time = self.last_update.get(freq, 'Never')
                logger.info(f"  上次更新: {last_time}")
        
        logger.info("\n" + "=" * 80)
        logger.info("更新完成")
        logger.info("=" * 80)
    
    def daemon_mode(self):
        """
        守护进程模式
        持续运行，定时检查更新
        """
        logger.info("=" * 80)
        logger.info("自动更新程序启动 (守护进程模式)")
        logger.info(f"时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        logger.info("=" * 80)
        
        while True:
            try:
                # 检查是否需要更新
                now = datetime.now()
                hour = now.hour
                
                # 每天凌晨2点更新daily数据
                if hour == 2 and self.should_update('daily'):
                    logger.info("\n触发daily数据更新")
                    self.update_frequency('daily')
                
                # 每周一凌晨3点更新weekly数据
                if now.weekday() == 0 and hour == 3 and self.should_update('weekly'):
                    logger.info("\n触发weekly数据更新")
                    self.update_frequency('weekly')
                
                # 每月1号凌晨4点更新monthly和static数据
                if now.day == 1 and hour == 4:
                    if self.should_update('monthly'):
                        logger.info("\n触发monthly数据更新")
                        self.update_frequency('monthly')
                    
                    if self.should_update('static'):
                        logger.info("\n触发static数据更新")
                        self.update_frequency('static')
                
                # 每小时检查一次
                time.sleep(3600)
                
            except KeyboardInterrupt:
                logger.info("\n收到中断信号，退出守护进程")
                break
            except Exception as e:
                logger.error(f"守护进程错误: {str(e)}")
                time.sleep(60)  # 出错后等待1分钟再继续

def main():
    parser = argparse.ArgumentParser(description='自动更新程序')
    parser.add_argument('--run-once', action='store_true', help='运行一次更新后退出')
    parser.add_argument('--daemon', action='store_true', help='守护进程模式')
    parser.add_argument('--frequency', choices=['static', 'daily', 'weekly', 'monthly', 'quarterly', 'yearly'],
                        help='指定频率 (仅在--run-once模式下有效)')
    
    args = parser.parse_args()
    
    # 创建日志目录
    os.makedirs('db_generator/logs', exist_ok=True)
    
    updater = AutoUpdater()
    
    if args.daemon:
        updater.daemon_mode()
    else:
        updater.run_once(frequency=args.frequency)

if __name__ == "__main__":
    main()
