# 快速参考卡

## 一键命令

```bash
# 完整流程（解析 → 生成 → 创建）
python3 db_generator/schema_generator.py && python3 db_generator/db_creator.py

# 验证数据库
python3 db_generator/verify_databases.py

# 查看示例
python3 db_generator/example_usage.py
```

## 数据库路径

```
/Users/yuping/Downloads/ossdata/duckdb/
├── stock.duckdb         # 367张表 - 股票数据
├── index.duckdb         # 87张表  - 指数数据
├── fund_public.duckdb   # 73张表  - 公募基金
├── macro.duckdb         # 214张表 - 宏观经济
├── futures.duckdb       # 50张表  - 期货数据
├── bond.duckdb          # 39张表  - 债券数据
├── fund_private.duckdb  # 14张表  - 私募基金
└── qdii.duckdb          # 3张表   - QDII基金
```

## Python快速查询

```python
import duckdb

# 连接数据库
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 查看所有表
con.execute("SHOW TABLES").fetchall()

# 查看表结构
con.execute("DESCRIBE table_name").fetchall()

# 查询数据（中文列名用双引号）
con.execute('SELECT "代码", "名称" FROM stock_zh_a_spot_em LIMIT 10').fetchall()

con.close()
```

## SQL快速查询

```sql
-- 查看所有表
SHOW TABLES;

-- 查看表结构
DESCRIBE stock_zh_a_spot_em;

-- 查看表信息
SELECT * FROM information_schema.tables WHERE table_schema='main';

-- 查看列信息
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name='stock_zh_a_spot_em';
```

## 常用表名

### 股票数据库 (stock.duckdb)
- `stock_zh_a_spot_em` - A股实时行情
- `stock_zh_a_hist` - A股历史行情
- `stock_individual_info_em` - 个股信息
- `stock_financial_report_sina` - 财务报表

### 指数数据库 (index.duckdb)
- `stock_zh_index_spot_em` - 指数实时行情
- `stock_zh_index_daily` - 指数历史数据
- `index_all_cni` - 中证指数列表

### 基金数据库 (fund_public.duckdb)
- `fund_name_em` - 基金基本信息
- `fund_open_fund_info_em` - 开放式基金信息
- `fund_etf_spot_em` - ETF实时行情

## 文件说明

| 文件 | 说明 |
|------|------|
| config_parser.py | 配置文件解析器 |
| schema_generator.py | SQL生成器 |
| db_creator.py | 数据库创建器 |
| verify_databases.py | 验证脚本 |
| example_usage.py | 使用示例 |
| README.md | 项目说明 |
| GENERATION_REPORT.md | 详细报告 |
| QUICKSTART.md | 快速开始 |
| SUMMARY.md | 完成总结 |

## 注意事项

⚠️ 中文列名需要用双引号: `SELECT "代码" FROM table`  
⚠️ 所有表目前都是空的，需要导入数据  
⚠️ 2张表因重复列名创建失败（不影响使用）  

## 下一步

1. 创建数据导入器 - 从AKShare获取数据
2. 实现增量更新 - 定时更新数据
3. 添加索引优化 - 提高查询性能

## 帮助

查看详细文档:
- 项目说明: `cat db_generator/README.md`
- 快速开始: `cat db_generator/QUICKSTART.md`
- 完成总结: `cat db_generator/SUMMARY.md`
