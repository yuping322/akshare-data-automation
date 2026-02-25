#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
CheckpointManager单元测试
验证检查点管理器的基本功能
"""

import json
import tempfile
from pathlib import Path
from datetime import datetime
import sys
import os

# 添加父目录到路径以便导入
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from db_generator.parameterized_updater import CheckpointManager


def test_checkpoint_manager_basic():
    """测试CheckpointManager基本功能"""
    
    # 创建临时目录
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "checkpoints" / "test_checkpoint.json"
        
        # 测试1: 初始化和加载空检查点
        print("测试1: 初始化和加载空检查点")
        manager = CheckpointManager(str(checkpoint_file))
        assert manager.checkpoint_data is not None
        assert 'completed_interfaces' in manager.checkpoint_data
        assert 'failed_interfaces' in manager.checkpoint_data
        assert len(manager.get_completed_interfaces()) == 0
        print("✓ 初始化成功，空检查点正确")
        
        # 测试2: 保存完成的接口
        print("\n测试2: 保存完成的接口")
        manager.save(
            interface_name="test_interface_1",
            status="completed",
            codes_processed=100,
            rows_imported=5000
        )
        assert manager.is_completed("test_interface_1")
        assert "test_interface_1" in manager.get_completed_interfaces()
        print("✓ 保存完成接口成功")
        
        # 测试3: 保存失败的接口
        print("\n测试3: 保存失败的接口")
        manager.save(
            interface_name="test_interface_2",
            status="failed",
            error="API rate limit exceeded"
        )
        assert not manager.is_completed("test_interface_2")
        assert "test_interface_2" not in manager.get_completed_interfaces()
        print("✓ 保存失败接口成功")
        
        # 测试4: 检查点文件持久化
        print("\n测试4: 检查点文件持久化")
        assert checkpoint_file.exists()
        with open(checkpoint_file, 'r', encoding='utf-8') as f:
            data = json.load(f)
        assert len(data['completed_interfaces']) == 1
        assert len(data['failed_interfaces']) == 1
        assert data['completed_interfaces'][0]['interface_name'] == "test_interface_1"
        assert data['failed_interfaces'][0]['interface_name'] == "test_interface_2"
        print("✓ 检查点文件持久化成功")
        
        # 测试5: 从文件重新加载
        print("\n测试5: 从文件重新加载")
        manager2 = CheckpointManager(str(checkpoint_file))
        assert manager2.is_completed("test_interface_1")
        assert not manager2.is_completed("test_interface_2")
        assert len(manager2.get_completed_interfaces()) == 1
        print("✓ 从文件重新加载成功")
        
        # 测试6: 更新已存在的接口状态
        print("\n测试6: 更新已存在的接口状态")
        manager2.save(
            interface_name="test_interface_2",
            status="completed",
            codes_processed=50,
            rows_imported=2000
        )
        assert manager2.is_completed("test_interface_2")
        assert "test_interface_2" in manager2.get_completed_interfaces()
        assert len(manager2.checkpoint_data['failed_interfaces']) == 0
        print("✓ 更新接口状态成功")
        
        # 测试7: 多个完成的接口
        print("\n测试7: 多个完成的接口")
        manager2.save("test_interface_3", "completed", codes_processed=200, rows_imported=10000)
        manager2.save("test_interface_4", "completed", codes_processed=150, rows_imported=7500)
        completed = manager2.get_completed_interfaces()
        assert len(completed) == 4
        assert "test_interface_1" in completed
        assert "test_interface_2" in completed
        assert "test_interface_3" in completed
        assert "test_interface_4" in completed
        print("✓ 多个完成接口管理成功")
        
        # 测试8: 检查点数据结构完整性
        print("\n测试8: 检查点数据结构完整性")
        with open(checkpoint_file, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        assert 'last_updated' in data
        assert data['last_updated'] is not None
        
        for interface in data['completed_interfaces']:
            assert 'interface_name' in interface
            assert 'status' in interface
            assert 'timestamp' in interface
            assert interface['status'] == 'completed'
        
        print("✓ 检查点数据结构完整")
        
        print("\n" + "=" * 60)
        print("所有测试通过！✓")
        print("=" * 60)


if __name__ == '__main__':
    test_checkpoint_manager_basic()



# ============================================================================
# 基于属性的测试 (Property-Based Tests)
# ============================================================================

from hypothesis import given, strategies as st, settings
from hypothesis import assume


# 策略：生成接口名称
interface_names = st.text(
    alphabet=st.characters(whitelist_categories=('Lu', 'Ll', 'Nd'), whitelist_characters='_-'),
    min_size=1,
    max_size=50
)

# 策略：生成状态
statuses = st.sampled_from(['completed', 'failed'])

# 策略：生成正整数
positive_integers = st.integers(min_value=1, max_value=100000)

# 策略：生成错误消息
error_messages = st.text(min_size=1, max_size=200)


@given(
    interface_name=interface_names,
    status=statuses,
    codes_processed=st.one_of(st.none(), positive_integers),
    rows_imported=st.one_of(st.none(), positive_integers),
    error=st.one_of(st.none(), error_messages)
)
@settings(max_examples=100, deadline=None)
def test_property_12_checkpoint_save_completeness(
    interface_name, status, codes_processed, rows_imported, error
):
    """
    **Feature: parameterized-interface-support, Property 12: 检查点保存完整性**
    
    对任意完成的接口，检查点应该包含接口名称、完成时间和状态
    **验证需求：4.1, 4.2**
    
    属性：对任意接口名称和状态，保存后的检查点应该包含：
    1. 接口名称 (interface_name)
    2. 时间戳 (timestamp)
    3. 状态 (status)
    4. 如果提供了额外信息（codes_processed, rows_imported, error），也应该被保存
    """
    # 创建临时检查点文件
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test_checkpoint.json"
        manager = CheckpointManager(str(checkpoint_file))
        
        # 准备保存参数
        save_kwargs = {}
        if codes_processed is not None:
            save_kwargs['codes_processed'] = codes_processed
        if rows_imported is not None:
            save_kwargs['rows_imported'] = rows_imported
        if error is not None:
            save_kwargs['error'] = error
        
        # 保存检查点
        manager.save(interface_name, status, **save_kwargs)
        
        # 验证检查点数据结构
        assert 'last_updated' in manager.checkpoint_data
        assert manager.checkpoint_data['last_updated'] is not None
        
        # 根据状态验证记录位置
        if status == 'completed':
            records = manager.checkpoint_data['completed_interfaces']
        else:  # status == 'failed'
            records = manager.checkpoint_data['failed_interfaces']
        
        # 查找对应的接口记录
        matching_records = [r for r in records if r['interface_name'] == interface_name]
        assert len(matching_records) == 1, f"应该有且仅有一条记录，实际有 {len(matching_records)} 条"
        
        record = matching_records[0]
        
        # 属性1: 必须包含接口名称
        assert 'interface_name' in record
        assert record['interface_name'] == interface_name
        
        # 属性2: 必须包含时间戳
        assert 'timestamp' in record
        assert record['timestamp'] is not None
        # 验证时间戳格式（ISO 8601）
        try:
            datetime.fromisoformat(record['timestamp'])
        except ValueError:
            assert False, f"时间戳格式无效: {record['timestamp']}"
        
        # 属性3: 必须包含状态
        assert 'status' in record
        assert record['status'] == status
        
        # 属性4: 如果提供了额外信息，应该被保存
        if codes_processed is not None:
            assert 'codes_processed' in record
            assert record['codes_processed'] == codes_processed
        
        if rows_imported is not None:
            assert 'rows_imported' in record
            assert record['rows_imported'] == rows_imported
        
        if error is not None:
            assert 'error' in record
            assert record['error'] == error
        
        # 属性5: 检查点应该可以持久化到文件
        assert checkpoint_file.exists()
        
        # 属性6: 从文件重新加载应该得到相同的数据
        with open(checkpoint_file, 'r', encoding='utf-8') as f:
            file_data = json.load(f)
        
        if status == 'completed':
            file_records = file_data['completed_interfaces']
        else:
            file_records = file_data['failed_interfaces']
        
        file_matching = [r for r in file_records if r['interface_name'] == interface_name]
        assert len(file_matching) == 1
        assert file_matching[0] == record


def test_property_12_manual_examples():
    """
    手动测试一些重要的边缘情况
    """
    print("\n测试属性12的边缘情况:")
    
    # 边缘情况1: 最小接口名称
    print("  - 测试最小接口名称")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        manager = CheckpointManager(str(checkpoint_file))
        manager.save("a", "completed")
        assert manager.is_completed("a")
        print("    ✓ 最小接口名称测试通过")
    
    # 边缘情况2: 长接口名称
    print("  - 测试长接口名称")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        manager = CheckpointManager(str(checkpoint_file))
        long_name = "a" * 100
        manager.save(long_name, "completed")
        assert manager.is_completed(long_name)
        print("    ✓ 长接口名称测试通过")
    
    # 边缘情况3: 包含特殊字符的接口名称
    print("  - 测试特殊字符接口名称")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        manager = CheckpointManager(str(checkpoint_file))
        special_name = "test_interface-123_ABC"
        manager.save(special_name, "completed")
        assert manager.is_completed(special_name)
        print("    ✓ 特殊字符接口名称测试通过")
    
    # 边缘情况4: 大数值
    print("  - 测试大数值")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        manager = CheckpointManager(str(checkpoint_file))
        manager.save("test", "completed", codes_processed=999999, rows_imported=9999999)
        records = manager.checkpoint_data['completed_interfaces']
        assert records[0]['codes_processed'] == 999999
        assert records[0]['rows_imported'] == 9999999
        print("    ✓ 大数值测试通过")
    
    # 边缘情况5: 长错误消息
    print("  - 测试长错误消息")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        manager = CheckpointManager(str(checkpoint_file))
        long_error = "Error: " + "x" * 500
        manager.save("test", "failed", error=long_error)
        records = manager.checkpoint_data['failed_interfaces']
        assert records[0]['error'] == long_error
        print("    ✓ 长错误消息测试通过")
    
    print("  所有边缘情况测试通过！✓")


@given(
    completed_interfaces=st.lists(
        st.fixed_dictionaries({
            'interface_name': interface_names,
            'status': st.just('completed'),
            'timestamp': st.datetimes(
                min_value=datetime(2020, 1, 1),
                max_value=datetime(2030, 12, 31)
            ).map(lambda dt: dt.isoformat()),
            'codes_processed': positive_integers,
            'rows_imported': positive_integers
        }),
        min_size=0,
        max_size=20
    ),
    failed_interfaces=st.lists(
        st.fixed_dictionaries({
            'interface_name': interface_names,
            'status': st.just('failed'),
            'timestamp': st.datetimes(
                min_value=datetime(2020, 1, 1),
                max_value=datetime(2030, 12, 31)
            ).map(lambda dt: dt.isoformat()),
            'error': error_messages
        }),
        min_size=0,
        max_size=20
    ),
    last_updated=st.one_of(
        st.none(),
        st.datetimes(
            min_value=datetime(2020, 1, 1),
            max_value=datetime(2030, 12, 31)
        ).map(lambda dt: dt.isoformat())
    )
)
@settings(max_examples=100, deadline=None)
def test_property_13_checkpoint_serialization_roundtrip(
    completed_interfaces, failed_interfaces, last_updated
):
    """
    **Feature: parameterized-interface-support, Property 13: 检查点序列化往返**
    
    对任意检查点数据，保存到JSON文件然后加载，应该得到等价的数据结构
    **验证需求：4.5**
    
    属性：对任意检查点数据结构，执行以下操作后应该得到等价的数据：
    1. 创建检查点数据
    2. 保存到JSON文件
    3. 从JSON文件加载
    4. 加载后的数据应该与原始数据等价
    """
    # 创建临时检查点文件
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test_checkpoint.json"
        
        # 创建原始检查点数据
        original_data = {
            'last_updated': last_updated,
            'completed_interfaces': completed_interfaces,
            'failed_interfaces': failed_interfaces
        }
        
        # 手动保存到文件（模拟CheckpointManager的保存逻辑）
        with open(checkpoint_file, 'w', encoding='utf-8') as f:
            json.dump(original_data, f, ensure_ascii=False, indent=2)
        
        # 使用CheckpointManager加载
        manager = CheckpointManager(str(checkpoint_file))
        loaded_data = manager.checkpoint_data
        
        # 属性1: 加载后的数据应该包含所有必需字段
        assert 'last_updated' in loaded_data
        assert 'completed_interfaces' in loaded_data
        assert 'failed_interfaces' in loaded_data
        
        # 属性2: last_updated应该相同
        assert loaded_data['last_updated'] == original_data['last_updated']
        
        # 属性3: completed_interfaces应该相同（数量和内容）
        assert len(loaded_data['completed_interfaces']) == len(original_data['completed_interfaces'])
        for original, loaded in zip(original_data['completed_interfaces'], loaded_data['completed_interfaces']):
            assert loaded['interface_name'] == original['interface_name']
            assert loaded['status'] == original['status']
            assert loaded['timestamp'] == original['timestamp']
            assert loaded['codes_processed'] == original['codes_processed']
            assert loaded['rows_imported'] == original['rows_imported']
        
        # 属性4: failed_interfaces应该相同（数量和内容）
        assert len(loaded_data['failed_interfaces']) == len(original_data['failed_interfaces'])
        for original, loaded in zip(original_data['failed_interfaces'], loaded_data['failed_interfaces']):
            assert loaded['interface_name'] == original['interface_name']
            assert loaded['status'] == original['status']
            assert loaded['timestamp'] == original['timestamp']
            assert loaded['error'] == original['error']
        
        # 属性5: 再次保存后，文件内容应该保持一致
        # 使用manager保存一个新接口
        if len(completed_interfaces) > 0:
            test_interface = completed_interfaces[0]['interface_name']
            manager.save(
                test_interface,
                'completed',
                codes_processed=completed_interfaces[0]['codes_processed'],
                rows_imported=completed_interfaces[0]['rows_imported']
            )
            
            # 重新加载并验证
            manager2 = CheckpointManager(str(checkpoint_file))
            assert manager2.is_completed(test_interface)
        
        # 属性6: 序列化往返应该保持数据类型
        # 验证整数类型保持为整数（不变成字符串）
        for interface in loaded_data['completed_interfaces']:
            if 'codes_processed' in interface:
                assert isinstance(interface['codes_processed'], int)
            if 'rows_imported' in interface:
                assert isinstance(interface['rows_imported'], int)
        
        # 属性7: 空列表应该正确处理
        if len(original_data['completed_interfaces']) == 0:
            assert loaded_data['completed_interfaces'] == []
        if len(original_data['failed_interfaces']) == 0:
            assert loaded_data['failed_interfaces'] == []


def test_property_13_manual_examples():
    """
    手动测试属性13的重要边缘情况
    """
    print("\n测试属性13的边缘情况:")
    
    # 边缘情况1: 空检查点
    print("  - 测试空检查点序列化往返")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 创建空检查点
        empty_data = {
            'last_updated': None,
            'completed_interfaces': [],
            'failed_interfaces': []
        }
        
        with open(checkpoint_file, 'w', encoding='utf-8') as f:
            json.dump(empty_data, f)
        
        # 加载并验证
        manager = CheckpointManager(str(checkpoint_file))
        assert manager.checkpoint_data['last_updated'] is None
        assert len(manager.checkpoint_data['completed_interfaces']) == 0
        assert len(manager.checkpoint_data['failed_interfaces']) == 0
        print("    ✓ 空检查点测试通过")
    
    # 边缘情况2: 只有completed_interfaces
    print("  - 测试只有completed_interfaces")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        data = {
            'last_updated': datetime.now().isoformat(),
            'completed_interfaces': [
                {
                    'interface_name': 'test1',
                    'status': 'completed',
                    'timestamp': datetime.now().isoformat(),
                    'codes_processed': 100,
                    'rows_imported': 5000
                }
            ],
            'failed_interfaces': []
        }
        
        with open(checkpoint_file, 'w', encoding='utf-8') as f:
            json.dump(data, f)
        
        manager = CheckpointManager(str(checkpoint_file))
        assert len(manager.checkpoint_data['completed_interfaces']) == 1
        assert manager.is_completed('test1')
        print("    ✓ 只有completed_interfaces测试通过")
    
    # 边缘情况3: 只有failed_interfaces
    print("  - 测试只有failed_interfaces")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        data = {
            'last_updated': datetime.now().isoformat(),
            'completed_interfaces': [],
            'failed_interfaces': [
                {
                    'interface_name': 'test2',
                    'status': 'failed',
                    'timestamp': datetime.now().isoformat(),
                    'error': 'API rate limit exceeded'
                }
            ]
        }
        
        with open(checkpoint_file, 'w', encoding='utf-8') as f:
            json.dump(data, f)
        
        manager = CheckpointManager(str(checkpoint_file))
        assert len(manager.checkpoint_data['failed_interfaces']) == 1
        assert not manager.is_completed('test2')
        print("    ✓ 只有failed_interfaces测试通过")
    
    # 边缘情况4: 大量接口
    print("  - 测试大量接口序列化往返")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 创建100个接口记录
        completed = [
            {
                'interface_name': f'interface_{i}',
                'status': 'completed',
                'timestamp': datetime.now().isoformat(),
                'codes_processed': i * 10,
                'rows_imported': i * 100
            }
            for i in range(50)
        ]
        
        failed = [
            {
                'interface_name': f'failed_interface_{i}',
                'status': 'failed',
                'timestamp': datetime.now().isoformat(),
                'error': f'Error {i}'
            }
            for i in range(50)
        ]
        
        data = {
            'last_updated': datetime.now().isoformat(),
            'completed_interfaces': completed,
            'failed_interfaces': failed
        }
        
        with open(checkpoint_file, 'w', encoding='utf-8') as f:
            json.dump(data, f)
        
        manager = CheckpointManager(str(checkpoint_file))
        assert len(manager.checkpoint_data['completed_interfaces']) == 50
        assert len(manager.checkpoint_data['failed_interfaces']) == 50
        assert manager.is_completed('interface_0')
        assert manager.is_completed('interface_49')
        assert not manager.is_completed('failed_interface_0')
        print("    ✓ 大量接口测试通过")
    
    # 边缘情况5: Unicode字符
    print("  - 测试Unicode字符序列化往返")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        data = {
            'last_updated': datetime.now().isoformat(),
            'completed_interfaces': [
                {
                    'interface_name': '股票接口_测试',
                    'status': 'completed',
                    'timestamp': datetime.now().isoformat(),
                    'codes_processed': 100,
                    'rows_imported': 5000
                }
            ],
            'failed_interfaces': [
                {
                    'interface_name': '基金接口_失败',
                    'status': 'failed',
                    'timestamp': datetime.now().isoformat(),
                    'error': 'API限流错误：请求过于频繁'
                }
            ]
        }
        
        with open(checkpoint_file, 'w', encoding='utf-8') as f:
            json.dump(data, f, ensure_ascii=False)
        
        manager = CheckpointManager(str(checkpoint_file))
        assert manager.is_completed('股票接口_测试')
        assert not manager.is_completed('基金接口_失败')
        
        # 验证错误消息中的中文字符
        failed = manager.checkpoint_data['failed_interfaces'][0]
        assert '限流' in failed['error']
        print("    ✓ Unicode字符测试通过")
    
    # 边缘情况6: 损坏的JSON文件
    print("  - 测试损坏的JSON文件处理")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 写入无效的JSON
        with open(checkpoint_file, 'w', encoding='utf-8') as f:
            f.write("{ invalid json }")
        
        # CheckpointManager应该创建新的空检查点
        manager = CheckpointManager(str(checkpoint_file))
        assert len(manager.checkpoint_data['completed_interfaces']) == 0
        assert len(manager.checkpoint_data['failed_interfaces']) == 0
        print("    ✓ 损坏JSON文件处理测试通过")
    
    print("  所有边缘情况测试通过！✓")


if __name__ == '__main__':
    # 运行单元测试
    test_checkpoint_manager_basic()
    
    # 运行属性测试
    print("\n" + "=" * 60)
    print("运行属性测试 (Property-Based Tests)")
    print("=" * 60)
    
    # 运行属性12边缘情况测试
    test_property_12_manual_examples()
    
    # 运行属性12基于属性的测试
    print("\n运行属性12的基于属性测试 (100次迭代)...")
    test_property_12_checkpoint_save_completeness()
    print("✓ 属性12测试通过 (100次迭代)")
    
    # 运行属性13边缘情况测试
    test_property_13_manual_examples()
    
    # 运行属性13基于属性的测试
    print("\n运行属性13的基于属性测试 (100次迭代)...")
    test_property_13_checkpoint_serialization_roundtrip()
    print("✓ 属性13测试通过 (100次迭代)")
    
    print("\n" + "=" * 60)
    print("所有测试完成！✓")
    print("=" * 60)


# ============================================================================
# 属性14: 检查点恢复正确性
# ============================================================================

@given(
    interfaces_to_complete=st.lists(
        interface_names,
        min_size=1,
        max_size=20,
        unique=True
    ),
    interfaces_to_process=st.lists(
        interface_names,
        min_size=1,
        max_size=20,
        unique=True
    )
)
@settings(max_examples=100, deadline=None)
def test_property_14_checkpoint_recovery_correctness(
    interfaces_to_complete, interfaces_to_process
):
    """
    **Feature: parameterized-interface-support, Property 14: 检查点恢复正确性**
    
    对任意包含已完成接口的检查点，系统启动后应该跳过这些接口
    **验证需求：4.3, 4.4**
    
    属性：给定一组已完成的接口和一组待处理的接口：
    1. 已完成的接口应该被识别为已完成
    2. 未完成的接口应该被识别为未完成
    3. 系统应该能够区分已完成和未完成的接口
    4. 从检查点恢复后，已完成接口的状态应该保持不变
    """
    # 创建临时检查点文件
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test_checkpoint.json"
        
        # 第一阶段：保存已完成的接口
        manager1 = CheckpointManager(str(checkpoint_file))
        
        for interface_name in interfaces_to_complete:
            manager1.save(
                interface_name,
                'completed',
                codes_processed=100,
                rows_imported=5000
            )
        
        # 属性1: 所有已完成的接口应该被标记为已完成
        for interface_name in interfaces_to_complete:
            assert manager1.is_completed(interface_name), \
                f"接口 {interface_name} 应该被标记为已完成"
        
        # 属性2: 已完成接口列表应该包含所有已完成的接口
        completed_list = manager1.get_completed_interfaces()
        assert len(completed_list) == len(interfaces_to_complete), \
            f"已完成接口数量不匹配: 期望 {len(interfaces_to_complete)}, 实际 {len(completed_list)}"
        
        for interface_name in interfaces_to_complete:
            assert interface_name in completed_list, \
                f"接口 {interface_name} 应该在已完成列表中"
        
        # 第二阶段：模拟系统重启，从检查点恢复
        manager2 = CheckpointManager(str(checkpoint_file))
        
        # 属性3: 恢复后，已完成的接口应该仍然被识别为已完成
        for interface_name in interfaces_to_complete:
            assert manager2.is_completed(interface_name), \
                f"恢复后，接口 {interface_name} 应该仍然被标记为已完成"
        
        # 属性4: 恢复后，已完成接口列表应该保持一致
        completed_list_after_recovery = manager2.get_completed_interfaces()
        assert set(completed_list_after_recovery) == set(interfaces_to_complete), \
            "恢复后的已完成接口列表应该与原始列表一致"
        
        # 属性5: 待处理的接口（不在已完成列表中）应该被识别为未完成
        interfaces_to_skip = []
        interfaces_to_process_filtered = []
        
        for interface_name in interfaces_to_process:
            if interface_name in interfaces_to_complete:
                # 这个接口已经完成，应该被跳过
                interfaces_to_skip.append(interface_name)
                assert manager2.is_completed(interface_name), \
                    f"接口 {interface_name} 已完成，应该被跳过"
            else:
                # 这个接口未完成，应该被处理
                interfaces_to_process_filtered.append(interface_name)
                assert not manager2.is_completed(interface_name), \
                    f"接口 {interface_name} 未完成，不应该被跳过"
        
        # 属性6: 系统应该能够正确区分需要跳过和需要处理的接口
        # 模拟处理流程：只处理未完成的接口
        processed_interfaces = []
        skipped_interfaces = []
        
        for interface_name in interfaces_to_process:
            if manager2.is_completed(interface_name):
                skipped_interfaces.append(interface_name)
            else:
                processed_interfaces.append(interface_name)
                # 模拟处理并标记为完成
                manager2.save(interface_name, 'completed', codes_processed=50, rows_imported=2500)
        
        # 验证跳过的接口确实是已完成的接口
        assert set(skipped_interfaces) == set(interfaces_to_skip), \
            "跳过的接口应该是已完成的接口"
        
        # 验证处理的接口确实是未完成的接口
        assert set(processed_interfaces) == set(interfaces_to_process_filtered), \
            "处理的接口应该是未完成的接口"
        
        # 属性7: 处理完成后，所有接口都应该被标记为已完成
        all_interfaces = set(interfaces_to_complete) | set(interfaces_to_process)
        for interface_name in all_interfaces:
            assert manager2.is_completed(interface_name), \
                f"处理完成后，接口 {interface_name} 应该被标记为已完成"
        
        # 属性8: 再次恢复后，所有接口仍然应该被标记为已完成
        manager3 = CheckpointManager(str(checkpoint_file))
        for interface_name in all_interfaces:
            assert manager3.is_completed(interface_name), \
                f"再次恢复后，接口 {interface_name} 应该仍然被标记为已完成"
        
        # 属性9: 已完成接口的数量应该等于所有唯一接口的数量
        final_completed = manager3.get_completed_interfaces()
        assert len(final_completed) == len(all_interfaces), \
            f"最终已完成接口数量应该等于所有唯一接口数量: 期望 {len(all_interfaces)}, 实际 {len(final_completed)}"


def test_property_14_manual_examples():
    """
    手动测试属性14的重要场景
    """
    print("\n测试属性14的重要场景:")
    
    # 场景1: 简单的恢复场景
    print("  - 场景1: 简单的恢复场景")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 第一次运行：完成3个接口
        manager1 = CheckpointManager(str(checkpoint_file))
        manager1.save('interface_1', 'completed', codes_processed=100, rows_imported=5000)
        manager1.save('interface_2', 'completed', codes_processed=200, rows_imported=10000)
        manager1.save('interface_3', 'completed', codes_processed=150, rows_imported=7500)
        
        # 模拟系统重启
        manager2 = CheckpointManager(str(checkpoint_file))
        
        # 验证已完成的接口被正确识别
        assert manager2.is_completed('interface_1')
        assert manager2.is_completed('interface_2')
        assert manager2.is_completed('interface_3')
        
        # 验证未完成的接口被正确识别
        assert not manager2.is_completed('interface_4')
        assert not manager2.is_completed('interface_5')
        
        # 模拟处理流程：跳过已完成的接口
        interfaces_to_process = ['interface_1', 'interface_2', 'interface_4', 'interface_5']
        processed = []
        skipped = []
        
        for interface in interfaces_to_process:
            if manager2.is_completed(interface):
                skipped.append(interface)
            else:
                processed.append(interface)
                manager2.save(interface, 'completed', codes_processed=100, rows_imported=5000)
        
        assert skipped == ['interface_1', 'interface_2']
        assert processed == ['interface_4', 'interface_5']
        
        print("    ✓ 简单恢复场景测试通过")
    
    # 场景2: 部分失败后恢复
    print("  - 场景2: 部分失败后恢复")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 第一次运行：2个成功，1个失败
        manager1 = CheckpointManager(str(checkpoint_file))
        manager1.save('interface_1', 'completed', codes_processed=100, rows_imported=5000)
        manager1.save('interface_2', 'failed', error='API rate limit')
        manager1.save('interface_3', 'completed', codes_processed=150, rows_imported=7500)
        
        # 恢复后
        manager2 = CheckpointManager(str(checkpoint_file))
        
        # 已完成的接口应该被跳过
        assert manager2.is_completed('interface_1')
        assert manager2.is_completed('interface_3')
        
        # 失败的接口应该被重新处理
        assert not manager2.is_completed('interface_2')
        
        # 重新处理失败的接口
        manager2.save('interface_2', 'completed', codes_processed=120, rows_imported=6000)
        assert manager2.is_completed('interface_2')
        
        print("    ✓ 部分失败后恢复测试通过")
    
    # 场景3: 空检查点恢复
    print("  - 场景3: 空检查点恢复")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 第一次运行：没有完成任何接口
        manager1 = CheckpointManager(str(checkpoint_file))
        
        # 验证所有接口都未完成
        assert not manager1.is_completed('interface_1')
        assert not manager1.is_completed('interface_2')
        assert len(manager1.get_completed_interfaces()) == 0
        
        # 处理所有接口
        for i in range(1, 6):
            manager1.save(f'interface_{i}', 'completed', codes_processed=100, rows_imported=5000)
        
        # 恢复后验证
        manager2 = CheckpointManager(str(checkpoint_file))
        assert len(manager2.get_completed_interfaces()) == 5
        for i in range(1, 6):
            assert manager2.is_completed(f'interface_{i}')
        
        print("    ✓ 空检查点恢复测试通过")
    
    # 场景4: 大规模接口恢复
    print("  - 场景4: 大规模接口恢复")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 第一次运行：完成100个接口
        manager1 = CheckpointManager(str(checkpoint_file))
        for i in range(100):
            manager1.save(f'interface_{i}', 'completed', codes_processed=100, rows_imported=5000)
        
        # 恢复后
        manager2 = CheckpointManager(str(checkpoint_file))
        
        # 验证所有已完成的接口
        assert len(manager2.get_completed_interfaces()) == 100
        for i in range(100):
            assert manager2.is_completed(f'interface_{i}')
        
        # 验证未完成的接口
        for i in range(100, 110):
            assert not manager2.is_completed(f'interface_{i}')
        
        # 模拟处理：跳过已完成的，处理未完成的
        all_interfaces = [f'interface_{i}' for i in range(110)]
        processed = []
        skipped = []
        
        for interface in all_interfaces:
            if manager2.is_completed(interface):
                skipped.append(interface)
            else:
                processed.append(interface)
                manager2.save(interface, 'completed', codes_processed=100, rows_imported=5000)
        
        assert len(skipped) == 100
        assert len(processed) == 10
        assert len(manager2.get_completed_interfaces()) == 110
        
        print("    ✓ 大规模接口恢复测试通过")
    
    # 场景5: 重复接口名称处理
    print("  - 场景5: 重复接口名称处理")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 第一次运行：完成接口
        manager1 = CheckpointManager(str(checkpoint_file))
        manager1.save('interface_1', 'completed', codes_processed=100, rows_imported=5000)
        
        # 恢复后，尝试再次处理同一个接口
        manager2 = CheckpointManager(str(checkpoint_file))
        assert manager2.is_completed('interface_1')
        
        # 模拟处理流程：应该跳过已完成的接口
        interfaces_to_process = ['interface_1', 'interface_1', 'interface_2']
        processed = []
        skipped = []
        
        for interface in interfaces_to_process:
            if manager2.is_completed(interface):
                skipped.append(interface)
            else:
                if interface not in processed:  # 避免重复处理
                    processed.append(interface)
                    manager2.save(interface, 'completed', codes_processed=100, rows_imported=5000)
        
        # interface_1应该被跳过两次
        assert skipped.count('interface_1') == 2
        assert processed == ['interface_2']
        
        # 验证检查点中没有重复记录
        completed_list = manager2.get_completed_interfaces()
        assert completed_list.count('interface_1') == 1
        assert completed_list.count('interface_2') == 1
        
        print("    ✓ 重复接口名称处理测试通过")
    
    # 场景6: 失败接口转为成功
    print("  - 场景6: 失败接口转为成功")
    with tempfile.TemporaryDirectory() as tmpdir:
        checkpoint_file = Path(tmpdir) / "test.json"
        
        # 第一次运行：接口失败
        manager1 = CheckpointManager(str(checkpoint_file))
        manager1.save('interface_1', 'failed', error='Network error')
        
        # 验证接口未完成
        assert not manager1.is_completed('interface_1')
        assert len(manager1.checkpoint_data['failed_interfaces']) == 1
        
        # 恢复后重新处理
        manager2 = CheckpointManager(str(checkpoint_file))
        assert not manager2.is_completed('interface_1')
        
        # 重新处理并成功
        manager2.save('interface_1', 'completed', codes_processed=100, rows_imported=5000)
        
        # 验证接口现在已完成
        assert manager2.is_completed('interface_1')
        assert len(manager2.checkpoint_data['completed_interfaces']) == 1
        assert len(manager2.checkpoint_data['failed_interfaces']) == 0
        
        # 再次恢复验证
        manager3 = CheckpointManager(str(checkpoint_file))
        assert manager3.is_completed('interface_1')
        assert len(manager3.checkpoint_data['failed_interfaces']) == 0
        
        print("    ✓ 失败接口转为成功测试通过")
    
    print("  所有场景测试通过！✓")


def run_property_14_tests():
    """运行属性14的所有测试"""
    print("\n" + "=" * 60)
    print("运行属性14测试: 检查点恢复正确性")
    print("=" * 60)
    
    # 运行手动场景测试
    test_property_14_manual_examples()
    
    # 运行基于属性的测试
    print("\n运行属性14的基于属性测试 (100次迭代)...")
    test_property_14_checkpoint_recovery_correctness()
    print("✓ 属性14测试通过 (100次迭代)")
    
    print("\n" + "=" * 60)
    print("属性14所有测试完成！✓")
    print("=" * 60)


if __name__ == '__main__':
    # 运行单元测试
    test_checkpoint_manager_basic()
    
    # 运行属性测试
    print("\n" + "=" * 60)
    print("运行属性测试 (Property-Based Tests)")
    print("=" * 60)
    
    # 运行属性12边缘情况测试
    test_property_12_manual_examples()
    
    # 运行属性12基于属性的测试
    print("\n运行属性12的基于属性测试 (100次迭代)...")
    test_property_12_checkpoint_save_completeness()
    print("✓ 属性12测试通过 (100次迭代)")
    
    # 运行属性13边缘情况测试
    test_property_13_manual_examples()
    
    # 运行属性13基于属性的测试
    print("\n运行属性13的基于属性测试 (100次迭代)...")
    test_property_13_checkpoint_serialization_roundtrip()
    print("✓ 属性13测试通过 (100次迭代)")
    
    # 运行属性14测试
    run_property_14_tests()
    
    print("\n" + "=" * 60)
    print("所有测试完成！✓")
    print("=" * 60)
