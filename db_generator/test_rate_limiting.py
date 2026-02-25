#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
测试智能API限流功能

测试场景:
1. 根据接口数量动态调整延迟
2. 检测到限流时自动增加延迟
3. 记录API调用统计
"""

import sys
import logging
from update_by_database import DatabaseUpdater

# 配置日志
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s'
)
logger = logging.getLogger(__name__)


def test_dynamic_sleep_adjustment():
    """测试动态延迟调整"""
    logger.info("\n" + "="*80)
    logger.info("测试1: 动态延迟调整")
    logger.info("="*80)
    
    updater = DatabaseUpdater(
        database_name="test",
        sleep_seconds=0.5
    )
    
    # 测试不同接口数量的延迟调整
    test_cases = [
        (300, 0.3),  # 大量接口，最小延迟
        (150, 0.5),  # 中等接口，中等延迟
        (80, 0.8),   # 较少接口，较大延迟
        (30, 1.0),   # 少量接口，最大延迟
    ]
    
    for interface_count, expected_sleep in test_cases:
        updater._adjust_sleep_time(interface_count)
        actual_sleep = updater.current_sleep
        
        logger.info(f"接口数: {interface_count}, 预期延迟: {expected_sleep}秒, 实际延迟: {actual_sleep}秒")
        
        if abs(actual_sleep - expected_sleep) < 0.01:
            logger.info("✅ 通过")
        else:
            logger.error(f"❌ 失败: 预期 {expected_sleep}, 实际 {actual_sleep}")
            return False
    
    logger.info("\n✅ 测试1通过: 动态延迟调整正常")
    return True


def test_rate_limit_detection():
    """测试限流检测"""
    logger.info("\n" + "="*80)
    logger.info("测试2: 限流检测")
    logger.info("="*80)
    
    updater = DatabaseUpdater(
        database_name="test",
        sleep_seconds=0.5
    )
    
    # 测试限流关键词检测
    test_cases = [
        ("rate limit exceeded", True),
        ("too many requests", True),
        ("HTTP 429 error", True),
        ("请求过于频繁", True),
        ("quota exceeded", True),
        ("normal error", False),
        ("connection timeout", False),
    ]
    
    for error_msg, should_detect in test_cases:
        detected = updater._detect_rate_limit(error_msg)
        
        logger.info(f"错误信息: '{error_msg}', 预期检测: {should_detect}, 实际检测: {detected}")
        
        if detected == should_detect:
            logger.info("✅ 通过")
        else:
            logger.error(f"❌ 失败: 预期 {should_detect}, 实际 {detected}")
            return False
    
    logger.info("\n✅ 测试2通过: 限流检测正常")
    return True


def test_rate_limit_handling():
    """测试限流处理"""
    logger.info("\n" + "="*80)
    logger.info("测试3: 限流处理")
    logger.info("="*80)
    
    updater = DatabaseUpdater(
        database_name="test",
        sleep_seconds=0.5
    )
    
    initial_sleep = updater.current_sleep
    logger.info(f"初始延迟: {initial_sleep}秒")
    
    # 模拟检测到限流
    updater._handle_rate_limit()
    
    after_limit_sleep = updater.current_sleep
    logger.info(f"限流后延迟: {after_limit_sleep}秒")
    
    if after_limit_sleep > initial_sleep:
        logger.info("✅ 限流后延迟增加")
    else:
        logger.error("❌ 限流后延迟未增加")
        return False
    
    if updater.rate_limit_detected:
        logger.info("✅ 限流标志已设置")
    else:
        logger.error("❌ 限流标志未设置")
        return False
    
    if updater.api_stats['rate_limit_hits'] == 1:
        logger.info("✅ 限流次数统计正确")
    else:
        logger.error("❌ 限流次数统计错误")
        return False
    
    logger.info("\n✅ 测试3通过: 限流处理正常")
    return True


def test_success_handling():
    """测试成功处理"""
    logger.info("\n" + "="*80)
    logger.info("测试4: 成功处理")
    logger.info("="*80)
    
    updater = DatabaseUpdater(
        database_name="test",
        sleep_seconds=2.0
    )
    
    # 模拟限流后的状态
    updater.rate_limit_detected = True
    updater.current_sleep = 2.0
    
    initial_sleep = updater.current_sleep
    logger.info(f"初始延迟: {initial_sleep}秒")
    
    # 模拟多次成功调用
    for i in range(5):
        updater._handle_success()
        logger.info(f"第{i+1}次成功后延迟: {updater.current_sleep:.2f}秒")
    
    final_sleep = updater.current_sleep
    
    if final_sleep < initial_sleep:
        logger.info("✅ 成功后延迟逐步减少")
    else:
        logger.error("❌ 成功后延迟未减少")
        return False
    
    if updater.consecutive_failures == 0:
        logger.info("✅ 连续失败计数已重置")
    else:
        logger.error("❌ 连续失败计数未重置")
        return False
    
    logger.info("\n✅ 测试4通过: 成功处理正常")
    return True


def test_failure_handling():
    """测试失败处理"""
    logger.info("\n" + "="*80)
    logger.info("测试5: 失败处理")
    logger.info("="*80)
    
    updater = DatabaseUpdater(
        database_name="test",
        sleep_seconds=0.5
    )
    
    initial_sleep = updater.current_sleep
    logger.info(f"初始延迟: {initial_sleep}秒")
    
    # 模拟连续失败（非限流错误）
    for i in range(3):
        updater._handle_failure("connection timeout")
        logger.info(f"第{i+1}次失败后延迟: {updater.current_sleep:.2f}秒, 连续失败: {updater.consecutive_failures}")
    
    final_sleep = updater.current_sleep
    
    if final_sleep > initial_sleep:
        logger.info("✅ 连续失败后延迟增加")
    else:
        logger.error("❌ 连续失败后延迟未增加")
        return False
    
    if updater.consecutive_failures == 3:
        logger.info("✅ 连续失败计数正确")
    else:
        logger.error("❌ 连续失败计数错误")
        return False
    
    logger.info("\n✅ 测试5通过: 失败处理正常")
    return True


def test_api_stats_recording():
    """测试API统计记录"""
    logger.info("\n" + "="*80)
    logger.info("测试6: API统计记录")
    logger.info("="*80)
    
    updater = DatabaseUpdater(
        database_name="test",
        sleep_seconds=0.5
    )
    
    # 记录一些API调用
    updater._record_api_call(success=True, delay_time=0.5)
    updater._record_api_call(success=True, delay_time=0.6)
    updater._record_api_call(success=False, delay_time=0.7)
    updater._record_api_call(success=True, delay_time=0.8)
    
    stats = updater.api_stats
    
    logger.info(f"总调用: {stats['total_calls']}")
    logger.info(f"成功调用: {stats['successful_calls']}")
    logger.info(f"失败调用: {stats['failed_calls']}")
    logger.info(f"总延迟时间: {stats['total_delay_time']:.2f}秒")
    logger.info(f"平均延迟: {stats['avg_delay']:.2f}秒")
    
    if stats['total_calls'] == 4:
        logger.info("✅ 总调用次数正确")
    else:
        logger.error("❌ 总调用次数错误")
        return False
    
    if stats['successful_calls'] == 3:
        logger.info("✅ 成功调用次数正确")
    else:
        logger.error("❌ 成功调用次数错误")
        return False
    
    if stats['failed_calls'] == 1:
        logger.info("✅ 失败调用次数正确")
    else:
        logger.error("❌ 失败调用次数错误")
        return False
    
    expected_avg = (0.5 + 0.6 + 0.7 + 0.8) / 4
    if abs(stats['avg_delay'] - expected_avg) < 0.01:
        logger.info("✅ 平均延迟计算正确")
    else:
        logger.error("❌ 平均延迟计算错误")
        return False
    
    logger.info("\n✅ 测试6通过: API统计记录正常")
    return True


def main():
    """运行所有测试"""
    logger.info("\n" + "="*80)
    logger.info("智能API限流功能测试")
    logger.info("="*80)
    
    tests = [
        ("动态延迟调整", test_dynamic_sleep_adjustment),
        ("限流检测", test_rate_limit_detection),
        ("限流处理", test_rate_limit_handling),
        ("成功处理", test_success_handling),
        ("失败处理", test_failure_handling),
        ("API统计记录", test_api_stats_recording),
    ]
    
    passed = 0
    failed = 0
    
    for test_name, test_func in tests:
        try:
            if test_func():
                passed += 1
            else:
                failed += 1
        except Exception as e:
            logger.error(f"❌ 测试 '{test_name}' 异常: {e}")
            failed += 1
    
    # 打印总结
    logger.info("\n" + "="*80)
    logger.info("测试总结")
    logger.info("="*80)
    logger.info(f"总测试数: {len(tests)}")
    logger.info(f"通过: {passed}")
    logger.info(f"失败: {failed}")
    
    if failed == 0:
        logger.info("\n🎉 所有测试通过!")
        return 0
    else:
        logger.error(f"\n❌ {failed} 个测试失败")
        return 1


if __name__ == '__main__':
    sys.exit(main())
