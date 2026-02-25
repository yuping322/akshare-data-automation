# AKShare数据获取与自动化更新系统 - 设计文档

## 1. 系统架构

### 1.1 整体架构

```
┌─────────────────────────────────────────────────────────────┐
│                    Auto Updater (调度器)                      │
│                  auto_updater.py                             │
│  - 智能调度（按频率判断是否需要更新）                           │
│  - 状态管理（记录上次更新时间）                                │
│  - 运行模式（一次性/守护进程）                                 │
└────────────┬────────────────────────────┬────────────────────┘
             │                            │
             ▼                            ▼
┌────────────────────────┐    ┌──────────────────────────────┐
│   Data Fetcher         │    │   Import Manager             │
│   (数据获取器)          │    │   (导入管理器)                │
│   akshare_data_fetcher │    │   import_manager.py          │
│   - 调用AKShare API    │    │   - 批量导入                  │
│   - 保存CSV文件        │    │   - 按频率过滤                │
│   - API限流保护        │    │   - 生成报告                  │
└────────────────────────┘    └──────────┬───────────────────┘
                                         │
                    ┌────────────────────┼────────────────────┐
                    ▼                    ▼                    ▼
         ┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐
         │  Data Validator  │ │  Data Importer   │ │  Error Handler   │
         │  (数据验证器)     │ │  (数据导入器)     │ │  (错误处理器)     │
         │  - 类型检查       │ │  - 批量插入       │ │  - 错误记录       │
         │  - 空值处理       │ │  - 去重处理       │ │  - 失败重试       │
         │  - 保持原始字段   │ │  - 事务管理       │ │  - 日志记录       │
         └──────────────────┘ └──────────────────┘ └──────────────────┘
         │  field_mapper.py │ │  data_cleaner.py │ │  data_importer.py│
         └──────────────────┘ └──────────────────┘ └──────────────────┘
                    │                    │                    │
                    └────────────────────┼────────────────────┘
                                         ▼
                              ┌──────────────────────┐
                              │   DuckDB Databases   │
                              │   (8个数据库)         │
                              │   - stock.duckdb     │
                              │   - macro.duckdb     │
                              │   - fund_*.duckdb    │
                              │   - bond.duckdb      │
                              │   - futures.duckdb   │
                              │   - index.duckdb     │
                              │   - qdii.duckdb      │
                              └──────────────────────┘
```

### 1.2 模块职责

| 模块 | 文件 | 职责 |
|------|------|------|
| 调度器 | auto_updater.py | 定时调度、状态管理 |
| 数据获取器 | akshare_data_fetcher.py | 从AKShare获取数据 |
| 导入管理器 | import_manager.py | 管理批量导入流程 |
| 数据验证器 | data_importer.py | 数据类型检查、空值处理 |
| 数据导入器 | data_importer.py | 执行数据库插入 |



## 2. 核心模块设计

### 2.1 数据获取器 (akshare_data_fetcher.py)

#### 2.1.1 类设计

```python
class AKShareDataFetcher:
    def __init__(self):
        self.config = self.load_config()
        self.stats = {'total': 0, 'success': 0, 'failed': 0, 'skipped': 0}
    
    def load_config(self) -> dict
    def fetch_interface_data(self, interface_name, params=None) -> DataFrame
    def save_data(self, df, interface_name, frequency)
    def fetch_all(self, frequency=None, force=False)
    def fetch_one(self, interface_name)
    def print_stats(self)
    def save_report(self)
```

#### 2.1.2 获取流程

```
1. 加载配置文件 (interface_file_mapping.json)
2. 过滤接口（按频率、排除unknown数据库）
3. 对每个接口:
   a. 检查文件是否存在（增量模式）
   b. 调用AKShare API获取数据
   c. 保存为CSV文件
   d. 延迟0.5秒（API限流保护）
   e. 记录统计信息
4. 生成报告
```

#### 2.1.3 命令行参数

```bash
--mode {all, incremental, one}  # 获取模式
--frequency {static, daily, ...} # 频率过滤
--interface <name>               # 单个接口名称
--force                          # 强制更新
```

### 2.2 导入管理器 (import_manager.py)

#### 2.2.1 导入流程

