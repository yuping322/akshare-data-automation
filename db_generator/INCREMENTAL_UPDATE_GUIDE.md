# 增量更新完整使用指南

## 📋 目录

1. [概述](#概述)
2. [快速开始](#快速开始)
3. [脚本详解](#脚本详解)
4. [使用场景](#使用场景)
5. [自动化配置](#自动化配置)
6. [监控和验证](#监控和验证)
7. [故障排除](#故障排除)
8. [最佳实践](#最佳实践)
9. [常见问题FAQ](#常见问题faq)

---

## 概述

本系统提供两个增量更新脚本，用于自动更新AKShare金融数据到DuckDB数据库：

### 核心脚本

| 脚本 | 功能 | 适用场景 |
|------|------|----------|
| **incremental_update.py** | 按数据库增量更新 | 单个数据库更新、手动更新 |
| **update_by_database.py** | 按数据库更新（增强版） | 生产环境、自动化任务 |

### 核心特性

✅ **智能增量更新** - 自动识别日期字段，只获取新数据  
✅ **高性能导入** - 使用DuckDB的COPY命令  
✅ **错误隔离** - 单个接口失败不影响其他接口  
✅ **智能限流** - 自动检测API限流并调整延迟  
✅ **更新日志** - 记录每次更新的详细信息  
✅ **并行执行** - 支持多个数据库同时更新  

### 支持的数据库

| 数据库 | 接口数 | 预计耗时 | 说明 |
|--------|--------|----------|------|
| qdii | 2 | 1-2秒 | QDII基金数据 |
| fund_private | 6 | 3-5秒 | 私募基金数据 |
| futures | 33 | 20-30秒 | 期货数据 |
| bond | 34 | 20-30秒 | 债券数据 |
| index | 82 | 1-2分钟 | 指数数据 |
| fund_public | 68 | 1-2分钟 | 公募基金数据 |
| macro | 206 | 2-4分钟 | 宏观经济数据 |
| stock | 328 | 3-6分钟 | 股票数据 |
| **总计** | **759** | **10-15分钟** | 并行执行 |

---


## 快速开始

### 1. 首次使用前准备

```bash
# 1. 确保已完成全量导入
python3 db_generator/full_import_raw_fields.py

# 2. 验证数据库文件存在
ls -lh /Users/yuping/Downloads/ossdata/duckdb/*.duckdb

# 3. 创建日志目录
mkdir -p /Users/yuping/Downloads/ossdata/logs
```

### 2. 更新单个数据库

```bash
# 更新最小的数据库（测试用）
python3 db_generator/incremental_update.py --database qdii

# 更新股票数据库（最常用）
python3 db_generator/incremental_update.py --database stock

# 更新宏观数据库
python3 db_generator/incremental_update.py --database macro
```

### 3. 调整API限流

```bash
# 默认0.5秒延迟（推荐）
python3 db_generator/incremental_update.py --database stock

# 增加到1秒延迟（更安全，避免限流）
python3 db_generator/incremental_update.py --database stock --sleep 1

# 减少到0.2秒延迟（更快，但可能触发限流）
python3 db_generator/incremental_update.py --database stock --sleep 0.2
```

### 4. 指定数据库目录

```bash
python3 db_generator/incremental_update.py \
  --database stock \
  --db-dir /Users/yuping/Downloads/ossdata/duckdb
```

### 5. 查看实时日志

```bash
# 查看增量更新日志
tail -f db_generator/logs/incremental_update.log

# 查看按数据库更新日志
tail -f db_generator/logs/update_by_database.log
```

---


## 脚本详解

### incremental_update.py

#### 功能特点

- 按数据库增量更新所有接口
- 自动识别日期字段（支持中文/英文字段名）
- 智能过滤增量数据（只获取最新日期之后的数据）
- 使用COPY命令高性能导入
- 错误隔离（单个接口失败不影响其他）
- 记录更新日志到update_log表

#### 命令行参数

```bash
python3 db_generator/incremental_update.py [OPTIONS]

必需参数:
  --database <name>    数据库名称 (stock, macro, fund_public, fund_private, 
                       index, bond, futures, qdii)

可选参数:
  --db-dir <path>      数据库目录 (默认: /Users/yuping/Downloads/ossdata/duckdb)
  --sleep <seconds>    API调用间隔秒数 (默认: 0.5)
```

#### 工作原理

```
1. 加载接口映射配置 (interface_file_mapping.json)
2. 筛选指定数据库的所有接口
3. 对每个接口:
   a. 连接数据库
   b. 识别日期字段（优先级：常见字段名 > DATE类型 > 包含"日期"/"date"）
   c. 查询表的最新日期
   d. 调用AKShare接口获取数据
   e. 过滤出增量数据（日期 > 最新日期）
   f. 使用COPY命令导入（失败则回退到INSERT）
   g. 记录更新日志到update_log表
   h. API限流保护（延迟指定秒数）
4. 输出统计信息（总数、成功、失败、跳过、新增行数、耗时）
```

#### 日期字段识别逻辑

```python
# 优先级1: 常见日期字段名
['日期', 'date', '报告日', '交易日期', '时间', 'trade_date', 'report_date']

# 优先级2: DATE类型的列
WHERE column_type LIKE '%DATE%'

# 优先级3: 包含"日期"或"date"的列名
WHERE column_name LIKE '%日期%' OR column_name LIKE '%date%'
```

#### 输出示例

```
================================================================================
开始增量更新数据库: qdii
================================================================================
找到 2 个接口

进度 1/2
  处理接口: qdii_a_index_jsl
  最新日期: 2026-02-13, 日期字段: 净值日期
  ✅ 无新数据，已是最新

进度 2/2
  处理接口: qdii_e_index_jsl
  最新日期: 2026-02-12, 日期字段: 净值日期
  导入 5 行新数据...
  ✅ 成功导入 5 行

================================================================================
更新完成: qdii
================================================================================
总接口数: 2
成功: 1
失败: 0
跳过: 1
新增行数: 5
耗时: 1.2秒
```

---

### update_by_database.py

#### 功能特点

- 所有incremental_update.py的功能
- **智能API限流** - 自动检测限流并调整延迟
- **动态延迟调整** - 根据接口数量和成功率自动调整
- **API调用统计** - 记录总调用次数、成功率、限流次数等
- **更详细的日志** - 包含API调用统计和性能分析

#### 命令行参数

```bash
python3 db_generator/update_by_database.py [OPTIONS]

必需参数:
  --database <name>    数据库名称

可选参数:
  --db-dir <path>      数据库目录 (默认: /Users/yuping/Downloads/ossdata/duckdb)
  --sleep <seconds>    初始API调用间隔秒数 (默认: 0.5，会自动调整)
```

#### 智能限流机制

```python
# 1. 根据接口数量动态调整初始延迟
if interface_count > 200:
    initial_sleep = 0.3秒
elif interface_count > 100:
    initial_sleep = 0.5秒
elif interface_count > 50:
    initial_sleep = 0.8秒
else:
    initial_sleep = 1.0秒

# 2. 检测限流错误关键词
rate_limit_keywords = [
    'rate limit', 'too many requests', '429',
    'quota exceeded', 'throttle', '限流',
    '请求过于频繁', '访问频率'
]

# 3. 遇到限流时自动增加延迟
if detect_rate_limit(error_message):
    current_sleep = min(current_sleep * 2, max_sleep)  # 延迟翻倍
    time.sleep(current_sleep * 2)  # 立即等待更长时间

# 4. 连续成功时逐步减少延迟
if consecutive_success > 10:
    current_sleep = max(current_sleep * 0.9, min_sleep)  # 延迟减少10%
```

#### API调用统计

```
================================================================================
API调用统计
================================================================================
总调用次数: 328
成功调用: 320
失败调用: 8
限流次数: 2
总延迟时间: 180.5秒
平均延迟: 0.55秒
最终延迟: 0.8秒
```

#### 适用场景

- **生产环境** - 自动化任务、crontab定时执行
- **大批量更新** - 接口数量多（>100个）
- **网络不稳定** - 需要自动重试和限流保护
- **长期运行** - 需要详细的统计和监控

---


## 使用场景

### 场景1: 每日数据更新（推荐）

**需求**: 每天凌晨自动更新所有数据库

**方案**: 使用crontab配置8个并行任务

```bash
# 编辑crontab
crontab -e

# 添加以下任务（每天凌晨2点执行）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_public >> logs/cron_fund_public.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_private >> logs/cron_fund_private.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database index >> logs/cron_index.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database bond >> logs/cron_bond.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database futures >> logs/cron_futures.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/cron_qdii.log 2>&1
```

**优点**:
- 8个数据库并行执行，总耗时=最慢数据库的时间（约10-15分钟）
- 单个数据库失败不影响其他数据库
- 每个数据库有独立的日志文件

**缺点**:
- 需要更多系统资源（可接受）

---

### 场景2: 串行更新（资源受限）

**需求**: 系统资源有限，需要串行更新

**方案**: 创建包装脚本

```bash
#!/bin/bash
# db_generator/update_all_databases.sh

cd /Users/yuping/Downloads/ossdata

databases=("qdii" "fund_private" "futures" "bond" "index" "fund_public" "macro" "stock")

for db in "${databases[@]}"; do
    echo "========================================="
    echo "更新数据库: $db"
    echo "========================================="
    python3 db_generator/update_by_database.py --database $db
    echo "完成: $db"
    echo ""
done

echo "所有数据库更新完成！"
```

然后配置crontab:

```bash
0 2 * * * cd /Users/yuping/Downloads/ossdata && bash db_generator/update_all_databases.sh >> logs/cron_all.log 2>&1
```

**优点**:
- 资源占用少
- 日志集中在一个文件

**缺点**:
- 总耗时较长（约30-60分钟）
- 单个数据库失败可能影响后续数据库

---

### 场景3: 手动更新单个数据库

**需求**: 测试、调试或修复单个数据库

**方案**: 直接运行脚本

```bash
# 更新股票数据库
python3 db_generator/incremental_update.py --database stock

# 查看实时日志
tail -f db_generator/logs/incremental_update.log

# 查看更新结果
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SELECT * FROM update_log ORDER BY update_time DESC LIMIT 10').fetchall())
"
```

---

### 场景4: 按需更新（只更新需要的数据库）

**需求**: 只更新特定的数据库（如只更新股票和宏观数据）

**方案**: 配置部分crontab任务

```bash
# 只更新stock和macro数据库
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
```

---

### 场景5: 网络不稳定环境

**需求**: 网络不稳定，经常遇到API限流

**方案**: 使用update_by_database.py + 增加延迟

```bash
# 增加API调用间隔到1秒
python3 db_generator/update_by_database.py --database stock --sleep 1.0

# 脚本会自动检测限流并进一步增加延迟
```

**优点**:
- 自动检测限流并调整延迟
- 减少API调用失败率
- 详细的API调用统计

---

### 场景6: 快速测试

**需求**: 快速测试增量更新功能

**方案**: 使用最小的数据库

```bash
# 更新qdii数据库（只有2个接口，1-2秒完成）
python3 db_generator/incremental_update.py --database qdii

# 查看结果
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/qdii.duckdb')
print('更新日志:')
print(con.execute('SELECT * FROM update_log ORDER BY update_time DESC LIMIT 5').fetchall())
"
```

---


## 自动化配置

### Crontab配置详解

#### 1. 创建日志目录

```bash
mkdir -p /Users/yuping/Downloads/ossdata/logs
```

#### 2. 编辑crontab

```bash
crontab -e
```

#### 3. 添加定时任务

```bash
# Crontab格式说明
# 分 时 日 月 周 命令
# * * * * * command
# │ │ │ │ │
# │ │ │ │ └─── 星期几 (0-7, 0和7都表示周日)
# │ │ │ └───── 月份 (1-12)
# │ │ └─────── 日期 (1-31)
# │ └───────── 小时 (0-23)
# └─────────── 分钟 (0-59)

# 每天凌晨2点更新所有数据库（并行执行）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_public >> logs/cron_fund_public.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_private >> logs/cron_fund_private.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database index >> logs/cron_index.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database bond >> logs/cron_bond.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database futures >> logs/cron_futures.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/cron_qdii.log 2>&1
```

#### 4. 验证crontab配置

```bash
# 查看当前的crontab任务
crontab -l

# 检查crontab服务状态（macOS）
sudo launchctl list | grep cron

# 查看系统日志（macOS）
tail -f /var/log/system.log | grep cron
```

#### 5. 测试crontab任务

```bash
# 手动运行一次，确保命令正确
cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/cron_qdii.log 2>&1

# 查看日志
cat logs/cron_qdii.log
```

#### 6. 常见crontab时间配置

```bash
# 每天凌晨2点
0 2 * * *

# 每周一凌晨3点
0 3 * * 1

# 每月1号凌晨4点
0 4 1 * *

# 每小时执行一次
0 * * * *

# 每30分钟执行一次
*/30 * * * *

# 每天早上8点和晚上8点
0 8,20 * * *

# 工作日（周一到周五）早上9点
0 9 * * 1-5
```

---

### 日志轮转配置

#### 1. 创建日志轮转脚本

```bash
#!/bin/bash
# db_generator/rotate_logs.sh

LOG_DIR="/Users/yuping/Downloads/ossdata/logs"
ARCHIVE_DIR="$LOG_DIR/archive"
DAYS_TO_KEEP=30

# 创建归档目录
mkdir -p "$ARCHIVE_DIR"

# 获取当前日期
DATE=$(date +%Y%m%d)

# 轮转日志文件
for log_file in "$LOG_DIR"/*.log; do
    if [ -f "$log_file" ]; then
        filename=$(basename "$log_file")
        # 压缩并移动到归档目录
        gzip -c "$log_file" > "$ARCHIVE_DIR/${filename%.log}_$DATE.log.gz"
        # 清空原日志文件
        > "$log_file"
    fi
done

# 删除超过30天的归档文件
find "$ARCHIVE_DIR" -name "*.log.gz" -mtime +$DAYS_TO_KEEP -delete

echo "日志轮转完成: $(date)"
```

#### 2. 设置执行权限

```bash
chmod +x db_generator/rotate_logs.sh
```

#### 3. 配置crontab定时轮转

```bash
# 每周日凌晨1点轮转日志
0 1 * * 0 cd /Users/yuping/Downloads/ossdata && bash db_generator/rotate_logs.sh >> logs/rotate.log 2>&1
```

---

### 监控脚本配置

#### 1. 数据新鲜度检查

```bash
# 每天早上8点检查数据是否更新
0 8 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/check_data_freshness.py >> logs/freshness_check.log 2>&1
```

#### 2. 数据完整性检查

```bash
# 每周一早上9点检查数据完整性
0 9 * * 1 cd /Users/yuping/Downloads/ossdata && python3 db_generator/check_data_integrity.py >> logs/integrity_check.log 2>&1
```

#### 3. 更新报告生成

```bash
# 每天早上10点生成更新报告
0 10 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/generate_update_report.py >> logs/update_report.log 2>&1
```

---

### 完整的crontab配置示例

```bash
# 编辑crontab
crontab -e

# ============================================
# AKShare数据自动更新系统
# ============================================

# 1. 每天凌晨2点更新所有数据库（并行执行）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_public >> logs/cron_fund_public.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database fund_private >> logs/cron_fund_private.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database index >> logs/cron_index.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database bond >> logs/cron_bond.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database futures >> logs/cron_futures.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/cron_qdii.log 2>&1

# 2. 每天早上8点检查数据新鲜度
0 8 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/check_data_freshness.py >> logs/freshness_check.log 2>&1

# 3. 每周一早上9点检查数据完整性
0 9 * * 1 cd /Users/yuping/Downloads/ossdata && python3 db_generator/check_data_integrity.py >> logs/integrity_check.log 2>&1

# 4. 每天早上10点生成更新报告
0 10 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/generate_update_report.py >> logs/update_report.log 2>&1

# 5. 每周日凌晨1点轮转日志
0 1 * * 0 cd /Users/yuping/Downloads/ossdata && bash db_generator/rotate_logs.sh >> logs/rotate.log 2>&1
```

---


## 监控和验证

### 1. 查看更新日志

#### 查看update_log表

```python
import duckdb

# 连接数据库
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 查看最近10次更新
print("最近10次更新:")
print(con.execute("""
    SELECT 
        interface,
        last_date,
        new_rows,
        status,
        update_time
    FROM update_log
    ORDER BY update_time DESC
    LIMIT 10
""").fetchall())

# 查看失败的更新
print("\n失败的更新:")
print(con.execute("""
    SELECT 
        interface,
        error_message,
        update_time
    FROM update_log
    WHERE status = 'failed'
    ORDER BY update_time DESC
""").fetchall())

# 统计今天的更新
print("\n今天的更新统计:")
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

#### 查看日志文件

```bash
# 查看实时日志
tail -f db_generator/logs/incremental_update.log

# 查看最近100行日志
tail -n 100 db_generator/logs/update_by_database.log

# 搜索错误日志
grep "ERROR" db_generator/logs/incremental_update.log

# 搜索失败的接口
grep "❌" db_generator/logs/update_by_database.log

# 查看crontab日志
tail -f logs/cron_stock.log
```

---

### 2. 检查数据新鲜度

#### 使用check_data_freshness.py

```bash
# 检查所有数据库的数据新鲜度
python3 db_generator/check_data_freshness.py

# 只检查stock数据库
python3 db_generator/check_data_freshness.py --database stock
```

#### 手动检查

```python
import duckdb
from datetime import datetime, timedelta

con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 获取所有表的最新日期
tables = con.execute("SHOW TABLES").fetchall()

print("数据新鲜度检查:")
print("=" * 80)

for (table_name,) in tables:
    if table_name == 'update_log':
        continue
    
    try:
        # 尝试常见的日期字段
        for date_field in ['日期', 'date', '报告日', '交易日期', 'trade_date']:
            try:
                result = con.execute(f"SELECT MAX({date_field}) FROM {table_name}").fetchone()
                if result and result[0]:
                    last_date = result[0]
                    days_old = (datetime.now().date() - last_date).days
                    
                    status = "✅" if days_old <= 7 else "⚠️"
                    print(f"{status} {table_name:40s} {last_date} ({days_old}天前)")
                    break
            except:
                continue
    except Exception as e:
        print(f"❌ {table_name:40s} 检查失败: {e}")
```

---

### 3. 检查数据完整性

#### 使用check_data_integrity.py

```bash
# 检查所有数据库的数据完整性
python3 db_generator/check_data_integrity.py

# 只检查stock数据库
python3 db_generator/check_data_integrity.py --database stock
```

#### 手动检查

```python
import duckdb

con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')

# 检查表数和行数
print("数据库统计:")
print("=" * 80)

tables = con.execute("SHOW TABLES").fetchall()
total_rows = 0

for (table_name,) in tables:
    if table_name == 'update_log':
        continue
    
    try:
        count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
        total_rows += count
        print(f"{table_name:40s} {count:>10,} 行")
    except Exception as e:
        print(f"{table_name:40s} 检查失败: {e}")

print("=" * 80)
print(f"总表数: {len(tables)-1}")
print(f"总行数: {total_rows:,}")
```

---

### 4. 生成更新报告

#### 使用generate_update_report.py

```bash
# 生成今天的更新报告
python3 db_generator/generate_update_report.py

# 生成指定日期的更新报告
python3 db_generator/generate_update_report.py --date 2026-02-19

# 生成所有数据库的报告
python3 db_generator/generate_update_report.py --all
```

#### 手动生成报告

```python
import duckdb
from datetime import datetime

# 连接所有数据库
databases = ['stock', 'macro', 'fund_public', 'fund_private', 'index', 'bond', 'futures', 'qdii']

print("每日更新报告")
print("=" * 80)
print(f"日期: {datetime.now().strftime('%Y-%m-%d')}")
print("=" * 80)

for db_name in databases:
    try:
        con = duckdb.connect(f'/Users/yuping/Downloads/ossdata/duckdb/{db_name}.duckdb')
        
        # 统计今天的更新
        stats = con.execute("""
            SELECT 
                COUNT(*) as total_updates,
                SUM(CASE WHEN status = 'success' THEN 1 ELSE 0 END) as success,
                SUM(CASE WHEN status = 'failed' THEN 1 ELSE 0 END) as failed,
                SUM(CASE WHEN status = 'skipped' THEN 1 ELSE 0 END) as skipped,
                SUM(new_rows) as total_new_rows
            FROM update_log
            WHERE DATE(update_time) = CURRENT_DATE
        """).fetchone()
        
        if stats and stats[0] > 0:
            print(f"\n{db_name}:")
            print(f"  总更新数: {stats[0]}")
            print(f"  成功: {stats[1]}")
            print(f"  失败: {stats[2]}")
            print(f"  跳过: {stats[3]}")
            print(f"  新增行数: {stats[4]}")
        
        con.close()
    except Exception as e:
        print(f"\n{db_name}: 检查失败 - {e}")
```

---

### 5. 监控脚本示例

#### 创建监控脚本

```bash
#!/bin/bash
# db_generator/monitor_updates.sh

echo "========================================="
echo "AKShare数据更新监控"
echo "时间: $(date)"
echo "========================================="

# 检查crontab任务是否在运行
echo -e "\n1. 检查运行中的更新任务:"
ps aux | grep "update_by_database.py" | grep -v grep

# 检查最近的日志
echo -e "\n2. 最近的更新日志:"
for db in stock macro fund_public fund_private index bond futures qdii; do
    log_file="logs/cron_${db}.log"
    if [ -f "$log_file" ]; then
        echo -e "\n$db (最后10行):"
        tail -n 10 "$log_file"
    fi
done

# 检查数据库文件大小
echo -e "\n3. 数据库文件大小:"
ls -lh /Users/yuping/Downloads/ossdata/duckdb/*.duckdb

# 检查磁盘空间
echo -e "\n4. 磁盘空间:"
df -h /Users/yuping/Downloads/ossdata

echo -e "\n========================================="
echo "监控完成"
echo "========================================="
```

#### 设置执行权限并运行

```bash
chmod +x db_generator/monitor_updates.sh
./db_generator/monitor_updates.sh
```

---


## 故障排除

### 问题1: 接口调用失败

**症状**:
```
❌ 更新失败: 调用AKShare接口失败
```

**可能原因**:
1. 网络连接问题
2. AKShare版本过旧
3. API限流
4. 接口参数变化

**解决方案**:

```bash
# 1. 检查网络连接
ping www.baidu.com

# 2. 检查AKShare版本
python3 -c "import akshare as ak; print(ak.__version__)"

# 3. 更新AKShare
pip3 install akshare --upgrade

# 4. 增加API延迟
python3 db_generator/update_by_database.py --database stock --sleep 1.0

# 5. 测试单个接口
python3 -c "
import akshare as ak
df = ak.stock_zh_a_spot_em()
print(df.head())
"
```

---

### 问题2: 没有日期字段

**症状**:
```
表没有日期字段，跳过增量更新
```

**说明**:
- 这是正常的，某些表确实没有日期字段（如静态配置表）
- 这些表会被跳过，不影响其他表的更新

**处理方式**:
- 静态表：使用全量导入更新
- 如果确实需要更新，可以手动删除表后重新导入

```bash
# 删除表并重新导入
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
con.execute('DROP TABLE IF EXISTS table_name')
"

# 重新导入
python3 db_generator/data_importer.py --interface interface_name --force
```

---

### 问题3: COPY命令失败

**症状**:
```
COPY命令失败: ...
```

**说明**:
- 脚本会自动回退到INSERT方式
- 如果INSERT也失败，可能是数据类型不匹配

**解决方案**:

```bash
# 1. 查看详细错误信息
tail -n 50 db_generator/logs/incremental_update.log

# 2. 检查CSV文件
head -n 10 /path/to/csv/file.csv

# 3. 检查表结构
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('DESCRIBE table_name').fetchall())
"

# 4. 如果数据类型不匹配，删除表重新导入
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
con.execute('DROP TABLE IF EXISTS table_name')
"

python3 db_generator/data_importer.py --interface interface_name --force
```

---

### 问题4: 数据库文件不存在

**症状**:
```
数据库文件不存在: /path/to/database.duckdb
```

**解决方案**:

```bash
# 1. 确保先运行过全量导入
python3 db_generator/full_import_raw_fields.py

# 2. 检查数据库路径是否正确
ls -lh /Users/yuping/Downloads/ossdata/duckdb/

# 3. 如果路径不对，使用--db-dir参数指定
python3 db_generator/incremental_update.py \
  --database stock \
  --db-dir /correct/path/to/duckdb
```

---

### 问题5: crontab任务不执行

**症状**:
- crontab配置了，但任务没有执行
- 日志文件没有更新

**解决方案**:

```bash
# 1. 检查crontab服务状态（macOS）
sudo launchctl list | grep cron

# 2. 查看系统日志
tail -f /var/log/system.log | grep cron

# 3. 确保脚本有执行权限
chmod +x db_generator/incremental_update.py
chmod +x db_generator/update_by_database.py

# 4. 确保Python路径正确
which python3

# 5. 在crontab中使用绝对路径
# 不好: python3 db_generator/update_by_database.py
# 好: /usr/local/bin/python3 /Users/yuping/Downloads/ossdata/db_generator/update_by_database.py

# 6. 手动测试命令
cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/test.log 2>&1

# 7. 查看测试日志
cat logs/test.log
```

---

### 问题6: API限流

**症状**:
```
⚠️ 检测到API限流，延迟从 0.5秒 增加到 1.0秒
```

**说明**:
- update_by_database.py会自动检测限流并增加延迟
- 这是正常的保护机制

**优化方案**:

```bash
# 1. 使用update_by_database.py（推荐）
python3 db_generator/update_by_database.py --database stock

# 2. 手动增加初始延迟
python3 db_generator/update_by_database.py --database stock --sleep 1.0

# 3. 分批更新（减少单次更新的接口数量）
# 先更新小数据库
python3 db_generator/update_by_database.py --database qdii
python3 db_generator/update_by_database.py --database fund_private

# 再更新大数据库
python3 db_generator/update_by_database.py --database stock --sleep 1.0
```

---

### 问题7: 内存不足

**症状**:
```
MemoryError: Unable to allocate ...
```

**解决方案**:

```bash
# 1. 检查系统内存
free -h  # Linux
vm_stat  # macOS

# 2. 关闭其他程序释放内存

# 3. 分批更新（一次只更新一个数据库）
# 不要并行执行多个更新任务

# 4. 使用串行更新脚本
bash db_generator/update_all_databases.sh
```

---

### 问题8: 磁盘空间不足

**症状**:
```
OSError: [Errno 28] No space left on device
```

**解决方案**:

```bash
# 1. 检查磁盘空间
df -h /Users/yuping/Downloads/ossdata

# 2. 清理临时文件
rm -rf /tmp/incremental_update/*
rm -rf /tmp/update_by_database/*

# 3. 清理旧日志
find logs/archive -name "*.log.gz" -mtime +30 -delete

# 4. 压缩数据库文件（如果支持）
# DuckDB不支持在线压缩，需要导出后重新导入

# 5. 扩展磁盘空间或移动数据到其他磁盘
```

---

### 问题9: 数据不一致

**症状**:
- 数据更新了，但查询结果不对
- 数据行数异常

**解决方案**:

```bash
# 1. 检查update_log表
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SELECT * FROM update_log WHERE status = \"failed\" ORDER BY update_time DESC LIMIT 10').fetchall())
"

# 2. 验证数据完整性
python3 db_generator/check_data_integrity.py --database stock

# 3. 如果数据确实有问题，删除表重新导入
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
con.execute('DROP TABLE IF EXISTS table_name')
"

python3 db_generator/data_importer.py --interface interface_name --force

# 4. 验证导入结果
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SELECT COUNT(*) FROM table_name').fetchone())
print(con.execute('SELECT * FROM table_name LIMIT 5').fetchall())
"
```

---

### 问题10: Python模块找不到

**症状**:
```
ModuleNotFoundError: No module named 'akshare'
```

**解决方案**:

```bash
# 1. 检查Python版本
python3 --version

# 2. 检查已安装的包
pip3 list | grep akshare
pip3 list | grep pandas
pip3 list | grep duckdb

# 3. 安装缺失的包
pip3 install akshare pandas duckdb

# 4. 如果使用虚拟环境，确保激活了虚拟环境
source venv/bin/activate

# 5. 在crontab中使用绝对路径
# 不好: python3 script.py
# 好: /usr/local/bin/python3 script.py
```

---


## 最佳实践

### 1. 首次运行

```bash
# 步骤1: 确保完成全量导入
python3 db_generator/full_import_raw_fields.py

# 步骤2: 验证数据库文件
ls -lh /Users/yuping/Downloads/ossdata/duckdb/*.duckdb

# 步骤3: 测试增量更新（使用最小的数据库）
python3 db_generator/incremental_update.py --database qdii

# 步骤4: 查看结果
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/qdii.duckdb')
print(con.execute('SELECT * FROM update_log ORDER BY update_time DESC LIMIT 5').fetchall())
"

# 步骤5: 如果测试成功，配置自动化任务
crontab -e
```

---

### 2. 定时更新策略

**推荐配置**:

```bash
# 每天凌晨2点更新所有数据库（并行执行）
# 优点: 总耗时最短（10-15分钟）
# 缺点: 需要更多系统资源

0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database macro >> logs/cron_macro.log 2>&1
# ... 其他数据库
```

**备选配置**（资源受限）:

```bash
# 串行执行，总耗时较长（30-60分钟）
0 2 * * * cd /Users/yuping/Downloads/ossdata && bash db_generator/update_all_databases.sh >> logs/cron_all.log 2>&1
```

---

### 3. 监控策略

```bash
# 每天早上8点检查数据新鲜度
0 8 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/check_data_freshness.py >> logs/freshness_check.log 2>&1

# 每周一早上9点检查数据完整性
0 9 * * 1 cd /Users/yuping/Downloads/ossdata && python3 db_generator/check_data_integrity.py >> logs/integrity_check.log 2>&1

# 每天早上10点生成更新报告
0 10 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/generate_update_report.py >> logs/update_report.log 2>&1
```

---

### 4. 日志管理

```bash
# 每周日凌晨1点轮转日志
0 1 * * 0 cd /Users/yuping/Downloads/ossdata && bash db_generator/rotate_logs.sh >> logs/rotate.log 2>&1

# 保留30天的日志
# 在rotate_logs.sh中配置: DAYS_TO_KEEP=30
```

---

### 5. 错误处理

**原则**:
- 单个接口失败不影响其他接口
- 记录详细的错误信息
- 定期检查失败的接口

**实践**:

```bash
# 每天检查失败的接口
python3 -c "
import duckdb

databases = ['stock', 'macro', 'fund_public', 'fund_private', 'index', 'bond', 'futures', 'qdii']

print('失败的接口:')
for db_name in databases:
    try:
        con = duckdb.connect(f'/Users/yuping/Downloads/ossdata/duckdb/{db_name}.duckdb')
        failed = con.execute('''
            SELECT interface, error_message, update_time
            FROM update_log
            WHERE status = \"failed\"
            AND DATE(update_time) = CURRENT_DATE
        ''').fetchall()
        
        if failed:
            print(f'\n{db_name}:')
            for row in failed:
                print(f'  - {row[0]}: {row[1]}')
        
        con.close()
    except:
        pass
"
```

---

### 6. 性能优化

**并行执行**:
- 使用crontab配置多个任务同时执行
- 总耗时=最慢数据库的时间

**API限流**:
- 使用update_by_database.py（自动检测限流）
- 根据接口数量动态调整延迟
- 网络不稳定时增加初始延迟

**资源管理**:
- 避免同时运行太多任务
- 定期清理临时文件
- 监控磁盘空间

---

### 7. 数据验证

**定期验证**:

```bash
# 每周验证一次数据完整性
python3 db_generator/check_data_integrity.py

# 每天验证数据新鲜度
python3 db_generator/check_data_freshness.py

# 每月生成完整报告
python3 db_generator/generate_update_report.py --all
```

**手动验证**:

```python
import duckdb

# 检查表数和行数
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
tables = con.execute("SHOW TABLES").fetchall()
print(f"表数: {len(tables)}")

total_rows = 0
for (table_name,) in tables:
    if table_name != 'update_log':
        count = con.execute(f"SELECT COUNT(*) FROM {table_name}").fetchone()[0]
        total_rows += count

print(f"总行数: {total_rows:,}")
```

---

### 8. 备份策略

**定期备份**:

```bash
#!/bin/bash
# db_generator/backup_databases.sh

BACKUP_DIR="/Users/yuping/Downloads/ossdata/backups"
DATE=$(date +%Y%m%d)

mkdir -p "$BACKUP_DIR"

# 备份所有数据库
for db in stock macro fund_public fund_private index bond futures qdii; do
    echo "备份 $db..."
    cp "/Users/yuping/Downloads/ossdata/duckdb/${db}.duckdb" \
       "$BACKUP_DIR/${db}_${DATE}.duckdb"
done

# 压缩备份
tar -czf "$BACKUP_DIR/backup_${DATE}.tar.gz" "$BACKUP_DIR"/*_${DATE}.duckdb
rm "$BACKUP_DIR"/*_${DATE}.duckdb

# 删除超过7天的备份
find "$BACKUP_DIR" -name "backup_*.tar.gz" -mtime +7 -delete

echo "备份完成: $(date)"
```

**配置crontab**:

```bash
# 每天凌晨1点备份
0 1 * * * cd /Users/yuping/Downloads/ossdata && bash db_generator/backup_databases.sh >> logs/backup.log 2>&1
```

---

### 9. 安全建议

**文件权限**:

```bash
# 设置合适的文件权限
chmod 600 /Users/yuping/Downloads/ossdata/duckdb/*.duckdb
chmod 700 /Users/yuping/Downloads/ossdata/logs
chmod 600 /Users/yuping/Downloads/ossdata/db_generator/config/*.json
```

**日志安全**:

```bash
# 定期清理敏感信息
# 不要在日志中记录密码、API密钥等敏感信息
```

---

### 10. 文档维护

**保持文档更新**:
- 记录配置变更
- 记录故障和解决方案
- 记录性能优化措施

**创建运维手册**:
- 日常操作流程
- 故障排除步骤
- 联系人信息

---


## 常见问题FAQ

### Q1: 增量更新和全量导入有什么区别？

**A**: 
- **全量导入**: 导入所有数据，适用于首次导入或数据重建
- **增量更新**: 只导入新数据，适用于日常更新

```bash
# 全量导入（首次使用）
python3 db_generator/full_import_raw_fields.py

# 增量更新（日常使用）
python3 db_generator/incremental_update.py --database stock
```

---

### Q2: incremental_update.py 和 update_by_database.py 有什么区别？

**A**:

| 特性 | incremental_update.py | update_by_database.py |
|------|----------------------|----------------------|
| 基本功能 | ✅ | ✅ |
| 智能限流 | ❌ | ✅ |
| API统计 | ❌ | ✅ |
| 动态延迟调整 | ❌ | ✅ |
| 适用场景 | 手动更新、测试 | 生产环境、自动化 |

**推荐**: 生产环境使用 `update_by_database.py`

---

### Q3: 如何查看更新是否成功？

**A**:

```bash
# 方法1: 查看日志文件
tail -f db_generator/logs/incremental_update.log

# 方法2: 查看update_log表
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SELECT * FROM update_log ORDER BY update_time DESC LIMIT 10').fetchall())
"

# 方法3: 查看crontab日志
tail -f logs/cron_stock.log
```

---

### Q4: 如何处理失败的接口？

**A**:

```bash
# 1. 查看失败原因
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SELECT interface, error_message FROM update_log WHERE status = \"failed\" ORDER BY update_time DESC LIMIT 10').fetchall())
"

# 2. 手动重试
python3 db_generator/incremental_update.py --database stock

# 3. 如果持续失败，删除表重新导入
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
con.execute('DROP TABLE IF EXISTS table_name')
"

python3 db_generator/data_importer.py --interface interface_name --force
```

---

### Q5: 如何加快更新速度？

**A**:

```bash
# 方法1: 并行执行（推荐）
# 配置crontab同时执行8个任务
0 2 * * * ... --database stock ...
0 2 * * * ... --database macro ...
# ...

# 方法2: 减少API延迟（可能触发限流）
python3 db_generator/update_by_database.py --database stock --sleep 0.2

# 方法3: 只更新需要的数据库
python3 db_generator/incremental_update.py --database stock
```

---

### Q6: 如何避免API限流？

**A**:

```bash
# 方法1: 使用update_by_database.py（自动检测限流）
python3 db_generator/update_by_database.py --database stock

# 方法2: 增加API延迟
python3 db_generator/update_by_database.py --database stock --sleep 1.0

# 方法3: 分批更新
# 先更新小数据库
python3 db_generator/update_by_database.py --database qdii
# 等待一段时间
sleep 60
# 再更新大数据库
python3 db_generator/update_by_database.py --database stock
```

---

### Q7: 如何验证数据是否最新？

**A**:

```bash
# 方法1: 使用check_data_freshness.py
python3 db_generator/check_data_freshness.py --database stock

# 方法2: 手动查询
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SELECT MAX(日期) FROM stock_zh_a_spot_em').fetchone())
"

# 方法3: 查看update_log表
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SELECT interface, last_date FROM update_log ORDER BY update_time DESC LIMIT 10').fetchall())
"
```

---

### Q8: crontab任务为什么不执行？

**A**:

```bash
# 1. 检查crontab服务
sudo launchctl list | grep cron

# 2. 查看系统日志
tail -f /var/log/system.log | grep cron

# 3. 确保使用绝对路径
# 不好: python3 script.py
# 好: /usr/local/bin/python3 /full/path/to/script.py

# 4. 手动测试命令
cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database qdii >> logs/test.log 2>&1

# 5. 查看测试日志
cat logs/test.log
```

---

### Q9: 如何恢复数据？

**A**:

```bash
# 方法1: 从备份恢复
cp /Users/yuping/Downloads/ossdata/backups/stock_20260219.duckdb \
   /Users/yuping/Downloads/ossdata/duckdb/stock.duckdb

# 方法2: 重新全量导入
python3 db_generator/full_import_raw_fields.py

# 方法3: 删除表重新导入
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
con.execute('DROP TABLE IF EXISTS table_name')
"

python3 db_generator/data_importer.py --interface interface_name --force
```

---

### Q10: 如何监控系统运行状态？

**A**:

```bash
# 1. 查看运行中的任务
ps aux | grep "update_by_database.py"

# 2. 查看实时日志
tail -f db_generator/logs/incremental_update.log

# 3. 查看更新统计
python3 db_generator/generate_update_report.py

# 4. 检查数据新鲜度
python3 db_generator/check_data_freshness.py

# 5. 检查数据完整性
python3 db_generator/check_data_integrity.py

# 6. 使用监控脚本
bash db_generator/monitor_updates.sh
```

---

### Q11: 如何处理内存不足？

**A**:

```bash
# 1. 使用串行更新（一次只更新一个数据库）
bash db_generator/update_all_databases.sh

# 2. 关闭其他程序释放内存

# 3. 增加系统swap空间（Linux）
sudo fallocate -l 4G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile

# 4. 分批更新
python3 db_generator/update_by_database.py --database qdii
python3 db_generator/update_by_database.py --database fund_private
# ...
```

---

### Q12: 如何清理磁盘空间？

**A**:

```bash
# 1. 清理临时文件
rm -rf /tmp/incremental_update/*
rm -rf /tmp/update_by_database/*

# 2. 清理旧日志
find logs/archive -name "*.log.gz" -mtime +30 -delete

# 3. 清理旧备份
find backups -name "backup_*.tar.gz" -mtime +7 -delete

# 4. 检查磁盘空间
df -h /Users/yuping/Downloads/ossdata
```

---

### Q13: 如何添加新的数据库？

**A**:

```bash
# 1. 在interface_file_mapping.json中添加接口配置
{
  "new_interface": {
    "database": "new_database",
    "table": "new_table",
    "frequency": "daily"
  }
}

# 2. 创建数据库（首次全量导入会自动创建）
python3 db_generator/full_import_raw_fields.py

# 3. 配置增量更新
python3 db_generator/incremental_update.py --database new_database

# 4. 配置crontab
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/update_by_database.py --database new_database >> logs/cron_new_database.log 2>&1
```

---

### Q14: 如何调试脚本？

**A**:

```bash
# 1. 启用详细日志
# 在脚本中设置: logging.basicConfig(level=logging.DEBUG)

# 2. 测试单个接口
python3 -c "
import akshare as ak
df = ak.stock_zh_a_spot_em()
print(df.head())
print(df.columns)
"

# 3. 测试数据库连接
python3 -c "
import duckdb
con = duckdb.connect('/Users/yuping/Downloads/ossdata/duckdb/stock.duckdb')
print(con.execute('SHOW TABLES').fetchall())
"

# 4. 查看详细错误
tail -n 100 db_generator/logs/incremental_update.log | grep "ERROR"

# 5. 使用Python调试器
python3 -m pdb db_generator/incremental_update.py --database qdii
```

---

### Q15: 如何获取帮助？

**A**:

```bash
# 1. 查看脚本帮助
python3 db_generator/incremental_update.py --help
python3 db_generator/update_by_database.py --help

# 2. 查看文档
cat db_generator/INCREMENTAL_UPDATE_GUIDE.md
cat db_generator/INCREMENTAL_UPDATE_USAGE.md
cat db_generator/UPDATE_BY_DATABASE_USAGE.md

# 3. 查看示例
cat db_generator/example_usage.py

# 4. 查看日志
tail -f db_generator/logs/incremental_update.log
```

---

## 附录

### A. 相关文档

- [增量更新使用指南](INCREMENTAL_UPDATE_USAGE.md)
- [按数据库更新使用指南](UPDATE_BY_DATABASE_USAGE.md)
- [Crontab配置指南](CRONTAB_SETUP_GUIDE.md)
- [日志轮转指南](LOG_ROTATION_GUIDE.md)
- [数据新鲜度检查使用指南](CHECK_DATA_FRESHNESS_USAGE.md)
- [数据完整性检查使用指南](CHECK_DATA_INTEGRITY_USAGE.md)

### B. 相关脚本

- `incremental_update.py` - 增量更新脚本
- `update_by_database.py` - 按数据库更新脚本（增强版）
- `check_data_freshness.py` - 数据新鲜度检查
- `check_data_integrity.py` - 数据完整性检查
- `generate_update_report.py` - 更新报告生成
- `rotate_logs.sh` - 日志轮转脚本
- `monitor_updates.sh` - 监控脚本
- `backup_databases.sh` - 备份脚本

### C. 配置文件

- `config/interface_file_mapping.json` - 接口映射配置
- `logs/update_state.json` - 更新状态文件
- `crontab` - 定时任务配置

### D. 数据库文件

- `duckdb/stock.duckdb` - 股票数据库（328表）
- `duckdb/macro.duckdb` - 宏观数据库（206表）
- `duckdb/fund_public.duckdb` - 公募基金数据库（68表）
- `duckdb/fund_private.duckdb` - 私募基金数据库（6表）
- `duckdb/index.duckdb` - 指数数据库（82表）
- `duckdb/bond.duckdb` - 债券数据库（34表）
- `duckdb/futures.duckdb` - 期货数据库（33表）
- `duckdb/qdii.duckdb` - QDII数据库（2表）

---

**文档版本**: 1.0  
**创建时间**: 2026-02-20  
**最后更新**: 2026-02-20  
**作者**: Kiro AI Assistant  
**联系方式**: 参考项目README

---

**结束语**

本指南涵盖了增量更新系统的所有方面，从快速开始到高级配置，从监控验证到故障排除。遵循本指南的最佳实践，可以确保系统稳定、高效地运行。

如有任何问题或建议，请查看相关文档或联系技术支持。

