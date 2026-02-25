# -*- coding: utf-8 -*-
"""
RateLimiter属性测试

使用基于属性的测试验证RateLimiter的通用正确性属性
"""

import sys
import time
from pathlib import Path
from hypothesis import given, strategies as st, settings
import pytest

# 添加父目录到路径
sys.path.insert(0, str(Path(__file__).parent))

from parameterized_updater import RateLimiter


# ============================================================================
# 属性8：最小延迟保证
# ============================================================================

@given(
    min_sleep=st.floats(min_value=0.1, max_value=1.0),
    max_sleep=st.floats(min_value=1.0, max_value=5.0),
    initial_sleep=st.floats(min_value=0.1, max_value=2.0),
    num_calls=st.integers(min_value=2, max_value=10)
)
@settings(max_examples=100, deadline=None)
def test_property_8_minimum_delay_guarantee(min_sleep, max_sleep, initial_sleep, num_calls):
    """
    **Feature: parameterized-interface-support, Property 8: 最小延迟保证**
    
    **Validates: Requirements 3.1**
    
    对任意连续的两次API调用，它们之间的时间间隔应该至少为配置的最小延迟
    
    测试策略：
    1. 创建RateLimiter实例，使用随机的min_sleep、max_sleep和initial_sleep
    2. 执行多次连续的wait()调用
    3. 测量每次wait()调用的实际延迟时间
    4. 验证每次延迟时间至少为min_sleep（允许小的时间测量误差）
    """
    # 确保initial_sleep在min_sleep和max_sleep之间
    initial_sleep = max(min_sleep, min(initial_sleep, max_sleep))
    
    # 创建限流器
    limiter = RateLimiter(
        min_sleep=min_sleep,
        max_sleep=max_sleep,
        initial_sleep=initial_sleep
    )
    
    # 执行多次wait()调用并测量延迟
    delays = []
    for _ in range(num_calls):
        start_time = time.time()
        limiter.wait()
        actual_delay = time.time() - start_time
        delays.append(actual_delay)
    
    # 验证每次延迟至少为min_sleep
    # 允许5%的误差容忍度（考虑系统调度和时间测量的不精确性）
    tolerance = 0.05
    for i, delay in enumerate(delays):
        assert delay >= min_sleep * (1 - tolerance), (
            f"第{i+1}次调用的延迟 {delay:.4f}秒 小于最小延迟 {min_sleep:.4f}秒 "
            f"(允许{tolerance*100}%误差)"
        )


# ============================================================================
# 属性9：自适应延迟响应
# ============================================================================