```
1. 加载配置文件
2. 扫描CSV文件目录
3. 按频率过滤文件
4. 对每个文件:
   a. 读取CSV数据（保持原始字段名）
   b. 数据验证（类型检查、空值处理）
   c. 导入数据库（data_importer）
   d. 记录结果
5. 生成导入报告
```

#### 2.2.2 命令行参数

```bash
--mode {all, static, daily, ...} # 导入模式
--interface <name>               # 单个接口
--force                          # 强制覆盖
```



### 2.3 数据验证和导入器 (data_importer.py)

#### 2.3.1 设计原则

**保持原始字段名**:
- 不做字段映射转换
- 保持与AKShare接口完全一致
- 便于调试和问题排查

#### 2.3.2 数据验证

```python
def validate_data(df: DataFrame) -> DataFrame:
    # 1. 基本类型检查
    for col in df.columns:
        # 尝试推断数据类型
        if is_numeric_column(col):
            df[col] = pd.to_numeric(df[col], errors='coerce')
        elif is_date_column(col):
            df[col] = pd.to_datetime(df[col], errors='coerce')
    
    # 2. 空值处理
    df = df.replace(['', 'nan', 'NaN', 'None'], None)
    
    # 3. 特殊字符处理（列名）
    df.columns = df.columns.str.strip()
    
    return df
```

#### 2.3.3 导入策略

```python
# 批量插入（提高性能）
INSERT INTO table VALUES (?, ?, ...), (?, ?, ...), ...

# 去重处理
INSERT OR REPLACE INTO table ...

# 事务管理
BEGIN TRANSACTION;
... 插入操作 ...
COMMIT;
```

#### 2.5.2 错误处理

```python
try:
    # 导入数据
    conn.execute(insert_sql, data)
    conn.commit()
except Exception as e:
    # 记录错误
    logger.error(f"导入失败: {e}")
    conn.rollback()
    # 继续处理下一个文件
```



### 2.6 自动更新器 (auto_updater.py)

#### 2.6.1 类设计

```python
class AutoUpdater:
    def __init__(self):
        self.last_update = self.load_last_update()
    
    def load_last_update(self) -> dict
    def save_last_update(self)
    def should_update(self, frequency) -> bool
    def run_command(self, cmd) -> bool
    def update_frequency(self, frequency) -> bool
    def run_once(self, frequency=None)
    def daemon_mode(self)
```

#### 2.6.2 更新判断逻辑

```python
def should_update(self, frequency):
    last_time = self.last_update.get(frequency)
    now = datetime.now()
    
    if frequency == 'daily':
        return (now - last_time).days >= 1
    elif frequency == 'weekly':
        return (now - last_time).days >= 7
    elif frequency == 'monthly':
        return (now - last_time).days >= 30
    elif frequency == 'static':
        return (now - last_time).days >= 30
    # ...
```

#### 2.6.3 更新流程

```
1. 检查是否需要更新 (should_update)
2. 如果需要:
   a. 调用akshare_data_fetcher.py获取数据
   b. 调用import_manager.py导入数据
   c. 更新状态文件 (update_state.json)
   d. 记录日志
3. 如果不需要:
   a. 记录跳过日志
```

#### 2.6.4 守护进程调度

```python
while True:
    now = datetime.now()
    
    # 每天凌晨2点更新daily数据
    if now.hour == 2 and should_update('daily'):
        update_frequency('daily')
    
    # 每周一凌晨3点更新weekly数据
    if now.weekday() == 0 and now.hour == 3 and should_update('weekly'):
        update_frequency('weekly')
    
    # 每月1号凌晨4点更新monthly和static数据
    if now.day == 1 and now.hour == 4:
        if should_update('monthly'):
            update_frequency('monthly')
        if should_update('static'):
            update_frequency('static')
    
    # 每小时检查一次
    time.sleep(3600)
```



## 3. 数据模型

### 3.1 配置文件结构

#### 3.1.1 interface_file_mapping.json

```json
{
  "stock_zh_a_spot_em": {
    "database": "stock",
    "table": "stock_zh_a_spot_em",
    "frequency": "daily",
    "file_path": "daily/stock_zh_a_spot_em.csv",
    "description": "A股实时行情"
  }
}
```

#### 3.1.2 unified_field_config.json

```json
{
  "日期": "date",
  "代码": "code",
  "名称": "name"
}
```

### 3.2 状态文件结构

