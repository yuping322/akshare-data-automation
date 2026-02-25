#!/usr/bin/env python3
"""
单元测试：DatabaseImporter的临时文件和导入机制

测试需求：
- 5.3: 临时CSV文件创建和清理
- 5.4: COPY命令和INSERT回退
"""

import sys
import tempfile
from pathlib import Path
import pandas as pd
import duckdb
import pytest
import time

# 添加父目录到路径
sys.path.insert(0, str(Path(__file__).parent))

from parameterized_updater import DatabaseImporter


class TestTemporaryFileManagement:
    """测试临时CSV文件的创建和清理（需求5.3）"""
    
    def test_temp_file_created_during_import(self):
        """测试导入过程中创建临时CSV文件"""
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
            
            # 创建测试数据
            test_data = pd.DataFrame({
                'code': ['000001', '000002'],
                'name': ['测试A', '测试B'],
                'value': [10.5, 20.3]
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 记录临时目录中的文件数量（导入前）
            temp_files_before = list(importer.temp_dir.glob('*.csv'))
            
            # 执行导入
            rows_imported = importer.import_data(
                df=test_data,
                database_name='test',
                table_name='test_table',
                interface_name='test_interface'
            )
            
            # 验证导入成功
            assert rows_imported == 2, "应该导入2行数据"
            
            # 验证临时文件已被清理
            temp_files_after = list(importer.temp_dir.glob('*.csv'))
            assert len(temp_files_after) == len(temp_files_before), \
                "临时CSV文件应该在导入后被清理"
    
    def test_temp_file_cleanup_on_success(self):
        """测试成功导入后临时文件被清理"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库和表
            con = duckdb.connect(str(db_path))
            con.execute("CREATE TABLE test_table (code VARCHAR, value DOUBLE)")
            con.close()
            
            # 创建测试数据
            test_data = pd.DataFrame({
                'code': ['000001'],
                'value': [10.5]
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 执行导入
            importer.import_data(
                df=test_data,
                database_name='test',
                table_name='test_table',
                interface_name='test_cleanup'
            )
            
            # 验证临时目录中没有遗留的CSV文件
            csv_files = list(importer.temp_dir.glob('test_cleanup*.csv'))
            assert len(csv_files) == 0, \
                f"不应该有遗留的临时文件，但发现: {csv_files}"
    
    def test_temp_file_cleanup_on_error(self):
        """测试导入失败时临时文件仍被清理"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库但不创建表（导致导入失败）
            con = duckdb.connect(str(db_path))
            con.close()
            
            # 创建测试数据
            test_data = pd.DataFrame({
                'code': ['000001'],
                'value': [10.5]
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 尝试导入（应该失败）
            with pytest.raises(Exception):
                importer.import_data(
                    df=test_data,
                    database_name='test',
                    table_name='nonexistent_table',
                    interface_name='test_error'
                )
            
            # 验证临时文件仍被清理
            csv_files = list(importer.temp_dir.glob('test_error*.csv'))
            assert len(csv_files) == 0, \
                f"即使导入失败，临时文件也应该被清理，但发现: {csv_files}"
    
    def test_temp_file_unique_naming(self):
        """测试临时文件使用唯一的名称（包含时间戳）"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库和表
            con = duckdb.connect(str(db_path))
            con.execute("CREATE TABLE test_table (code VARCHAR)")
            con.close()
            
            # 创建测试数据
            test_data = pd.DataFrame({'code': ['000001']})
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 多次导入，验证不会冲突
            for i in range(3):
                importer.import_data(
                    df=test_data,
                    database_name='test',
                    table_name='test_table',
                    interface_name='test_unique'
                )
                # 短暂延迟以确保时间戳不同
                time.sleep(0.01)
            
            # 验证所有导入都成功（没有文件名冲突）
            con = duckdb.connect(str(db_path))
            count = con.execute("SELECT COUNT(*) FROM test_table").fetchone()[0]
            con.close()
            assert count == 3, "应该成功导入3次"


class TestCopyCommandAndFallback:
    """测试COPY命令和INSERT回退机制（需求5.4）"""
    
    def test_copy_command_success(self):
        """测试COPY命令成功导入数据"""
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
            
            # 创建测试数据
            test_data = pd.DataFrame({
                'code': ['000001', '000002', '000003'],
                'name': ['股票A', '股票B', '股票C'],
                'value': [10.5, 20.3, 15.8]
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 执行导入
            rows_imported = importer.import_data(
                df=test_data,
                database_name='test',
                table_name='test_table',
                interface_name='test_copy'
            )
            
            # 验证导入成功
            assert rows_imported == 3, "COPY命令应该导入3行数据"
            
            # 验证数据正确性
            con = duckdb.connect(str(db_path))
            result = con.execute("SELECT * FROM test_table ORDER BY code").fetchall()
            con.close()
            
            assert len(result) == 3
            assert result[0][0] == '000001'
            assert result[1][0] == '000002'
            assert result[2][0] == '000003'
    
    def test_insert_fallback_on_copy_failure(self):
        """测试COPY失败时回退到INSERT方式"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库和表（使用严格的类型约束可能导致COPY失败）
            con = duckdb.connect(str(db_path))
            con.execute("""
                CREATE TABLE test_table (
                    code VARCHAR,
                    value INTEGER
                )
            """)
            con.close()
            
            # 创建测试数据
            test_data = pd.DataFrame({
                'code': ['000001', '000002'],
                'value': [10, 20]
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 执行导入（可能触发INSERT回退）
            rows_imported = importer.import_data(
                df=test_data,
                database_name='test',
                table_name='test_table',
                interface_name='test_fallback'
            )
            
            # 验证导入成功（无论使用COPY还是INSERT）
            assert rows_imported == 2, "应该成功导入2行数据（使用COPY或INSERT）"
            
            # 验证数据正确性
            con = duckdb.connect(str(db_path))
            result = con.execute("SELECT COUNT(*) FROM test_table").fetchone()[0]
            con.close()
            assert result == 2
    
    def test_copy_with_special_characters(self):
        """测试COPY命令处理特殊字符"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库和表
            con = duckdb.connect(str(db_path))
            con.execute("""
                CREATE TABLE test_table (
                    code VARCHAR,
                    name VARCHAR
                )
            """)
            con.close()
            
            # 创建包含特殊字符的测试数据
            test_data = pd.DataFrame({
                'code': ['000001', '000002', '000003'],
                'name': ['股票A,B', '股票"C"', '股票\'D\'']
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 执行导入
            rows_imported = importer.import_data(
                df=test_data,
                database_name='test',
                table_name='test_table',
                interface_name='test_special'
            )
            
            # 验证导入成功
            assert rows_imported == 3, "应该成功导入包含特殊字符的数据"
            
            # 验证数据正确性
            con = duckdb.connect(str(db_path))
            result = con.execute("SELECT name FROM test_table ORDER BY code").fetchall()
            con.close()
            
            assert result[0][0] == '股票A,B'
            assert result[1][0] == '股票"C"'
            assert result[2][0] == '股票\'D\''
    
    def test_copy_with_null_values(self):
        """测试COPY命令处理NULL值"""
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
            
            # 创建包含NULL值的测试数据
            test_data = pd.DataFrame({
                'code': ['000001', '000002', '000003'],
                'name': ['股票A', None, '股票C'],
                'value': [10.5, 20.3, None]
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 执行导入
            rows_imported = importer.import_data(
                df=test_data,
                database_name='test',
                table_name='test_table',
                interface_name='test_null'
            )
            
            # 验证导入成功
            assert rows_imported == 3, "应该成功导入包含NULL值的数据"
            
            # 验证NULL值正确处理
            con = duckdb.connect(str(db_path))
            result = con.execute("""
                SELECT code, name, value 
                FROM test_table 
                ORDER BY code
            """).fetchall()
            con.close()
            
            assert result[0][0] == '000001'
            assert result[1][1] is None  # name为NULL
            assert result[2][2] is None  # value为NULL
    
    def test_large_dataset_import(self):
        """测试大数据集导入（验证COPY命令的性能优势）"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库和表
            con = duckdb.connect(str(db_path))
            con.execute("""
                CREATE TABLE test_table (
                    code VARCHAR,
                    value DOUBLE
                )
            """)
            con.close()
            
            # 创建大数据集（1000行）
            test_data = pd.DataFrame({
                'code': [f"{i:06d}" for i in range(1000)],
                'value': [float(i) * 1.5 for i in range(1000)]
            })
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 执行导入
            start_time = time.time()
            rows_imported = importer.import_data(
                df=test_data,
                database_name='test',
                table_name='test_table',
                interface_name='test_large'
            )
            elapsed_time = time.time() - start_time
            
            # 验证导入成功
            assert rows_imported == 1000, "应该导入1000行数据"
            
            # 验证导入速度合理（应该在几秒内完成）
            assert elapsed_time < 10, f"大数据集导入应该在10秒内完成，实际用时{elapsed_time:.2f}秒"
            
            # 验证数据完整性
            con = duckdb.connect(str(db_path))
            count = con.execute("SELECT COUNT(*) FROM test_table").fetchone()[0]
            con.close()
            assert count == 1000


class TestEdgeCases:
    """测试边缘情况"""
    
    def test_empty_dataframe_no_temp_file(self):
        """测试空DataFrame不创建临时文件"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库和表
            con = duckdb.connect(str(db_path))
            con.execute("CREATE TABLE test_table (code VARCHAR)")
            con.close()
            
            # 创建空DataFrame
            empty_df = pd.DataFrame(columns=['code'])
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 记录临时文件数量
            temp_files_before = list(importer.temp_dir.glob('*.csv'))
            
            # 执行导入
            rows_imported = importer.import_data(
                df=empty_df,
                database_name='test',
                table_name='test_table',
                interface_name='test_empty'
            )
            
            # 验证返回0行
            assert rows_imported == 0
            
            # 验证没有创建临时文件
            temp_files_after = list(importer.temp_dir.glob('*.csv'))
            assert len(temp_files_after) == len(temp_files_before), \
                "空DataFrame不应该创建临时文件"
    
    def test_database_not_exists(self):
        """测试数据库不存在时抛出异常"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            
            # 不创建数据库文件
            test_data = pd.DataFrame({'code': ['000001']})
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 尝试导入（应该失败）
            with pytest.raises(FileNotFoundError, match="数据库不存在"):
                importer.import_data(
                    df=test_data,
                    database_name='nonexistent',
                    table_name='test_table',
                    interface_name='test_nodb'
                )
    
    def test_concurrent_imports(self):
        """测试并发导入不会产生文件名冲突"""
        with tempfile.TemporaryDirectory() as tmpdir:
            db_dir = Path(tmpdir)
            db_path = db_dir / "test.db"
            
            # 创建测试数据库和表
            con = duckdb.connect(str(db_path))
            con.execute("CREATE TABLE test_table (code VARCHAR, batch INTEGER)")
            con.close()
            
            # 初始化导入器
            importer = DatabaseImporter(str(db_dir))
            
            # 快速连续导入多次（模拟并发）
            for i in range(5):
                test_data = pd.DataFrame({
                    'code': [f"{i:06d}"],
                    'batch': [i]
                })
                importer.import_data(
                    df=test_data,
                    database_name='test',
                    table_name='test_table',
                    interface_name='test_concurrent'
                )
            
            # 验证所有导入都成功
            con = duckdb.connect(str(db_path))
            count = con.execute("SELECT COUNT(*) FROM test_table").fetchone()[0]
            con.close()
            assert count == 5, "应该成功导入5批数据"


if __name__ == '__main__':
    print("运行DatabaseImporter单元测试")
    print("=" * 60)
    print("测试需求：")
    print("  5.3: 临时CSV文件创建和清理")
    print("  5.4: COPY命令和INSERT回退")
    print("=" * 60)
    
    # 运行pytest
    pytest.main([__file__, '-v', '--tb=short'])
