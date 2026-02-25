# 数据导入使用指南

## 快速开始

### 1. 测试导入（推荐先做）

测试模式会从每个频率导入5个接口，用于验证系统是否正常工作：

```bash
cd db_generator
python3 data_importer.py --test
```

### 2. 按频率导入

导入特定频率的所有数据：

```bash
# 导入静态数据
python3 data_importer.py --frequency static

# 导入日级数据
python3 data_importer.py --frequency daily

# 导入月度数据
python3 data_importer.py --frequency monthly

# 其他频率: yearly, quarterly, weekly, realtime
```

### 3. 导入单个接口

导入特定接口的数据：

```bash
python3 data_importer.py --interface bond_cb_jsl
```

### 4. 导入所有数据

导入全部1264个数据文件：

```bash
python3 data_importer.py --all
```

### 5. 强制导入（覆盖已有数据）

默认情况下，如果表中已有数据，会跳过导入。使用 `--force` 强制覆盖：

```bash
python3 data_importer.py --frequency daily --force
```

### 6. 限制导入数量（测试用）

限制每个频率导入的文件数量：

```bash
python3 data_importer.py --all --limit 10
```

## 使用导入管理器

导入管理器提供更完整的功能，包括报告生成和数据库验证：

### 1. 测试模式

```bash
python3 import_manager.py --mode all --test
```

### 2. 按频率导入

```bash
python3 import_manager.py --mode frequency --frequency daily
```

### 3. 导入所有数据

```bash
python3 import_manager.py --mode all
```

### 4. 强制导入

```bash
python3 import_manager.py --mode all --force
```

## 导入报告

导入完成后，会在 `reports/` 目录生成以下报告：

1. **导入报告** (`import_report_YYYYMMDD_HHMMSS.md`)
   - 导入统计信息
   - 成功率
   - 性能指标

2. **数据库状态** (`database_status_YYYYMMDD_HHMMSS.json`)
   - 每个数据库的表数量
   - 非空表数量
   - 总行数

## 常见问题

### Q1: 导入失败怎么办？

查看日志中的错误信息：

1. **表不存在**: 表名可能不匹配，需要更新接口映射配置
2. **字段不匹配**: 字段数量或类型不匹配，需要检查数据清洗逻辑
3. **数据库未知**: 接口的数据库映射未配置，需要更新配置

### Q2: 如何查看导入进度？

导入过程中会实时显示进度：

```
[1/100] interface_name
  读取 1000 行数据
  清洗后 998 行数据 (删除 2 行)
  ✅ 成功导入 998 行到 database.table
```

### Q3: 如何验证导入结果？

使用数据库验证脚本：

```bash
python3 verify_databases.py
```

或者直接查询数据库：

```python
import duckdb

con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
result = con.execute("SELECT COUNT(*) FROM stock_zh_a_spot_em").fetchone()
print(f"总行数: {result[0]}")
con.close()
```

### Q4: 导入速度慢怎么办？

优化建议：

1. 使用 `--limit` 参数先测试小批量
2. 按频率分批导入，而不是一次性导入全部
3. 检查磁盘空间和I/O性能
4. 考虑使用并行导入（未来功能）

### Q5: 如何重新导入数据？

使用 `--force` 参数：

```bash
python3 data_importer.py --interface bond_cb_jsl --force
```

这会先清空表，然后重新导入数据。

## 导入流程

```
1. 读取CSV文件
   ↓
2. 字段映射（统一字段名）
   ↓
3. 数据清洗（统一格式）
   - 日期: YYYY-MM-DD
   - 代码: sh000001, sz399001
   - 数值: 4位小数
   ↓
4. 删除空行
   ↓
5. 导入数据库
   ↓
6. 生成报告
```

## 性能指标

基于测试结果：

- **导入速度**: ~5000-10000 行/秒
- **成功率**: 32% (测试模式，存在配置问题)
- **预计时间**: 
  - 测试模式（35个文件）: ~3秒
  - 全量导入（1264个文件）: ~5-10分钟

## 下一步

1. 修复表名不匹配问题
2. 修复字段不匹配问题
3. 完善"unknown"数据库映射
4. 开始批量导入历史数据
5. 验证数据正确性

## 相关文档

- [技术方案](DATA_STANDARDIZATION_PLAN.md)
- [实施计划](IMPLEMENTATION_PLAN.md)
- [下一步指南](NEXT_STEPS.md)
- [快速参考](QUICK_REFERENCE.md)
