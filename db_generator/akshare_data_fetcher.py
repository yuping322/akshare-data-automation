#!/usr/bin/env python3
"""
AKShare数据获取程序
从akshare API获取data_config中定义的所有接口数据
"""
import akshare as ak
import pandas as pd
import json
import os
import time
import logging
from datetime import datetime
from pathlib import Path
import argparse

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/fetcher.log'),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)

# 配置路径
CONFIG_FILE = "db_generator/config/interface_file_mapping.json"
DATA_DIR = "/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data"

class AKShareDataFetcher:
    """AKShare数据获取器"""
    
    def __init__(self):
        self.config = self.load_config()
        self.stats = {
            'total': 0,
            'success': 0,
            'failed': 0,
            'skipped': 0,
            'errors': []
        }
    
    def load_config(self):
        """加载配置文件"""
        with open(CONFIG_FILE, 'r', encoding='utf-8') as f:
            return json.load(f)
    
    def fetch_interface_data(self, interface_name, params=None):
        """
        获取单个接口的数据
        
        Args:
            interface_name: 接口名称
            params: 接口参数 (dict)
        
        Returns:
            DataFrame or None
        """
        try:
            # 获取akshare函数
            if not hasattr(ak, interface_name):
                logger.warning(f"接口 {interface_name} 在akshare中不存在")
                return None
            
            func = getattr(ak, interface_name)
            
            # 调用函数
            if params:
                df = func(**params)
            else:
                df = func()
            
            return df
            
        except Exception as e:
            logger.error(f"获取接口 {interface_name} 数据失败: {str(e)}")
            return None
    
    def save_data(self, df, interface_name, frequency):
        """
        保存数据到CSV文件
        
        Args:
            df: DataFrame
            interface_name: 接口名称
            frequency: 频率 (static, daily, etc.)
        """
        # 创建目录
        freq_dir = os.path.join(DATA_DIR, frequency)
        os.makedirs(freq_dir, exist_ok=True)
        
        # 保存文件
        filename = f"{interface_name}.csv"
        filepath = os.path.join(freq_dir, filename)
        
        df.to_csv(filepath, index=False, encoding='utf-8-sig')
        logger.info(f"  保存 {len(df)} 行数据到 {filepath}")
    
    def fetch_all(self, frequency=None, force=False):
        """
        获取所有接口数据
        
        Args:
            frequency: 指定频率 (None表示全部)
            force: 是否强制更新已存在的文件
        """
        logger.info("=" * 80)
        logger.info("开始获取数据")
        logger.info(f"时间: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
        logger.info(f"频率过滤: {frequency if frequency else '全部'}")
        logger.info(f"强制更新: {force}")
        logger.info("=" * 80)
        
        # 过滤接口
        interfaces = []
        for interface_name, info in self.config.items():
            freq = info.get('frequency', 'unknown')
            db = info.get('database', 'unknown')
            
            # 跳过unknown数据库
            if db == 'unknown':
                continue
            
            # 频率过滤
            if frequency and freq != frequency:
                continue
            
            interfaces.append((interface_name, info))
        
        self.stats['total'] = len(interfaces)
        logger.info(f"共需获取 {len(interfaces)} 个接口")
        logger.info("")
        
        # 获取数据
        for i, (interface_name, info) in enumerate(interfaces, 1):
            freq = info.get('frequency', 'unknown')
            db = info.get('database', 'unknown')
            
            logger.info(f"[{i}/{len(interfaces)}] {interface_name}")
            logger.info(f"  数据库: {db}, 频率: {freq}")
            
            # 检查文件是否存在
            filename = f"{interface_name}.csv"
            filepath = os.path.join(DATA_DIR, freq, filename)
            
            if os.path.exists(filepath) and not force:
                logger.info(f"  文件已存在，跳过")
                self.stats['skipped'] += 1
                continue
            
            # 获取数据
            try:
                df = self.fetch_interface_data(interface_name)
                
                if df is None or len(df) == 0:
                    logger.warning(f"  获取数据为空")
                    self.stats['failed'] += 1
                    self.stats['errors'].append({
                        'interface': interface_name,
                        'error': '数据为空'
                    })
                    continue
                
                # 保存数据
                self.save_data(df, interface_name, freq)
                self.stats['success'] += 1
                
                # 延迟，避免API限流
                time.sleep(0.5)
                
            except Exception as e:
                logger.error(f"  处理失败: {str(e)}")
                self.stats['failed'] += 1
                self.stats['errors'].append({
                    'interface': interface_name,
                    'error': str(e)
                })
            
            logger.info("")
        
        # 输出统计
        self.print_stats()
        
        # 保存报告
        self.save_report()
    
    def fetch_one(self, interface_name):
        """获取单个接口数据"""
        if interface_name not in self.config:
            logger.error(f"接口 {interface_name} 不在配置中")
            return
        
        info = self.config[interface_name]
        freq = info.get('frequency', 'unknown')
        db = info.get('database', 'unknown')
        
        logger.info(f"获取接口: {interface_name}")
        logger.info(f"数据库: {db}, 频率: {freq}")
        
        # 获取数据
        df = self.fetch_interface_data(interface_name)
        
        if df is None or len(df) == 0:
            logger.error("获取数据失败或为空")
            return
        
        # 保存数据
        self.save_data(df, interface_name, freq)
        logger.info(f"成功获取 {len(df)} 行数据")
    
    def print_stats(self):
        """打印统计信息"""
        logger.info("=" * 80)
        logger.info("获取完成")
        logger.info("=" * 80)
        logger.info(f"总接口数: {self.stats['total']}")
        logger.info(f"成功: {self.stats['success']}")
        logger.info(f"失败: {self.stats['failed']}")
        logger.info(f"跳过: {self.stats['skipped']}")
        
        if self.stats['failed'] > 0:
            logger.info(f"\n失败接口 ({self.stats['failed']}个):")
            for error in self.stats['errors'][:20]:  # 只显示前20个
                logger.info(f"  - {error['interface']}: {error['error']}")
    
    def save_report(self):
        """保存报告"""
        report = {
            'timestamp': datetime.now().isoformat(),
            'stats': self.stats
        }
        
        os.makedirs('db_generator/reports', exist_ok=True)
        report_file = 'db_generator/reports/fetch_report.json'
        
        with open(report_file, 'w', encoding='utf-8') as f:
            json.dump(report, f, ensure_ascii=False, indent=2)
        
        logger.info(f"\n报告已保存到: {report_file}")

def main():
    parser = argparse.ArgumentParser(description='AKShare数据获取程序')
    parser.add_argument('--mode', choices=['all', 'incremental', 'one'], default='incremental',
                        help='获取模式: all(全量), incremental(增量), one(单个)')
    parser.add_argument('--frequency', choices=['static', 'daily', 'weekly', 'monthly', 'quarterly', 'yearly', 'realtime'],
                        help='指定频率')
    parser.add_argument('--interface', help='指定接口名称 (mode=one时使用)')
    parser.add_argument('--force', action='store_true', help='强制更新已存在的文件')
    
    args = parser.parse_args()
    
    # 创建日志目录
    os.makedirs('db_generator/logs', exist_ok=True)
    
    fetcher = AKShareDataFetcher()
    
    if args.mode == 'one':
        if not args.interface:
            logger.error("mode=one时必须指定--interface参数")
            return
        fetcher.fetch_one(args.interface)
    else:
        force = args.force or (args.mode == 'all')
        fetcher.fetch_all(frequency=args.frequency, force=force)

if __name__ == "__main__":
    main()