@given(
    min_sleep=st.floats(min_value=0.1, max_value=0.5),
    max_sleep=st.floats(min_value=2.0, max_value=5.0),
    initial_sleep=st.floats(min_value=0.3, max_value=1.0),
    num_failures=st.integers(min_value=1, max_value=5),
    num_successes=st.integers(min_value=1, max_value=10)
)
@settings(max_examples=100, deadline=None)
def test_property_9_adaptive_delay_response(min_sleep, max_sleep, initial_sleep, num_failures, num_successes):
    """
    **Feature: parameterized-interface-support, Property 9: 自适应延迟响应**
    
    **Validates: Requirements 3.2, 3.3**
    
    对任意限流错误，系统应该增加延迟时间；对任意连续成功，系统应该减少延迟时间
    
    测试策略：
    1. 创建RateLimiter实例
    2. 模拟限流错误，验证延迟时间增加
    3. 模拟连续成功，验证延迟时间减少
    4. 验证延迟时间始终在[min_sleep, max_sleep]范围内
    """
    # 确保initial_sleep在min_sleep和max_sleep之间
    initial_sleep = max(min_sleep, min(initial_sleep, max_sleep))
    
    # 创建限流器
    limiter = RateLimiter(
        min_sleep=min_sleep,
        max_sleep=max_sleep,
        initial_sleep=initial_sleep
    )
    
    # 记录初始延迟
    initial_delay = limiter.current_sleep
    
    # 测试部分1：限流错误应该增加延迟
    # 模拟限流错误消息
    rate_limit_errors = [
        "rate limit exceeded",
        "429 Too Many Requests",
        "请求过于频繁",
        "API rate limit hit"
    ]
    
    for i in range(num_failures):
        delay_before = limiter.current_sleep
        error_msg = rate_limit_errors[i % len(rate_limit_errors)]
        limiter.record_failure(error_msg)
        delay_after = limiter.current_sleep
        
        # 验证：延迟应该增加（或达到最大值）
        assert delay_after >= delay_before, (
            f"限流错误后，延迟应该增加或保持不变: "
            f"之前={delay_before:.4f}秒, 之后={delay_after:.4f}秒"
        )
        
        # 验证：延迟不应超过最大值
        assert delay_after <= max_sleep * 1.01, (  # 允许1%误差
            f"延迟不应超过最大值: {delay_after:.4f}秒 > {max_sleep:.4f}秒"
        )
    
    # 记录失败后的延迟（应该比初始延迟大）
    delay_after_failures = limiter.current_sleep
    
    # 如果有足够的失败次数，延迟应该明显增加
    if num_failures >= 2:
        assert delay_after_failures > initial_delay * 1.1, (
            f"多次限流错误后，延迟应该明显增加: "
            f"初始={initial_delay:.4f}秒, 失败后={delay_after_failures:.4f}秒"
        )
    
    # 测试部分2：连续成功应该减少延迟
    # 只有当当前延迟大于最小延迟时，才能测试减少
    if limiter.current_sleep > min_sleep * 1.1:
        delay_before_successes = limiter.current_sleep
        
        for _ in range(num_successes):
            delay_before = limiter.current_sleep
            limiter.record_success()
            delay_after = limiter.current_sleep
            
            # 验证：延迟应该减少（或达到最小值）
            assert delay_after <= delay_before * 1.01, (  # 允许小的浮点误差
                f"成功后，延迟应该减少或保持不变: "
                f"之前={delay_before:.4f}秒, 之后={delay_after:.4f}秒"
            )
            
            # 验证：延迟不应低于最小值
            assert delay_after >= min_sleep * 0.99, (  # 允许1%误差
                f"延迟不应低于最小值: {delay_after:.4f}秒 < {min_sleep:.4f}秒"
            )
        
        # 记录成功后的延迟（应该比失败后的延迟小）
        delay_after_successes = limiter.current_sleep
        
        # 如果有足够的成功次数，延迟应该明显减少
        if num_successes >= 5:
            assert delay_after_successes < delay_before_successes * 0.95, (
                f"多次成功后，延迟应该明显减少: "
                f"成功前={delay_before_successes:.4f}秒, 成功后={delay_after_successes:.4f}秒"
            )
    
    # 测试部分3：验证统计信息正确记录
    stats = limiter.get_stats()
    assert stats['failed_calls'] == num_failures, (
        f"失败调用统计不正确: 期望={num_failures}, 实际={stats['failed_calls']}"
    )
    assert stats['successful_calls'] == num_successes, (
        f"成功调用统计不正确: 期望={num_successes}, 实际={stats['successful_calls']}"
    )
    assert stats['rate_limit_hits'] == num_failures, (
        f"限流命中统计不正确: 期望={num_failures}, 实际={stats['rate_limit_hits']}"
    )


# ============================================================================
# 属性10：限流错误识别
# ============================================================================

