#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
参数化接口更新器
功能: 遍历所有代码（股票、基金、债券等）并调用参数化接口获取完整数据

使用方法:
    python db_generator/parameterized_updater.py
    python db_generator/parameterized_updater.py --interface stock_individual_fund_flow
    python db_generator/parameterized_updater.py --code-type stock --limit 10
    python db_generator/parameterized_updater.py --resume
    
参数:
    --interface: 指定要处理的接口名称 (可选)
    --code-type: 指定代码类型 (stock/fund/bond) (可选)
    --limit: 限制处理的代码数量，用于测试 (可选)
    --resume: 从检查点恢复 (可选)
    --dry-run: 只显示将处理的接口，不实际执行 (可选)
    --db-dir: 数据库目录 (可选，默认: /Users/yuping/Downloads/ossdata/duckdb)
    --sleep: API调用间隔秒数 (可选，默认: 0.5)
"""

import os
import json
import logging
import time
import argparse
from pathlib import Path
from typing import Dict, List, Optional, Tuple
from datetime import datetime
import duckdb
import pandas as pd
import akshare as ak

# 配置日志
# 确保日志目录存在
_log_dir = Path(__file__).parent / 'logs'
_log_dir.mkdir(exist_ok=True)
_log_file = _log_dir / 'parameterized_updater.log'

logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler(str(_log_file)),
        logging.StreamHandler()
    ]
)
logger = logging.getLogger(__name__)


class CodeListManager:
    """管理各类代码列表（股票、基金、债券等）"""
    
    def __init__(self):
        """初始化管理器"""
        self._cache = {}  # 缓存代码列表
        logger.info("初始化代码列表管理器")
    
    def get_stock_codes(self) -> List[str]:
        """
        获取所有A股代码
        
        Returns:
            股票代码列表
        """
        if 'stock' in self._cache:
            logger.info(f"从缓存获取股票代码列表 (共{len(self._cache['stock'])}个)")
            return self._cache['stock']
        
        logger.info("调用stock_zh_a_spot_em获取股票代码列表...")
        try:
            df = ak.stock_zh_a_spot_em()
            codes = df['代码'].tolist()
            self._cache['stock'] = codes
            logger.info(f"成功获取{len(codes)}个股票代码")
            return codes
        except Exception as e:
            logger.error(f"获取股票代码失败: {e}")
            raise
    
    def get_fund_codes(self) -> List[str]:
        """
        获取所有基金代码
        
        Returns:
            基金代码列表
        """
        if 'fund' in self._cache:
            logger.info(f"从缓存获取基金代码列表 (共{len(self._cache['fund'])}个)")
            return self._cache['fund']
        
        logger.info("调用fund_etf_spot_em获取基金代码列表...")
        try:
            df = ak.fund_etf_spot_em()
            codes = df['代码'].tolist()
            self._cache['fund'] = codes
            logger.info(f"成功获取{len(codes)}个基金代码")
            return codes
        except Exception as e:
            logger.error(f"获取基金代码失败: {e}")
            raise
    
    def get_bond_codes(self) -> List[str]:
        """
        获取所有债券代码
        
        Returns:
            债券代码列表
        """
        if 'bond' in self._cache:
            logger.info(f"从缓存获取债券代码列表 (共{len(self._cache['bond'])}个)")
            return self._cache['bond']
        
        logger.info("调用bond_zh_cov获取债券代码列表...")
        try:
            df = ak.bond_zh_cov()
            codes = df['债券代码'].tolist()
            self._cache['bond'] = codes
            logger.info(f"成功获取{len(codes)}个债券代码")
            return codes
        except Exception as e:
            logger.error(f"获取债券代码失败: {e}")
            raise
    
    def get_codes_by_type(self, code_type: str) -> List[str]:
        """
        根据类型获取代码列表
        
        Args:
            code_type: 代码类型 (stock/stock_code, fund/fund_code, bond/bond_code)
            
        Returns:
            代码列表
        """
        code_type = code_type.lower()
        
        # 处理带_code后缀的类型
        if code_type.endswith('_code'):
            code_type = code_type.replace('_code', '')
        
        if code_type == 'stock':
            return self.get_stock_codes()
        elif code_type == 'fund':
            return self.get_fund_codes()
        elif code_type == 'bond':
            return self.get_bond_codes()
        else:
            raise ValueError(f"不支持的代码类型: {code_type}. 支持的类型: stock, fund, bond")


class RateLimiter:
    """API调用限流器（复用update_by_database.py的逻辑）"""
    
    def __init__(
        self,
        min_sleep: float = 0.3,
        max_sleep: float = 5.0,
        initial_sleep: float = 0.5
    ):
        """
        初始化限流器
        
        Args:
            min_sleep: 最小延迟（秒）
            max_sleep: 最大延迟（秒）
            initial_sleep: 初始延迟（秒）
        """
        self.min_sleep = min_sleep
        self.max_sleep = max_sleep
        self.current_sleep = initial_sleep
        self.consecutive_failures = 0
        
        # API调用统计
        self.stats = {
            'total_calls': 0,
            'successful_calls': 0,
            'failed_calls': 0,
            'rate_limit_hits': 0,
            'total_delay_time': 0.0
        }
        
        logger.info(f"初始化限流器: min={min_sleep}s, max={max_sleep}s, initial={initial_sleep}s")
    
    def wait(self):
        """等待适当的时间"""
        delay_start = time.time()
        time.sleep(self.current_sleep)
        delay_time = time.time() - delay_start
        
        # 记录延迟时间
        self.stats['total_delay_time'] += delay_time
        self.stats['total_calls'] += 1
    
    def record_success(self):
        """记录成功的调用"""
        self.consecutive_failures = 0
        self.stats['successful_calls'] += 1
        
        # 如果当前延迟大于最小延迟，逐步减少延迟
        if self.current_sleep > self.min_sleep:
            old_sleep = self.current_sleep
            self.current_sleep = max(self.current_sleep * 0.9, self.min_sleep)
            
            if abs(old_sleep - self.current_sleep) > 0.01:
                logger.info(f"API调用正常，延迟从 {old_sleep:.2f}秒 减少到 {self.current_sleep:.2f}秒")
    
    def record_failure(self, error_message: str):
        """
        记录失败的调用
        
        Args:
            error_message: 错误消息
        """
        self.consecutive_failures += 1
        self.stats['failed_calls'] += 1
        
        # 检测是否为限流错误
        if self._detect_rate_limit(error_message):
            self.stats['rate_limit_hits'] += 1
            
            # 延迟翻倍，但不超过最大值
            old_sleep = self.current_sleep
            self.current_sleep = min(self.current_sleep * 2, self.max_sleep)
            
            logger.warning(f"⚠️  检测到API限流，延迟从 {old_sleep:.2f}秒 增加到 {self.current_sleep:.2f}秒")
            
            # 立即等待更长时间
            time.sleep(self.current_sleep * 2)
        elif self.consecutive_failures >= 3:
            # 连续失败3次，可能是网络问题或限流，增加延迟
            old_sleep = self.current_sleep
            self.current_sleep = min(self.current_sleep * 1.5, self.max_sleep)
            
            if abs(old_sleep - self.current_sleep) > 0.01:
                logger.warning(f"连续失败 {self.consecutive_failures} 次，延迟从 {old_sleep:.2f}秒 增加到 {self.current_sleep:.2f}秒")
    
    def _detect_rate_limit(self, error_message: str) -> bool:
        """
        检测是否为限流错误
        
        Args:
            error_message: 错误消息
            
        Returns:
            是否为限流错误
        """
        # 常见的限流错误关键词
        rate_limit_keywords = [
            'rate limit', 'too many requests', '429',
            'quota exceeded', 'throttle', '限流',
            '请求过于频繁', '访问频率', 'frequency'
        ]
        
        error_lower = error_message.lower()
        for keyword in rate_limit_keywords:
            if keyword in error_lower:
                return True
        
        return False
    
    def get_stats(self) -> Dict:
        """
        获取统计信息
        
        Returns:
            统计信息字典
        """
        return self.stats.copy()


class DataFetcher:
    """获取参数化接口数据"""
    
    def __init__(self, rate_limiter: RateLimiter):
        """
        初始化获取器
        
        Args:
            rate_limiter: 限流器实例
        """
        self.rate_limiter = rate_limiter
        logger.info("初始化数据获取器")
    
    def fetch_with_codes(
        self,
        interface_name: str,
        codes: List[str],
        param_name: str = 'symbol',
        additional_params: Optional[Dict] = None
    ) -> pd.DataFrame:
        """
        使用代码列表获取数据

        Args:
            interface_name: 接口名称
            codes: 代码列表
            param_name: 参数名称
            additional_params: 额外参数字典

        Returns:
            合并后的DataFrame
        """
        logger.info(f"开始获取接口 {interface_name} 的数据，共 {len(codes)} 个代码")
        if additional_params:
            logger.info(f"额外参数: {additional_params}")

        successful_dfs = []
        failed_codes = []

        for i, code in enumerate(codes, 1):
            try:
                # 限流等待
                self.rate_limiter.wait()

                # 获取单个代码的数据
                df = self._fetch_single_code(interface_name, code, param_name, additional_params)

                if df is not None and not df.empty:
                    successful_dfs.append(df)
                    self.rate_limiter.record_success()

                    if i % 100 == 0:
                        logger.info(f"进度: {i}/{len(codes)} ({i/len(codes)*100:.1f}%)")
                else:
                    failed_codes.append(code)
                    logger.warning(f"代码 {code} 返回空数据")

            except Exception as e:
                failed_codes.append(code)
                error_msg = str(e)
                self.rate_limiter.record_failure(error_msg)
                logger.error(f"获取代码 {code} 数据失败: {error_msg}")

        # 合并所有成功获取的数据
        if successful_dfs:
            merged_df = self._merge_dataframes(successful_dfs)
            logger.info(f"成功获取 {len(successful_dfs)}/{len(codes)} 个代码的数据，"
                       f"共 {len(merged_df)} 行")
            if failed_codes:
                logger.warning(f"失败的代码数: {len(failed_codes)}")
            return merged_df
        else:
            logger.error(f"所有代码都失败了")
            return pd.DataFrame()
    
    def _fetch_single_code(
        self,
        interface_name: str,
        code: str,
        param_name: str,
        additional_params: Optional[Dict] = None
    ) -> Optional[pd.DataFrame]:
        """
        获取单个代码的数据

        Args:
            interface_name: 接口名称
            code: 代码
            param_name: 参数名称
            additional_params: 额外参数字典

        Returns:
            DataFrame或None
        """
        try:
            # 动态调用akshare接口
            interface_func = getattr(ak, interface_name)

            # 构建参数字典
            params = {param_name: code}
            if additional_params:
                params.update(additional_params)

            # 调用接口
            df = interface_func(**params)

            # 确保数据中包含代码字段
            if df is not None and not df.empty:
                # 如果数据中没有代码字段，添加一个
                if param_name not in df.columns and 'symbol' not in df.columns and '代码' not in df.columns:
                    df['code'] = code

            return df

        except AttributeError:
            logger.error(f"接口 {interface_name} 不存在")
            return None
        except Exception as e:
            raise  # 重新抛出异常，让上层处理
    
    def _merge_dataframes(
        self,
        dfs: List[pd.DataFrame]
    ) -> pd.DataFrame:
        """
        合并多个DataFrame并去重

        Args:
            dfs: DataFrame列表

        Returns:
            合并后的DataFrame
        """
        if not dfs:
            return pd.DataFrame()

        # 合并所有DataFrame
        merged = pd.concat(dfs, ignore_index=True)

        # 去重 - 保留第一次出现的记录
        merged = merged.drop_duplicates()

        return merged


class CheckpointManager:
    """管理处理进度的检查点"""
    
    def __init__(self, checkpoint_file: str):
        """
        初始化管理器
        
        Args:
            checkpoint_file: 检查点文件路径
        """
        self.checkpoint_file = Path(checkpoint_file)
        self.checkpoint_file.parent.mkdir(parents=True, exist_ok=True)
        self.checkpoint_data = self._load()
        logger.info(f"初始化检查点管理器: {checkpoint_file}")
    
    def _load(self) -> Dict:
        """
        加载检查点数据

        Returns:
            检查点数据字典
        """
        if not self.checkpoint_file.exists():
            logger.info("检查点文件不存在，创建新的检查点")
            return {
                'last_updated': None,
                'completed_interfaces': [],
                'failed_interfaces': []
            }

        try:
            with open(self.checkpoint_file, 'r', encoding='utf-8') as f:
                data = json.load(f)

            # 确保数据结构完整
            if 'completed_interfaces' not in data:
                data['completed_interfaces'] = []
            if 'failed_interfaces' not in data:
                data['failed_interfaces'] = []

            logger.info(f"加载检查点: {len(data.get('completed_interfaces', []))} 个已完成接口")
            return data

        except json.JSONDecodeError as e:
            logger.error(f"检查点文件格式错误: {e}")
            logger.info("创建新的检查点")
            return {
                'last_updated': None,
                'completed_interfaces': [],
                'failed_interfaces': []
            }
        except Exception as e:
            logger.error(f"加载检查点失败: {e}")
            raise
    
    def save(self, interface_name: str, status: str, **kwargs):
        """
        保存接口处理状态

        Args:
            interface_name: 接口名称
            status: 状态 (completed/failed)
            **kwargs: 其他信息（codes_processed, rows_imported, error等）
        """
        # 更新最后更新时间
        self.checkpoint_data['last_updated'] = datetime.now().isoformat()

        # 创建接口记录
        interface_record = {
            'interface_name': interface_name,
            'status': status,
            'timestamp': datetime.now().isoformat()
        }

        # 添加额外信息
        if 'codes_processed' in kwargs:
            interface_record['codes_processed'] = kwargs['codes_processed']
        if 'rows_imported' in kwargs:
            interface_record['rows_imported'] = kwargs['rows_imported']
        if 'error' in kwargs:
            interface_record['error'] = kwargs['error']

        # 根据状态添加到相应列表
        if status == 'completed':
            # 移除可能存在的失败记录
            self.checkpoint_data['failed_interfaces'] = [
                item for item in self.checkpoint_data['failed_interfaces']
                if item['interface_name'] != interface_name
            ]

            # 移除可能存在的旧完成记录
            self.checkpoint_data['completed_interfaces'] = [
                item for item in self.checkpoint_data['completed_interfaces']
                if item['interface_name'] != interface_name
            ]

            # 添加新的完成记录
            self.checkpoint_data['completed_interfaces'].append(interface_record)
            logger.info(f"✓ 保存检查点: {interface_name} - 已完成")

        elif status == 'failed':
            # 移除可能存在的完成记录
            self.checkpoint_data['completed_interfaces'] = [
                item for item in self.checkpoint_data['completed_interfaces']
                if item['interface_name'] != interface_name
            ]

            # 移除可能存在的旧失败记录
            self.checkpoint_data['failed_interfaces'] = [
                item for item in self.checkpoint_data['failed_interfaces']
                if item['interface_name'] != interface_name
            ]

            # 添加新的失败记录
            self.checkpoint_data['failed_interfaces'].append(interface_record)
            logger.warning(f"✗ 保存检查点: {interface_name} - 失败")

        # 保存到文件
        try:
            with open(self.checkpoint_file, 'w', encoding='utf-8') as f:
                json.dump(self.checkpoint_data, f, ensure_ascii=False, indent=2)
            logger.debug(f"检查点已保存到 {self.checkpoint_file}")
        except Exception as e:
            logger.error(f"保存检查点失败: {e}")
            raise
    
    def is_completed(self, interface_name: str) -> bool:
        """
        检查接口是否已完成

        Args:
            interface_name: 接口名称

        Returns:
            是否已完成
        """
        completed_interfaces = self.checkpoint_data.get('completed_interfaces', [])

        for item in completed_interfaces:
            if item.get('interface_name') == interface_name:
                return True

        return False
    
    def get_completed_interfaces(self) -> List[str]:
        """
        获取已完成的接口列表

        Returns:
            接口名称列表
        """
        completed_interfaces = self.checkpoint_data.get('completed_interfaces', [])
        return [item['interface_name'] for item in completed_interfaces]


class DatabaseImporter:
    """导入数据到DuckDB（复用现有逻辑）"""
    
    def __init__(self, db_dir: str):
        """
        初始化导入器
        
        Args:
            db_dir: 数据库目录
        """
        self.db_dir = Path(db_dir)
        self.temp_dir = Path("/tmp/parameterized_updater")
        self.temp_dir.mkdir(parents=True, exist_ok=True)
        logger.info(f"初始化数据库导入器: db_dir={db_dir}")
    
    def import_data(
        self,
        df: pd.DataFrame,
        database_name: str,
        table_name: str,
        interface_name: str
    ) -> int:
        """
        导入数据到数据库

        Args:
            df: 数据DataFrame
            database_name: 数据库名称
            table_name: 表名
            interface_name: 接口名称

        Returns:
            导入的行数
        """
        if df.empty:
            logger.warning(f"数据为空，跳过导入: {interface_name}")
            return 0

        # 获取数据库路径
        db_path = self.db_dir / f"{database_name}.db"
        if not db_path.exists():
            logger.error(f"数据库不存在: {db_path}")
            raise FileNotFoundError(f"数据库不存在: {db_path}")

        # 创建临时CSV文件
        csv_file = self.temp_dir / f"{interface_name}_{datetime.now().strftime('%Y%m%d_%H%M%S')}.csv"
        try:
            # 保存为CSV
            df.to_csv(csv_file, index=False, encoding='utf-8-sig')
            logger.info(f"保存临时CSV: {csv_file} ({len(df)} 行)")

            # 连接数据库并导入
            con = duckdb.connect(str(db_path))
            try:
                # 确保update_log表存在
                self._ensure_update_log_table(con)

                # 使用COPY命令导入
                rows_imported = self._import_with_copy(con, table_name, csv_file)
                logger.info(f"成功导入 {rows_imported} 行到 {table_name}")

                # 记录日志
                self._log_update(con, interface_name, rows_imported)

                return rows_imported

            finally:
                con.close()

        finally:
            # 清理临时文件
            if csv_file.exists():
                csv_file.unlink()
                logger.debug(f"清理临时文件: {csv_file}")
    
    def _import_with_copy(
        self,
        con: duckdb.DuckDBPyConnection,
        table_name: str,
        csv_file: Path
    ) -> int:
        """
        使用COPY命令导入

        Args:
            con: 数据库连接
            table_name: 表名
            csv_file: CSV文件路径

        Returns:
            导入的行数
        """
        try:
            # 获取导入前的行数
            before_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]

            # 使用COPY命令导入
            con.execute(f"""
                COPY {table_name} 
                FROM '{csv_file}' 
                (FORMAT CSV, HEADER TRUE, AUTO_DETECT TRUE, IGNORE_ERRORS TRUE)
            """)

            # 获取导入后的行数
            after_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]

            return after_count - before_count

        except Exception as e:
            logger.error(f"COPY命令失败: {e}")
            # 回退到INSERT方式
            try:
                df = pd.read_csv(csv_file, encoding='utf-8-sig')
                df.columns = [col.strip() for col in df.columns]
                df = df.dropna(how='all')

                if df.empty:
                    return 0

                before_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
                con.register('temp_df', df)
                con.execute(f"INSERT INTO {table_name} SELECT * FROM temp_df")
                con.unregister('temp_df')
                after_count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]

                logger.info(f"使用INSERT方式成功导入")
                return after_count - before_count

            except Exception as e2:
                logger.error(f"INSERT方式也失败: {e2}")
                raise
    
    def _ensure_update_log_table(self, con: duckdb.DuckDBPyConnection):
        """
        确保update_log表存在

        Args:
            con: 数据库连接
        """
        # 先创建序列
        con.execute("CREATE SEQUENCE IF NOT EXISTS update_log_seq START 1")
        # 再创建表
        con.execute("""
            CREATE TABLE IF NOT EXISTS update_log (
                id INTEGER PRIMARY KEY DEFAULT nextval('update_log_seq'),
                interface VARCHAR,
                database VARCHAR,
                last_date VARCHAR,
                new_rows INTEGER,
                update_time TIMESTAMP,
                status VARCHAR,
                error_message VARCHAR
            )
        """)
    
    def _log_update(
        self,
        con: duckdb.DuckDBPyConnection,
        interface_name: str,
        rows_imported: int
    ):
        """
        记录更新日志

        Args:
            con: 数据库连接
            interface_name: 接口名称
            rows_imported: 导入的行数
        """
        try:
            # 获取数据库名称（从连接路径中提取）
            db_path = con.execute("SELECT current_database()").fetchone()[0]
            database_name = Path(db_path).stem if db_path else "unknown"

            con.execute("""
                INSERT INTO update_log 
                (interface, database, last_date, new_rows, update_time, status, error_message)
                VALUES (?, ?, ?, ?, ?, ?, ?)
            """, [
                interface_name, 
                database_name, 
                None,  # last_date不适用于参数化接口
                rows_imported, 
                datetime.now(), 
                'success' if rows_imported > 0 else 'skipped',
                None
            ])
            logger.debug(f"记录更新日志: {interface_name}, {rows_imported} 行")
        except Exception as e:
            logger.error(f"记录更新日志失败: {e}")


class ParameterizedUpdater:
    """参数化接口更新器主类"""
    
    def __init__(
        self,
        config_path: str,
        db_dir: str,
        checkpoint_file: str,
        sleep_seconds: float = 0.5,
        interface_filter: Optional[str] = None,
        code_type_filter: Optional[str] = None,
        limit: Optional[int] = None
    ):
        """
        初始化更新器
        
        Args:
            config_path: 参数化接口配置文件路径
            db_dir: 数据库目录
            checkpoint_file: 检查点文件路径
            sleep_seconds: API调用间隔（秒）
            interface_filter: 只处理指定的接口
            code_type_filter: 只处理指定类型的代码
            limit: 限制处理的代码数量
        """
        self.config_path = Path(config_path)
        self.db_dir = db_dir
        self.interface_filter = interface_filter
        self.code_type_filter = code_type_filter
        self.limit = limit
        
        # 初始化组件
        self.code_list_manager = CodeListManager()
        self.rate_limiter = RateLimiter(initial_sleep=sleep_seconds)
        self.data_fetcher = DataFetcher(self.rate_limiter)
        self.checkpoint_manager = CheckpointManager(checkpoint_file)
        self.database_importer = DatabaseImporter(db_dir)
        
        # 统计信息
        self.stats = {
            'total_interfaces': 0,
            'completed_interfaces': 0,
            'failed_interfaces': 0,
            'skipped_interfaces': 0,
            'total_codes_processed': 0,
            'total_rows_imported': 0,
            'errors': []
        }
        
        logger.info("初始化参数化接口更新器")
        logger.info(f"配置文件: {config_path}")
        logger.info(f"数据库目录: {db_dir}")
        logger.info(f"检查点文件: {checkpoint_file}")
        if interface_filter:
            logger.info(f"接口过滤: {interface_filter}")
        if code_type_filter:
            logger.info(f"代码类型过滤: {code_type_filter}")
        if limit:
            logger.info(f"代码数量限制: {limit}")
    
    def run(self) -> Dict:
        """
        执行更新流程
        
        Returns:
            统计信息字典
        """
        start_time = time.time()
        logger.info("\n" + "=" * 80)
        logger.info("开始执行参数化接口更新")
        logger.info("=" * 80)
        
        try:
            # 1. 加载参数化接口配置
            interfaces = self._load_parameterized_interfaces()
            self.stats['total_interfaces'] = len(interfaces)
            
            if not interfaces:
                logger.warning("没有需要处理的接口")
                return self.stats
            
            # 2. 遍历处理每个接口
            for i, interface_config in enumerate(interfaces, 1):
                interface_name = interface_config['interface_name']
                
                logger.info(f"\n{'=' * 80}")
                logger.info(f"处理接口 [{i}/{len(interfaces)}]: {interface_name}")
                logger.info(f"{'=' * 80}")
                
                # 检查是否已完成（断点续传）
                if self.checkpoint_manager.is_completed(interface_name):
                    logger.info(f"✓ 接口 {interface_name} 已完成，跳过")
                    self.stats['completed_interfaces'] += 1
                    continue
                
                # 处理接口
                try:
                    success = self._process_interface(interface_config)
                    
                    if success:
                        self.stats['completed_interfaces'] += 1
                        logger.info(f"✓ 接口 {interface_name} 处理成功")
                    else:
                        self.stats['failed_interfaces'] += 1
                        logger.error(f"✗ 接口 {interface_name} 处理失败")
                        
                except Exception as e:
                    self.stats['failed_interfaces'] += 1
                    error_msg = f"处理接口 {interface_name} 时发生异常: {e}"
                    logger.error(error_msg)
                    self.stats['errors'].append({
                        'interface': interface_name,
                        'error': str(e),
                        'timestamp': datetime.now().isoformat()
                    })
                    
                    # 保存失败状态到检查点
                    self.checkpoint_manager.save(
                        interface_name=interface_name,
                        status='failed',
                        error=str(e)
                    )
            
            # 3. 生成报告
            elapsed_time = time.time() - start_time
            self.stats['elapsed_time'] = elapsed_time
            
            logger.info("\n" + "=" * 80)
            logger.info("更新完成")
            logger.info("=" * 80)
            logger.info(f"总接口数: {self.stats['total_interfaces']}")
            logger.info(f"成功: {self.stats['completed_interfaces']}")
            logger.info(f"失败: {self.stats['failed_interfaces']}")
            logger.info(f"跳过: {self.stats['skipped_interfaces']}")
            logger.info(f"总代码数: {self.stats['total_codes_processed']}")
            logger.info(f"总导入行数: {self.stats['total_rows_imported']}")
            logger.info(f"耗时: {elapsed_time:.2f}秒")
            
            # 生成详细报告
            summary_report = self._generate_summary_report()
            if self.stats['errors']:
                error_report = self._generate_error_report()
            
            return self.stats
            
        except Exception as e:
            logger.error(f"执行更新流程时发生错误: {e}")
            raise
    
    def _load_parameterized_interfaces(self) -> List[Dict]:
        """
        从配置中加载需要参数的接口
        
        Returns:
            接口配置列表
        
        Raises:
            FileNotFoundError: 配置文件不存在
            ValueError: 配置文件格式错误或验证失败
        """
        # 检查配置文件是否存在
        if not self.config_path.exists():
            error_msg = f"配置文件不存在: {self.config_path}"
            logger.error(error_msg)
            raise FileNotFoundError(error_msg)
        
        # 加载配置文件
        try:
            with open(self.config_path, 'r', encoding='utf-8') as f:
                config = json.load(f)
            logger.info(f"成功加载配置文件: {self.config_path}")
        except json.JSONDecodeError as e:
            error_msg = f"配置文件JSON格式错误: {e}"
            logger.error(error_msg)
            raise ValueError(error_msg)
        except Exception as e:
            error_msg = f"读取配置文件失败: {e}"
            logger.error(error_msg)
            raise
        
        # 验证配置文件结构
        if 'parameterized_interfaces' not in config:
            error_msg = "配置文件缺少 'parameterized_interfaces' 字段"
            logger.error(error_msg)
            raise ValueError(error_msg)
        
        # 获取排除列表
        excluded_interfaces = config.get('excluded_interfaces', [])
        if excluded_interfaces:
            logger.info(f"排除接口列表: {', '.join(excluded_interfaces)}")
            # 显示排除原因
            excluded_reasons = config.get('excluded_reason', {})
            for interface in excluded_interfaces:
                if interface in excluded_reasons:
                    logger.info(f"  - {interface}: {excluded_reasons[interface]}")
        
        # 获取参数化接口列表
        interfaces = config['parameterized_interfaces']
        logger.info(f"配置文件中共有 {len(interfaces)} 个参数化接口")
        
        # 过滤排除的接口
        filtered_interfaces = []
        for interface_config in interfaces:
            interface_name = interface_config.get('interface_name')
            
            # 验证必需字段
            if not interface_name:
                logger.warning("接口配置缺少 'interface_name' 字段，跳过")
                continue
            
            # 检查是否在排除列表中
            if interface_name in excluded_interfaces:
                logger.info(f"跳过排除的接口: {interface_name}")
                self.stats['skipped_interfaces'] += 1
                continue
            
            # 验证其他必需字段
            validation_errors = self._validate_interface_config(interface_config)
            if validation_errors:
                logger.warning(f"接口 {interface_name} 配置验证失败: {', '.join(validation_errors)}")
                continue
            
            # 应用接口过滤器
            if self.interface_filter and interface_name != self.interface_filter:
                logger.debug(f"跳过接口 {interface_name} (不匹配过滤器: {self.interface_filter})")
                continue
            
            # 应用代码类型过滤器
            if self.code_type_filter:
                parameter_type = interface_config.get('parameter_type', '')
                # 检查parameter_type是否包含code_type_filter
                # 例如: stock_code 包含 stock
                if self.code_type_filter not in parameter_type:
                    logger.debug(f"跳过接口 {interface_name} (代码类型不匹配: {parameter_type})")
                    continue
            
            filtered_interfaces.append(interface_config)
        
        logger.info(f"过滤后共有 {len(filtered_interfaces)} 个接口需要处理")
        
        # 显示将要处理的接口列表
        if filtered_interfaces:
            logger.info("将要处理的接口:")
            for i, interface_config in enumerate(filtered_interfaces, 1):
                interface_name = interface_config['interface_name']
                parameter_type = interface_config.get('parameter_type', 'unknown')
                database = interface_config.get('database', 'unknown')
                table = interface_config.get('table', 'unknown')
                logger.info(f"  {i}. {interface_name} ({parameter_type}) -> {database}.{table}")
        
        return filtered_interfaces
    
    def _validate_interface_config(self, interface_config: Dict) -> List[str]:
        """
        验证接口配置的完整性
        
        Args:
            interface_config: 接口配置字典
            
        Returns:
            错误消息列表（空列表表示验证通过）
        """
        errors = []
        
        # 必需字段
        required_fields = [
            'interface_name',
            'parameter_type',
            'parameter_name',
            'database',
            'table'
        ]
        
        for field in required_fields:
            if field not in interface_config or not interface_config[field]:
                errors.append(f"缺少必需字段: {field}")
        
        # 验证parameter_type是否有效
        valid_parameter_types = ['stock_code', 'fund_code', 'bond_code']
        parameter_type = interface_config.get('parameter_type', '')
        if parameter_type and parameter_type not in valid_parameter_types:
            errors.append(f"无效的parameter_type: {parameter_type}. 有效值: {', '.join(valid_parameter_types)}")
        
        return errors
    
    def _process_interface(self, interface_config: Dict) -> bool:
        """
        处理单个参数化接口
        
        Args:
            interface_config: 接口配置
            
        Returns:
            是否成功
        """
        interface_name = interface_config['interface_name']
        parameter_type = interface_config['parameter_type']
        parameter_name = interface_config['parameter_name']
        database_name = interface_config['database']
        table_name = interface_config['table']
        additional_params = interface_config.get('additional_params', {})
        
        try:
            # 1. 获取代码列表
            logger.info(f"获取代码列表 (类型: {parameter_type})...")
            codes = self.code_list_manager.get_codes_by_type(parameter_type)
            
            if not codes:
                logger.warning(f"未获取到任何代码，跳过接口 {interface_name}")
                return False
            
            # 应用代码数量限制
            if self.limit and self.limit < len(codes):
                logger.info(f"应用代码数量限制: {self.limit}/{len(codes)}")
                codes = codes[:self.limit]
            
            logger.info(f"共有 {len(codes)} 个代码需要处理")
            
            # 2. 遍历代码获取数据
            logger.info(f"开始获取数据...")
            df = self.data_fetcher.fetch_with_codes(
                interface_name=interface_name,
                codes=codes,
                param_name=parameter_name,
                additional_params=additional_params
            )
            
            if df is None or df.empty:
                logger.warning(f"未获取到任何数据")
                # 保存完成状态（即使没有数据）
                self.checkpoint_manager.save(
                    interface_name=interface_name,
                    status='completed',
                    codes_processed=len(codes),
                    rows_imported=0
                )
                return True
            
            logger.info(f"成功获取 {len(df)} 行数据")
            
            # 3. 导入数据到数据库
            logger.info(f"导入数据到数据库 {database_name}.{table_name}...")
            rows_imported = self.database_importer.import_data(
                df=df,
                database_name=database_name,
                table_name=table_name,
                interface_name=interface_name
            )
            
            logger.info(f"成功导入 {rows_imported} 行数据")
            
            # 4. 更新统计信息
            self.stats['total_codes_processed'] += len(codes)
            self.stats['total_rows_imported'] += rows_imported
            
            # 5. 保存检查点
            self.checkpoint_manager.save(
                interface_name=interface_name,
                status='completed',
                codes_processed=len(codes),
                rows_imported=rows_imported
            )
            
            return True
            
        except Exception as e:
            logger.error(f"处理接口 {interface_name} 失败: {e}")
            raise
    
    def _generate_summary_report(self) -> str:
        """
        生成摘要报告
        
        Returns:
            报告内容
        """
        report_dir = Path(__file__).parent / 'reports'
        report_dir.mkdir(exist_ok=True)
        
        timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        report_file = report_dir / f'parameterized_update_{timestamp}.md'
        
        report = f"""# 参数化接口更新报告