#### 3.2.1 update_state.json

```json
{
  "daily": "2026-02-19T02:00:00",
  "weekly": "2026-02-17T03:00:00",
  "monthly": "2026-02-01T04:00:00",
  "static": "2026-02-01T05:00:00"
}
```

### 3.3 报告文件结构

#### 3.3.1 fetch_report.json

```json
{
  "timestamp": "2026-02-19T23:25:00",
  "stats": {
    "total": 110,
    "success": 105,
    "failed": 3,
    "skipped": 2,
    "errors": [
      {"interface": "xxx", "error": "API error"}
    ]
  }
}
```

#### 3.3.2 import_report_*.md

```markdown
# 数据导入报告

## 总体统计
- 总接口数: 110
- 成功: 105
- 失败: 3
- 跳过: 2

## 按数据库统计
### stock
- 表数: 50
- 成功: 48
- 失败: 2
```



## 4. 接口设计

### 4.1 命令行接口

#### 4.1.1 数据获取

```bash
# 全量获取所有数据
python3 db_generator/akshare_data_fetcher.py --mode all --force

# 增量获取（只获取不存在的文件）
python3 db_generator/akshare_data_fetcher.py --mode incremental

# 按频率获取
python3 db_generator/akshare_data_fetcher.py --frequency daily

# 获取单个接口
python3 db_generator/akshare_data_fetcher.py --mode one --interface stock_zh_a_spot_em
```

#### 4.1.2 数据导入

```bash
# 导入所有数据
python3 db_generator/import_manager.py --mode all --force

# 按频率导入
python3 db_generator/import_manager.py --mode daily --force

# 导入单个接口
python3 db_generator/data_importer.py --interface stock_zh_a_spot_em --force
```

#### 4.1.3 自动更新

```bash
# 运行一次更新
python3 db_generator/auto_updater.py --run-once

# 只更新daily数据
python3 db_generator/auto_updater.py --run-once --frequency daily

# 守护进程模式
python3 db_generator/auto_updater.py --daemon
```

### 4.2 Python API

#### 4.2.1 数据获取API

```python
from db_generator.akshare_data_fetcher import AKShareDataFetcher

fetcher = AKShareDataFetcher()

# 获取所有数据
fetcher.fetch_all(frequency='daily', force=False)

# 获取单个接口
fetcher.fetch_one('stock_zh_a_spot_em')
```

#### 4.2.2 数据导入API

```python
from db_generator.import_manager import ImportManager

manager = ImportManager()

# 导入所有数据
manager.import_all(mode='daily', force=True)

# 导入单个接口
manager.import_one('stock_zh_a_spot_em', force=True)
```

#### 4.2.3 自动更新API

```python
from db_generator.auto_updater import AutoUpdater

updater = AutoUpdater()

# 运行一次更新
updater.run_once(frequency='daily')

# 守护进程模式
updater.daemon_mode()
```



## 5. 错误处理

### 5.1 错误分类

| 错误类型 | 处理策略 | 示例 |
|---------|---------|------|
| API错误 | 记录日志，跳过该接口 | 接口不存在、参数错误 |
| 网络错误 | 自动重试3次 | 连接超时、DNS解析失败 |
| 数据错误 | 记录日志，跳过该行 | 数据格式错误、类型不匹配 |
| 文件错误 | 记录日志，跳过该文件 | 文件不存在、权限不足 |
| 数据库错误 | 回滚事务，记录日志 | 表不存在、列名不匹配 |

### 5.2 错误恢复

```python
# 网络错误重试
for attempt in range(3):
    try:
        df = fetch_interface_data(interface_name)
        break
    except NetworkError as e:
        if attempt < 2:
            time.sleep(5)  # 等待5秒后重试
        else:
            logger.error(f"重试3次后仍失败: {e}")

# 数据库错误回滚
try:
    conn.execute(insert_sql, data)
    conn.commit()
except Exception as e:
    conn.rollback()
    logger.error(f"导入失败，已回滚: {e}")
```

### 5.3 错误日志

```python
# 日志格式
[2026-02-19 23:25:00] ERROR: 接口 stock_xxx 获取失败: API error
[2026-02-19 23:25:01] WARNING: 文件 daily/xxx.csv 不存在，跳过
[2026-02-19 23:25:02] ERROR: 导入 stock_yyy 失败: 列名不匹配
```

