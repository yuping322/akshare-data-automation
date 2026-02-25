# 设计文档

## 概述

参数化接口支持系统将扩展现有的AKShare数据自动化系统，使其能够处理需要参数的接口。系统将遍历所有相关代码（股票代码、基金代码等），调用参数化接口，合并数据，并导入到DuckDB数据库。

核心设计原则：
- 复用现有的限流机制（update_by_database.py）
- 复用现有的数据导入机制（duckdb_ingest.py模式）
- 支持断点续传以处理长时间运行
- 错误隔离，单个失败不影响整体

## 架构

### 系统组件

```
┌─────────────────────────────────────────────────────────────┐
│                  参数化接口更新器                              │
│                (parameterized_updater.py)                    │
└─────────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
        ▼                   ▼                   ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│ 代码列表管理器 │    │  数据获取器   │    │ 检查点管理器  │
│ CodeListMgr  │    │ DataFetcher  │    │CheckpointMgr │
└──────────────┘    └──────────────┘    └──────────────┘
        │                   │                   │
        │                   ▼                   │
        │           ┌──────────────┐            │
        │           │   限流器      │            │
        │           │ RateLimiter  │            │
        │           └──────────────┘            │
        │                   │                   │
        └───────────────────┼───────────────────┘
                            ▼
                    ┌──────────────┐
                    │ 数据库导入器  │
                    │   Importer   │
                    └──────────────┘
                            │
                            ▼
                    ┌──────────────┐
                    │   DuckDB     │
                    └──────────────┘
```

### 数据流

1. **初始化阶段**
   - 加载interface_file_mapping.json
   - 识别需要参数的接口
   - 加载检查点（如果存在）

2. **代码获取阶段**
   - 调用AKShare获取代码列表（股票、基金、债券等）
   - 缓存代码列表

3. **数据获取阶段**
   - 遍历每个参数化接口
   - 对每个接口，遍历所有相关代码
   - 调用接口获取数据（带限流）
   - 合并所有代码的数据

4. **数据导入阶段**
   - 保存合并后的数据为临时CSV
   - 使用COPY命令导入DuckDB
   - 记录导入日志

5. **检查点保存**
   - 每个接口完成后保存进度
   - 记录已处理接口列表

## 组件和接口

### 1. ParameterizedUpdater（主控制器）

```python
class ParameterizedUpdater:
    """参数化接口更新器主类"""
    
    def __init__(
        self,
        config_path: str,
        db_dir: str,
        checkpoint_file: str,
        sleep_seconds: float = 0.5
    ):
        """初始化更新器"""
        pass
    
    def run(self) -> Dict:
        """
        执行更新流程
        
        Returns:
            统计信息字典
        """
        pass
    
    def _load_parameterized_interfaces(self) -> List[Dict]:
        """
        从配置中加载需要参数的接口
        
        Returns:
            接口配置列表
        """
        pass
    
    def _process_interface(self, interface_config: Dict) -> bool:
        """
        处理单个参数化接口
        
        Args:
            interface_config: 接口配置
            
        Returns:
            是否成功
        """
        pass
```

### 2. CodeListManager（代码列表管理器）

```python
class CodeListManager:
    """管理各类代码列表（股票、基金、债券等）"""
    
    def __init__(self):
        """初始化管理器"""
        self._cache = {}  # 缓存代码列表
    
    def get_stock_codes(self) -> List[str]:
        """
        获取所有A股代码
        
        Returns:
            股票代码列表
        """
        pass
    
    def get_fund_codes(self) -> List[str]:
        """
        获取所有基金代码
        
        Returns:
            基金代码列表
        """
        pass
    
    def get_bond_codes(self) -> List[str]:
        """
        获取所有债券代码
        
        Returns:
            债券代码列表
        """
        pass
    
    def get_codes_by_type(self, code_type: str) -> List[str]:
        """
        根据类型获取代码列表
        
        Args:
            code_type: 代码类型 (stock, fund, bond, etc.)
            
        Returns:
            代码列表
        """
        pass
```

### 3. DataFetcher（数据获取器）

