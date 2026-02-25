# 日志轮转快速开始

## 一分钟配置

### 1. 配置自动轮转（推荐）

```bash
# 编辑crontab
crontab -e

# 添加以下行（每周日凌晨1点执行）
0 1 * * 0 cd /Users/yuping/Downloads/ossdata && ./db_generator/rotate_logs.sh >> logs/log_rotation.log 2>&1

# 保存退出（vim: ESC + :wq，nano: Ctrl+X + Y）
```

### 2. 手动执行测试

```bash
cd /Users/yuping/Downloads/ossdata
./db_generator/rotate_logs.sh
```

### 3. 查看日志

```bash
# 查看帮助
./db_generator/view_logs.sh -h

# 列出所有日志
./db_generator/view_logs.sh -l

# 查看摘要
./db_generator/view_logs.sh -s

# 查看特定数据库
./db_generator/view_logs.sh stock

# 实时跟踪
./db_generator/view_logs.sh -f stock

# 只看错误
./db_generator/view_logs.sh -e stock
```

## 常用命令

```bash
# 查看轮转日志
tail -20 logs/log_rotation.log

# 查看归档文件
ls -lh logs/archive/

# 查看归档内容
zcat logs/archive/cron_stock_*.log.gz | less

# 搜索归档日志
zgrep "ERROR" logs/archive/cron_stock_*.log.gz

# 手动清理旧归档（60天前）
find logs/archive/ -name "*.log.gz" -mtime +60 -delete
```

## 配置说明

- **轮转频率**: 每周日凌晨1点
- **保留期限**: 30天
- **压缩方式**: gzip（压缩率约80%）
- **归档位置**: `logs/archive/`

## 详细文档

- 完整配置指南: `db_generator/LOG_ROTATION_GUIDE.md`
- 完成报告: `db_generator/LOG_ROTATION_SETUP_COMPLETE.md`

---

**提示**: 首次使用前，请先手动执行测试，确保脚本正常工作。
