# 日志轮转配置指南

## 概述

本指南介绍如何在macOS系统上配置日志轮转，自动归档和清理AKShare数据更新的日志文件。

## 日志轮转策略

### 轮转规则
- **轮转频率**: 每周一次（每周日凌晨1点）
- **保留期限**: 30天
- **归档方式**: gzip压缩
- **归档位置**: `logs/archive/`

### 处理的日志文件
1. `cron_stock.log` - stock数据库更新日志
2. `cron_macro.log` - macro数据库更新日志
3. `cron_fund_public.log` - fund_public数据库更新日志
4. `cron_fund_private.log` - fund_private数据库更新日志
5. `cron_index.log` - index数据库更新日志
6. `cron_bond.log` - bond数据库更新日志
7. `cron_futures.log` - futures数据库更新日志
8. `cron_qdii.log` - qdii数据库更新日志
9. `freshness_check.log` - 数据新鲜度检查日志
10. `integrity_check.log` - 数据完整性检查日志
11. `update_report.log` - 更新报告生成日志

## 日志轮转脚本

### 脚本位置
```
db_generator/rotate_logs.sh
```

### 脚本功能
1. **归档日志**: 将当前日志文件压缩并移动到archive目录
2. **清空日志**: 清空原日志文件（保留文件，避免cron写入失败）
3. **清理旧文件**: 删除超过30天的归档文件
4. **统计信息**: 显示归档文件数量和大小

### 手动执行测试

```bash
# 进入项目目录
cd /Users/yuping/Downloads/ossdata

# 执行日志轮转脚本
./db_generator/rotate_logs.sh
```

**预期输出**:
```
==========================================
日志轮转开始: 2026-02-20 23:30:00
==========================================
处理日志: cron_stock.log (大小: 1.2M)
  ✓ 已归档到: cron_stock_20260220_233000.log.gz
  ✓ 已清空原日志文件
...
==========================================
清理旧归档文件（保留30天）
==========================================
没有需要删除的旧归档文件
==========================================
归档目录统计
==========================================
归档文件数量: 8
归档目录大小: 256K
==========================================
日志轮转完成: 2026-02-20 23:30:05
==========================================
```

## 自动化配置

### 方法1: 使用Crontab（推荐）

编辑crontab配置：
```bash
crontab -e
```

添加以下任务（每周日凌晨1点执行）：
```bash
# 日志轮转 - 每周日凌晨1点
0 1 * * 0 cd /Users/yuping/Downloads/ossdata && ./db_generator/rotate_logs.sh >> logs/log_rotation.log 2>&1
```

**说明**:
- `0 1 * * 0` = 每周日凌晨1点
- 在数据更新任务（凌晨2点）之前执行
- 轮转日志本身也会记录到 `logs/log_rotation.log`

### 方法2: 使用launchd（macOS原生）

创建launchd配置文件：

```bash
# 创建配置文件
cat > ~/Library/LaunchAgents/com.akshare.logrotate.plist << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.akshare.logrotate</string>
    
    <key>ProgramArguments</key>
    <array>
        <string>/Users/yuping/Downloads/ossdata/db_generator/rotate_logs.sh</string>
    </array>
    
    <key>WorkingDirectory</key>
    <string>/Users/yuping/Downloads/ossdata</string>
    
    <key>StandardOutPath</key>
    <string>/Users/yuping/Downloads/ossdata/logs/log_rotation.log</string>
    
    <key>StandardErrorPath</key>
    <string>/Users/yuping/Downloads/ossdata/logs/log_rotation_error.log</string>
    
    <key>StartCalendarInterval</key>
    <dict>
        <key>Weekday</key>
        <integer>0</integer>
        <key>Hour</key>
        <integer>1</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>
</dict>
</plist>
EOF

# 加载配置
launchctl load ~/Library/LaunchAgents/com.akshare.logrotate.plist

# 查看状态
launchctl list | grep akshare
```

**卸载launchd任务**:
```bash
launchctl unload ~/Library/LaunchAgents/com.akshare.logrotate.plist
rm ~/Library/LaunchAgents/com.akshare.logrotate.plist
```

## 目录结构

