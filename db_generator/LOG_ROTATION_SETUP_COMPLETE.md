# 日志轮转配置完成报告

## 任务信息

- **任务编号**: 4.3.1
- **任务名称**: 配置日志轮转
- **完成时间**: 2026-02-20
- **状态**: ✅ 已完成

## 实施内容

### 1. 创建的文件

#### 1.1 日志轮转脚本
**文件**: `db_generator/rotate_logs.sh`

**功能**:
- 归档当前日志文件（gzip压缩）
- 清空原日志文件（保留文件，避免cron写入失败）
- 删除超过30天的归档文件
- 显示归档统计信息

**处理的日志文件**:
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

#### 1.2 日志查看脚本
**文件**: `db_generator/view_logs.sh`

**功能**:
- 列出所有日志文件
- 查看指定数据库日志
- 实时跟踪日志（tail -f）
- 只显示错误信息
- 显示日志摘要
- 查看所有数据库日志

**使用示例**:
```bash
# 查看帮助
./db_generator/view_logs.sh -h

# 列出所有日志文件
./db_generator/view_logs.sh -l

# 查看stock数据库日志
./db_generator/view_logs.sh stock

# 实时跟踪stock数据库日志
./db_generator/view_logs.sh -f stock

# 只显示错误信息
./db_generator/view_logs.sh -e stock

# 显示所有日志摘要
./db_generator/view_logs.sh -s

# 查看所有数据库日志
./db_generator/view_logs.sh -a
```

#### 1.3 配置指南
**文件**: `db_generator/LOG_ROTATION_GUIDE.md`

**内容**:
- 日志轮转策略说明
- 手动执行测试步骤
- 自动化配置方法（Crontab和launchd）
- 日志查看方法
- 磁盘空间管理
- 常见问题解答

## 日志轮转策略

### 轮转规则
- **轮转频率**: 每周一次（每周日凌晨1点）
- **保留期限**: 30天
- **归档方式**: gzip压缩（压缩率约80%）
- **归档位置**: `logs/archive/`

### 目录结构
```
logs/
├── cron_stock.log              # 当前日志（持续追加）
├── cron_macro.log
├── cron_fund_public.log
├── cron_fund_private.log
├── cron_index.log
├── cron_bond.log
├── cron_futures.log
├── cron_qdii.log
├── freshness_check.log
├── integrity_check.log
├── update_report.log
├── log_rotation.log            # 日志轮转执行日志
└── archive/                    # 归档目录
    ├── cron_stock_20260213_010000.log.gz
    ├── cron_stock_20260220_010000.log.gz
    ├── cron_macro_20260213_010000.log.gz
    └── ...
```

## 自动化配置

### Crontab配置（推荐）

编辑crontab：
```bash
crontab -e
```

添加以下任务：
```bash
# 日志轮转 - 每周日凌晨1点
0 1 * * 0 cd /Users/yuping/Downloads/ossdata && ./db_generator/rotate_logs.sh >> logs/log_rotation.log 2>&1
```

**说明**:
- 在数据更新任务（凌晨2点）之前执行
- 避免日志文件被锁定
- 轮转日志本身也会记录

### 验证配置

```bash
# 查看crontab配置
crontab -l

# 手动测试轮转脚本
cd /Users/yuping/Downloads/ossdata
./db_generator/rotate_logs.sh

# 查看轮转日志
cat logs/log_rotation.log
```

## 磁盘空间预估

### 日志大小预估
假设每个数据库每天生成约100KB日志：
- **每日日志**: 8个数据库 × 100KB = 800KB
- **每周日志**: 800KB × 7天 = 5.6MB
- **压缩后**: 5.6MB × 0.2 = 1.1MB（压缩率约80%）
- **30天归档**: 1.1MB × 4周 = 4.4MB

**总计**: 约5-10MB磁盘空间

### 调整保留期限

如需调整保留期限，编辑 `rotate_logs.sh`：
```bash
# 保留60天
RETENTION_DAYS=60

# 保留7天（仅保留1周）
RETENTION_DAYS=7
```

## 日志查看方法

### 查看当前日志
```bash
# 使用view_logs.sh脚本（推荐）
./db_generator/view_logs.sh stock

# 使用tail命令
tail -f logs/cron_stock.log

# 搜索错误
./db_generator/view_logs.sh -e stock
```

### 查看归档日志
```bash
# 列出归档文件
ls -lh logs/archive/

# 查看归档内容（无需解压）
zcat logs/archive/cron_stock_20260220_010000.log.gz | less

# 搜索归档日志
zgrep "ERROR" logs/archive/cron_stock_20260220_010000.log.gz
```