```python
class DataFetcher:
    """获取参数化接口数据"""
    
    def __init__(self, rate_limiter: RateLimiter):
        """初始化获取器"""
        self.rate_limiter = rate_limiter
    
    def fetch_with_codes(
        self,
        interface_name: str,
        codes: List[str],
        param_name: str = 'symbol'
    ) -> pd.DataFrame:
        """
        使用代码列表获取数据
        
        Args:
            interface_name: 接口名称
            codes: 代码列表
            param_name: 参数名称
            
        Returns:
            合并后的DataFrame
        """
        pass
    
    def _fetch_single_code(
        self,
        interface_name: str,
        code: str,
        param_name: str
    ) -> Optional[pd.DataFrame]:
        """
        获取单个代码的数据
        
        Args:
            interface_name: 接口名称
            code: 代码
            param_name: 参数名称
            
        Returns:
            DataFrame或None
        """
        pass
    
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
        pass
```

### 4. RateLimiter（限流器）

```python
class RateLimiter:
    """API调用限流器（复用update_by_database.py的逻辑）"""
    
    def __init__(
        self,
        min_sleep: float = 0.3,
        max_sleep: float = 5.0,
        initial_sleep: float = 0.5
    ):
        """初始化限流器"""
        self.min_sleep = min_sleep
        self.max_sleep = max_sleep
        self.current_sleep = initial_sleep
        self.consecutive_failures = 0
    
    def wait(self):
        """等待适当的时间"""
        pass
    
    def record_success(self):
        """记录成功的调用"""
        pass
    
    def record_failure(self, error_message: str):
        """
        记录失败的调用
        
        Args:
            error_message: 错误消息
        """
        pass
    
    def _detect_rate_limit(self, error_message: str) -> bool:
        """
        检测是否为限流错误
        
        Args:
            error_message: 错误消息
            
        Returns:
            是否为限流错误
        """
        pass
```

### 5. CheckpointManager（检查点管理器）

```python
class CheckpointManager:
    """管理处理进度的检查点"""
    
    def __init__(self, checkpoint_file: str):
        """初始化管理器"""
        self.checkpoint_file = checkpoint_file
        self.checkpoint_data = self._load()
    
    def _load(self) -> Dict:
        """
        加载检查点数据
        
        Returns:
            检查点数据字典
        """
        pass
    
    def save(self, interface_name: str, status: str):
        """
        保存接口处理状态
        
        Args:
            interface_name: 接口名称
            status: 状态 (completed/failed)
        """
        pass
    
    def is_completed(self, interface_name: str) -> bool:
        """
        检查接口是否已完成
        
        Args:
            interface_name: 接口名称
            
        Returns:
            是否已完成
        """
        pass
    
    def get_completed_interfaces(self) -> List[str]:
        """
        获取已完成的接口列表
        
        Returns:
            接口名称列表
        """
        pass
```

### 6. DatabaseImporter（数据库导入器）

```python
class DatabaseImporter:
    """导入数据到DuckDB（复用现有逻辑）"""
    
    def __init__(self, db_dir: str):
        """初始化导入器"""
        self.db_dir = db_dir
    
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
        pass
    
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
        pass
```

## 数据模型

### 接口配置

```json
{
  "interface_name": "stock_individual_fund_flow",
  "table": "stock_individual_fund_flow",
  "database": "stock",
  "frequency": "daily",
  "parameter_type": "stock_code",
  "parameter_name": "stock",
  "additional_params": {
    "market": "sh"
  }
}
```

### 检查点数据

```json
{
  "last_updated": "2024-02-23T10:30:00",
  "completed_interfaces": [
    {
      "interface_name": "stock_individual_fund_flow",
      "completed_at": "2024-02-23T09:15:00",
      "status": "completed",
      "codes_processed": 5431,
      "rows_imported": 125000
    }
  ],
  "failed_interfaces": [
    {
      "interface_name": "fund_etf_hist_em",
      "failed_at": "2024-02-23T10:00:00",
      "error": "API rate limit exceeded"
    }
  ]
}
```

### 代码列表缓存

```json
{
  "stock_codes": {
    "codes": ["000001", "000002", ...],
    "fetched_at": "2024-02-23T08:00:00",
    "count": 5431
  },
  "fund_codes": {
    "codes": ["512880", "159915", ...],
    "fetched_at": "2024-02-23T08:05:00",
    "count": 1383
  }
}
```


## 正确性属性

