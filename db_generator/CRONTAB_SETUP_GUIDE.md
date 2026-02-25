# Crontab配置指南

## 概述

本指南将帮助您配置crontab定时任务，实现8个数据库的自动并行更新。

## 前提条件

1. ✅ 已创建日志目录（任务4.1.1已完成）
2. ✅ 已完成增量更新脚本开发（任务3.x已完成）
3. ✅ 已测试update_by_database.py脚本

## 步骤1: 打开crontab编辑器

在终端中执行以下命令：

```bash
crontab -e
```

**说明**:
- 首次运行时，系统可能会要求您选择编辑器（推荐使用vim或nano）
- 如果选择vim，按 `i` 进入插入模式，编辑完成后按 `ESC`，然后输入 `:wq` 保存退出
- 如果选择nano，直接编辑，按 `Ctrl+X`，然后按 `Y` 确认保存

## 步骤2: 添加crontab任务

将以下内容复制到crontab编辑器中：

```bash
# AKShare数据自动更新 - 8个数据库并行执行
# 每天凌晨2点同时更新所有数据库

# stock数据库（328个接口，最耗时）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1

# macro数据库（206个接口）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1

# fund_public数据库（68个接口）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_public >> logs/cron_fund_public.log 2>&1

# fund_private数据库（6个接口）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_private >> logs/cron_fund_private.log 2>&1

# index数据库（82个接口）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database index >> logs/cron_index.log 2>&1

# bond数据库（34个接口）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database bond >> logs/cron_bond.log 2>&1

# futures数据库（33个接口）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database futures >> logs/cron_futures.log 2>&1

# qdii数据库（2个接口）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/cron_qdii.log 2>&1
```

## Crontab语法说明

```
┌───────────── 分钟 (0 - 59)
│ ┌───────────── 小时 (0 - 23)
│ │ ┌───────────── 日期 (1 - 31)
│ │ │ ┌───────────── 月份 (1 - 12)
│ │ │ │ ┌───────────── 星期 (0 - 7) (0和7都代表星期日)
│ │ │ │ │
│ │ │ │ │
* * * * * 要执行的命令
```

**示例**:
- `0 2 * * *` = 每天凌晨2点执行
- `0 3 * * 1` = 每周一凌晨3点执行
- `0 4 1 * *` = 每月1号凌晨4点执行

## 并行执行方案说明

### 优点
- **总耗时 = 最慢数据库的时间**（约30-60分钟）
- 8个数据库同时更新，大幅缩短总时间
- 每个数据库独立日志，便于排查问题

### 缺点
- 需要更多系统资源（CPU、内存、网络）
- 可能触发API限流（已通过智能限流缓解）

### 预期性能
- **并行执行**: 30-60分钟
- **串行执行**: 2-4小时
- **性能提升**: 4-8倍

## 日志文件说明

每个数据库都有独立的日志文件：

```
logs/
├── cron_stock.log        # stock数据库更新日志
├── cron_macro.log        # macro数据库更新日志
├── cron_fund_public.log  # fund_public数据库更新日志
├── cron_fund_private.log # fund_private数据库更新日志
├── cron_index.log        # index数据库更新日志
├── cron_bond.log         # bond数据库更新日志
├── cron_futures.log      # futures数据库更新日志
└── cron_qdii.log         # qdii数据库更新日志
```

## 步骤3: 保存并退出

### 使用vim
1. 按 `ESC` 键退出插入模式
2. 输入 `:wq` 并按回车保存退出

### 使用nano
1. 按 `Ctrl+X` 退出
2. 按 `Y` 确认保存
3. 按回车确认文件名

## 步骤4: 验证crontab配置

执行以下命令查看已配置的crontab任务：

```bash
crontab -l
```

**预期输出**: 应该看到刚才添加的8个定时任务

## 步骤5: 手动测试（推荐）

在等待自动执行之前，建议先手动测试一个数据库：

```bash
# 测试最小的数据库（qdii，只有2个接口）
cd /Users/yuping/Downloads/ossdata
python3 db_generator/update_by_database.py --database qdii

# 查看日志
tail -f logs/cron_qdii.log
```

**预期结果**:
- 脚本正常执行
- 日志文件正常生成
- 数据库正常更新

## 常见问题

### Q1: crontab任务没有执行？

**检查步骤**:
1. 确认crontab服务正在运行（macOS默认启用）
2. 检查系统日志：`tail -f /var/log/system.log | grep cron`
3. 确认脚本路径正确
4. 确认Python3路径正确：`which python3`

### Q2: 如何修改执行时间？

编辑crontab：
```bash
crontab -e
```

修改时间字段，例如改为凌晨3点：
```bash
0 3 * * * cd /Users/yuping/Downloads/ossdata && ...
```

### Q3: 如何临时禁用某个任务？

在该行前面添加 `#` 注释：
```bash
# 0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
```

### Q4: 如何删除所有crontab任务？

```bash
crontab -r
```

**警告**: 这会删除所有crontab任务，请谨慎使用！

### Q5: Python3找不到模块？

确保在crontab中使用完整的Python路径：
```bash
# 查找Python3完整路径
which python3

# 在crontab中使用完整路径
0 2 * * * cd /Users/yuping/Downloads/ossdata && /usr/local/bin/python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
```

## 监控和维护

### 查看日志
```bash
# 查看最新日志
tail -f logs/cron_stock.log

# 查看所有日志
tail -f logs/cron_*.log

# 查看特定日期的日志
grep "2026-02-20" logs/cron_stock.log
```

### 检查更新状态
```bash
# 查看数据库最新更新时间
python3 db_generator/check_data_freshness.py

# 查看更新日志
python3 db_generator/view_update_log.py
```

### 日志清理
```bash
# 删除30天前的日志
find logs/ -name "cron_*.log" -mtime +30 -delete

# 或者使用logrotate（推荐）
# 参见任务4.3.1
```

## 下一步

完成crontab配置后，继续执行：
- **任务4.1.4**: 验证crontab配置
- **任务4.1.5**: 手动测试更新脚本
- **任务4.2**: 配置监控脚本

## 参考资料

- [Crontab语法详解](https://crontab.guru/)
- [macOS Cron配置](https://developer.apple.com/library/archive/documentation/MacOSX/Conceptual/BPSystemStartup/Chapters/ScheduledJobs.html)
- 设计文档: `.kiro/specs/akshare-data-automation/design.md`
- 任务列表: `.kiro/specs/akshare-data-automation/tasks.md`

---

**创建时间**: 2026-02-20
**适用版本**: macOS
**状态**: 待执行
