#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
统一的日常数据更新脚本
同时更新个股和指数数据
"""

import os
import sys
import subprocess
import logging
from datetime import datetime

# 配置日志
logging.basicConfig(
    level=logging.INFO, 
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.StreamHandler(),
        logging.FileHandler(f'daily_update_{datetime.now().strftime("%Y%m%d")}.log')
    ]
)
logger = logging.getLogger(__name__)

def run_command(command, description):
    """运行命令并记录结果"""
    logger.info(f"开始 {description}...")
    logger.info(f"执行命令: {command}")
    
    try:
        start_time = datetime.now()
        result = subprocess.run(command, shell=True, capture_output=True, text=True)
        end_time = datetime.now()
        elapsed = end_time - start_time
        
        if result.returncode == 0:
            logger.info(f"✅ {description} 成功完成 (耗时: {elapsed})")
            if result.stdout:
                logger.info(f"输出: {result.stdout.strip()}")
        else:
            logger.error(f"❌ {description} 失败 (返回码: {result.returncode})")
            if result.stderr:
                logger.error(f"错误: {result.stderr.strip()}")
            return False
            
    except Exception as e:
        logger.error(f"❌ {description} 执行异常: {e}")
        return False
    
    return True

def check_data_status():
    """检查数据状态"""
    logger.info("=" * 60)
    logger.info("检查数据更新前状态")
    logger.info("=" * 60)
    
    # 检查个股数据
    logger.info("📊 个股数据状态:")
    run_command("python3 code/check_db.py", "个股数据状态检查")
    
    # 检查指数数据
    logger.info("\n📈 指数数据状态:")
    run_command("python3 index_code/check_index_db.py", "指数数据状态检查")

def update_stock_data():
    """更新个股数据"""
    logger.info("=" * 60)
    logger.info("开始更新个股数据")
    logger.info("=" * 60)
    
    # 更新个股数据
    success = run_command(
        "python3 code/update_manager.py update --sleep 1.5", 
        "个股数据更新"
    )
    
    if success:
        logger.info("✅ 个股数据更新完成")
    else:
        logger.error("❌ 个股数据更新失败")
    
    return success

def update_index_data():
    """更新指数数据"""
    logger.info("=" * 60)
    logger.info("开始更新指数数据")
    logger.info("=" * 60)
    
    # 更新指数数据
    success = run_command(
        "python3 index_code/index_manager.py update --sleep 1.0", 
        "指数数据更新"
    )
    
    if success:
        logger.info("✅ 指数数据更新完成")
    else:
        logger.error("❌ 指数数据更新失败")
    
    return success

def generate_summary_report():
    """生成更新后的汇总报告"""
    logger.info("=" * 60)
    logger.info("生成更新后汇总报告")
    logger.info("=" * 60)
    
    # 个股数据汇总
    logger.info("📊 个股数据更新后状态:")
    run_command("python3 code/check_db.py", "个股数据最终状态")
    
    # 指数数据汇总
    logger.info("\n📈 指数数据更新后状态:")
    run_command("python3 index_code/check_index_db.py", "指数数据最终状态")

def main():
    """主函数"""
    logger.info("🚀 开始日常数据更新")
    logger.info(f"更新时间: {datetime.now()}")
    logger.info("=" * 60)
    
    start_time = datetime.now()
    
    try:
        # 1. 检查更新前状态
        check_data_status()
        
        # 2. 更新个股数据
        stock_success = update_stock_data()
        
        # 3. 更新指数数据
        index_success = update_index_data()
        
        # 4. 生成汇总报告
        generate_summary_report()
        
        # 5. 总结
        end_time = datetime.now()
        elapsed = end_time - start_time
        
        logger.info("=" * 60)
        logger.info("📊 日常更新完成汇总")
        logger.info("=" * 60)
        logger.info(f"开始时间: {start_time}")
        logger.info(f"结束时间: {end_time}")
        logger.info(f"总耗时: {elapsed}")
        
        if stock_success and index_success:
            logger.info("✅ 所有数据更新成功!")
            return 0
        elif stock_success or index_success:
            logger.warning("⚠️ 部分数据更新成功")
            return 1
        else:
            logger.error("❌ 所有数据更新失败")
            return 2
            
    except KeyboardInterrupt:
        logger.warning("⚠️ 用户中断更新")
        return 3
    except Exception as e:
        logger.error(f"❌ 更新过程中发生异常: {e}")
        import traceback
        traceback.print_exc()
        return 4

if __name__ == "__main__":
    sys.exit(main())