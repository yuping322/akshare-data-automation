# 增量更新快速开始

## 一分钟快速开始

### 1. 测试单个数据库

```bash
# 测试最小的数据库（2个接口，1-2秒）
python3 db_generator/incremental_update.py --database qdii
```

### 2. 更新所有数据库

```bash
# 串行执行（预计10-20分钟）
bash db_generator/update_all_databases.sh
```

### 3. 配置自动化（推荐）

```bash
# 编辑crontab
crontab -e

# 添加以下行（每天凌晨2点并行更新所有数据库）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database macro >> logs/cron_macro.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database fund_public >> logs/cron_fund_public.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database fund_private >> logs/cron_fund_private.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database index >> logs/cron_index.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database bond >> logs/cron_bond.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database futures >> logs/cron_futures.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/incremental_update.py --database qdii >> logs/cron_qdii.log 2>&1
```

## 核心命令

```bash
# 更新指定数据库
python3 db_generator/incremental_update.py --database <数据库名>

# 调整API延迟
python3 db_generator/incremental_update.py --database stock --sleep 1

# 指定数据库目录
python3 db_generator/incremental_update.py --database stock --db-dir /path/to/duckdb
```

## 支持的数据库

- `qdii` - QDII基金（2个接口）
- `fund_private` - 私募基金（6个接口）
- `futures` - 期货（33个接口）
- `bond` - 债券（34个接口）
- `fund_public` - 公募基金（68个接口）
- `index` - 指数（82个接口）
- `macro` - 宏观经济（206个接口）
- `stock` - 股票（328个接口）

## 查看更新日志

```python
import duckdb

con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 查看最近的更新
print(con.execute("""
    SELECT interface, last_date_after, new_rows, status, update_time
    FROM update_log
    ORDER BY update_time DESC
    LIMIT 10
""").fetchall())
```

## 核心特性

✅ **自动识别日期字段** - 支持中文和英文字段名  
✅ **增量更新** - 只获取最新日期之后的数据  
✅ **高性能导入** - 使用DuckDB的COPY命令  
✅ **错误隔离** - 单个接口失败不影响其他接口  
✅ **更新日志** - 记录每次更新的详细信息  
✅ **API限流保护** - 可配置的调用间隔  

## 详细文档

查看 [INCREMENTAL_UPDATE_USAGE.md](INCREMENTAL_UPDATE_USAGE.md) 获取完整文档。

---

**创建时间**: 2026-02-20
