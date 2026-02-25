# 增量更新实现分析

## 参考实现: code/duckdb_update.py

### 核心功能分析

#### 1. 查询每个表的最新日期

**实现方式**:
```python
def get_last_date_for_symbol(self, symbol):
    """获取指定股票的最新日期"""
    result = self.con.execute(
        "SELECT MAX(date) FROM daily_data WHERE symbol = ?", 
        [symbol]
    ).fetchone()
    return result[0] if result[0] else None
```

**关键点**:
- 使用 `MAX(date)` 查询最新日期
- 参数化查询防止SQL注入
- 返回None表示表中无数据（首次导入）

**适配到多表场景**:
```python
def get_last_date_for_table(self, database, table):
    """获取指定表的最新日期"""
    # 需要根据表结构动态识别日期字段
    # 常见日期字段: 日期, date, 报告日, 交易日期等
    date_fields = ['日期', 'date', '报告日', '交易日期', '时间']
    
    # 尝试每个可能的日期字段
    for date_field in date_fields:
        try:
            result = con.execute(
                f"SELECT MAX({date_field}) FROM {table}"
            ).fetchone()
            if result[0]:
                return result[0], date_field
        except:
            continue
    return None, None
```

#### 2. 只获取最新日期之后的数据

**实现方式**:
```python
def download_incremental_data(self, symbol, name, start_date, end_date, adjust="qfq"):
    """下载增量数据"""
    # 计算增量日期范围
    if last_date_in_db:
        start_date = datetime.strptime(str(last_date_in_db), "%Y-%m-%d") + timedelta(days=1)
    else:
        start_date = datetime(1991, 4, 3)  # 默认开始日期

    end_date = datetime.now()
    
    # 如果开始日期已经是今天或之后，跳过
    if start_date.date() >= end_date.date():
        logger.info(f"跳过 {symbol}: 数据已是最新")
        return 0
    
    # 调用AKShare API获取增量数据
    df = ak.stock_zh_a_daily(
        symbol=symbol, 
        start_date=start_date_str, 
        end_date=end_date_str, 
        adjust=adjust
    )
```

**关键点**:
- 从最新日期+1天开始获取
- 避免重复数据
- 如果已是最新则跳过

**适配到多接口场景**:
```python
def fetch_incremental_data(self, interface_name, last_date):
    """获取增量数据"""
    # 大多数AKShare接口不支持日期范围参数
    # 需要全量获取后过滤
    
    # 调用AKShare接口
    func = getattr(ak, interface_name)
    df = func()
    
    # 识别日期字段并过滤
    date_field = self._identify_date_field(df)
    if date_field and last_date:
        df[date_field] = pd.to_datetime(df[date_field])
        df = df[df[date_field] > last_date]
    
    return df
```

#### 3. 使用COPY命令高性能导入

**参考实现使用的方式**:
```python
# 保存到临时CSV文件
temp_file = os.path.join(self.temp_dir, f"{symbol}_update.csv")
df.to_csv(temp_file, index=False)

# 使用批量插入（可优化为COPY命令）
self.con.executemany(
    "INSERT INTO daily_data VALUES (?,?,?,?,?,?,?,?,?,?,?,?)", 
    rows_to_insert
)
```

**优化为COPY命令**:
```python
# 使用DuckDB的COPY命令（更快）
self.con.execute(f"""
    COPY {table_name} FROM '{temp_file}' 
    (FORMAT CSV, HEADER, DELIMITER ',', QUOTE '"')
""")
```

**COPY命令优势**:
- 比INSERT快10-100倍
- 自动处理批量数据
- 内存效率高

**在full_import_raw_fields.py中已使用**:
```python
def _import_with_copy(self, con, table_name, csv_file):
    """使用COPY命令导入数据"""
    con.execute(f"""
        COPY {table_name} FROM '{csv_file}' 
        (FORMAT CSV, HEADER TRUE, DELIMITER ',', QUOTE '"', 
         ESCAPE '"', NULL '', DATEFORMAT '%Y-%m-%d')
    """)
```

#### 4. 错误隔离（单个接口失败不影响其他）

**实现方式**:
```python
def update_symbol(self, symbol, name, last_date_in_db):
    """更新单个股票的数据"""
    try:
        # 下载和导入逻辑
        ...
        
        # 记录成功日志
        self.con.execute("""
            INSERT INTO update_log 
            (symbol, last_date_before, last_date_after, new_rows, 
             update_time, status, error_message)
            VALUES (?, ?, ?, ?, ?, ?, ?)
        """, [symbol, last_date_in_db, new_last_date, inserted_rows,
              datetime.now(), "success", None])
        
        return inserted_rows
        
    except Exception as e:
        error_msg = str(e)
        logger.error(f"更新失败 {symbol}: {error_msg}")
        
        # 记录错误日志
        self.con.execute("""
            INSERT INTO update_log 
            (symbol, last_date_before, last_date_after, new_rows, 
             update_time, status, error_message)
            VALUES (?, ?, ?, ?, ?, ?, ?)
        """, [symbol, last_date_in_db, None, 0,
              datetime.now(), "failed", error_msg])
        
        return 0  # 返回0而不是抛出异常
```