## 6. 性能优化

### 6.1 数据获取优化

```python
# API限流保护
time.sleep(0.5)  # 每次调用间隔0.5秒

# 批量获取（未来优化）
# 使用多线程/多进程并行获取
from concurrent.futures import ThreadPoolExecutor

with ThreadPoolExecutor(max_workers=5) as executor:
    futures = [executor.submit(fetch_interface_data, name) 
               for name in interfaces]
```

### 6.2 数据导入优化

```python
# 批量插入
batch_size = 1000
for i in range(0, len(data), batch_size):
    batch = data[i:i+batch_size]
    conn.executemany(insert_sql, batch)

# 使用COPY命令（更快）
conn.execute(f"COPY table FROM '{csv_file}' (FORMAT CSV, HEADER)")
```

### 6.3 内存优化

```python
# 分块读取大文件
chunk_size = 10000
for chunk in pd.read_csv(file, chunksize=chunk_size):
    process_chunk(chunk)
```



## 7. 监控和日志

### 7.1 日志配置

```python
logging.basicConfig(
    level=logging.INFO,
    format='[%(asctime)s] %(levelname)s: %(message)s',
    handlers=[
        logging.FileHandler('db_generator/logs/fetcher.log'),
        logging.StreamHandler()  # 同时输出到控制台
    ]
)
```

### 7.2 日志文件

| 日志文件 | 内容 | 保留时间 |
|---------|------|---------|
| fetcher.log | 数据获取日志 | 30天 |
| import.log | 数据导入日志 | 30天 |
| auto_updater.log | 自动更新日志 | 30天 |
| cron.log | crontab执行日志 | 30天 |

### 7.3 监控指标

```python
# 获取统计
stats = {
    'total': 110,        # 总接口数
    'success': 105,      # 成功数
    'failed': 3,         # 失败数
    'skipped': 2,        # 跳过数
    'duration': 120.5,   # 耗时（秒）
    'data_size': 1024    # 数据大小（MB）
}

# 导入统计
stats = {
    'total_rows': 100000,    # 总行数
    'inserted_rows': 98000,  # 插入行数
    'failed_rows': 2000,     # 失败行数
    'duration': 60.2         # 耗时（秒）
}
```

### 7.4 告警机制（未来优化）

```python
# 失败率超过10%时发送告警
if stats['failed'] / stats['total'] > 0.1:
    send_alert(f"数据获取失败率过高: {stats['failed']}/{stats['total']}")

# 数据量异常时发送告警
if stats['total_rows'] < expected_rows * 0.8:
    send_alert(f"数据量异常: {stats['total_rows']} < {expected_rows}")
```

## 8. 部署方案

### 8.1 环境要求

```bash
# Python版本
Python 3.7+

# 依赖包
pip3 install akshare pandas duckdb

# 磁盘空间
- CSV文件: 1-2GB
- DuckDB数据库: 2-3GB
- 日志文件: 100MB
- 总计: 3-5GB
```

### 8.2 目录结构

```
/Users/yuping/Downloads/ossdata/
├── data_config/                    # 配置文件
│   ├── stock.md.txt
│   ├── macro.md.txt
│   └── unified_field_config.json
├── duckdb/                         # 数据库文件
│   ├── stock.duckdb
│   ├── macro.duckdb
│   └── ...
└── db_generator/                   # 程序文件
    ├── akshare_data_fetcher.py
    ├── auto_updater.py
    ├── import_manager.py
    ├── config/
    │   └── interface_file_mapping.json
    ├── logs/
    │   ├── fetcher.log
    │   ├── auto_updater.log
    │   └── update_state.json
    └── reports/
        ├── fetch_report.json
        └── import_report_*.md

/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/
└── downloaded_data/                # CSV数据文件
    ├── static/
    ├── daily/
    ├── weekly/
    └── monthly/
```



### 8.3 Crontab配置

```bash
# 编辑crontab
crontab -e

# 添加定时任务
# 每天凌晨2点更新daily数据
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency daily >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1

# 每周一凌晨3点更新weekly数据
0 3 * * 1 cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency weekly >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1

# 每月1号凌晨4点更新monthly数据
0 4 1 * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency monthly >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1

# 每月1号凌晨5点更新static数据
0 5 1 * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency static >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1
```

