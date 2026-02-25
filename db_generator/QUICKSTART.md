# 快速开始指南

## 已完成的工作

✅ 解析了8个配置文件，提取了850个接口定义  
✅ 生成了8个SQL schema文件，共381 KB  
✅ 创建了8个DuckDB数据库，包含847张表  
✅ 所有表结构已验证通过  

## 数据库概览

| 数据库 | 表数量 | 大小 | 说明 |
|--------|--------|------|------|
| stock.duckdb | 367 | 11.8 MB | 股票数据 |
| index.duckdb | 87 | 1.8 MB | 指数数据 |
| fund_public.duckdb | 73 | 2.3 MB | 公募基金 |
| macro.duckdb | 214 | 4.3 MB | 宏观经济 |
| futures.duckdb | 50 | 1.5 MB | 期货数据 |
| bond.duckdb | 39 | 1.3 MB | 债券数据 |
| fund_private.duckdb | 14 | 0.5 MB | 私募基金 |
| qdii.duckdb | 3 | 0.3 MB | QDII基金 |

## 快速验证

### 1. 验证所有数据库
```bash
python3 db_generator/verify_databases.py
```

### 2. 查看SQL文件
```bash
# 查看股票数据库的表结构
head -100 db_generator/schemas/stock_schema.sql

# 查看指数数据库的表结构
head -100 db_generator/schemas/index_schema.sql
```

### 3. 使用Python查询
```python
import duckdb

# 连接股票数据库
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 查看所有表
tables = con.execute("SHOW TABLES").fetchall()
print(f"股票数据库共有 {len(tables)} 张表")

# 查看某个表的结构
print("\n股票实时行情表结构:")
schema = con.execute("DESCRIBE stock_zh_a_spot_em").fetchall()
for col in schema:
    print(f"  {col[0]}: {col[1]}")

con.close()
```

## 常用查询示例

### 查看数据库信息
```sql
-- 查看所有表
SHOW TABLES;

-- 查看表结构
DESCRIBE table_name;

-- 查看表的列信息
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name='stock_zh_a_spot_em';
```

### 数据导入示例（待实现）
```python
import akshare as ak
import duckdb

# 获取股票实时行情数据
df = ak.stock_zh_a_spot_em()

# 导入到数据库
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
con.execute("INSERT INTO stock_zh_a_spot_em SELECT * FROM df")
con.close()
```

## 下一步工作

### 1. 数据导入
需要创建 `data_importer.py` 来实现：
- 调用AKShare接口获取数据
- 数据清洗和验证
- 批量导入到DuckDB
- 错误处理和日志记录

### 2. 增量更新
需要创建 `update_manager.py` 来实现：
- 检查数据最新日期
- 只下载增量数据
- 定时任务支持
- 失败重试机制

### 3. 数据查询
创建常用查询模板和示例：
- 股票行情查询
- 指数分析
- 基金筛选
- 宏观数据分析

## 文件说明

### 核心代码
- `config_parser.py` - 配置文件解析器
- `schema_generator.py` - SQL表结构生成器
- `db_creator.py` - 数据库创建器
- `verify_databases.py` - 数据库验证脚本

### 生成文件
- `schemas/*.sql` - 所有数据库的表结构SQL文件
- `/Users/yuping/Downloads/ossdata/duckdb/*.duckdb` - 生成的数据库文件

### 文档
- `README.md` - 项目说明
- `GENERATION_REPORT.md` - 详细生成报告
- `QUICKSTART.md` - 本文件

## 注意事项

1. 所有表目前都是空的，需要运行数据导入程序填充数据
2. 部分表可能因字段名重复而创建失败（共2张表）
3. 中文字段名在查询时需要使用双引号，例如: `SELECT "代码", "名称" FROM table`
4. 建议先测试小规模数据导入，确认无误后再批量导入

## 技术栈

- Python 3.x
- DuckDB - 高性能分析型数据库
- AKShare - 金融数据接口库
- Markdown - 配置文件格式

## 性能建议

1. 对于大表，建议创建索引：
```sql
CREATE INDEX idx_date ON table_name(date);
CREATE INDEX idx_code ON table_name(代码);
```

2. 使用批量插入提高性能：
```python
con.execute("BEGIN TRANSACTION")
# 批量插入操作
con.execute("COMMIT")
```

3. 定期运行 VACUUM 优化数据库：
```sql
VACUUM;
```