@given(
    error_messages=st.lists(
        st.sampled_from([
            # 包含限流关键词的错误消息
            "rate limit exceeded",
            "Rate Limit Error",
            "429 Too Many Requests",
            "HTTP 429",
            "请求过于频繁",
            "请求过于频繁，请稍后再试",
            "访问频率过高",
            "API rate limit hit",
            "quota exceeded",
            "throttle error",
            "frequency limit",
            # 不包含限流关键词的错误消息
            "connection timeout",
            "network error",
            "404 not found",
            "500 internal server error",
            "invalid parameter",
            "数据格式错误",
            "接口不存在",
            "参数错误"
        ]),
        min_size=1,
        max_size=20
    )
)
@settings(max_examples=100, deadline=None)
def test_property_10_rate_limit_error_detection(error_messages):
    """
    **Feature: parameterized-interface-support, Property 10: 限流错误识别**
    
    **Validates: Requirements 3.4**
    
    对任意包含限流关键词（"rate limit"、"429"、"请求过于频繁"）的错误消息，
    系统应该识别为限流错误
    
    测试策略：
    1. 创建RateLimiter实例
    2. 使用包含和不包含限流关键词的错误消息
    3. 调用record_failure()方法
    4. 验证包含限流关键词的错误被正确识别（rate_limit_hits增加）
    5. 验证不包含限流关键词的错误不被识别为限流错误
    """
    # 定义限流关键词（与RateLimiter._detect_rate_limit()中的关键词一致）
    rate_limit_keywords = [
        'rate limit', 'too many requests', '429',
        'quota exceeded', 'throttle', '限流',
        '请求过于频繁', '访问频率', 'frequency'
    ]
    
    # 创建限流器
    limiter = RateLimiter(
        min_sleep=0.1,
        max_sleep=2.0,
        initial_sleep=0.3
    )
    
    # 分类错误消息
    expected_rate_limit_count = 0
    expected_other_error_count = 0
    
    for error_msg in error_messages:
        error_lower = error_msg.lower()
        is_rate_limit = any(keyword in error_lower for keyword in rate_limit_keywords)
        
        if is_rate_limit:
            expected_rate_limit_count += 1
        else:
            expected_other_error_count += 1
    
    # 记录初始统计
    initial_stats = limiter.get_stats()
    initial_rate_limit_hits = initial_stats['rate_limit_hits']
    
    # 处理所有错误消息
    for error_msg in error_messages:
        limiter.record_failure(error_msg)
    
    # 获取最终统计
    final_stats = limiter.get_stats()
    final_rate_limit_hits = final_stats['rate_limit_hits']
    
    # 验证：限流错误被正确识别
    actual_rate_limit_count = final_rate_limit_hits - initial_rate_limit_hits
    assert actual_rate_limit_count == expected_rate_limit_count, (
        f"限流错误识别不正确: "
        f"期望识别{expected_rate_limit_count}个限流错误, "
        f"实际识别{actual_rate_limit_count}个"
    )
    
    # 验证：总失败次数正确
    total_failures = final_stats['failed_calls'] - initial_stats['failed_calls']
    expected_total_failures = len(error_messages)
    assert total_failures == expected_total_failures, (
        f"总失败次数不正确: "
        f"期望{expected_total_failures}次失败, "
        f"实际{total_failures}次失败"
    )
    
    # 验证：如果有限流错误，延迟应该增加
    if expected_rate_limit_count > 0:
        # 创建新的限流器来测试延迟增加
        test_limiter = RateLimiter(
            min_sleep=0.1,
            max_sleep=2.0,
            initial_sleep=0.3
        )
        initial_delay = test_limiter.current_sleep
        
        # 找到第一个限流错误并记录
        for error_msg in error_messages:
            error_lower = error_msg.lower()
            is_rate_limit = any(keyword in error_lower for keyword in rate_limit_keywords)
            if is_rate_limit:
                test_limiter.record_failure(error_msg)
                break
        
        final_delay = test_limiter.current_sleep
        
        # 验证：限流错误后延迟应该增加
        assert final_delay > initial_delay, (
            f"限流错误后延迟应该增加: "
            f"初始={initial_delay:.4f}秒, 最终={final_delay:.4f}秒"
        )


if __name__ == '__main__':
    print("运行RateLimiter属性测试...")
    print("=" * 80)
    
    # 运行属性8测试
    print("\n测试属性8：最小延迟保证")
    print("-" * 80)
    test_property_8_minimum_delay_guarantee()
    print("✓ 属性8测试通过")
    
    # 运行属性9测试
    print("\n测试属性9：自适应延迟响应")
    print("-" * 80)
    test_property_9_adaptive_delay_response()
    print("✓ 属性9测试通过")
    
    # 运行属性10测试
    print("\n测试属性10：限流错误识别")
    print("-" * 80)
    test_property_10_rate_limit_error_detection()
    print("✓ 属性10测试通过")
    
    print("\n" + "=" * 80)
    print("所有属性测试通过！")
