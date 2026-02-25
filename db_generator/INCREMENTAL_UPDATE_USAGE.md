# 增量更新使用指南

## 概述

`incremental_update.py` 是一个按数据库进行增量更新的脚本，实现了以下核心功能：

1. **查询每个表的最新日期** - 自动识别日期字段并获取最新日期
2. **只获取增量数据** - 只获取最新日期之后的数据
3. **高性能导入** - 使用DuckDB的COPY命令
4. **错误隔离** - 单个接口失败不影响其他接口
5. **更新日志** - 记录每次更新的详细信息

## 快速开始

### 1. 更新单个数据库

```bash
# 更新qdii数据库（最小，2个接口）
python3 db_generator/incremental_update.py --database qdii

# 更新stock数据库（最大，328个接口）
python3 db_generator/incremental_update.py --database stock

# 更新macro数据库（206个接口）
python3 db_generator/incremental_update.py --database macro
```

### 2. 调整API限流

```bash
# 默认0.5秒延迟
python3 db_generator/incremental_update.py --database stock

# 增加到1秒延迟（更安全）
python3 db_generator/incremental_update.py --database stock --sleep 1

# 减少到0.2秒延迟（更快，但可能触发限流）
python3 db_generator/incremental_update.py --database stock --sleep 0.2
```

### 3. 指定数据库目录

```bash
python3 db_generator/incremental_update.py \
  --database stock \
  --db-dir /Users/yuping/Downloads/ossdata/duckdb
```

## 支持的数据库

| 数据库 | 接口数 | 预计耗时 | 说明 |
|--------|--------|----------|------|
| qdii | 2 | 1-2秒 | QDII基金数据 |
| fund_private | 6 | 3-5秒 | 私募基金数据 |
| futures | 33 | 20-30秒 | 期货数据 |
| bond | 34 | 20-30秒 | 债券数据 |
| index | 82 | 1-2分钟 | 指数数据 |
| fund_public | 68 | 1-2分钟 | 公募基金数据 |
| macro | 206 | 2-4分钟 | 宏观经济数据 |
| stock | 328 | 3-6分钟 | 股票数据 |

## 工作原理

### 1. 日期字段识别

脚本会自动识别表中的日期字段，按以下优先级：

1. 常见日期字段名：`日期`, `date`, `报告日`, `交易日期`, `时间`, `trade_date`, `report_date`
2. DATE类型的列
3. 包含"日期"或"date"的列名

### 2. 增量数据过滤

```python
# 伪代码
last_date = SELECT MAX(日期字段) FROM 表
new_data = akshare接口() WHERE 日期字段 > last_date
```

### 3. 高性能导入

使用DuckDB的COPY命令：

```sql
COPY 表名 FROM 'temp.csv' 
(FORMAT CSV, HEADER TRUE, AUTO_DETECT TRUE, IGNORE_ERRORS TRUE)
```

如果COPY失败，自动回退到INSERT方式。

### 4. 错误隔离

每个接口的更新都在独立的try-except块中：

```python
for interface in interfaces:
    try:
        update_interface(interface)
    except Exception as e:
        log_error(e)
        continue  # 继续处理下一个接口
```

## 更新日志

每次更新都会记录到`update_log`表：

```sql
CREATE TABLE update_log (
    interface VARCHAR,           -- 接口名称
    table_name VARCHAR,          -- 表名
    last_date_before DATE,       -- 更新前最新日期
    last_date_after DATE,        -- 更新后最新日期
    new_rows INTEGER,            -- 新增行数
    update_time TIMESTAMP,       -- 更新时间
    status VARCHAR,              -- 状态: success/failed/skipped
    error_message VARCHAR        -- 错误信息
)
```

### 查询更新日志

```python
import duckdb

# 连接数据库
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 查看最近的更新
print(con.execute("""
    SELECT interface, last_date_after, new_rows, status, update_time
    FROM update_log
    ORDER BY update_time DESC
    LIMIT 10
""").fetchall())

# 查看失败的更新
print(con.execute("""
    SELECT interface, error_message, update_time
    FROM update_log
    WHERE status = 'failed'
    ORDER BY update_time DESC
""").fetchall())

# 统计今天的更新
print(con.execute("""
    SELECT 
        status,
        COUNT(*) as count,
        SUM(new_rows) as total_new_rows
    FROM update_log
    WHERE DATE(update_time) = CURRENT_DATE
    GROUP BY status
""").fetchall())
```

## 自动化配置

### 方案1: Crontab并行执行（推荐）

8个数据库同时并行更新，总耗时=最慢数据库的时间（约10-15分钟）

```bash
# 编辑crontab
crontab -e

# 添加以下任务（每天凌晨2点执行）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database macro >> logs/cron_macro.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database fund_public >> logs/cron_fund_public.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database fund_private >> logs/cron_fund_private.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database index >> logs/cron_index.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database bond >> logs/cron_bond.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database futures >> logs/cron_futures.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database qdii >> logs/cron_qdii.log 2>&1
```

