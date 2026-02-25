# 数据完整性检查脚本使用指南

## 概述

`check_data_integrity.py` 是一个用于检查DuckDB数据库数据完整性的脚本。它可以检查：

- 数据行数统计
- 空值比例分析
- 重复数据检测
- 空表识别
- 数据健康度评估

## 功能特性

### 1. 多维度检查
- **行数统计**: 统计每个表的数据行数
- **列数统计**: 统计每个表的列数
- **空值分析**: 计算每列的空值数量和比例
- **重复检测**: 检测表中的重复行（仅对小于10万行的表）
- **空表识别**: 识别没有数据的表

### 2. 灵活配置
- 支持检查所有数据库或指定数据库
- 可自定义空值比例阈值
- 可指定输出报告路径

### 3. 详细报告
- Markdown格式报告
- 按数据库分组统计
- 高空值表详情
- 重复数据表详情
- 空表列表
- 错误表列表

## 使用方法

### 基本用法

```bash
# 检查所有数据库（默认空值阈值30%）
python db_generator/check_data_integrity.py

# 检查指定数据库
python db_generator/check_data_integrity.py --database stock

# 设置空值阈值为50%
python db_generator/check_data_integrity.py --null-threshold 0.5

# 指定输出报告路径
python db_generator/check_data_integrity.py --output reports/integrity.md
```

### 参数说明

| 参数 | 说明 | 默认值 |
|------|------|--------|
| `--database` | 指定数据库名称 | 检查所有数据库 |
| `--db-dir` | 数据库目录 | `/Users/yuping/Downloads/ossdata/duckdb` |
| `--null-threshold` | 空值比例阈值（0-1） | 0.3（30%） |
| `--output` | 输出报告文件路径 | `db_generator/reports/integrity_report_<timestamp>.md` |

### 使用示例

#### 示例1: 检查所有数据库

```bash
python db_generator/check_data_integrity.py
```

输出：
```
================================================================================
开始检查数据完整性
空值阈值: 30.0%
检查时间: 2026-02-21 11:07:51
================================================================================

检查数据库: stock
找到 328 个表
进度: 50/328
进度: 100/328
...

数据库 stock 统计:
  总表数: 328
  总行数: 1,143,872
  正常: 280
  警告: 35
  空表: 10
  高空值表: 35
  重复数据表: 5
  错误: 3

================================================================================
总体统计
================================================================================
检查数据库数: 8
总表数: 759
总行数: 2,054,328
空表数: 25
高空值表数: 120
重复数据表数: 15
错误表数: 5
数据健康度: 83.7%

报告已生成: db_generator/reports/integrity_report_20260221_110751.md
```

#### 示例2: 检查单个数据库

```bash
python db_generator/check_data_integrity.py --database bond
```

#### 示例3: 使用自定义阈值

```bash
# 将空值阈值设置为50%（更宽松）
python db_generator/check_data_integrity.py --null-threshold 0.5

# 将空值阈值设置为10%（更严格）
python db_generator/check_data_integrity.py --null-threshold 0.1
```

#### 示例4: 指定输出路径

```bash
python db_generator/check_data_integrity.py \
  --database stock \
  --output reports/stock_integrity_$(date +%Y%m%d).md
```

## 报告格式

生成的Markdown报告包含以下部分：

### 1. 总体统计
```markdown
## 总体统计

- 检查数据库数: 8
- 总表数: 759
- 总行数: 2,054,328
- 空表数: 25
- 高空值表数: 120
- 重复数据表数: 15
- 错误表数: 5

**数据健康度**: 83.7%
```

### 2. 按数据库统计
```markdown
## 按数据库统计

### stock

- 总表数: 328
- 总行数: 1,143,872
- 正常: 280
- 警告: 35
- 空表: 10
- 高空值表: 35
- 重复数据表: 5
- 错误: 3
```

### 3. 高空值表详情
```markdown
## 高空值表详情

### bond

#### bond_cb_redeem_jsl

- 行数: 374
- 列数: 18
- 高空值列数: 3

| 列名 | 空值数 | 空值比例 |
|------|--------|----------|
| 强赎价 | 367 | 98.1% |
| 最后交易日 | 365 | 97.6% |
| 强赎状态 | 307 | 82.1% |
```

### 4. 重复数据表详情
```markdown
## 重复数据表详情

### stock

| 表名 | 行数 | 重复行数 | 重复比例 |
|------|------|----------|----------|
| stock_xxx | 10,000 | 500 | 5.0% |
```