**生成时间**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}

## 总体统计

- 总接口数: {self.stats['total_interfaces']}
- 成功: {self.stats['completed_interfaces']}
- 失败: {self.stats['failed_interfaces']}
- 跳过: {self.stats['skipped_interfaces']}
- 总代码数: {self.stats['total_codes_processed']}
- 总导入行数: {self.stats['total_rows_imported']}
- 耗时: {self.stats.get('elapsed_time', 0):.2f}秒

## 成功率

- 成功率: {self.stats['completed_interfaces'] / max(self.stats['total_interfaces'], 1) * 100:.1f}%
"""
        
        with open(report_file, 'w', encoding='utf-8') as f:
            f.write(report)
        
        logger.info(f"摘要报告已保存: {report_file}")
        return report
    
    def _generate_error_report(self) -> str:
        """
        生成错误报告
        
        Returns:
            报告内容
        """
        report_dir = Path(__file__).parent / 'reports'
        report_dir.mkdir(exist_ok=True)
        
        timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
        report_file = report_dir / f'parameterized_update_errors_{timestamp}.md'
        
        report = f"""# 参数化接口更新错误报告

**生成时间**: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}

## 错误列表

共 {len(self.stats['errors'])} 个错误:

"""
        
        for i, error in enumerate(self.stats['errors'], 1):
            report += f"""### {i}. {error['interface']}

