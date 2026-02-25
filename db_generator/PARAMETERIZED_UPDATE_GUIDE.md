# 参数化接口更新系统使用指南

## 概述

参数化接口更新系统能够遍历所有股票、基金、债券代码，调用需要参数的AKShare接口，获取完整数据并导入DuckDB数据库。

## 功能特性

- ✅ 自动获取所有股票/基金/债券代码列表
- ✅ 遍历代码调用参数化接口
- ✅ 智能限流避免API限制
- ✅ 断点续传支持
- ✅ 错误隔离（单个失败不影响整体）
- ✅ 自动数据导入到DuckDB
- ✅ 详细的日志和报告

## 快速开始

### 1. 测试运行（限制代码数量）

```bash
# 测试单个接口，只处理2个代码
python3 db_generator/parameterized_updater.py \
    --interface stock_individual_fund_flow \
    --limit 2

# 测试所有股票接口，每个接口只处理5个代码
python3 db_generator/parameterized_updater.py \
    --code-type stock \
    --limit 5
```

### 2. 查看将要处理的接口（Dry Run）

```bash
# 显示所有将要处理的接口
python3 db_generator/parameterized_updater.py --dry-run

# 显示特定类型的接口
python3 db_generator/parameterized_updater.py --dry-run --code-type stock
```

### 3. 完整运行

```bash
# 处理所有参数化接口
python3 db_generator/parameterized_updater.py

# 从检查点恢复（断点续传）
python3 db_generator/parameterized_updater.py --resume
```

## 命令行参数

| 参数 | 说明 | 示例 |
|------|------|------|
| `--interface` | 指定要处理的接口名称 | `--interface stock_individual_fund_flow` |
| `--code-type` | 指定代码类型 (stock/fund/bond) | `--code-type stock` |
| `--limit` | 限制处理的代码数量（用于测试） | `--limit 10` |
| `--resume` | 从检查点恢复 | `--resume` |
| `--dry-run` | 只显示将处理的接口，不实际执行 | `--dry-run` |
| `--db-dir` | 数据库目录 | `--db-dir /path/to/duckdb` |
| `--sleep` | API调用间隔秒数 | `--sleep 1.0` |
| `--config` | 配置文件路径 | `--config config.json` |
| `--checkpoint` | 检查点文件路径 | `--checkpoint checkpoint.json` |

## 配置文件

配置文件位于 `db_generator/config/parameterized_interfaces.json`

### 配置结构

```json
{
  "version": "1.0",
  "excluded_interfaces": [
    "stock_zh_a_hist",
    "index_zh_a_hist"
  ],
  "parameterized_interfaces": [
    {
      "interface_name": "stock_individual_fund_flow",
      "parameter_type": "stock_code",
      "parameter_name": "stock",
      "database": "stock",
      "table": "stock_individual_fund_flow",
      "additional_params": {
        "market": "auto"
      }
    }
  ]
}
```

### 添加新接口

1. 在 `parameterized_interfaces` 数组中添加新配置
2. 指定 `interface_name`（AKShare接口名称）
3. 指定 `parameter_type`（stock_code/fund_code/bond_code）
4. 指定 `parameter_name`（接口参数名称）
5. 指定 `database` 和 `table`（目标数据库和表）

## 自动化运行（Crontab）

### 1. 使用提供的脚本

```bash
# 编辑crontab
crontab -e

# 添加以下行（每天凌晨2点运行）
0 2 * * * /Users/yuping/Downloads/ossdata/db_generator/run_parameterized_update.sh
```

### 2. 自定义crontab

```bash
# 每天凌晨2点运行
0 2 * * * cd /Users/yuping/Downloads/ossdata && /usr/bin/python3 db_generator/parameterized_updater.py --resume >> db_generator/logs/cron_$(date +\%Y\%m\%d).log 2>&1

# 每周一凌晨3点运行
0 3 * * 1 cd /Users/yuping/Downloads/ossdata && /usr/bin/python3 db_generator/parameterized_updater.py --resume

# 每天早上9点运行（市场开盘后）
0 9 * * * cd /Users/yuping/Downloads/ossdata && /usr/bin/python3 db_generator/parameterized_updater.py --code-type stock --resume
```

## 断点续传

系统自动保存处理进度到检查点文件：
- 位置：`db_generator/checkpoints/parameterized_updater.json`
- 记录已完成的接口
- 使用 `--resume` 参数从上次中断处继续

