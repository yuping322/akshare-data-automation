# 更新状态报告生成器使用指南

## 功能说明

`generate_update_report.py` 脚本用于生成数据更新状态报告，汇总各数据库的更新日志，提供详细的统计分析。

## 主要功能

1. **收集更新日志**: 从所有数据库的 `update_log` 表读取更新记录
2. **统计分析**: 按数据库、状态、时间等维度进行统计
3. **生成报告**: 
   - Markdown格式：适合人工阅读
   - JSON格式：适合程序处理

## 使用方法

### 1. 生成今日更新报告

```bash
python3 db_generator/generate_update_report.py
```

这将生成今天的更新报告。

### 2. 生成指定日期的报告

```bash
python3 db_generator/generate_update_report.py --date 2024-02-19
```

### 3. 生成最近N天的报告

```bash
# 最近7天
python3 db_generator/generate_update_report.py --days 7

# 最近30天
python3 db_generator/generate_update_report.py --days 30
```

### 4. 生成指定日期范围的报告

```bash
python3 db_generator/generate_update_report.py --start-date 2024-02-01 --end-date 2024-02-19
```

### 5. 指定输出目录

```bash
python3 db_generator/generate_update_report.py --output reports/
```

## 命令行参数

| 参数 | 说明 | 示例 |
|------|------|------|
| `--date` | 指定日期 (YYYY-MM-DD) | `--date 2024-02-19` |
| `--start-date` | 开始日期 (YYYY-MM-DD) | `--start-date 2024-02-01` |
| `--end-date` | 结束日期 (YYYY-MM-DD) | `--end-date 2024-02-19` |
| `--days` | 最近N天 | `--days 7` |
| `--db-dir` | 数据库目录 | `--db-dir /path/to/duckdb` |
| `--output` | 报告输出目录 | `--output reports/` |

## 报告内容

### Markdown报告

包含以下内容：

1. **总体统计**
   - 总更新次数
   - 成功/失败/跳过次数
   - 总新增行数
   - 成功率

2. **按数据库统计**
   - 每个数据库的更新情况
   - 新增行数统计

3. **新增数据最多的接口 (Top 10)**
   - 排名前10的接口
   - 新增行数

4. **失败详情**
   - 失败的接口列表
   - 错误信息

5. **最近更新记录 (最新20条)**
   - 时间、数据库、接口、状态、新增行数

### JSON报告

包含以下数据：

```json
{
  "generated_at": "2024-02-19T10:00:00",
  "summary": {
    "total_updates": 100,
    "successful_updates": 95,
    "failed_updates": 2,
    "skipped_updates": 3,
    "total_new_rows": 10000,
    "success_rate": 95.0
  },
  "by_database": {
    "stock": {
      "total": 50,
      "success": 48,
      "failed": 1,
      "skipped": 1,
      "new_rows": 5000
    }
  },
  "top_interfaces": [...],
  "errors": [...],
  "recent_updates": [...]
}
```

## 输出文件

报告文件保存在 `reports/` 目录下：

- **Markdown**: `update_report_YYYY-MM-DD.md`
- **JSON**: `update_report_YYYY-MM-DD.json`

如果是日期范围，文件名格式为：
- `update_report_YYYY-MM-DD_to_YYYY-MM-DD.md`
- `update_report_YYYY-MM-DD_to_YYYY-MM-DD.json`

## 配合Crontab使用

可以配置定时任务，每天自动生成报告：

```bash
# 每天早上10点生成昨天的更新报告
0 10 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/generate_update_report.py --date $(date -v-1d +\%Y-\%m-\%d) >> logs/report_generation.log 2>&1

# 每周一早上10点生成上周的报告
0 10 * * 1 cd /Users/yuping/Downloads/ossdata && python3 db_generator/generate_update_report.py --days 7 >> logs/report_generation.log 2>&1

# 每月1号早上10点生成上月的报告
0 10 1 * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/generate_update_report.py --days 30 >> logs/report_generation.log 2>&1
```

## 示例输出

```
================================================================================
生成更新报告
================================================================================
时间范围: 2024-02-19 ~ 2024-02-19

正在收集更新日志...
找到 759 条更新记录

正在分析日志...

正在生成Markdown报告...
✅ Markdown报告已生成: reports/update_report_2024-02-19.md

正在生成JSON报告...
✅ JSON报告已生成: reports/update_report_2024-02-19.json

================================================================================
报告摘要
================================================================================
总更新次数: 759
成功: 720 ✅
失败: 5 ❌
跳过: 34 ⏭️
总新增行数: 125,432
成功率: 94.9%
```

## 注意事项

1. **数据库路径**: 默认路径为 `/Users/yuping/Downloads/ossdata/duckdb`，可通过 `--db-dir` 参数修改

2. **update_log表**: 脚本依赖各数据库中的 `update_log` 表，该表由增量更新脚本自动创建和维护

3. **日期格式**: 所有日期参数必须使用 `YYYY-MM-DD` 格式

4. **输出目录**: 如果输出目录不存在，脚本会自动创建

5. **权限**: 确保脚本有读取数据库文件和写入报告目录的权限

## 故障排查

### 问题1: 未找到更新日志记录

**原因**: 
- 指定的日期范围内没有更新记录
- update_log表不存在

**解决方案**:
- 检查日期范围是否正确
- 运行增量更新脚本以创建update_log表

### 问题2: 数据库文件不存在

**原因**: 数据库路径不正确

**解决方案**:
- 使用 `--db-dir` 参数指定正确的数据库目录
- 检查数据库文件是否存在

### 问题3: 权限错误

**原因**: 没有读取数据库或写入报告的权限

**解决方案**:
```bash
# 检查数据库文件权限
ls -la /Users/yuping/Downloads/ossdata/duckdb/

# 检查报告目录权限
ls -la reports/

# 修改权限（如需要）
chmod 644 /Users/yuping/Downloads/ossdata/duckdb/*.duckdb
chmod 755 reports/
```

## 相关脚本

- `incremental_update.py`: 增量更新脚本（创建update_log表）
- `update_by_database.py`: 按数据库更新脚本
- `view_update_log.py`: 查看更新日志
- `check_data_freshness.py`: 检查数据新鲜度
- `check_data_integrity.py`: 检查数据完整性

## 更新历史

- **2024-02-21**: 初始版本
  - 支持按日期/日期范围/最近N天生成报告
  - 生成Markdown和JSON两种格式
  - 提供详细的统计分析和错误信息
