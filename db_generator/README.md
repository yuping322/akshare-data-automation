# DuckDB数据库自动生成系统

## 概述

基于 `/Users/yuping/Downloads/ossdata/data_config` 中的接口配置文件，自动生成DuckDB数据库表结构和数据导入代码。

## 设计原则

- **每个配置文件一个数据库**: stock.md.txt -> stock.duckdb
- **每个接口一张表**: stock_zh_a_spot_em -> stock_zh_a_spot_em 表
- **数据库统一存放**: /Users/yuping/Downloads/ossdata/duckdb/

## 目录结构

```
db_generator/
├── README.md                    # 说明文档
├── config_parser.py            # 配置文件解析器
├── schema_generator.py         # SQL表结构生成器
├── db_creator.py               # 数据库创建器
├── data_importer.py            # 数据导入器
├── update_manager.py           # 数据更新管理器
└── schemas/                    # 生成的SQL文件
    ├── stock_schema.sql
    ├── index_schema.sql
    ├── fund_public_schema.sql
    └── ...
```

## 数据库设计

### 数据库列表

| 配置文件 | 数据库文件 | 说明 |
|---------|-----------|------|
| stock.md.txt | stock.duckdb | 股票数据 |
| index.md.txt | index.duckdb | 指数数据 |
| fund_public.md.txt | fund_public.duckdb | 公募基金数据 |
| fund_private.md.txt | fund_private.duckdb | 私募基金数据 |
| bond.md.txt | bond.duckdb | 债券数据 |
| futures.md.txt | futures.duckdb | 期货数据 |
| macro.md.txt | macro.duckdb | 宏观数据 |
| qdii.md.txt | qdii.duckdb | QDII数据 |

### 表命名规则

- 表名直接使用接口名称
- 例如: `stock_zh_a_spot_em` 接口 -> `stock_zh_a_spot_em` 表

### 字段映射规则

根据接口文档中的"输出参数"部分自动生成字段:

| 中文字段名 | 类型 | DuckDB类型 |
|-----------|------|-----------|
| 序号 | int64 | INTEGER |
| 代码 | object | VARCHAR |
| 名称 | object | VARCHAR |
| 最新价 | float64 | DOUBLE |
| 涨跌幅 | float64 | DOUBLE |
| 日期 | object | DATE |
| 时间 | object | TIMESTAMP |

## 使用流程

### 1. 解析配置文件
```bash
python db_generator/config_parser.py
```

### 2. 生成表结构
```bash
python db_generator/schema_generator.py
```

### 3. 创建数据库
```bash
python db_generator/db_creator.py
```

### 4. 导入数据
```bash
python db_generator/data_importer.py --db stock
```

### 5. 更新数据
```bash
python db_generator/update_manager.py --db stock --table stock_zh_a_spot_em
```

## 特性

- ✅ 自动解析Markdown配置文件
- ✅ 自动生成SQL表结构
- ✅ 自动创建DuckDB数据库
- ✅ 支持增量数据更新
- ✅ 数据质量验证
- ✅ 错误处理和日志记录

## 注意事项

- 所有表结构已自动生成，但尚未导入数据
- 部分表可能因字段名重复而创建失败（已在日志中标记）
- 中文字段名在查询时可能需要使用双引号
- 建议先测试小规模数据导入，再进行批量导入

## 生成结果

✅ 成功生成8个数据库，共847张表
✅ 所有SQL schema文件已保存到 schemas/ 目录
✅ 所有DuckDB文件已创建到 /Users/yuping/Downloads/ossdata/duckdb/

详细报告请查看: [GENERATION_REPORT.md](GENERATION_REPORT.md)

1. 配置文件格式必须符合规范
2. 接口名称和参数必须与AKShare一致
3. 数据类型映射需要准确
4. 注意处理中文字段名