# 按数据库更新脚本使用指南

## 概述

`update_by_database.py` 是一个按数据库更新脚本，用于只更新指定数据库的所有接口。

## 功能特点

- ✅ 只更新指定数据库的所有接口
- ✅ 自动识别日期字段
- ✅ 智能增量更新（只获取新数据）
- ✅ 使用COPY命令高性能导入
- ✅ 错误隔离（单个接口失败不影响其他）
- ✅ 记录更新日志到update_log表
- ✅ API限流保护
- ✅ 详细的日志输出

## 使用方法

### 基本用法

```bash
# 更新stock数据库
python3 db_generator/update_by_database.py --database stock

# 更新macro数据库
python3 db_generator/update_by_database.py --database macro

# 更新fund_public数据库
python3 db_generator/update_by_database.py --database fund_public
```

### 高级用法

```bash
# 设置API调用间隔为1秒（避免频繁调用）
python3 db_generator/update_by_database.py --database stock --sleep 1.0

# 指定数据库目录
python3 db_generator/update_by_database.py --database stock --db-dir /path/to/duckdb

# 组合使用
python3 db_generator/update_by_database.py --database macro --sleep 0.5 --db-dir /custom/path
```

## 命令行参数

| 参数 | 必需 | 默认值 | 说明 |
|------|------|--------|------|
| `--database` | 是 | - | 数据库名称 (stock, macro, fund_public, fund_private, index, bond, futures, qdii) |
| `--db-dir` | 否 | `/Users/yuping/Downloads/ossdata/duckdb` | 数据库目录 |
| `--sleep` | 否 | `0.5` | API调用间隔秒数 |

## 支持的数据库

| 数据库 | 接口数 | 说明 |
|--------|--------|------|
| stock | 328 | 股票数据 |
| macro | 206 | 宏观经济数据 |
| fund_public | 68 | 公募基金数据 |
| fund_private | 6 | 私募基金数据 |
| index | 82 | 指数数据 |
| bond | 34 | 债券数据 |
| futures | 33 | 期货数据 |
| qdii | 2 | QDII数据 |

## 工作流程

1. **加载配置**: 从 `db_generator/config/interface_file_mapping.json` 加载接口映射
2. **筛选接口**: 筛选出指定数据库的所有接口
3. **逐个更新**: 对每个接口执行以下操作：
   - 连接数据库
   - 识别日期字段
   - 获取表的最新日期
   - 调用AKShare接口获取数据
   - 过滤出增量数据（大于最新日期）
   - 使用COPY命令导入数据
   - 记录更新日志
4. **输出统计**: 显示总接口数、成功数、失败数、跳过数、新增行数、耗时

## 输出示例

```
================================================================================
开始更新数据库: qdii
================================================================================
找到 2 个接口

进度 1/2
  处理接口: qdii_a_index_jsl
  最新日期: 2026-02-13, 日期字段: 净值日期
  ✅ 无新数据，已是最新

进度 2/2
  处理接口: qdii_e_index_jsl
  最新日期: 2026-02-12, 日期字段: 净值日期
  ✅ 无新数据，已是最新

================================================================================
更新完成: qdii
================================================================================
总接口数: 2
成功: 0
失败: 0
跳过: 2
新增行数: 0
耗时: 0.9秒 (0.0分钟)
```

## 日志文件

- **位置**: `db_generator/logs/update_by_database.log`
- **格式**: `[时间戳] 级别: 消息`
- **内容**: 包含所有更新操作的详细日志

## 更新日志表

脚本会在每个数据库中创建 `update_log` 表，记录所有更新操作：

```sql
CREATE TABLE update_log (
    interface VARCHAR,        -- 接口名称
    database VARCHAR,         -- 数据库名称
    last_date DATE,          -- 更新后的最新日期
    new_rows INTEGER,        -- 新增行数
    update_time TIMESTAMP,   -- 更新时间
    status VARCHAR,          -- 状态 (success/failed/skipped)
    error_message VARCHAR    -- 错误信息
)
```

### 查询更新日志

```bash
# 查看最近5次更新
python3 -c "import duckdb; con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/qdii.duckdb'); print(con.execute('SELECT * FROM update_log ORDER BY update_time DESC LIMIT 5').fetchall())"

# 查看失败的更新
python3 -c "import duckdb; con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb'); print(con.execute('SELECT * FROM update_log WHERE status = \"failed\" ORDER BY update_time DESC').fetchall())"

# 查看今天的更新统计
python3 -c "import duckdb; con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb'); print(con.execute('SELECT status, COUNT(*) as count, SUM(new_rows) as total_rows FROM update_log WHERE DATE(update_time) = CURRENT_DATE GROUP BY status').fetchall())"
```

## 错误处理

- **错误隔离**: 单个接口失败不会影响其他接口的更新
- **自动重试**: 如果COPY命令失败，会自动尝试使用INSERT方式
- **详细日志**: 所有错误都会记录到日志文件和update_log表

## 性能优化

- **COPY命令**: 使用DuckDB的COPY命令进行高性能导入
- **增量更新**: 只获取和导入新数据，避免重复导入
- **API限流**: 通过 `--sleep` 参数控制API调用频率
- **批量处理**: 一次性导入所有新数据，减少数据库操作

## 并行执行

可以同时运行多个脚本更新不同的数据库：

```bash
# 在不同的终端窗口中运行
python3 db_generator/update_by_database.py --database stock &
python3 db_generator/update_by_database.py --database macro &
python3 db_generator/update_by_database.py --database fund_public &
```

## Crontab配置

可以配置crontab定时执行更新：

```bash
# 编辑crontab
crontab -e

# 每天凌晨2点更新stock数据库
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1

# 每天凌晨2点更新macro数据库
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
```

## 常见问题

### Q: 如何查看更新进度？

A: 脚本会实时输出进度信息，也可以查看日志文件：

```bash
tail -f db_generator/logs/update_by_database.log
```

### Q: 如何处理失败的接口？

A: 查看update_log表中的错误信息，然后手动修复或重新运行：

```bash
python3 db_generator/update_by_database.py --database stock
```

### Q: 如何加快更新速度？

A: 可以减少 `--sleep` 参数的值，但要注意API限流：

```bash
python3 db_generator/update_by_database.py --database stock --sleep 0.2
```

### Q: 如何并行更新多个数据库？

A: 可以同时运行多个脚本，或者使用crontab配置多个任务同时执行。

## 相关文件

- `db_generator/update_by_database.py` - 主脚本
- `db_generator/incremental_update.py` - 增量更新脚本（功能类似）
- `db_generator/config/interface_file_mapping.json` - 接口映射配置
- `db_generator/logs/update_by_database.log` - 日志文件
- `code/duckdb_update.py` - 参考实现

## 版本历史

- **v1.0** (2026-02-20): 初始版本
  - 支持按数据库更新
  - 自动识别日期字段
  - 智能增量更新
  - 错误隔离
  - 更新日志记录

---

**创建时间**: 2026-02-20  
**作者**: Kiro AI Assistant
