# 更新日志记录功能使用指南

## 概述

更新日志记录功能会在每次增量更新时，自动记录更新信息到数据库的 `update_log` 表中。这使得我们可以追踪每个接口的更新历史、监控更新状态、诊断问题。

## update_log 表结构

```sql
CREATE TABLE update_log (
    interface VARCHAR,      -- 接口名称 (如: stock_zh_a_spot_em)
    database VARCHAR,       -- 数据库名称 (如: stock, macro)
    last_date DATE,         -- 更新后的最新日期
    new_rows INTEGER,       -- 本次新增的行数
    update_time TIMESTAMP,  -- 更新时间
    status VARCHAR,         -- 状态: success/failed/skipped
    error_message VARCHAR   -- 错误信息 (如果失败)
)
```

## 状态说明

- **success**: 成功更新，有新数据导入
- **skipped**: 跳过更新，无新数据或表没有日期字段
- **failed**: 更新失败，记录错误信息

## 使用方法

### 1. 自动记录

运行增量更新脚本时，会自动记录更新日志：

```bash
# 更新单个数据库
python3 db_generator/incremental_update.py --database stock

# 更新日志会自动记录到 stock.duckdb 的 update_log 表中
```

### 2. 查看更新日志

使用 `view_update_log.py` 脚本查看更新日志：

```bash
# 查看所有数据库的更新日志
python3 db_generator/view_update_log.py

# 查看指定数据库的更新日志
python3 db_generator/view_update_log.py --database stock

# 指定数据库目录
python3 db_generator/view_update_log.py --db-dir /path/to/duckdb
```

输出示例：
```
========================================================================================================================
更新日志记录 (共 10 条)
========================================================================================================================

✅ stock_zh_a_spot_em (stock)
   最新日期: 2024-02-20
   新增行数: 5234
   更新时间: 2024-02-20 02:15:30
   状态: success

⏭️ stock_zh_a_hist (stock)
   最新日期: 2024-02-19
   新增行数: 0
   更新时间: 2024-02-20 02:16:00
   状态: skipped

❌ stock_failed_interface (stock)
   最新日期: N/A
   新增行数: 0
   更新时间: 2024-02-20 02:16:30
   状态: failed
   错误: API调用失败

========================================================================================================================
统计信息
========================================================================================================================

✅ success: 7 次, 新增 15234 行
⏭️ skipped: 2 次, 新增 0 行
❌ failed: 1 次, 新增 0 行

总新增行数: 15234
```

### 3. SQL 查询

也可以直接使用 SQL 查询更新日志：

```sql
-- 连接数据库
duckdb /Users/yuping/Downloads/ossdata/duckdb/stock.duckdb

-- 查看最近的更新记录
SELECT * FROM update_log 
ORDER BY update_time DESC 
LIMIT 10;

-- 查看失败的更新
SELECT interface, error_message, update_time 
FROM update_log 
WHERE status = 'failed'
ORDER BY update_time DESC;

-- 统计每天的更新情况
SELECT 
    DATE(update_time) as update_date,
    status,
    COUNT(*) as count,
    SUM(new_rows) as total_new_rows
FROM update_log
GROUP BY DATE(update_time), status
ORDER BY update_date DESC, status;

-- 查看特定接口的更新历史
SELECT * FROM update_log 
WHERE interface = 'stock_zh_a_spot_em'
ORDER BY update_time DESC;

-- 查看最近一次成功更新的接口
SELECT DISTINCT ON (interface) 
    interface, last_date, new_rows, update_time
FROM update_log
WHERE status = 'success'
ORDER BY interface, update_time DESC;
```

## 监控和告警

### 1. 检查失败的更新

```bash
# 使用 SQL 查询失败的更新
duckdb /Users/yuping/Downloads/ossdata/duckdb/stock.duckdb \
  "SELECT interface, error_message FROM update_log WHERE status = 'failed' ORDER BY update_time DESC LIMIT 10"
```

### 2. 检查数据新鲜度

```bash
# 查看每个接口的最新日期
duckdb /Users/yuping/Downloads/ossdata/duckdb/stock.duckdb \
  "SELECT interface, MAX(last_date) as latest_date FROM update_log WHERE status = 'success' GROUP BY interface"
```

### 3. 统计更新成功率

```bash
# 统计最近一天的更新成功率
duckdb /Users/yuping/Downloads/ossdata/duckdb/stock.duckdb \
  "SELECT 
     status,
     COUNT(*) as count,
     ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) as percentage
   FROM update_log 
   WHERE update_time >= CURRENT_TIMESTAMP - INTERVAL '1 day'
   GROUP BY status"
```

## 日志清理

为了避免 `update_log` 表过大，可以定期清理旧的日志记录：

```sql
-- 删除 30 天前的日志
DELETE FROM update_log 
WHERE update_time < CURRENT_TIMESTAMP - INTERVAL '30 days';

-- 只保留每个接口最近 100 条记录
DELETE FROM update_log 
WHERE (interface, update_time) NOT IN (
    SELECT interface, update_time 
    FROM (
        SELECT interface, update_time,
               ROW_NUMBER() OVER (PARTITION BY interface ORDER BY update_time DESC) as rn
        FROM update_log
    ) WHERE rn <= 100
);
```

## 集成到自动化流程

在 crontab 中配置定期更新时，更新日志会自动记录：

```bash
# 每天凌晨2点更新 stock 数据库
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database stock >> logs/cron_stock.log 2>&1

# 每天早上8点检查更新日志，发送报告
0 8 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/view_update_log.py --database stock >> logs/update_report.log 2>&1
```

## 故障排查

### 问题1: update_log 表不存在

**原因**: 首次运行增量更新脚本时会自动创建表

**解决**: 运行一次增量更新即可：
```bash
python3 db_generator/incremental_update.py --database stock
```

### 问题2: 查询 update_log 报错

**原因**: 可能是表结构不匹配

**解决**: 删除旧表，重新创建：
```sql
DROP TABLE IF EXISTS update_log;
-- 重新运行增量更新脚本会自动创建新表
```

### 问题3: 日志记录失败

**原因**: 数据库连接问题或权限问题

**解决**: 检查日志文件 `db_generator/logs/incremental_update.log`，查看详细错误信息

## 最佳实践

1. **定期查看更新日志**: 每天检查一次更新日志，确保数据正常更新
2. **监控失败率**: 如果失败率超过 5%，需要调查原因
3. **清理旧日志**: 每月清理一次 30 天前的日志记录
4. **备份重要日志**: 在清理前，可以导出重要的日志记录
5. **结合其他监控**: 配合数据新鲜度检查、数据完整性检查等工具

## 相关文档

- [增量更新实现文档](INCREMENTAL_UPDATE_IMPLEMENTATION.md)
- [增量更新使用指南](INCREMENTAL_UPDATE_USAGE.md)
- [任务列表](../.kiro/specs/akshare-data-automation/tasks.md)

---

**创建时间**: 2024-02-20  
**版本**: 1.0