### 8.4 守护进程配置

```bash
# 启动守护进程
nohup python3 db_generator/auto_updater.py --daemon > db_generator/logs/daemon.log 2>&1 &

# 查看进程
ps aux | grep auto_updater

# 停止进程
kill <pid>
```

## 9. 测试策略

### 9.1 单元测试

```python
# 测试字段映射
def test_field_mapper():
    df = pd.DataFrame({'日期': ['2024-01-01'], '代码': ['000001']})
    result = field_mapper.map_fields(df, config)
    assert 'date' in result.columns
    assert 'code' in result.columns

# 测试数据清洗
def test_data_cleaner():
    value = '20240101'
    result = data_cleaner.clean_date(value)
    assert result == '2024-01-01'
```

### 9.2 集成测试

```python
# 测试完整流程
def test_complete_flow():
    # 1. 获取数据
    fetcher = AKShareDataFetcher()
    fetcher.fetch_one('stock_sse_summary')
    
    # 2. 导入数据
    importer = DataImporter()
    importer.import_one('stock_sse_summary', force=True)
    
    # 3. 验证数据
    conn = duckdb.connect('duckdb/stock.duckdb')
    result = conn.execute("SELECT COUNT(*) FROM stock_sse_summary").fetchone()
    assert result[0] > 0
```

### 9.3 性能测试

```python
# 测试获取性能
import time

start = time.time()
fetcher.fetch_all(frequency='static')
duration = time.time() - start

assert duration < 1800  # 应在30分钟内完成

# 测试导入性能
start = time.time()
manager.import_all(mode='static', force=True)
duration = time.time() - start

assert duration < 600  # 应在10分钟内完成
```



## 10. 安全考虑

### 10.1 数据安全

```python
# 数据库连接安全
conn = duckdb.connect('duckdb/stock.duckdb', read_only=False)

# 防止SQL注入
# 使用参数化查询
conn.execute("INSERT INTO table VALUES (?, ?, ?)", (val1, val2, val3))

# 不要使用字符串拼接
# BAD: conn.execute(f"INSERT INTO table VALUES ('{val1}', '{val2}')")
```

### 10.2 文件权限

```bash
# 设置合适的文件权限
chmod 600 db_generator/config/interface_file_mapping.json
chmod 700 db_generator/logs/
chmod 600 duckdb/*.duckdb
```

### 10.3 API密钥管理（如需要）

```python
# 使用环境变量存储敏感信息
import os

API_KEY = os.getenv('AKSHARE_API_KEY')
API_SECRET = os.getenv('AKSHARE_API_SECRET')

# 不要在代码中硬编码密钥
# BAD: API_KEY = "your_api_key_here"
```

## 11. 可扩展性设计

### 11.1 新增接口

```python
# 只需更新配置文件
{
  "new_interface_name": {
    "database": "stock",
    "table": "new_table",
    "frequency": "daily",
    "file_path": "daily/new_interface_name.csv",
    "description": "新接口描述"
  }
}

# 程序会自动处理新接口
```

### 11.2 新增数据库

```bash
# 1. 创建schema文件
db_generator/schemas/new_database_schema.sql

# 2. 创建数据库
python3 db_generator/db_creator.py --database new_database

# 3. 更新配置文件
# 将接口的database字段设置为new_database
```

### 11.3 新增频率

```python
# 在auto_updater.py中添加新频率
def should_update(self, frequency):
    # ...
    elif frequency == 'hourly':  # 新增小时频率
        return (now - last_time).seconds >= 3600
```

### 11.4 插件机制（未来优化）

```python
# 支持自定义数据处理插件
class DataProcessor:
    def process(self, df: DataFrame) -> DataFrame:
        # 自定义处理逻辑
        return df

# 注册插件
register_processor('custom_processor', CustomProcessor())

# 在配置中指定使用的处理器
{
  "interface_name": {
    "processor": "custom_processor"
  }
}
```



## 12. 故障排除

### 12.1 常见问题

#### 问题1: akshare模块找不到

```bash
# 解决方案
pip3 install akshare --upgrade
```

#### 问题2: 数据获取失败

```bash
# 检查网络连接
ping www.baidu.com

# 检查akshare版本
python3 -c "import akshare as ak; print(ak.__version__)"

# 更新akshare
pip3 install akshare --upgrade
```

