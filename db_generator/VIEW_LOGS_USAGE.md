# 日志查看脚本使用指南

## 概述

`view_logs.sh` 是一个便捷的日志查看工具，用于快速查看和分析各数据库的更新日志。

## 功能特性

- 查看单个数据库日志
- 查看所有数据库日志
- 实时跟踪日志更新
- 只显示错误信息
- 显示日志摘要统计
- 列出所有日志文件
- 自定义显示行数

## 使用方法

### 1. 查看帮助信息

```bash
bash db_generator/view_logs.sh --help
```

### 2. 列出所有日志文件

```bash
bash db_generator/view_logs.sh --list
```

显示所有日志文件及其大小，包括归档文件统计。

### 3. 查看单个数据库日志

```bash
# 查看stock数据库日志（默认最后50行）
bash db_generator/view_logs.sh stock

# 查看最后100行
bash db_generator/view_logs.sh -n 100 stock

# 只显示错误信息
bash db_generator/view_logs.sh -e stock
```

支持的数据库名：
- `stock` - 股票数据库
- `macro` - 宏观数据库
- `fund_public` - 公募基金数据库
- `fund_private` - 私募基金数据库
- `index` - 指数数据库
- `bond` - 债券数据库
- `futures` - 期货数据库
- `qdii` - QDII数据库

### 4. 实时跟踪日志

```bash
# 实时跟踪stock数据库日志（按Ctrl+C退出）
bash db_generator/view_logs.sh -f stock
```

适用于监控正在运行的更新任务。

### 5. 查看所有数据库日志

```bash
# 查看所有数据库日志（每个数据库最后50行）
bash db_generator/view_logs.sh --all

# 自定义行数
bash db_generator/view_logs.sh --all -n 100
```

### 6. 显示日志摘要

```bash
bash db_generator/view_logs.sh --summary
```

显示每个数据库的：
- 总行数
- 错误数量
- 最后更新时间

## 日志文件位置

所有日志文件存储在：`/Users/yuping/Downloads/ossdata/logs/`

### 当前日志文件

- `cron_stock.log` - stock数据库更新日志
- `cron_macro.log` - macro数据库更新日志
- `cron_fund_public.log` - fund_public数据库更新日志
- `cron_fund_private.log` - fund_private数据库更新日志
- `cron_index.log` - index数据库更新日志
- `cron_bond.log` - bond数据库更新日志
- `cron_futures.log` - futures数据库更新日志
- `cron_qdii.log` - qdii数据库更新日志
- `freshness_check.log` - 数据新鲜度检查日志
- `integrity_check.log` - 数据完整性检查日志
- `update_report.log` - 更新报告生成日志

### 归档日志文件

归档文件存储在：`/Users/yuping/Downloads/ossdata/logs/archive/`

格式：`<日志文件名>-<日期>.log.gz`

## 常见使用场景

### 场景1：检查今天的更新是否成功

```bash
# 查看所有数据库的日志摘要
bash db_generator/view_logs.sh --summary

# 如果发现某个数据库有错误，查看详细日志
bash db_generator/view_logs.sh -e stock
```

### 场景2：监控正在运行的更新任务

```bash
# 实时跟踪stock数据库更新
bash db_generator/view_logs.sh -f stock
```

### 场景3：查看历史更新记录

```bash
# 查看最后200行日志
bash db_generator/view_logs.sh -n 200 stock

# 或者直接查看日志文件
less /Users/yuping/Downloads/ossdata/logs/cron_stock.log
```

### 场景4：排查更新失败原因

```bash
# 只显示错误信息
bash db_generator/view_logs.sh -e stock

# 查看更多上下文
bash db_generator/view_logs.sh -n 500 stock | grep -A 5 -B 5 "ERROR"
```

### 场景5：检查所有数据库状态

```bash
# 快速查看所有数据库的最新日志
bash db_generator/view_logs.sh --all
```

## 日志格式说明

### 更新日志格式

```
[2026-02-21 02:00:00] INFO: 开始更新stock数据库
[2026-02-21 02:00:01] INFO: 处理接口: stock_zh_a_spot_em
[2026-02-21 02:00:02] INFO: 成功更新: 新增100行
[2026-02-21 02:00:03] ERROR: 接口失败: stock_xxx - API错误
[2026-02-21 02:30:00] INFO: 更新完成: 成功328/330
```

### 错误日志关键词

- `ERROR` - 错误信息
- `失败` - 失败信息
- `错误` - 错误信息（中文）

## 技巧和建议

### 1. 使用别名简化命令

在 `~/.bashrc` 或 `~/.zshrc` 中添加：

```bash
alias viewlog='bash /Users/yuping/Downloads/ossdata/db_generator/view_logs.sh'
```

然后可以直接使用：

```bash
viewlog stock
viewlog --summary
viewlog -f stock
```

### 2. 结合grep进行高级搜索

```bash
# 搜索特定接口的日志
bash db_generator/view_logs.sh -n 1000 stock | grep "stock_zh_a_spot_em"

# 搜索特定时间段的日志
bash db_generator/view_logs.sh -n 1000 stock | grep "2026-02-21 02:"

# 统计错误数量
bash db_generator/view_logs.sh -e stock | wc -l
```

### 3. 导出日志到文件

```bash
# 导出最后1000行到文件
bash db_generator/view_logs.sh -n 1000 stock > stock_log_export.txt

# 只导出错误信息
bash db_generator/view_logs.sh -e stock > stock_errors.txt
```

### 4. 监控多个数据库

```bash
# 在不同终端窗口中同时监控
# 终端1
bash db_generator/view_logs.sh -f stock

# 终端2
bash db_generator/view_logs.sh -f macro

# 终端3
bash db_generator/view_logs.sh -f fund_public
```

## 故障排查

### 问题1：日志文件不存在

**原因**：crontab任务还未执行，或日志目录不存在

**解决**：
```bash
# 创建日志目录
mkdir -p /Users/yuping/Downloads/ossdata/logs

# 手动运行一次更新
python3 db_generator/update_by_database.py --database stock
```

### 问题2：权限不足

**原因**：脚本没有执行权限

**解决**：
```bash
chmod +x db_generator/view_logs.sh
```

### 问题3：颜色显示异常

**原因**：终端不支持颜色

**解决**：使用 `less -R` 查看：
```bash
bash db_generator/view_logs.sh stock | less -R
```

## 相关文档

- [日志轮转指南](LOG_ROTATION_GUIDE.md)
- [Crontab配置指南](CRONTAB_SETUP_GUIDE.md)
- [数据新鲜度检查](CHECK_DATA_FRESHNESS_USAGE.md)
- [数据完整性检查](CHECK_DATA_INTEGRITY_USAGE.md)

## 更新历史

- 2026-02-21: 创建日志查看脚本
- 2026-02-21: 添加使用指南文档