### 方案2: 串行执行

创建一个包装脚本：

```bash
#!/bin/bash
# db_generator/update_all_databases.sh

cd /Users/yuping/Downloads/ossdata

databases=("qdii" "fund_private" "futures" "bond" "index" "fund_public" "macro" "stock")

for db in "${databases[@]}"; do
    echo "更新数据库: $db"
    python3 db_generator/incremental_update.py --database $db
    echo "完成: $db"
    echo "---"
done
```

然后配置crontab：

```bash
0 2 * * * cd /Users/yuping/Downloads/ossdata && bash db_generator/update_all_databases.sh >> logs/cron_all.log 2>&1
```

## 监控和验证

### 1. 查看日志

```bash
# 查看实时日志
tail -f db_generator/logs/incremental_update.log

# 查看crontab日志
tail -f logs/cron_stock.log
```

### 2. 检查数据新鲜度

```python
import duckdb
from datetime import datetime, timedelta

con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 获取所有表的最新日期
tables = con.execute("SHOW TABLES").fetchall()

for (table_name,) in tables:
    if table_name == 'update_log':
        continue
    
    try:
        # 尝试常见的日期字段
        for date_field in ['日期', 'date', '报告日', '交易日期']:
            try:
                result = con.execute(f"SELECT MAX({date_field}) FROM {table_name}").fetchone()
                if result and result[0]:
                    last_date = result[0]
                    days_old = (datetime.now().date() - last_date).days
                    
                    if days_old > 7:
                        print(f"⚠️  {table_name}: {last_date} ({days_old}天前)")
                    else:
                        print(f"✅ {table_name}: {last_date} ({days_old}天前)")
                    break
            except:
                continue
    except:
        pass
```

### 3. 统计更新情况

```python
import duckdb

con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 今天的更新统计
stats = con.execute("""
    SELECT 
        COUNT(*) as total_updates,
        SUM(CASE WHEN status = 'success' THEN 1 ELSE 0 END) as success,
        SUM(CASE WHEN status = 'failed' THEN 1 ELSE 0 END) as failed,
        SUM(CASE WHEN status = 'skipped' THEN 1 ELSE 0 END) as skipped,
        SUM(new_rows) as total_new_rows
    FROM update_log
    WHERE DATE(update_time) = CURRENT_DATE
""").fetchone()

print(f"今日更新统计:")
print(f"  总更新数: {stats[0]}")
print(f"  成功: {stats[1]}")
print(f"  失败: {stats[2]}")
print(f"  跳过: {stats[3]}")
print(f"  新增行数: {stats[4]}")
```

## 故障排除

### 问题1: 接口调用失败

**症状**: 日志显示"调用AKShare接口失败"

**解决方案**:
1. 检查网络连接
2. 检查AKShare版本: `pip3 install akshare --upgrade`
3. 增加API延迟: `--sleep 1`

### 问题2: 没有日期字段

**症状**: 日志显示"表没有日期字段"

**解决方案**:
- 这是正常的，某些表确实没有日期字段（如静态配置表）
- 这些表会被跳过，不影响其他表的更新

### 问题3: COPY命令失败

**症状**: 日志显示"COPY命令失败"

**解决方案**:
- 脚本会自动回退到INSERT方式
- 如果INSERT也失败，检查数据类型是否匹配

### 问题4: 数据库文件不存在

**症状**: 日志显示"数据库文件不存在"

**解决方案**:
- 确保先运行过全量导入: `python3 db_generator/full_import_raw_fields.py`
- 检查数据库路径是否正确

## 性能优化

### 1. 并行执行

使用crontab配置8个任务同时执行，可以将总耗时从2-4小时减少到10-15分钟。

### 2. 调整API延迟

- 默认0.5秒：平衡速度和稳定性
- 0.2秒：更快，但可能触发限流
- 1秒：更安全，但速度较慢

### 3. 按需更新

只更新需要的数据库：

```bash
# 只更新股票数据（最常用）
python3 db_generator/incremental_update.py --database stock

# 只更新宏观数据
python3 db_generator/incremental_update.py --database macro
```

## 最佳实践

1. **首次运行**: 先运行全量导入，再配置增量更新
2. **定时更新**: 使用crontab配置每日凌晨2点更新
3. **监控日志**: 定期检查update_log表和日志文件
4. **错误处理**: 失败的接口会被记录，不影响其他接口
5. **数据验证**: 定期检查数据新鲜度和完整性

## 参考文档

- [需求文档](../.kiro/specs/akshare-data-automation/requirements.md)
- [设计文档](../.kiro/specs/akshare-data-automation/design.md)
- [增量更新分析](../.kiro/specs/akshare-data-automation/INCREMENTAL_UPDATE_ANALYSIS.md)
- [参考实现](../code/duckdb_update.py)

---

**创建时间**: 2026-02-20  
**版本**: 1.0  
**作者**: Kiro AI Assistant
