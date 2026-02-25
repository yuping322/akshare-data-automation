# 日志查看脚本 - 快速参考

## 最常用命令

```bash
# 1. 查看所有数据库状态（推荐每天使用）
bash db_generator/view_logs.sh --summary

# 2. 查看单个数据库日志
bash db_generator/view_logs.sh stock

# 3. 只看错误
bash db_generator/view_logs.sh -e stock

# 4. 实时监控
bash db_generator/view_logs.sh -f stock

# 5. 列出所有日志文件
bash db_generator/view_logs.sh --list
```

## 快速诊断流程

### 步骤1: 检查整体状态
```bash
bash db_generator/view_logs.sh --summary
```

### 步骤2: 如果发现错误，查看详细信息
```bash
bash db_generator/view_logs.sh -e <数据库名>
```

### 步骤3: 查看更多上下文
```bash
bash db_generator/view_logs.sh -n 200 <数据库名>
```

## 数据库名称

| 简称 | 全名 | 接口数 |
|------|------|--------|
| `stock` | 股票数据库 | 328 |
| `macro` | 宏观数据库 | 206 |
| `fund_public` | 公募基金 | 68 |
| `fund_private` | 私募基金 | 6 |
| `index` | 指数数据库 | 82 |
| `bond` | 债券数据库 | 34 |
| `futures` | 期货数据库 | 33 |
| `qdii` | QDII数据库 | 2 |

## 选项速查

| 选项 | 说明 | 示例 |
|------|------|------|
| `-h, --help` | 帮助信息 | `view_logs.sh --help` |
| `-l, --list` | 列出日志文件 | `view_logs.sh --list` |
| `-a, --all` | 查看所有日志 | `view_logs.sh --all` |
| `-f, --follow` | 实时跟踪 | `view_logs.sh -f stock` |
| `-e, --errors` | 只显示错误 | `view_logs.sh -e stock` |
| `-s, --summary` | 显示摘要 | `view_logs.sh --summary` |
| `-n LINES` | 显示N行 | `view_logs.sh -n 100 stock` |

## 日志文件位置

```
/Users/yuping/Downloads/ossdata/logs/
├── cron_stock.log          # stock数据库日志
├── cron_macro.log          # macro数据库日志
├── cron_fund_public.log    # fund_public数据库日志
├── cron_fund_private.log   # fund_private数据库日志
├── cron_index.log          # index数据库日志
├── cron_bond.log           # bond数据库日志
├── cron_futures.log        # futures数据库日志
├── cron_qdii.log           # qdii数据库日志
├── freshness_check.log     # 新鲜度检查日志
├── integrity_check.log     # 完整性检查日志
└── archive/                # 归档日志目录
```

## 使用技巧

### 1. 设置别名（推荐）

在 `~/.bashrc` 或 `~/.zshrc` 中添加：

```bash
alias vlog='bash /Users/yuping/Downloads/ossdata/db_generator/view_logs.sh'
```

然后可以简化为：

```bash
vlog --summary
vlog stock
vlog -e stock
```

### 2. 结合其他命令

```bash
# 统计错误数量
vlog -e stock | wc -l

# 搜索特定接口
vlog -n 1000 stock | grep "stock_zh_a_spot_em"

# 导出到文件
vlog -n 1000 stock > stock_log.txt
```

### 3. 监控技巧

```bash
# 在更新任务运行时，打开多个终端窗口
# 终端1: 监控stock
vlog -f stock

# 终端2: 监控macro
vlog -f macro

# 终端3: 查看摘要
watch -n 60 'bash db_generator/view_logs.sh --summary'
```

## 常见问题

**Q: 日志文件不存在？**
A: crontab任务还未运行，等待每天凌晨2点自动执行。

**Q: 如何查看昨天的日志？**
A: 查看归档目录：`ls -lh logs/archive/`

**Q: 如何清理旧日志？**
A: 日志会自动轮转，保留30天。手动清理：`rm logs/archive/*.log.gz`

**Q: 颜色显示异常？**
A: 使用 `less -R` 查看：`vlog stock | less -R`

## 每日检查清单

- [ ] 运行 `vlog --summary` 检查整体状态
- [ ] 检查是否有错误（错误数 > 0）
- [ ] 如有错误，运行 `vlog -e <数据库名>` 查看详情
- [ ] 检查最后更新时间是否为今天
- [ ] 查看 `freshness_check.log` 确认数据新鲜度

## 相关文档

- 详细使用指南: [VIEW_LOGS_USAGE.md](VIEW_LOGS_USAGE.md)
- 测试报告: [TEST_VIEW_LOGS.md](TEST_VIEW_LOGS.md)
- 日志轮转: [LOG_ROTATION_GUIDE.md](LOG_ROTATION_GUIDE.md)
- Crontab配置: [CRONTAB_SETUP_GUIDE.md](CRONTAB_SETUP_GUIDE.md)

---

**提示**: 将此文档保存为书签，方便日常使用！
