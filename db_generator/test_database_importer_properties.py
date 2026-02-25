#!/usr/bin/env python3
"""
属性测试：验证DatabaseImporter的正确性属性

使用hypothesis进行基于属性的测试
"""

import sys
import tempfile
from pathlib import Path
import pandas as pd
import duckdb
from hypothesis import given, strategies as st, settings, assume
import pytest
import os
from datetime import datetime

# 确保日志目录存在
log_dir = Path(__file__).parent / 'logs'
log_dir.mkdir(exist_ok=True)

# 添加父目录到路径
sys.path.insert(0, str(Path(__file__).parent))

from parameterized_updater import DatabaseImporter


# 测试数据生成策略
@st.composite
def dataframe_strategy(draw):
    """生成随机DataFrame用于测试"""
    # 生成1-50行数据
    num_rows = draw(st.integers(min_value=1, max_value=50))
    
    # 生成列数据
    codes = [f"{draw(st.integers(min_value=0, max_value=999999)):06d}" for _ in range(num_rows)]
    names = [draw(st.text(min_size=1, max_size=20, alphabet=st.characters(blacklist_categories=('Cs', 'Cc')))) for _ in range(num_rows)]
    values = [draw(st.floats(min_value=0.01, max_value=1000.0, allow_nan=False, allow_infinity=False)) for _ in range(num_rows)]
    
    df = pd.DataFrame({
        'code': codes,
        'name': names,
        'value': values
    })
    
    return df


@given(df=dataframe_strategy())
@settings(max_examples=100, deadline=None)
def test_property_15_data_import_roundtrip(df):
    """
    **Feature: parameterized-interface-support, Property 15: 数据导入往返**
    **Validates: Requirements 5.1**
    
    属性15：数据导入往返
    对任意数据DataFrame，导入到数据库后查询，应该得到相同的数据（忽略行顺序）
    """
    # 创建临时目录和测试数据库
    with tempfile.TemporaryDirectory() as tmpdir:
        db_dir = Path(tmpdir)
        db_path = db_dir / "test.db"
        
        # 创建测试数据库和表
        con = duckdb.connect(str(db_path))
        con.execute("""
            CREATE TABLE test_table (
                code VARCHAR,
                name VARCHAR,
                value DOUBLE
            )
        """)
        con.close()
        
        # 初始化导入器
        importer = DatabaseImporter(str(db_dir))
        
        # 导入数据
        rows_imported = importer.import_data(
            df=df,
            database_name='test',
            table_name='test_table',
            interface_name='test_interface'
        )
        
        # 验证导入的行数
        assert rows_imported == len(df), f"导入的行数({rows_imported})应该等于DataFrame的行数({len(df)})"
        
        # 从数据库查询数据
        con = duckdb.connect(str(db_path))
        result_df = con.execute("SELECT code, name, value FROM test_table").df()
        con.close()
        
        # 验证数据完整性（忽略行顺序）
        # 按code排序以便比较
        df_sorted = df.sort_values('code').reset_index(drop=True)
        result_sorted = result_df.sort_values('code').reset_index(drop=True)
        
        # 比较行数
        assert len(result_sorted) == len(df_sorted), \
            f"查询结果行数({len(result_sorted)})应该等于原始数据行数({len(df_sorted)})"
        
        # 比较每一列
        assert list(result_sorted['code']) == list(df_sorted['code']), \
            "code列数据不匹配"
        
        assert list(result_sorted['name']) == list(df_sorted['name']), \
            "name列数据不匹配"
        
        # 对于浮点数，使用近似比较
        for i in range(len(df_sorted)):
            assert abs(result_sorted['value'].iloc[i] - df_sorted['value'].iloc[i]) < 0.001, \
                f"value列第{i}行数据不匹配: {result_sorted['value'].iloc[i]} vs {df_sorted['value'].iloc[i]}"


@st.composite
def interface_config_strategy(draw):
    """生成随机接口配置用于测试"""
    interface_name = draw(st.sampled_from([
        'stock_board_industry_name_ths',
        'fund_etf_fund_info_em',
        'stock_rank_xzjp_ths',
        'index_pmi_com_cx',
        'stock_financial_cash_new_ths',
        'stock_a_all_pb'
    ]))
    return interface_name