```
logs/
├── cron_stock.log              # 当前日志（持续追加）
├── cron_macro.log
├── ...
├── log_rotation.log            # 日志轮转执行日志
└── archive/                    # 归档目录
    ├── cron_stock_20260213_010000.log.gz
    ├── cron_stock_20260220_010000.log.gz
    ├── cron_macro_20260213_010000.log.gz
    └── ...
```

## 日志查看

### 查看当前日志
```bash
# 查看最新日志
tail -f logs/cron_stock.log

# 查看所有数据库日志
tail -f logs/cron_*.log

# 搜索特定内容
grep "ERROR" logs/cron_stock.log
```

### 查看归档日志
```bash
# 列出所有归档文件
ls -lh logs/archive/

# 查看归档日志内容（无需解压）
zcat logs/archive/cron_stock_20260220_010000.log.gz | less

# 搜索归档日志
zgrep "ERROR" logs/archive/cron_stock_20260220_010000.log.gz
```

## 磁盘空间管理

### 预估空间占用

假设每个数据库每天生成约100KB日志：
- **每日日志**: 8个数据库 × 100KB = 800KB
- **每周日志**: 800KB × 7天 = 5.6MB
- **压缩后**: 5.6MB × 0.2 = 1.1MB（压缩率约80%）
- **30天归档**: 1.1MB × 4周 = 4.4MB

**总计**: 约5-10MB磁盘空间

### 调整保留期限

编辑 `rotate_logs.sh`，修改 `RETENTION_DAYS` 变量：

```bash
# 保留60天
RETENTION_DAYS=60

# 保留7天（仅保留1周）
RETENTION_DAYS=7
```

## 监控和维护

### 检查日志轮转状态
```bash
# 查看轮转日志
tail -20 logs/log_rotation.log

# 查看归档文件数量
ls -1 logs/archive/*.log.gz | wc -l

# 查看归档目录大小
du -sh logs/archive/
```

### 手动清理归档
```bash
# 删除所有归档文件
rm -rf logs/archive/*.log.gz

# 删除特定日期之前的归档
find logs/archive/ -name "*.log.gz" -mtime +60 -delete
```

## 常见问题

### Q1: 脚本执行失败？

**检查步骤**:
1. 确认脚本有执行权限：`ls -l db_generator/rotate_logs.sh`
2. 手动执行测试：`./db_generator/rotate_logs.sh`
3. 查看错误日志：`cat logs/log_rotation_error.log`

### Q2: 日志文件被锁定？

如果cron任务正在写入日志，轮转可能失败。解决方案：
- 在数据更新任务之前执行轮转（凌晨1点 vs 凌晨2点）
- 使用 `> file` 清空而不是删除文件

### Q3: 归档文件太大？

调整轮转频率或保留期限：
```bash
# 每天轮转（而不是每周）
0 1 * * * cd /Users/yuping/Downloads/ossdata && ./db_generator/rotate_logs.sh >> logs/log_rotation.log 2>&1

# 减少保留期限（7天）
RETENTION_DAYS=7
```

### Q4: 如何恢复归档日志？

```bash
# 解压归档文件
gunzip logs/archive/cron_stock_20260220_010000.log.gz

# 查看解压后的文件
cat logs/archive/cron_stock_20260220_010000.log
```

## 验证清单

完成配置后，请验证以下项目：

- [ ] 日志轮转脚本已创建（`db_generator/rotate_logs.sh`）
- [ ] 脚本有执行权限（`chmod +x`）
- [ ] 手动执行测试成功
- [ ] Crontab任务已配置
- [ ] 归档目录已创建（`logs/archive/`）
- [ ] 可以正常查看归档日志（`zcat`）

## 下一步

完成日志轮转配置后，继续执行：
- **任务4.3.2**: 设置日志保留策略（30天）✓ 已完成
- **任务4.3.3**: 创建日志查看脚本

## 参考资料

- [macOS launchd文档](https://developer.apple.com/library/archive/documentation/MacOSX/Conceptual/BPSystemStartup/Chapters/ScheduledJobs.html)
- [Crontab语法](https://crontab.guru/)
- 设计文档: `.kiro/specs/akshare-data-automation/design.md`
- Crontab配置指南: `db_generator/CRONTAB_SETUP_GUIDE.md`

---

**创建时间**: 2026-02-20  
**适用系统**: macOS  
**状态**: 已完成