*属性是一个特征或行为，应该在系统的所有有效执行中保持为真——本质上是关于系统应该做什么的形式化陈述。属性是人类可读规范和机器可验证正确性保证之间的桥梁。*

### 属性反思

在分析验收标准后，我识别出以下可以合并或简化的属性：

- 需求1.1、1.2、1.3可以合并为一个通用属性：对任意代码类型，系统应该调用正确的接口
- 需求2.1和2.2可以合并：遍历代码时应该正确传递参数
- 需求3.1、3.2、3.3可以合并为一个自适应延迟属性
- 需求4.1和4.2可以合并：保存检查点时应该包含必要信息
- 需求6.1和6.2是具体示例，不需要单独的属性
- 需求7.1、7.2、7.3是UI输出，不适合属性测试

### 代码列表管理属性

**属性1：代码类型到接口的正确映射**
*对任意*代码类型（stock、fund、bond），系统应该调用对应的正确接口获取代码列表
**验证需求：1.1, 1.2, 1.3**

**属性2：代码列表非空性**
*对任意*代码类型，获取的代码列表应该非空（长度大于0）
**验证需求：1.4**

**属性3：代码列表缓存幂等性**
*对任意*代码类型，连续两次获取代码列表应该返回相同的结果，且第二次调用使用缓存
**验证需求：1.5**

### 数据获取属性

**属性4：代码遍历完整性**
*对任意*接口和代码列表，处理完成后，每个代码都应该被尝试处理（成功或失败）
**验证需求：2.1, 2.2**

**属性5：错误隔离性**
*对任意*代码列表，如果某个代码处理失败，系统应该继续处理剩余代码
**验证需求：2.3, 8.2**

**属性6：数据合并完整性**
*对任意*成功获取的数据列表，合并后的DataFrame应该包含所有成功获取的数据行
**验证需求：2.4**

**属性7：代码字段存在性**
*对任意*合并后的数据，应该包含代码字段，且每行的代码字段非空
**验证需求：2.5**

### 限流属性

**属性8：最小延迟保证**
*对任意*连续的两次API调用，它们之间的时间间隔应该至少为配置的最小延迟
**验证需求：3.1**

**属性9：自适应延迟响应**
*对任意*限流错误，系统应该增加延迟时间；对任意连续成功，系统应该减少延迟时间
**验证需求：3.2, 3.3**

**属性10：限流错误识别**
*对任意*包含限流关键词（"rate limit"、"429"、"请求过于频繁"）的错误消息，系统应该识别为限流错误
**验证需求：3.4**

**属性11：API统计准确性**
*对任意*一系列API调用，记录的统计信息（总次数、成功次数、失败次数）应该与实际调用匹配
**验证需求：3.5**

### 检查点属性

**属性12：检查点保存完整性**
*对任意*完成的接口，检查点应该包含接口名称、完成时间和状态
**验证需求：4.1, 4.2**

**属性13：检查点序列化往返**
*对任意*检查点数据，保存到JSON文件然后加载，应该得到等价的数据结构
**验证需求：4.5**

**属性14：检查点恢复正确性**
*对任意*包含已完成接口的检查点，系统启动后应该跳过这些接口
**验证需求：4.3, 4.4**

### 数据库集成属性

**属性15：数据导入往返**
*对任意*数据DataFrame，导入到数据库后查询，应该得到相同的数据（忽略行顺序）
**验证需求：5.1**

**属性16：配置映射正确性**
*对任意*接口，系统应该从interface_file_mapping.json中正确读取表名和数据库名
**验证需求：5.2**

**属性17：临时文件创建**
*对任意*数据导入操作，应该创建临时CSV文件，且导入完成后文件应该被清理
**验证需求：5.3**

**属性18：导入日志记录**
*对任意*数据导入操作，update_log表中应该有对应的记录，包含接口名称、导入行数和时间戳
**验证需求：5.5**

### 接口排除属性

**属性19：排除接口跳过**
*对任意*在排除列表中的接口，系统不应该处理它，且应该记录跳过日志
**验证需求：6.3, 6.4**

### 进度监控属性

**属性20：剩余时间估算合理性**
*对任意*处理进度，估算的剩余时间应该基于当前处理速度，且应该随着进度推进而减少
**验证需求：7.4**