#### 问题3: 导入失败

```bash
# 查看详细错误
python3 db_generator/diagnose_import_issues.py

# 修复失败的导入
python3 db_generator/fix_failed_imports.py
```

#### 问题4: crontab不执行

```bash
# 检查crontab服务（macOS）
sudo launchctl list | grep cron

# 查看系统日志
tail -f /var/log/system.log | grep cron

# 确保脚本有执行权限
chmod +x db_generator/auto_updater.py
```

### 12.2 调试技巧

```python
# 启用详细日志
logging.basicConfig(level=logging.DEBUG)

# 单独测试接口
python3 db_generator/akshare_data_fetcher.py --mode one --interface stock_sse_summary

# 查看数据库内容
python3 -c "import duckdb; conn = duckdb.connect('duckdb/stock.duckdb'); print(conn.execute('SHOW TABLES').fetchall())"
```

## 13. 未来优化方向

### 13.1 性能优化
- [ ] 并行获取数据（多线程/多进程）
- [ ] 使用DuckDB的COPY命令加速导入
- [ ] 增量更新优化（只更新变化的数据）
- [ ] 数据压缩（减少存储空间）

### 13.2 功能增强
- [ ] Web界面监控
- [ ] 邮件/短信告警
- [ ] 数据质量检查
- [ ] 数据版本管理
- [ ] 数据备份和恢复

### 13.3 架构优化
- [ ] 微服务化（拆分为独立服务）
- [ ] 消息队列（解耦获取和导入）
- [ ] 分布式部署（支持多节点）
- [ ] 容器化（Docker部署）

## 14. 参考资料

### 14.1 外部文档
- [AKShare官方文档](https://akshare.akfamily.xyz/)
- [DuckDB官方文档](https://duckdb.org/)
- [Pandas官方文档](https://pandas.pydata.org/)
- [Python logging文档](https://docs.python.org/3/library/logging.html)

### 14.2 内部文档
- [完整解决方案](../../../db_generator/COMPLETE_SOLUTION.md)
- [快速开始指南](../../../db_generator/QUICKSTART_COMPLETE.md)
- [未导入数据分析](../../../db_generator/MISSING_DATA_REPORT.md)
- [实施完成报告](../../../db_generator/IMPLEMENTATION_COMPLETE.md)

## 15. 附录

### 15.1 频率统计

| 频率 | 接口数 | 说明 |
|------|--------|------|
| static | 110 | 静态数据，每月更新 |
| daily | 671 | 每日数据，每天更新 |
| weekly | 5 | 每周数据，每周更新 |
| monthly | 23 | 每月数据，每月更新 |
| quarterly | 7 | 每季度数据，每季度更新 |
| yearly | 29 | 每年数据，每年更新 |
| realtime | 135 | 实时数据，按需更新 |
| **总计** | **980** | 配置文件中的总接口数 |

### 15.2 数据库统计

| 数据库 | 表数 | 已导入 | 成功率 | 数据行数 |
|--------|------|--------|--------|----------|
| stock | 352 | 293 | 83.2% | 1,190,999 |
| macro | 214 | 195 | 91.1% | 218,821 |
| fund_public | 66 | 61 | 92.4% | 188,643 |
| fund_private | 14 | 6 | 42.9% | 254,134 |
| index | 87 | 82 | 94.3% | 100,168 |
| bond | 39 | 33 | 84.6% | 45,654 |
| futures | 49 | 30 | 61.2% | 26,747 |
| qdii | 3 | 2 | 66.7% | 40 |
| **总计** | **824** | **702** | **85.2%** | **2,025,206** |

### 15.3 文件清单

| 文件 | 行数 | 说明 |
|------|------|------|
| akshare_data_fetcher.py | 200 | 数据获取器 |
| auto_updater.py | 180 | 自动更新器 |
| import_manager.py | 250 | 导入管理器 |
| data_importer.py | 300 | 数据导入器 |
| field_mapper.py | 150 | 字段映射器 |
| data_cleaner.py | 200 | 数据清洗器 |
| **总计** | **1,280** | 核心代码行数 |

---

**文档版本**: 1.0  
**创建时间**: 2026-02-19  
**最后更新**: 2026-02-19  
**作者**: Kiro AI Assistant
