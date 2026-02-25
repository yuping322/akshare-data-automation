# 快速开始：完整数据获取与自动化更新

## 🎯 目标

从akshare获取data_config中定义的851个接口数据，导入到DuckDB，并设置自动化更新。

## 📋 前置条件

```bash
# 1. 安装依赖
pip3 install akshare pandas duckdb

# 2. 确认目录结构
ls -la /Users/yuping/Downloads/ossdata/data_config/
ls -la /Users/yuping/Downloads/ossdata/duckdb/
```

## 🚀 快速开始

### 方案A: 测试流程 (推荐先运行)

```bash
# 测试完整流程 (只获取和导入少量数据)
python3 db_generator/test_complete_flow.py
```

### 方案B: 全量导入 (首次运行)

```bash
# 步骤1: 获取所有数据 (预计耗时: 2-4小时)
python3 db_generator/akshare_data_fetcher.py --mode all --force

# 步骤2: 导入所有数据到数据库 (预计耗时: 5-10分钟)
python3 db_generator/import_manager.py --mode all --force

# 步骤3: 验证导入结果
python3 db_generator/verify_import.py
```

### 方案C: 增量更新 (日常使用)

```bash
# 只更新今天的数据
python3 db_generator/auto_updater.py --run-once --frequency daily
```

## 📊 按频率获取数据

### 获取static数据 (110个接口)

```bash
# 获取数据
python3 db_generator/akshare_data_fetcher.py --frequency static --force

# 导入数据库
python3 db_generator/import_manager.py --mode static --force
```

### 获取daily数据 (671个接口)

```bash
# 获取数据
python3 db_generator/akshare_data_fetcher.py --frequency daily

# 导入数据库
python3 db_generator/import_manager.py --mode daily --force
```

### 获取weekly数据 (5个接口)

```bash
python3 db_generator/akshare_data_fetcher.py --frequency weekly
python3 db_generator/import_manager.py --mode weekly --force
```

### 获取monthly数据 (23个接口)

```bash
python3 db_generator/akshare_data_fetcher.py --frequency monthly
python3 db_generator/import_manager.py --mode monthly --force
```

## 🤖 自动化更新

### 方式1: 使用auto_updater.py

```bash
# 运行一次更新 (检查所有频率)
python3 db_generator/auto_updater.py --run-once

# 只更新daily数据
python3 db_generator/auto_updater.py --run-once --frequency daily

# 守护进程模式 (持续运行)
python3 db_generator/auto_updater.py --daemon
```

### 方式2: 使用crontab定时任务

```bash
# 编辑crontab
crontab -e

# 添加以下任务
# 每天凌晨2点更新daily数据
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency daily >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1

# 每周一凌晨3点更新weekly数据
0 3 * * 1 cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency weekly >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1

# 每月1号凌晨4点更新monthly和static数据
0 4 1 * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency monthly >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1
0 5 1 * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency static >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1

# 查看crontab任务
crontab -l
```

## 🔍 监控和验证

### 查看日志

```bash
# 查看获取日志
tail -f db_generator/logs/fetcher.log

# 查看导入日志
tail -f db_generator/logs/import.log

# 查看更新日志
tail -f db_generator/logs/auto_updater.log

# 查看cron日志
tail -f db_generator/logs/cron.log
```

### 验证数据

```bash
# 验证导入结果
python3 db_generator/verify_import.py

# 验证数据库状态
python3 db_generator/verify_databases.py

# 对比配置和数据库
python3 db_generator/compare_config_vs_db.py
```

### 查看报告

```bash
# 查看获取报告
cat db_generator/reports/fetch_report.json

# 查看导入报告
cat db_generator/reports/import_report_*.md
```

## 📈 预期结果

### 数据获取

- **接口总数**: 851个 (data_config中定义)
- **可获取**: 760个 (数据库不是unknown)
- **成功率**: 90%+ (预计680+个成功)

### 数据导入

- **成功率**: 95%+ (预计720+个成功)
- **总数据量**: 300万+ 行
- **数据库大小**: 约2-3GB

### 数据库状态

| 数据库 | 表数 | 数据量 |
|--------|------|--------|
| stock | 352 | 150万+ |
| macro | 214 | 25万+ |
| fund_public | 66 | 20万+ |
| fund_private | 14 | 25万+ |
| index | 87 | 12万+ |
| bond | 39 | 5万+ |
| futures | 49 | 3万+ |
| qdii | 3 | 100+ |

## ⚠️ 注意事项

### API限流

akshare可能有API调用限制，程序已添加0.5秒延迟。如果遇到限流：

```bash
# 增加延迟 (修改akshare_data_fetcher.py中的time.sleep值)
# 或分批获取
python3 db_generator/akshare_data_fetcher.py --frequency static
# 等待一段时间后
python3 db_generator/akshare_data_fetcher.py --frequency daily
```

### 磁盘空间

- CSV文件: 约1-2GB
- DuckDB数据库: 约2-3GB
- 日志文件: 约100MB
- **总计**: 约3-5GB

确保有足够的磁盘空间：

```bash
df -h /Users/yuping/Downloads/ossdata
```

### 网络问题

如果网络不稳定，可以分批获取：

```bash
# 先获取static数据
python3 db_generator/akshare_data_fetcher.py --frequency static

# 再获取daily数据
python3 db_generator/akshare_data_fetcher.py --frequency daily
```

### 错误处理

如果某个接口获取失败，可以单独重试：

```bash
# 获取单个接口
python3 db_generator/akshare_data_fetcher.py --mode one --interface stock_zh_a_spot_em

# 导入单个接口
python3 db_generator/data_importer.py --interface stock_zh_a_spot_em --force
```

## 🛠️ 故障排除

### 问题1: akshare模块找不到

```bash
pip3 install akshare --upgrade
```

### 问题2: 数据获取失败

```bash
# 检查网络连接
ping www.baidu.com

# 检查akshare版本
python3 -c "import akshare as ak; print(ak.__version__)"

# 更新akshare
pip3 install akshare --upgrade
```

### 问题3: 导入失败

```bash
# 查看详细错误
python3 db_generator/diagnose_import_issues.py

# 修复失败的导入
python3 db_generator/fix_failed_imports.py
```

### 问题4: crontab不执行

```bash
# 检查crontab服务
# macOS
sudo launchctl list | grep cron

# 查看系统日志
tail -f /var/log/system.log | grep cron

# 确保脚本有执行权限
chmod +x db_generator/auto_updater.py
```

## 📚 相关文档

- [完整解决方案](COMPLETE_SOLUTION.md)
- [数据导入指南](IMPORT_GUIDE.md)
- [快速参考](QUICK_REFERENCE.md)

## 🎉 完成

恭喜！你已经完成了数据获取和自动化更新的设置。

现在你可以：
1. ✅ 从akshare获取数据
2. ✅ 导入到DuckDB数据库
3. ✅ 自动化定时更新
4. ✅ 监控和验证数据

---

**创建时间**: 2026-02-19  
**最后更新**: 2026-02-19