**属性21：摘要报告完整性**
*对任意*完成的处理，摘要报告应该包含总接口数、成功数、失败数、总行数和耗时
**验证需求：7.5**

### 错误处理属性

**属性22：错误日志记录**
*对任意*API调用失败，系统应该记录包含接口名称、代码和错误消息的日志
**验证需求：8.1**

**属性23：接口级别错误隔离**
*对任意*接口，如果所有代码都失败，系统应该标记接口失败并继续处理下一个接口
**验证需求：8.3**

**属性24：错误分类正确性**
*对任意*错误，系统应该正确分类为网络错误或接口错误
**验证需求：8.4**

**属性25：错误报告生成**
*对任意*包含失败的处理，错误报告应该列出所有失败的接口和代码
**验证需求：8.5**

## 错误处理

### 错误类型

1. **网络错误**
   - 连接超时
   - DNS解析失败
   - 网络不可达
   - 处理：重试3次，指数退避

2. **API限流错误**
   - HTTP 429
   - "rate limit"关键词
   - "请求过于频繁"
   - 处理：增加延迟，等待后重试

3. **接口错误**
   - 接口不存在
   - 参数错误
   - 数据格式错误
   - 处理：记录错误，跳过该代码

4. **数据库错误**
   - 连接失败
   - 表不存在
   - 导入失败
   - 处理：记录错误，尝试回退方案

### 错误恢复策略

```python
def handle_error(error: Exception, context: Dict) -> ErrorAction:
    """
    根据错误类型决定处理策略
    
    Args:
        error: 异常对象
        context: 错误上下文
        
    Returns:
        错误处理动作
    """
    if is_network_error(error):
        return ErrorAction.RETRY_WITH_BACKOFF
    elif is_rate_limit_error(error):
        return ErrorAction.INCREASE_DELAY_AND_RETRY
    elif is_interface_error(error):
        return ErrorAction.SKIP_AND_LOG
    elif is_database_error(error):
        return ErrorAction.TRY_FALLBACK
    else:
        return ErrorAction.LOG_AND_CONTINUE
```

## 测试策略

### 双重测试方法

系统将使用单元测试和基于属性的测试相结合的方法：

**单元测试**：
- 验证特定示例和边缘情况
- 测试组件集成点
- 测试错误条件
- 示例：测试stock_zh_a_hist被正确排除

**基于属性的测试**：
- 验证跨所有输入的通用属性
- 通过随机化实现全面的输入覆盖
- 每个属性测试至少运行100次迭代
- 示例：对任意代码列表，验证遍历完整性

### 测试配置

所有基于属性的测试将：
- 运行至少100次迭代（由于随机化）
- 使用标签引用设计文档属性
- 标签格式：**Feature: parameterized-interface-support, Property {number}: {property_text}**

### 测试库

- Python: 使用`hypothesis`库进行基于属性的测试
- 单元测试: 使用`pytest`框架
- 数据库测试: 使用内存DuckDB实例

### 测试数据生成

```python
from hypothesis import given, strategies as st

# 生成代码列表
@st.composite
def code_list(draw):
    """生成随机代码列表"""
    size = draw(st.integers(min_value=1, max_value=100))
    return [f"{i:06d}" for i in range(size)]

# 生成接口配置
@st.composite
def interface_config(draw):
    """生成随机接口配置"""
    return {
        'interface_name': draw(st.text(min_size=1)),
        'parameter_type': draw(st.sampled_from(['stock', 'fund', 'bond'])),
        'parameter_name': 'symbol',
        'database': draw(st.sampled_from(['stock', 'fund', 'bond'])),
        'table': draw(st.text(min_size=1))
    }
```

### 关键测试场景

1. **大规模代码遍历**
   - 测试5000+股票代码的处理
   - 验证内存使用合理
   - 验证进度保存正确

2. **API限流处理**
   - 模拟限流错误
   - 验证延迟自动调整
   - 验证最终成功完成

3. **断点续传**
   - 模拟中断
   - 验证恢复后从正确位置继续
   - 验证不重复处理

4. **错误隔离**
   - 模拟部分代码失败
   - 验证其他代码正常处理
   - 验证错误报告完整

5. **数据完整性**
   - 验证合并后数据无丢失
   - 验证去重正确
   - 验证导入数据库后可查询