```bash
# 从检查点恢复
python3 db_generator/parameterized_updater.py --resume
```

## 日志和报告

### 日志文件

- 位置：`db_generator/logs/parameterized_updater.log`
- 包含详细的执行日志
- 记录每个接口的处理状态

### 报告文件

系统自动生成两种报告：

1. **摘要报告**：`db_generator/reports/parameterized_update_YYYYMMDD_HHMMSS.md`
   - 总体统计信息
   - 成功率
   - 处理时间

2. **错误报告**：`db_generator/reports/parameterized_update_errors_YYYYMMDD_HHMMSS.md`
   - 详细的错误列表
   - 失败的接口和原因

## 监控和维护

### 查看日志

```bash
# 查看最新日志
tail -f db_generator/logs/parameterized_updater.log

# 查看今天的日志
grep "$(date +%Y-%m-%d)" db_generator/logs/parameterized_updater.log

# 查看错误
grep "ERROR" db_generator/logs/parameterized_updater.log
```

### 查看检查点

```bash
# 查看检查点文件
cat db_generator/checkpoints/parameterized_updater.json | python3 -m json.tool
```

### 清理检查点（重新开始）

```bash
# 删除检查点文件
rm db_generator/checkpoints/parameterized_updater.json
```

## 性能优化

### 调整API调用频率

```bash
# 增加延迟（避免限流）
python3 db_generator/parameterized_updater.py --sleep 1.0

# 减少延迟（加快速度，但可能触发限流）
python3 db_generator/parameterized_updater.py --sleep 0.3
```

### 分批处理

```bash
# 只处理股票接口
python3 db_generator/parameterized_updater.py --code-type stock

# 只处理基金接口
python3 db_generator/parameterized_updater.py --code-type fund

# 只处理债券接口
python3 db_generator/parameterized_updater.py --code-type bond
```

## 故障排除

### 问题：API限流

**症状**：日志中出现 "rate limit" 或 "请求过于频繁"

**解决方案**：
```bash
# 增加延迟时间
python3 db_generator/parameterized_updater.py --sleep 2.0
```

### 问题：网络错误

**症状**：连接超时或网络不可达

**解决方案**：
1. 检查网络连接
2. 使用 `--resume` 从断点继续
3. 系统会自动重试

### 问题：数据库错误

**症状**：导入失败或表不存在

**解决方案**：
1. 检查数据库文件是否存在
2. 检查表结构是否正确
3. 查看错误报告了解详情

## 最佳实践

1. **首次运行使用测试模式**
   ```bash
   python3 db_generator/parameterized_updater.py --limit 5
   ```

2. **定期运行（每天）**
   - 使用crontab自动化
   - 选择市场闭市后的时间（如凌晨2点）

3. **监控日志**
   - 定期检查错误日志
   - 关注失败的接口

4. **使用断点续传**
   - 长时间运行时使用 `--resume`
   - 避免重复处理

5. **分批处理大量数据**
   - 按代码类型分批
   - 避免一次性处理所有接口

## 与现有系统集成

参数化接口更新系统与现有的数据更新系统互补：

- **duckdb_ingest.py**：处理股票历史数据（使用CSV文件）
- **index_ingest.py**：处理指数历史数据
- **update_by_database.py**：处理无参数接口
- **parameterized_updater.py**：处理参数化接口（本系统）

建议的运行顺序：
1. duckdb_ingest.py（股票历史数据）
2. index_ingest.py（指数数据）
3. update_by_database.py（无参数接口）
4. parameterized_updater.py（参数化接口）

## 支持的接口

当前配置支持以下接口：

### 股票接口
- stock_individual_fund_flow（个股资金流）
- stock_financial_abstract（财务摘要）
- stock_balance_sheet_by_report_em（资产负债表-报告期）
- stock_balance_sheet_by_yearly_em（资产负债表-年度）

### 基金接口
- fund_etf_hist_em（ETF历史数据）

### 债券接口
- bond_zh_hs_cov_daily（可转债日线数据）

更多接口可以通过编辑配置文件添加。

## 技术支持

如有问题，请查看：
1. 日志文件：`db_generator/logs/parameterized_updater.log`
2. 错误报告：`db_generator/reports/parameterized_update_errors_*.md`
3. 检查点文件：`db_generator/checkpoints/parameterized_updater.json`