### 5. 空表列表
```markdown
## 空表列表

### qdii

- qdii_e_comm_jsl
```

### 6. 错误表列表
```markdown
## 错误表列表

### stock

- stock_xxx: 列名不匹配
```

## 退出码

脚本使用以下退出码：

- `0`: 检查成功，无错误表
- `1`: 检查失败或发现错误表

## 日志文件

脚本会生成日志文件：`db_generator/logs/integrity_check.log`

日志包含：
- 检查进度
- 详细统计信息
- 错误和警告信息

## 性能说明

### 检查速度

- 小表（<1000行）: 约0.01秒/表
- 中表（1000-10000行）: 约0.1秒/表
- 大表（>10000行）: 约1秒/表

### 重复检测限制

为避免性能问题，重复检测仅对行数<100,000的表执行。

对于大表，如需检测重复，建议：
1. 使用SQL手动检查
2. 在数据导入时添加唯一约束

## 最佳实践

### 1. 定期检查

建议每周运行一次完整性检查：

```bash
# 添加到crontab
0 9 * * 1 cd /Users/yuping/Downloads/ossdata && \
  python3 db_generator/check_data_integrity.py >> logs/integrity_check.log 2>&1
```

### 2. 针对性检查

对于重要数据库，可以使用更严格的阈值：

```bash
# 对stock数据库使用10%的空值阈值
python db_generator/check_data_integrity.py \
  --database stock \
  --null-threshold 0.1
```

### 3. 结合其他检查

建议与其他检查脚本配合使用：

```bash
# 1. 检查数据新鲜度
python db_generator/check_data_freshness.py

# 2. 检查数据完整性
python db_generator/check_data_integrity.py

# 3. 检查字段一致性
python db_generator/verify_field_consistency.py --all
```

### 4. 问题处理

发现问题后的处理流程：

1. **高空值表**: 
   - 检查数据源是否正常
   - 确认是否为数据特性（某些字段本身就有很多空值）
   - 考虑是否需要数据清洗

2. **重复数据**:
   - 检查数据导入逻辑
   - 添加去重逻辑
   - 考虑添加唯一约束

3. **空表**:
   - 检查数据获取是否成功
   - 检查数据导入是否正常
   - 考虑重新导入

4. **错误表**:
   - 查看详细错误信息
   - 检查表结构是否正确
   - 检查数据类型是否匹配

## 常见问题

### Q1: 为什么某些表显示100%空值？

A: 可能原因：
1. 数据源本身该字段就是空的
2. 数据导入时类型转换失败
3. 字段映射错误

解决方法：
```bash
# 检查CSV源文件
head -n 5 downloaded_data/daily/xxx.csv

# 检查数据库表结构
python3 -c "import duckdb; con = duckdb.connect('duckdb/stock.duckdb'); \
  print(con.execute('DESCRIBE xxx').fetchall())"
```

### Q2: 检查速度太慢怎么办？

A: 优化方法：
1. 只检查特定数据库：`--database stock`
2. 提高空值阈值：`--null-threshold 0.5`
3. 对于大表，重复检测会自动跳过

### Q3: 如何解读数据健康度？

A: 数据健康度计算公式：
```
健康度 = (正常表数 / (总表数 - 空表数)) * 100%
```

- 90%以上：优秀
- 80-90%：良好
- 70-80%：一般
- 70%以下：需要关注

### Q4: 报告文件在哪里？

A: 默认路径：`db_generator/reports/integrity_report_<timestamp>.md`

可以使用`--output`参数指定自定义路径。

## 技术细节

### 空值检测

对每个列执行：
```sql
SELECT COUNT(*) FROM table WHERE column IS NULL
```

### 重复检测

对小表（<100,000行）执行：
```sql
SELECT COUNT(*) - COUNT(DISTINCT *) as dup_count FROM table
```

### 数据类型

脚本会自动处理以下数据类型：
- VARCHAR
- INTEGER
- DOUBLE
- DATE
- TIMESTAMP
- BOOLEAN

## 相关脚本

- `check_data_freshness.py`: 检查数据新鲜度
- `verify_field_consistency.py`: 检查字段一致性
- `incremental_update.py`: 增量更新数据
- `update_by_database.py`: 按数据库更新

## 更新日志

- **2026-02-21**: 初始版本
  - 支持行数统计
  - 支持空值分析
  - 支持重复检测
  - 支持Markdown报告生成

---

**作者**: Kiro AI Assistant  
**创建时间**: 2026-02-21  
**版本**: 1.0
