# AKShare数据自动化系统 - 常见问题FAQ

## 📋 目录

1. [系统概述](#系统概述)
2. [安装和配置](#安装和配置)
3. [日常操作](#日常操作)
4. [增量更新系统](#增量更新系统)
5. [监控和维护](#监控和维护)
6. [故障排除](#故障排除)
7. [性能优化](#性能优化)
8. [数据管理](#数据管理)

---

## 系统概述

### Q1: 这个系统是做什么的？

**A**: AKShare数据自动化系统用于从AKShare API自动获取金融数据并导入到DuckDB数据库，支持：
- 759个金融数据接口
- 8个数据库（股票、宏观、基金、债券、期货、指数、QDII）
- 自动增量更新
- 数据验证和监控

### Q2: 系统包含哪些核心功能？

**A**: 核心功能包括：
1. **数据获取**: 从AKShare API获取最新数据
2. **数据导入**: 将CSV数据导入DuckDB数据库
3. **增量更新**: 只更新新增数据，避免重复导入
4. **自动化调度**: 通过crontab定时自动更新
5. **监控验证**: 检查数据新鲜度和完整性
6. **日志管理**: 详细的日志记录和轮转

### Q3: 支持哪些数据库？

**A**: 系统支持8个数据库：

| 数据库 | 接口数 | 说明 |
|--------|--------|------|
| stock | 328 | 股票数据 |
| macro | 206 | 宏观经济数据 |
| fund_public | 68 | 公募基金数据 |
| index | 82 | 指数数据 |
| bond | 34 | 债券数据 |
| futures | 33 | 期货数据 |
| fund_private | 6 | 私募基金数据 |
| qdii | 2 | QDII基金数据 |


---

## 安装和配置

### Q4: 系统有哪些依赖？

**A**: 系统需要以下依赖：

```bash
# Python版本
Python 3.7+

# 必需的Python包
pip3 install akshare pandas duckdb

# 系统要求
- macOS/Linux
- 磁盘空间: 5-10GB
- 内存: 4GB+
```

### Q5: 如何进行首次安装？

**A**: 按以下步骤安装：

```bash
# 1. 安装Python依赖
pip3 install akshare pandas duckdb

# 2. 创建必要的目录
mkdir -p /Users/yuping/Downloads/ossdata/logs
mkdir -p /Users/yuping/Downloads/ossdata/duckdb

# 3. 运行全量导入（首次使用）
cd /Users/yuping/Downloads/ossdata
python3 db_generator/full_import_raw_fields.py

# 4. 验证数据库文件
ls -lh duckdb/*.duckdb
```

### Q6: 如何配置自动更新？

**A**: 使用crontab配置定时任务：

```bash
# 编辑crontab
crontab -e

# 添加每天凌晨2点更新所有数据库
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
# ... 其他数据库
```

详细配置请参考：`db_generator/CRONTAB_SETUP_GUIDE.md`

### Q7: 数据文件存储在哪里？

**A**: 文件存储位置：

```
/Users/yuping/Downloads/ossdata/
├── duckdb/                    # 数据库文件（8个.duckdb文件）
├── logs/                      # 日志文件
│   ├── cron_*.log            # crontab执行日志
│   └── archive/              # 归档日志
├── db_generator/             # 程序文件
│   ├── incremental_update.py
│   ├── update_by_database.py
│   └── config/
└── downloaded_data/          # CSV数据文件（临时）
    ├── daily/
    ├── weekly/
    └── monthly/
```


---

## 日常操作

### Q8: 如何手动更新单个数据库？

**A**: 使用以下命令：

```bash
# 更新stock数据库
python3 db_generator/incremental_update.py --database stock

# 更新macro数据库
python3 db_generator/incremental_update.py --database macro

# 更新最小的数据库（测试用）
python3 db_generator/incremental_update.py --database qdii
```

### Q9: 如何查看更新日志？

**A**: 有多种方式查看日志：

```bash
# 1. 查看实时日志
tail -f db_generator/logs/incremental_update.log

# 2. 查看crontab日志
tail -f logs/cron_stock.log

# 3. 查看所有数据库日志
tail -f logs/cron_*.log

# 4. 搜索错误日志
grep "ERROR" db_generator/logs/incremental_update.log

# 5. 查看数据库中的更新日志
python3 db_generator/view_update_log.py
```

### Q10: 如何检查数据是否最新？

**A**: 使用数据新鲜度检查脚本：

```bash
# 检查所有数据库
python3 db_generator/check_data_freshness.py

# 检查指定数据库
python3 db_generator/check_data_freshness.py --database stock

# 设置新鲜度阈值为3天
python3 db_generator/check_data_freshness.py --days 3
```

### Q11: 如何查看数据库统计信息？

**A**: 使用Python查询：

```python
import duckdb

# 连接数据库
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 查看所有表
print(con.execute("SHOW TABLES").fetchall())

# 查看表的行数
print(con.execute("SELECT COUNT(*) FROM stock_zh_a_spot_em").fetchone())

# 查看表结构
print(con.execute("DESCRIBE stock_zh_a_spot_em").fetchall())

# 查看最新数据
print(con.execute("SELECT * FROM stock_zh_a_spot_em ORDER BY 日期 DESC LIMIT 5").fetchall())
```

### Q12: 如何停止正在运行的更新任务？

**A**: 

```bash
# 1. 查找进程
ps aux | grep "update_by_database.py"

# 2. 停止进程
kill <进程ID>

# 3. 强制停止（如果上面不行）
kill -9 <进程ID>
```


---

## 增量更新系统

### Q13: 什么是增量更新？

**A**: 增量更新是指只获取和导入新增的数据，而不是重新导入所有数据。

**工作原理**:
1. 查询表的最新日期
2. 只获取该日期之后的数据
3. 导入新数据到数据库

**优点**:
- 节省时间（从2-4小时减少到10-15分钟）
- 节省网络流量
- 减少API调用次数

### Q14: incremental_update.py 和 update_by_database.py 有什么区别？

**A**: 两个脚本功能相似，但有细微差别：

| 特性 | incremental_update.py | update_by_database.py |
|------|----------------------|----------------------|
| 基本增量更新 | ✅ | ✅ |
| 智能API限流 | ❌ | ✅ |
| API调用统计 | ❌ | ✅ |
| 动态延迟调整 | ❌ | ✅ |
| 推荐场景 | 手动更新、测试 | 生产环境、自动化任务 |

**推荐**: 在crontab中使用 `update_by_database.py`

### Q15: 如何调整API调用频率？

**A**: 使用 `--sleep` 参数：

```bash
# 默认0.5秒延迟（推荐）
python3 db_generator/incremental_update.py --database stock

# 增加到1秒延迟（更安全，避免限流）
python3 db_generator/incremental_update.py --database stock --sleep 1.0

# 减少到0.2秒延迟（更快，但可能触发限流）
python3 db_generator/incremental_update.py --database stock --sleep 0.2
```

### Q16: 增量更新需要多长时间？

**A**: 预计时间（取决于新增数据量）：

| 数据库 | 接口数 | 预计耗时 |
|--------|--------|----------|
| qdii | 2 | 1-2秒 |
| fund_private | 6 | 3-5秒 |
| futures | 33 | 20-30秒 |
| bond | 34 | 20-30秒 |
| index | 82 | 1-2分钟 |
| fund_public | 68 | 1-2分钟 |
| macro | 206 | 2-4分钟 |
| stock | 328 | 3-6分钟 |
| **并行执行总计** | **759** | **10-15分钟** |

### Q17: 如何查看增量更新的结果？

**A**: 查询 `update_log` 表：

```python
import duckdb

con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 查看最近10次更新
print(con.execute("""
    SELECT interface, last_date, new_rows, status, update_time
    FROM update_log
    ORDER BY update_time DESC
    LIMIT 10
""").fetchall())

# 查看今天的更新统计
print(con.execute("""
    SELECT 
        status,
        COUNT(*) as count,
        SUM(new_rows) as total_new_rows
    FROM update_log
    WHERE DATE(update_time) = CURRENT_DATE
    GROUP BY status
""").fetchall())
```

### Q18: 某些表显示"无新数据"是正常的吗？

**A**: 是的，这是正常现象。原因可能是：
1. 数据源本身没有更新（如周末、节假日）
2. 数据已经是最新的
3. 该接口的更新频率较低（如月度、季度数据）

这不是错误，脚本会自动跳过这些表。


---

## 监控和维护

### Q19: 如何监控系统运行状态？

**A**: 使用以下方法：

```bash
# 1. 检查crontab任务是否在运行
ps aux | grep "update_by_database.py"

# 2. 查看最近的日志
tail -n 50 logs/cron_stock.log

# 3. 检查数据新鲜度
python3 db_generator/check_data_freshness.py

# 4. 检查数据完整性
python3 db_generator/check_data_integrity.py

# 5. 查看数据库文件大小
ls -lh duckdb/*.duckdb

# 6. 检查磁盘空间
df -h /Users/yuping/Downloads/ossdata
```

### Q20: 如何配置日志轮转？

**A**: 系统已提供日志轮转脚本：

```bash
# 手动执行日志轮转
./db_generator/rotate_logs.sh

# 配置自动轮转（每周日凌晨1点）
crontab -e
# 添加：
0 1 * * 0 cd /Users/yuping/Downloads/ossdata && ./db_generator/rotate_logs.sh >> logs/log_rotation.log 2>&1
```

详细说明请参考：`db_generator/LOG_ROTATION_GUIDE.md`

### Q21: 日志文件占用太多空间怎么办？

**A**: 解决方案：

```bash
# 1. 配置日志轮转（推荐）
./db_generator/rotate_logs.sh

# 2. 手动清理旧日志
find logs/archive -name "*.log.gz" -mtime +30 -delete

# 3. 清空当前日志（谨慎使用）
> logs/cron_stock.log

# 4. 调整日志保留期限
# 编辑 rotate_logs.sh，修改 RETENTION_DAYS 变量
```

### Q22: 如何设置告警通知？

**A**: 可以在crontab任务中添加邮件通知：

```bash
# 方法1: 使用mail命令
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1 || echo "Stock update failed" | mail -s "AKShare Update Alert" your@email.com

# 方法2: 创建监控脚本
# 在脚本中检查失败情况并发送通知
```

### Q23: 如何备份数据库？

**A**: 使用以下脚本备份：

```bash
#!/bin/bash
# 备份所有数据库
BACKUP_DIR="/Users/yuping/Downloads/ossdata/backups"
DATE=$(date +%Y%m%d)

mkdir -p "$BACKUP_DIR"

for db in stock macro fund_public fund_private index bond futures qdii; do
    cp "duckdb/${db}.duckdb" "$BACKUP_DIR/${db}_${DATE}.duckdb"
done

# 压缩备份
tar -czf "$BACKUP_DIR/backup_${DATE}.tar.gz" "$BACKUP_DIR"/*_${DATE}.duckdb
rm "$BACKUP_DIR"/*_${DATE}.duckdb

# 删除7天前的备份
find "$BACKUP_DIR" -name "backup_*.tar.gz" -mtime +7 -delete
```

配置每天凌晨1点自动备份：
```bash
0 1 * * * cd /Users/yuping/Downloads/ossdata && bash backup_databases.sh >> logs/backup.log 2>&1
```


---

## 故障排除

### Q24: 接口调用失败怎么办？

**A**: 按以下步骤排查：

```bash
# 1. 检查网络连接
ping www.baidu.com

# 2. 检查AKShare版本
python3 -c "import akshare as ak; print(ak.__version__)"

# 3. 更新AKShare到最新版本
pip3 install akshare --upgrade

# 4. 测试单个接口
python3 -c "import akshare as ak; print(ak.stock_zh_a_spot_em().head())"

# 5. 增加API延迟避免限流
python3 db_generator/update_by_database.py --database stock --sleep 1.0
```

### Q25: crontab任务没有执行怎么办？

**A**: 排查步骤：

```bash
# 1. 检查crontab配置
crontab -l

# 2. 检查cron服务状态（macOS）
sudo launchctl list | grep cron

# 3. 查看系统日志
tail -f /var/log/system.log | grep cron

# 4. 确保脚本有执行权限
chmod +x db_generator/incremental_update.py

# 5. 手动测试命令
cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/test.log 2>&1

# 6. 查看测试日志
cat logs/test.log

# 7. 使用绝对路径
# 在crontab中使用: /usr/local/bin/python3 而不是 python3
```

### Q26: 数据库文件损坏怎么办？

**A**: 恢复步骤：

```bash
# 1. 检查数据库文件
python3 -c "import duckdb; con = duckdb.connect('duckdb/stock.duckdb'); print(con.execute('SHOW TABLES').fetchall())"

# 2. 如果损坏，从备份恢复
cp backups/stock_20260220.duckdb duckdb/stock.duckdb

# 3. 如果没有备份，重新导入
python3 db_generator/full_import_raw_fields.py
```

### Q27: 遇到"ModuleNotFoundError"错误？

**A**: 安装缺失的模块：

```bash
# 检查已安装的包
pip3 list | grep akshare
pip3 list | grep pandas
pip3 list | grep duckdb

# 安装缺失的包
pip3 install akshare pandas duckdb

# 如果使用虚拟环境，确保已激活
source venv/bin/activate

# 在crontab中使用完整路径
which python3  # 获取Python路径
# 在crontab中使用: /usr/local/bin/python3
```

### Q28: API限流怎么办？

**A**: 解决方案：

```bash
# 1. 使用update_by_database.py（自动检测限流）
python3 db_generator/update_by_database.py --database stock

# 2. 手动增加延迟
python3 db_generator/update_by_database.py --database stock --sleep 1.0

# 3. 分批更新
# 先更新小数据库
python3 db_generator/update_by_database.py --database qdii
python3 db_generator/update_by_database.py --database fund_private

# 等待一段时间后再更新大数据库
sleep 300  # 等待5分钟
python3 db_generator/update_by_database.py --database stock --sleep 1.0
```

### Q29: 磁盘空间不足怎么办？

**A**: 清理步骤：

```bash
# 1. 检查磁盘空间
df -h /Users/yuping/Downloads/ossdata

# 2. 清理临时文件
rm -rf /tmp/incremental_update/*
rm -rf /tmp/update_by_database/*

# 3. 清理旧日志
find logs/archive -name "*.log.gz" -mtime +30 -delete

# 4. 清理旧备份
find backups -name "backup_*.tar.gz" -mtime +7 -delete

# 5. 清理CSV文件（如果不需要）
rm -rf downloaded_data/daily/*
rm -rf downloaded_data/weekly/*
```

### Q30: 数据不一致怎么办？

**A**: 验证和修复：

```bash
# 1. 检查数据完整性
python3 db_generator/check_data_integrity.py --database stock

# 2. 检查数据新鲜度
python3 db_generator/check_data_freshness.py --database stock

# 3. 查看失败的更新
python3 -c "
import duckdb
con = duckdb.connect('duckdb/stock.duckdb')
print(con.execute('SELECT * FROM update_log WHERE status = \"failed\" ORDER BY update_time DESC LIMIT 10').fetchall())
"

# 4. 如果数据确实有问题，删除表重新导入
python3 -c "
import duckdb
con = duckdb.connect('duckdb/stock.duckdb')
con.execute('DROP TABLE IF EXISTS table_name')
"

# 5. 重新导入该表
python3 db_generator/data_importer.py --interface interface_name --force
```


---

## 性能优化

### Q31: 如何提高更新速度？

**A**: 优化方法：

1. **并行执行**（推荐）:
```bash
# 在crontab中配置8个任务同时执行
# 总耗时 = 最慢数据库的时间（10-15分钟）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
# ... 其他数据库
```

2. **减少API延迟**（谨慎使用）:
```bash
# 从0.5秒减少到0.2秒
python3 db_generator/update_by_database.py --database stock --sleep 0.2
```

3. **只更新需要的数据库**:
```bash
# 只更新股票和宏观数据
python3 db_generator/update_by_database.py --database stock
python3 db_generator/update_by_database.py --database macro
```

### Q32: 并行执行会不会有问题？

**A**: 不会，因为：
- 每个数据库是独立的文件
- 不同数据库之间没有依赖关系
- DuckDB支持多进程访问不同数据库

**注意事项**:
- 确保系统有足够的资源（CPU、内存、网络）
- 可能触发API限流（已通过智能限流缓解）

### Q33: 如何减少内存占用？

**A**: 优化方法：

```bash
# 1. 串行执行而不是并行
bash db_generator/update_all_databases.sh

# 2. 分批更新
# 先更新小数据库
python3 db_generator/update_by_database.py --database qdii
python3 db_generator/update_by_database.py --database fund_private

# 等待一段时间后再更新大数据库
python3 db_generator/update_by_database.py --database stock

# 3. 关闭其他程序释放内存
```

### Q34: 为什么使用COPY命令而不是INSERT？

**A**: COPY命令的优势：

| 特性 | COPY命令 | INSERT命令 |
|------|---------|-----------|
| 速度 | 非常快 | 较慢 |
| 性能提升 | 10-100倍 | 基准 |
| 内存占用 | 低 | 高 |
| 批量处理 | 自动 | 需要手动 |
| 类型推断 | 自动 | 需要手动 |

**示例**:
```python
# COPY命令（推荐）
conn.execute(f"COPY {table} FROM '{csv_file}' (FORMAT CSV, HEADER, AUTO_DETECT TRUE)")

# INSERT命令（备用）
conn.executemany(f"INSERT INTO {table} VALUES (?, ?, ...)", data)
```

### Q35: 如何优化磁盘空间使用？

**A**: 优化方法：

```bash
# 1. 定期清理日志
find logs/archive -name "*.log.gz" -mtime +30 -delete

# 2. 清理旧备份
find backups -name "backup_*.tar.gz" -mtime +7 -delete

# 3. 清理CSV文件（导入后可删除）
rm -rf downloaded_data/daily/*

# 4. 压缩数据库（DuckDB不支持在线压缩）
# 需要导出后重新导入

# 5. 监控磁盘空间
df -h /Users/yuping/Downloads/ossdata
```


---

## 数据管理

### Q36: 为什么保持原始字段名而不做映射？

**A**: 保持原始字段名的优势：

1. **简化系统**: 不需要维护字段映射配置
2. **便于调试**: 字段名与AKShare文档一致
3. **提高性能**: 不需要字段转换，可直接使用COPY命令
4. **灵活性高**: AKShare接口变化时不需要更新映射

**示例**:
```sql
-- 使用中文字段名查询（与AKShare文档一致）
SELECT 日期, 代码, 名称, 收盘 
FROM stock_zh_a_spot_em 
WHERE 日期 = '2024-01-01';
```

详细说明请参考：`.kiro/specs/akshare-data-automation/FIELD_POLICY.md`

### Q37: 如何查询包含中文字段名的表？

**A**: DuckDB完全支持中文字段名：

```python
import duckdb

con = duckdb.connect('duckdb/stock.duckdb')

# 直接使用中文字段名
result = con.execute("""
    SELECT 日期, 代码, 名称, 收盘
    FROM stock_zh_a_spot_em
    WHERE 日期 >= '2024-01-01'
    ORDER BY 日期 DESC
    LIMIT 10
""").fetchall()

print(result)
```

**如果字段名包含特殊字符**，使用引号：
```sql
SELECT "涨跌幅(%)", "换手率(%)" FROM stock_zh_a_spot_em;
```

### Q38: 如何导出数据？

**A**: 多种导出方式：

```python
import duckdb
import pandas as pd

con = duckdb.connect('duckdb/stock.duckdb')

# 方法1: 导出为CSV
con.execute("COPY stock_zh_a_spot_em TO 'output.csv' (FORMAT CSV, HEADER)")

# 方法2: 导出为Parquet
con.execute("COPY stock_zh_a_spot_em TO 'output.parquet' (FORMAT PARQUET)")

# 方法3: 使用Pandas
df = con.execute("SELECT * FROM stock_zh_a_spot_em").fetchdf()
df.to_csv('output.csv', index=False)
df.to_excel('output.xlsx', index=False)

# 方法4: 导出查询结果
con.execute("""
    COPY (
        SELECT 日期, 代码, 名称, 收盘
        FROM stock_zh_a_spot_em
        WHERE 日期 >= '2024-01-01'
    ) TO 'filtered_output.csv' (FORMAT CSV, HEADER)
""")
```

### Q39: 如何删除旧数据？

**A**: 删除数据的方法：

```python
import duckdb

con = duckdb.connect('duckdb/stock.duckdb')

# 方法1: 删除指定日期之前的数据
con.execute("""
    DELETE FROM stock_zh_a_spot_em
    WHERE 日期 < '2023-01-01'
""")

# 方法2: 只保留最近N天的数据
con.execute("""
    DELETE FROM stock_zh_a_spot_em
    WHERE 日期 < CURRENT_DATE - INTERVAL '90 days'
""")

# 方法3: 删除整个表
con.execute("DROP TABLE IF EXISTS stock_zh_a_spot_em")

# 提交更改
con.commit()
```

### Q40: 如何处理重复数据？

**A**: 去重方法：

```python
import duckdb

con = duckdb.connect('duckdb/stock.duckdb')

# 方法1: 查找重复数据
duplicates = con.execute("""
    SELECT 日期, 代码, COUNT(*) as count
    FROM stock_zh_a_spot_em
    GROUP BY 日期, 代码
    HAVING COUNT(*) > 1
""").fetchall()

print(f"发现 {len(duplicates)} 组重复数据")

# 方法2: 删除重复数据（保留最新的）
con.execute("""
    DELETE FROM stock_zh_a_spot_em
    WHERE rowid NOT IN (
        SELECT MAX(rowid)
        FROM stock_zh_a_spot_em
        GROUP BY 日期, 代码
    )
""")

# 方法3: 创建去重后的新表
con.execute("""
    CREATE TABLE stock_zh_a_spot_em_dedup AS
    SELECT DISTINCT * FROM stock_zh_a_spot_em
""")

con.commit()
```

### Q41: 如何创建索引提高查询速度？

**A**: DuckDB会自动优化查询，但可以创建索引：

```python
import duckdb

con = duckdb.connect('duckdb/stock.duckdb')

# 创建索引（DuckDB 0.8+）
con.execute("CREATE INDEX idx_date ON stock_zh_a_spot_em(日期)")
con.execute("CREATE INDEX idx_code ON stock_zh_a_spot_em(代码)")

# 查看索引
print(con.execute("SHOW INDEXES FROM stock_zh_a_spot_em").fetchall())
```

**注意**: DuckDB是列式存储，查询速度已经很快，大多数情况下不需要创建索引。

### Q42: 如何合并多个数据库？

**A**: 使用ATTACH命令：

```python
import duckdb

con = duckdb.connect('duckdb/merged.duckdb')

# 附加其他数据库
con.execute("ATTACH 'duckdb/stock.duckdb' AS stock_db")
con.execute("ATTACH 'duckdb/macro.duckdb' AS macro_db")

# 跨数据库查询
result = con.execute("""
    SELECT s.日期, s.代码, s.收盘, m.GDP
    FROM stock_db.stock_zh_a_spot_em s
    JOIN macro_db.macro_china_gdp m ON s.日期 = m.日期
""").fetchall()

# 复制表到当前数据库
con.execute("CREATE TABLE stock_data AS SELECT * FROM stock_db.stock_zh_a_spot_em")
```


---

## 高级话题

### Q43: 如何自定义数据处理逻辑？

**A**: 可以修改或扩展现有脚本：

```python
# 示例: 在增量更新后添加自定义处理
import duckdb
import pandas as pd

def custom_post_process(database_name, table_name):
    """自定义数据处理"""
    con = duckdb.connect(f'duckdb/{database_name}.duckdb')
    
    # 1. 数据清洗
    con.execute(f"""
        UPDATE {table_name}
        SET 收盘 = NULL
        WHERE 收盘 < 0
    """)
    
    # 2. 计算衍生字段
    con.execute(f"""
        ALTER TABLE {table_name} ADD COLUMN IF NOT EXISTS 涨跌幅 DOUBLE;
        UPDATE {table_name}
        SET 涨跌幅 = (收盘 - 开盘) / 开盘 * 100
    """)
    
    con.commit()
    con.close()

# 在增量更新脚本中调用
custom_post_process('stock', 'stock_zh_a_spot_em')
```

### Q44: 如何添加新的数据接口？

**A**: 步骤：

1. **更新配置文件** (`db_generator/config/interface_file_mapping.json`):
```json
{
  "new_interface_name": {
    "database": "stock",
    "table": "new_table",
    "frequency": "daily",
    "file_path": "daily/new_interface_name.csv",
    "description": "新接口描述"
  }
}
```

2. **测试接口**:
```bash
python3 -c "import akshare as ak; print(ak.new_interface_name().head())"
```

3. **运行更新**:
```bash
python3 db_generator/incremental_update.py --database stock
```

### Q45: 如何实现数据版本管理？

**A**: 可以添加版本字段：

```python
import duckdb
from datetime import datetime

con = duckdb.connect('duckdb/stock.duckdb')

# 1. 添加版本字段
con.execute("""
    ALTER TABLE stock_zh_a_spot_em 
    ADD COLUMN IF NOT EXISTS version_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
""")

# 2. 创建历史表
con.execute("""
    CREATE TABLE IF NOT EXISTS stock_zh_a_spot_em_history AS
    SELECT *, CURRENT_TIMESTAMP as archived_at
    FROM stock_zh_a_spot_em
    WHERE 1=0
""")

# 3. 在更新前归档旧数据
con.execute("""
    INSERT INTO stock_zh_a_spot_em_history
    SELECT *, CURRENT_TIMESTAMP as archived_at
    FROM stock_zh_a_spot_em
    WHERE 日期 = CURRENT_DATE
""")

con.commit()
```

### Q46: 如何实现数据质量监控？

**A**: 创建监控脚本：

```python
import duckdb
from datetime import datetime

def check_data_quality(database_name):
    """数据质量检查"""
    con = duckdb.connect(f'duckdb/{database_name}.duckdb')
    
    issues = []
    
    # 1. 检查空值比例
    tables = con.execute("SHOW TABLES").fetchall()
    for (table_name,) in tables:
        null_ratio = con.execute(f"""
            SELECT 
                COUNT(*) as total,
                SUM(CASE WHEN 收盘 IS NULL THEN 1 ELSE 0 END) as null_count
            FROM {table_name}
        """).fetchone()
        
        if null_ratio[1] / null_ratio[0] > 0.1:  # 超过10%空值
            issues.append(f"{table_name}: 空值比例过高 ({null_ratio[1]}/{null_ratio[0]})")
    
    # 2. 检查异常值
    outliers = con.execute("""
        SELECT COUNT(*) FROM stock_zh_a_spot_em
        WHERE 收盘 < 0 OR 收盘 > 10000
    """).fetchone()[0]
    
    if outliers > 0:
        issues.append(f"发现 {outliers} 个异常收盘价")
    
    # 3. 检查数据连续性
    gaps = con.execute("""
        SELECT 日期, LAG(日期) OVER (ORDER BY 日期) as prev_date
        FROM (SELECT DISTINCT 日期 FROM stock_zh_a_spot_em ORDER BY 日期)
        WHERE 日期 - prev_date > INTERVAL '7 days'
    """).fetchall()
    
    if gaps:
        issues.append(f"发现 {len(gaps)} 个数据缺口")
    
    return issues

# 运行检查
issues = check_data_quality('stock')
if issues:
    print("数据质量问题:")
    for issue in issues:
        print(f"  - {issue}")
else:
    print("数据质量检查通过")
```

### Q47: 如何实现增量备份？

**A**: 创建增量备份脚本：

```bash
#!/bin/bash
# incremental_backup.sh

BACKUP_DIR="/Users/yuping/Downloads/ossdata/backups"
DATE=$(date +%Y%m%d)
LAST_BACKUP=$(ls -t $BACKUP_DIR/backup_*.tar.gz | head -1)

# 只备份今天更新的数据
for db in stock macro fund_public fund_private index bond futures qdii; do
    # 导出今天的数据
    python3 -c "
import duckdb
con = duckdb.connect('duckdb/${db}.duckdb')
con.execute('''
    COPY (
        SELECT * FROM update_log
        WHERE DATE(update_time) = CURRENT_DATE
    ) TO '${BACKUP_DIR}/${db}_${DATE}_incremental.csv' (FORMAT CSV, HEADER)
''')
"
done

# 压缩备份
tar -czf "${BACKUP_DIR}/incremental_backup_${DATE}.tar.gz" ${BACKUP_DIR}/*_${DATE}_incremental.csv
rm ${BACKUP_DIR}/*_${DATE}_incremental.csv
```

### Q48: 如何实现数据同步到其他系统？

**A**: 示例：同步到MySQL

```python
import duckdb
import mysql.connector

# 连接DuckDB
duckdb_con = duckdb.connect('duckdb/stock.duckdb')

# 连接MySQL
mysql_con = mysql.connector.connect(
    host='localhost',
    user='root',
    password='password',
    database='stock_data'
)
mysql_cursor = mysql_con.cursor()

# 获取今天的数据
data = duckdb_con.execute("""
    SELECT 日期, 代码, 名称, 收盘
    FROM stock_zh_a_spot_em
    WHERE 日期 = CURRENT_DATE
""").fetchall()

# 插入到MySQL
for row in data:
    mysql_cursor.execute("""
        INSERT INTO stock_data (date, code, name, close)
        VALUES (%s, %s, %s, %s)
        ON DUPLICATE KEY UPDATE close = VALUES(close)
    """, row)

mysql_con.commit()
mysql_con.close()
duckdb_con.close()
```


---

## 快速参考

### 常用命令速查

```bash
# 手动更新单个数据库
python3 db_generator/incremental_update.py --database stock

# 查看实时日志
tail -f db_generator/logs/incremental_update.log

# 检查数据新鲜度
python3 db_generator/check_data_freshness.py

# 检查数据完整性
python3 db_generator/check_data_integrity.py

# 查看crontab配置
crontab -l

# 编辑crontab
crontab -e

# 日志轮转
./db_generator/rotate_logs.sh

# 查看数据库文件
ls -lh duckdb/*.duckdb

# 检查磁盘空间
df -h /Users/yuping/Downloads/ossdata
```

### 重要文件路径

```
/Users/yuping/Downloads/ossdata/
├── duckdb/                              # 数据库文件
│   ├── stock.duckdb
│   ├── macro.duckdb
│   └── ...
├── logs/                                # 日志文件
│   ├── cron_*.log
│   └── archive/
├── db_generator/                        # 程序文件
│   ├── incremental_update.py           # 增量更新脚本
│   ├── update_by_database.py           # 按数据库更新脚本
│   ├── check_data_freshness.py         # 数据新鲜度检查
│   ├── check_data_integrity.py         # 数据完整性检查
│   ├── rotate_logs.sh                  # 日志轮转脚本
│   └── config/
│       └── interface_file_mapping.json # 接口映射配置
└── backups/                            # 备份文件（需创建）
```

### 相关文档

- **需求文档**: `.kiro/specs/akshare-data-automation/requirements.md`
- **设计文档**: `.kiro/specs/akshare-data-automation/design.md`
- **任务列表**: `.kiro/specs/akshare-data-automation/tasks.md`
- **字段策略**: `.kiro/specs/akshare-data-automation/FIELD_POLICY.md`
- **增量更新指南**: `db_generator/INCREMENTAL_UPDATE_GUIDE.md`
- **Crontab配置指南**: `db_generator/CRONTAB_SETUP_GUIDE.md`
- **日志轮转指南**: `db_generator/LOG_ROTATION_GUIDE.md`
- **数据新鲜度检查**: `db_generator/CHECK_DATA_FRESHNESS_USAGE.md`
- **数据完整性检查**: `db_generator/CHECK_DATA_INTEGRITY_USAGE.md`

### 获取帮助

如果遇到问题：
1. 查看本FAQ文档
2. 查看相关文档（上面列出的）
3. 查看日志文件了解详细错误信息
4. 查看AKShare官方文档：https://akshare.akfamily.xyz/
5. 查看DuckDB官方文档：https://duckdb.org/

---

**文档版本**: 1.0  
**创建时间**: 2026-02-21  
**最后更新**: 2026-02-21  
**作者**: Kiro AI Assistant  
**状态**: 已完成