## macOS特殊说明

### 为什么不使用logrotate？

Linux系统通常使用 `logrotate` 工具进行日志轮转，但macOS默认不包含此工具。因此，我们创建了一个自定义的Shell脚本来实现相同的功能。

### macOS原生方案（可选）

macOS提供了 `launchd` 作为原生的任务调度工具，可以替代crontab。详细配置方法请参考 `LOG_ROTATION_GUIDE.md`。

**优点**:
- macOS原生支持
- 更好的错误处理
- 可以设置资源限制

**缺点**:
- 配置较复杂
- 需要创建plist文件

## 测试验证

### 手动测试步骤

1. **创建测试日志文件**:
```bash
cd /Users/yuping/Downloads/ossdata
echo "Test log entry $(date)" > logs/cron_stock.log
echo "Test log entry $(date)" > logs/cron_macro.log
```

2. **执行日志轮转**:
```bash
./db_generator/rotate_logs.sh
```

3. **验证结果**:
```bash
# 检查归档文件是否创建
ls -lh logs/archive/

# 检查原日志文件是否清空
ls -lh logs/cron_*.log

# 查看归档内容
zcat logs/archive/cron_stock_*.log.gz
```

4. **测试日志查看脚本**:
```bash
# 列出日志文件
./db_generator/view_logs.sh -l

# 显示摘要
./db_generator/view_logs.sh -s
```

### 预期结果

- ✅ 归档文件已创建（`logs/archive/*.log.gz`）
- ✅ 原日志文件已清空（但文件仍存在）
- ✅ 可以正常查看归档内容
- ✅ 日志查看脚本正常工作

## 监控和维护

### 定期检查

```bash
# 查看轮转日志
tail -20 logs/log_rotation.log

# 查看归档文件数量
ls -1 logs/archive/*.log.gz | wc -l

# 查看归档目录大小
du -sh logs/archive/

# 显示日志摘要
./db_generator/view_logs.sh -s
```

### 手动清理

```bash
# 删除所有归档文件
rm -rf logs/archive/*.log.gz

# 删除特定日期之前的归档
find logs/archive/ -name "*.log.gz" -mtime +60 -delete
```

## 常见问题

### Q1: 脚本没有执行权限？

```bash
chmod +x db_generator/rotate_logs.sh
chmod +x db_generator/view_logs.sh
```

### Q2: 日志文件被锁定？

确保日志轮转在数据更新任务之前执行：
- 日志轮转: 凌晨1点
- 数据更新: 凌晨2点

### Q3: 归档文件太大？

调整轮转频率或保留期限：
- 每天轮转（而不是每周）
- 减少保留期限（7天而不是30天）

### Q4: 如何恢复归档日志？

```bash
# 解压归档文件
gunzip logs/archive/cron_stock_20260220_010000.log.gz

# 查看解压后的文件
cat logs/archive/cron_stock_20260220_010000.log
```

## 下一步

完成日志轮转配置后，继续执行：

- [x] **任务4.3.1**: 配置日志轮转 ✅
- [ ] **任务4.3.2**: 设置日志保留策略（30天）✅ 已在脚本中实现
- [ ] **任务4.3.3**: 创建日志查看脚本 ✅ 已完成

**下一个任务**: 任务5.1.7 - 创建增量更新使用指南

## 验收清单

- [x] 日志轮转脚本已创建（`rotate_logs.sh`）
- [x] 日志查看脚本已创建（`view_logs.sh`）
- [x] 配置指南已创建（`LOG_ROTATION_GUIDE.md`）
- [x] 脚本有执行权限
- [x] 保留期限设置为30天
- [x] 归档目录结构已定义
- [x] 提供了Crontab配置示例
- [x] 提供了macOS launchd配置示例
- [x] 提供了测试验证步骤
- [x] 提供了常见问题解答

## 总结

任务4.3.1已成功完成。我们创建了一个适用于macOS系统的日志轮转解决方案，包括：

1. **日志轮转脚本**: 自动归档、压缩和清理日志文件
2. **日志查看脚本**: 方便快速查看和分析日志
3. **详细文档**: 包含配置、使用和维护指南

该方案具有以下特点：
- ✅ 适用于macOS系统（不依赖logrotate）
- ✅ 自动压缩归档（节省磁盘空间）
- ✅ 自动清理旧文件（保留30天）
- ✅ 独立日志文件（便于排查问题）
- ✅ 完整的文档和示例

用户可以通过Crontab或launchd配置自动执行，也可以手动运行进行测试。

---

**创建时间**: 2026-02-20  
**任务状态**: ✅ 已完成  
**下一步**: 配置Crontab自动执行