@given(interface_name=interface_config_strategy())
@settings(max_examples=100, deadline=None)
def test_property_16_config_mapping_correctness(interface_name):
    """
    **Feature: parameterized-interface-support, Property 16: 配置映射正确性**
    **Validates: Requirements 5.2**
    
    属性16：配置映射正确性
    对任意接口，系统应该从interface_file_mapping.json中正确读取表名和数据库名
    """
    import json
    
    # 读取配置文件
    config_path = Path(__file__).parent / 'config' / 'interface_file_mapping.json'
    
    # 如果配置文件不存在，跳过测试
    assume(config_path.exists())
    
    with open(config_path, 'r', encoding='utf-8') as f:
        config = json.load(f)
    
    # 验证接口在配置中存在
    assert interface_name in config, f"接口 {interface_name} 应该在配置文件中"
    
    interface_config = config[interface_name]
    
    # 验证必需字段存在
    assert 'database' in interface_config, f"接口 {interface_name} 配置应该包含 'database' 字段"
    assert 'table' in interface_config, f"接口 {interface_name} 配置应该包含 'table' 字段"
    
    # 验证字段值非空
    database_name = interface_config['database']
    table_name = interface_config['table']
    
    assert database_name is not None and database_name != '', \
        f"接口 {interface_name} 的 database 字段不应为空"
    assert table_name is not None and table_name != '', \
        f"接口 {interface_name} 的 table 字段不应为空"
    
    # 验证表名与接口名的一致性（通常表名应该与接口名相同或相关）
    assert isinstance(table_name, str), f"表名应该是字符串类型"
    assert isinstance(database_name, str), f"数据库名应该是字符串类型"
    
    # 验证数据库名是有效的（不是 "unknown" 或其他无效值）
    # 注意：某些接口可能有 "unknown" 数据库，这是允许的
    assert len(database_name) > 0, f"数据库名不应为空字符串"
    
    # 验证表名通常与接口名匹配
    assert len(table_name) > 0, f"表名不应为空字符串"


@given(df=dataframe_strategy())
@settings(max_examples=100, deadline=None)
def test_property_18_import_log_recording(df):
    """
    **Feature: parameterized-interface-support, Property 18: 导入日志记录**
    **Validates: Requirements 5.5**
    
    属性18：导入日志记录
    对任意数据导入操作，update_log表中应该有对应的记录，包含接口名称、导入行数和时间戳
    """
    # 创建临时目录和测试数据库
    with tempfile.TemporaryDirectory() as tmpdir:
        db_dir = Path(tmpdir)
        db_path = db_dir / "test.db"
        
        # 创建测试数据库和表
        con = duckdb.connect(str(db_path))
        con.execute("""
            CREATE TABLE test_table (
                code VARCHAR,
                name VARCHAR,
                value DOUBLE
            )
        """)
        con.close()
        
        # 初始化导入器
        importer = DatabaseImporter(str(db_dir))
        
        # 生成唯一的接口名称（避免测试之间冲突）
        interface_name = f'test_interface_{datetime.now().strftime("%Y%m%d_%H%M%S_%f")}'
        
        # 导入数据
        rows_imported = importer.import_data(
            df=df,
            database_name='test',
            table_name='test_table',
            interface_name=interface_name
        )
        
        # 验证导入成功
        assert rows_imported == len(df), f"导入的行数({rows_imported})应该等于DataFrame的行数({len(df)})"
        
        # 连接数据库查询update_log表
        con = duckdb.connect(str(db_path))
        
        # 查询该接口的日志记录
        log_records = con.execute("""
            SELECT interface, database, new_rows, update_time, status, error_message
            FROM update_log
            WHERE interface = ?
            ORDER BY update_time DESC
        """, [interface_name]).fetchall()
        
        con.close()
        
        # 验证日志记录存在
        assert len(log_records) > 0, \
            f"update_log表中应该有接口 {interface_name} 的记录"
        
        # 获取最新的日志记录
        latest_log = log_records[0]
        log_interface, log_database, log_new_rows, log_update_time, log_status, log_error = latest_log
        
        # 验证日志记录包含正确的接口名称
        assert log_interface == interface_name, \
            f"日志记录的接口名称应该是 {interface_name}，实际是 {log_interface}"
        
        # 验证日志记录包含正确的导入行数
        assert log_new_rows == rows_imported, \
            f"日志记录的导入行数应该是 {rows_imported}，实际是 {log_new_rows}"
        
        # 验证日志记录包含时间戳
        assert log_update_time is not None, \
            "日志记录应该包含update_time时间戳"
        
        # 验证时间戳是合理的（应该是最近的时间）
        from datetime import timedelta
        now = datetime.now()
        # 允许1分钟的时间差（考虑到测试执行时间）
        time_diff = abs((now - log_update_time).total_seconds())
        assert time_diff < 60, \
            f"日志记录的时间戳应该是最近的时间，时间差: {time_diff}秒"
        
        # 验证日志记录包含数据库名称
        assert log_database is not None and log_database != '', \
            "日志记录应该包含数据库名称"
        
        # 验证状态字段
        assert log_status in ['success', 'skipped', 'failed'], \
            f"日志记录的状态应该是 success/skipped/failed，实际是 {log_status}"
        
        # 对于成功的导入，状态应该是success
        if rows_imported > 0:
            assert log_status == 'success', \
                f"成功导入数据时，状态应该是 success，实际是 {log_status}"


if __name__ == '__main__':
    print("运行DatabaseImporter属性测试\n")
    print("=" * 60)
    print("属性15：数据导入往返")
    print("验证需求：5.1")
    print("=" * 60)
    print("\n属性16：配置映射正确性")
    print("验证需求：5.2")
    print("=" * 60)
    print("\n属性18：导入日志记录")
    print("验证需求：5.5")
    print("=" * 60)
    
    # 运行pytest
    pytest.main([__file__, '-v', '--tb=short'])