**关键点**:
- 使用try-except捕获单个接口的错误
- 记录详细的错误信息到update_log表
- 返回0而不是抛出异常，继续处理下一个接口
- 主循环不会因单个失败而中断

**批量更新循环**:
```python
def update_all(self, limit=None, sleep_seconds=1):
    """更新所有股票数据"""
    symbols_to_update = self.get_symbols_to_update()
    
    for i, (symbol, name, last_date) in enumerate(symbols_to_update, 1):
        logger.info(f"进度 {i}/{len(symbols_to_update)}: 处理 {symbol}")
        
        # 单个更新失败不影响循环
        updated_rows = self.update_symbol(symbol, name, last_date)
        
        if updated_rows > 0:
            success_count += 1
        
        # API限流保护
        time.sleep(sleep_seconds)
```

### 5. 更新日志表设计

**update_log表结构**:
```sql
CREATE TABLE IF NOT EXISTS update_log (
    symbol VARCHAR,              -- 接口名称
    last_date_before DATE,       -- 更新前最新日期
    last_date_after DATE,        -- 更新后最新日期
    new_rows INTEGER,            -- 新增行数
    update_time TIMESTAMP,       -- 更新时间
    status VARCHAR,              -- 状态: success/failed
    error_message VARCHAR        -- 错误信息
)
```

**用途**:
- 追踪每次更新的详细信息
- 诊断失败原因
- 生成更新报告
- 监控数据新鲜度

### 6. API限流保护

**实现方式**:
```python
# 每次更新后休眠
time.sleep(sleep_seconds)

# 可配置的休眠时间
sleep_seconds = float(os.environ.get("SLEEP_SECONDS", 1))
```

**建议**:
- 默认1秒延迟（参考实现）
- 可通过环境变量调整
- 检测到限流时自动增加延迟

## 适配到多数据库多接口场景

### 挑战

1. **多种表结构**: 不同接口有不同的字段
2. **日期字段不统一**: 日期、date、报告日、交易日期等
3. **AKShare接口限制**: 大多数接口不支持日期范围参数
4. **数据库分散**: 8个独立的DuckDB文件

### 解决方案

#### 方案1: 按数据库并行更新（推荐）

**优势**:
- 8个数据库可以并行执行
- 总耗时=最慢数据库的时间
- 资源利用率高

**实现**:
```python
# db_generator/update_by_database.py --database stock
class DatabaseUpdater:
    def __init__(self, database_name):
        self.database = database_name
        self.db_path = f"duckdb/{database_name}.duckdb"
        
    def update_all_tables(self):
        # 获取该数据库的所有接口
        interfaces = self._get_interfaces_for_database()
        
        for interface in interfaces:
            self.update_interface(interface)
```

**Crontab配置**:
```bash
# 8个任务同时执行
0 2 * * * python3 db_generator/update_by_database.py --database stock
0 2 * * * python3 db_generator/update_by_database.py --database macro
# ... 其他6个数据库
```

#### 方案2: 智能日期字段识别

```python
def identify_date_field(self, df):
    """识别DataFrame中的日期字段"""
    date_candidates = ['日期', 'date', '报告日', '交易日期', '时间', 
                       'trade_date', 'report_date']
    
    for col in df.columns:
        if col in date_candidates:
            return col
        # 尝试解析为日期
        try:
            pd.to_datetime(df[col].iloc[0])
            return col
        except:
            continue
    
    return None
```

#### 方案3: 全量获取+过滤（适用于不支持日期范围的接口）

```python
def fetch_and_filter(self, interface_name, last_date):
    """全量获取后过滤增量数据"""
    # 调用AKShare接口（全量）
    df = getattr(ak, interface_name)()
    
    # 识别日期字段
    date_field = self.identify_date_field(df)
    
    if date_field and last_date:
        # 过滤出增量数据
        df[date_field] = pd.to_datetime(df[date_field])
        df = df[df[date_field] > pd.to_datetime(last_date)]
    
    return df, date_field
```

## 实施建议

### 第一步: 创建update_by_database.py