- 时间: {error['timestamp']}
- 错误: {error['error']}

"""
        
        with open(report_file, 'w', encoding='utf-8') as f:
            f.write(report)
        
        logger.info(f"错误报告已保存: {report_file}")
        return report


def main():
    """主函数"""
    parser = argparse.ArgumentParser(
        description='参数化接口更新器 - 遍历代码并调用参数化接口获取完整数据'
    )
    parser.add_argument(
        '--interface',
        type=str,
        help='指定要处理的接口名称'
    )
    parser.add_argument(
        '--code-type',
        type=str,
        choices=['stock', 'fund', 'bond'],
        help='指定代码类型'
    )
    parser.add_argument(
        '--limit',
        type=int,
        help='限制处理的代码数量（用于测试）'
    )
    parser.add_argument(
        '--resume',
        action='store_true',
        help='从检查点恢复'
    )
    parser.add_argument(
        '--dry-run',
        action='store_true',
        help='只显示将处理的接口，不实际执行'
    )
    parser.add_argument(
        '--db-dir',
        type=str,
        default='/Users/yuping/Downloads/ossdata/duckdb',
        help='数据库目录'
    )
    parser.add_argument(
        '--sleep',
        type=float,
        default=0.5,
        help='API调用间隔秒数'
    )
    parser.add_argument(
        '--config',
        type=str,
        default='db_generator/config/parameterized_interfaces.json',
        help='参数化接口配置文件路径'
    )
    parser.add_argument(
        '--checkpoint',
        type=str,
        default='db_generator/checkpoints/parameterized_updater.json',
        help='检查点文件路径'
    )
    
    args = parser.parse_args()
    
    logger.info("=" * 80)
    logger.info("参数化接口更新器启动")
    logger.info("=" * 80)
    
    try:
        updater = ParameterizedUpdater(
            config_path=args.config,
            db_dir=args.db_dir,
            checkpoint_file=args.checkpoint,
            sleep_seconds=args.sleep,
            interface_filter=args.interface,
            code_type_filter=args.code_type,
            limit=args.limit
        )
        
        if args.dry_run:
            logger.info("DRY RUN 模式 - 只显示将处理的接口")
            interfaces = updater._load_parameterized_interfaces()
            logger.info(f"\n将处理 {len(interfaces)} 个接口:")
            for i, interface_config in enumerate(interfaces, 1):
                interface_name = interface_config['interface_name']
                parameter_type = interface_config.get('parameter_type', 'unknown')
                database = interface_config.get('database', 'unknown')
                table = interface_config.get('table', 'unknown')
                logger.info(f"  {i}. {interface_name}")
                logger.info(f"     类型: {parameter_type}")
                logger.info(f"     目标: {database}.{table}")
            return 0
        
        stats = updater.run()
        
        logger.info("=" * 80)
        logger.info("更新完成")
        logger.info(f"总接口数: {stats['total_interfaces']}")
        logger.info(f"成功: {stats['completed_interfaces']}")
        logger.info(f"失败: {stats['failed_interfaces']}")
        logger.info(f"跳过: {stats['skipped_interfaces']}")
        logger.info(f"总代码数: {stats['total_codes_processed']}")
        logger.info(f"总导入行数: {stats['total_rows_imported']}")
        logger.info("=" * 80)
        
        return 0 if stats['failed_interfaces'] == 0 else 1
        
    except Exception as e:
        logger.error(f"更新失败: {e}", exc_info=True)
        return 1


if __name__ == '__main__':
    exit(main())