**核心功能**:
1. 连接到指定数据库
2. 获取该数据库的所有表
3. 对每个表:
   - 查询最新日期
   - 调用AKShare接口获取数据
   - 过滤增量数据
   - 使用COPY命令导入
   - 记录更新日志
4. 生成更新报告

### 第二步: 创建update_log表

**在每个数据库中创建**:
```sql
CREATE TABLE IF NOT EXISTS update_log (
    interface VARCHAR,
    table_name VARCHAR,
    last_date_before DATE,
    last_date_after DATE,
    new_rows INTEGER,
    update_time TIMESTAMP,
    status VARCHAR,
    error_message VARCHAR
)
```

### 第三步: 测试和验证

1. 测试单个接口更新
2. 测试单个数据库更新
3. 测试并行更新
4. 验证数据一致性

### 第四步: 配置自动化

1. 配置8个crontab任务
2. 配置监控脚本
3. 配置日志轮转

## 性能预估

### 参考数据

- **stock数据库**: 328个接口
- **API延迟**: 1秒/接口
- **预计时间**: 328秒 ≈ 5.5分钟（仅API调用）
- **加上数据处理**: 10-15分钟

### 并行执行

- **8个数据库并行**: 最慢的数据库决定总时间
- **预计总时间**: 15-30分钟
- **vs 串行执行**: 2-4小时

## 关键代码片段

### 1. 查询表的最新日期

```python
def get_table_last_date(con, table_name):
    """查询表的最新日期"""
    # 获取表的所有列
    columns = con.execute(f"DESCRIBE {table_name}").fetchall()
    
    # 查找日期类型的列
    date_columns = [col[0] for col in columns 
                    if 'DATE' in col[1].upper() or 
                       col[0] in ['日期', 'date', '报告日']]
    
    if not date_columns:
        return None
    
    # 使用第一个日期列
    date_col = date_columns[0]
    result = con.execute(f"SELECT MAX({date_col}) FROM {table_name}").fetchone()
    return result[0] if result else None
```

### 2. 增量导入

```python
def incremental_import(con, table_name, csv_file, last_date, date_field):
    """增量导入数据"""
    # 创建临时表
    temp_table = f"{table_name}_temp"
    
    # 导入到临时表
    con.execute(f"""
        CREATE TEMP TABLE {temp_table} AS 
        SELECT * FROM read_csv_auto('{csv_file}')
    """)
    
    # 只插入新数据
    if last_date:
        con.execute(f"""
            INSERT INTO {table_name}
            SELECT * FROM {temp_table}
            WHERE {date_field} > '{last_date}'
        """)
    else:
        # 首次导入
        con.execute(f"""
            INSERT INTO {table_name}
            SELECT * FROM {temp_table}
        """)
    
    # 获取插入行数
    rows = con.execute(f"SELECT COUNT(*) FROM {temp_table} 
                        WHERE {date_field} > '{last_date}'").fetchone()[0]
    
    return rows
```

### 3. 错误处理模板

```python
def update_interface_safe(interface_name):
    """安全更新单个接口（错误隔离）"""
    try:
        # 1. 查询最新日期
        last_date = get_table_last_date(con, interface_name)
        
        # 2. 获取增量数据
        df = fetch_incremental_data(interface_name, last_date)
        
        if df.empty:
            logger.info(f"跳过 {interface_name}: 无新数据")
            return 0
        
        # 3. 保存到临时文件
        temp_file = f"/tmp/{interface_name}_update.csv"
        df.to_csv(temp_file, index=False)
        
        # 4. 增量导入
        rows = incremental_import(con, interface_name, temp_file, 
                                  last_date, date_field)
        
        # 5. 记录成功日志
        log_update(interface_name, last_date, rows, "success", None)
        
        return rows
        
    except Exception as e:
        # 记录错误但不中断
        logger.error(f"更新失败 {interface_name}: {e}")
        log_update(interface_name, last_date, 0, "failed", str(e))
        return 0
```

## 总结

### 核心要点

1. **查询最新日期**: 使用MAX()函数，需要识别日期字段
2. **增量获取**: 全量获取+过滤（大多数接口不支持日期范围）
3. **COPY命令**: 已在full_import中使用，继续使用
4. **错误隔离**: try-except + 日志记录 + 继续执行
5. **API限流**: time.sleep(1)
6. **并行执行**: 按数据库分组，8个任务并行

### 下一步

1. 创建 `db_generator/update_by_database.py`
2. 实现核心更新逻辑
3. 测试单个数据库更新
4. 配置crontab任务
5. 监控和验证

---

**文档创建时间**: 2026-02-20  
**参考实现**: code/duckdb_update.py  
**目标**: 为任务3.1.2提供实施指导
