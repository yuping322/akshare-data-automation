# AKShare数据获取系统 - 性能优化方案

## 📊 当前状态分析

### 现有实现
参考 `code/duckdb_update.py` 的实现，发现以下优秀实践：

1. ✅ **增量更新**: 通过 `get_last_date_for_symbol()` 只获取最新日期之后的数据
2. ✅ **错误隔离**: 单个股票失败不影响其他股票继续处理
3. ✅ **详细日志**: 记录每次更新的详细信息到 `update_log` 表
4. ✅ **API限流**: 可配置的 `sleep_seconds` 参数控制请求频率
5. ✅ **批量处理**: 使用 `executemany` 批量插入数据
6. ✅ **临时文件**: 使用临时目录避免内存溢出

### 性能瓶颈

**当前方案（串行执行）**:
```
总接口数: 851个
API延迟: 0.5秒/接口
总耗时 = 851 × 0.5秒 = 425.5秒 ≈ 7分钟（仅API调用）
实际耗时 = 2-4小时（包含数据处理和导入）
```

**问题**:
- 所有接口串行处理，无法利用多核CPU
- 8个数据库顺序更新，总时间=各数据库时间之和
- 单线程处理，系统资源利用率低

---

## 🚀 优化方案

### 方案1: 按数据库并行执行（推荐）⭐⭐⭐⭐⭐

#### 实现方式
使用多个crontab任务，每个任务处理一个数据库：

```bash
# 每天凌晨2点，8个数据库同时并行更新
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database stock >> logs/cron_stock.log 2>&1
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database macro >> logs/cron_macro.log 2>&1
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database fund_public >> logs/cron_fund_public.log 2>&1
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database fund_private >> logs/cron_fund_private.log 2>&1
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database index >> logs/cron_index.log 2>&1
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database bond >> logs/cron_bond.log 2>&1
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database futures >> logs/cron_futures.log 2>&1
0 2 * * * python3 db_generator/akshare_data_fetcher.py --database qdii >> logs/cron_qdii.log 2>&1
```

#### 性能提升
```
串行执行：
stock(352) → macro(214) → fund_public(66) → ... → qdii(3)
总耗时 = 352×0.5s + 214×0.5s + 66×0.5s + ... = 约2-4小时

并行执行：
stock(352)  ┐
macro(214)  ├─ 同时执行
fund_pub(66)├─ 
fund_pri(14)├─
index(87)   ├─
bond(39)    ├─
futures(49) ├─
qdii(3)     ┘

总耗时 = max(352×0.5s, 214×0.5s, ...) = 352×0.5s = 约30-60分钟
```

**提升倍数**: 4-8倍 🚀

#### 优点
- ✅ 总耗时=最慢数据库的时间（stock约30-60分钟）
- ✅ 充分利用多核CPU
- ✅ 各数据库独立日志，便于调试
- ✅ 单个数据库失败不影响其他数据库
- ✅ 实现简单，只需修改crontab配置

#### 缺点
- ⚠️ 需要更多系统资源（8个进程同时运行）
- ⚠️ API请求并发增加（需要注意限流）

#### 资源需求
- CPU: 8核（每个数据库1核）
- 内存: 约2-4GB（每个进程256-512MB）
- 网络: 并发API请求增加8倍

---

### 方案2: 进程内并行（多进程）⭐⭐⭐⭐

#### 实现方式
创建 `db_generator/parallel_fetcher.py`:

```python
from multiprocessing import Pool
import os

def fetch_database(database):
    """获取单个数据库的数据"""
    cmd = f"python3 db_generator/akshare_data_fetcher.py --database {database}"
    os.system(cmd)

def main():
    databases = ['stock', 'macro', 'fund_public', 'fund_private', 
                 'index', 'bond', 'futures', 'qdii']
    
    # 使用进程池并行处理
    with Pool(processes=8) as pool:
        pool.map(fetch_database, databases)

if __name__ == "__main__":
    main()
```

#### Crontab配置
```bash
# 每天凌晨2点，运行并行获取程序
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/parallel_fetcher.py >> logs/cron_parallel.log 2>&1
```

#### 优点
- ✅ 单个crontab任务，配置简单
- ✅ 统一的日志管理
- ✅ 可以控制并发数量

#### 缺点
- ⚠️ 需要开发新程序
- ⚠️ 调试相对复杂

---

### 方案3: 线程内并行（多线程）⭐⭐⭐

#### 实现方式
修改 `akshare_data_fetcher.py`，使用 `ThreadPoolExecutor`:

```python
from concurrent.futures import ThreadPoolExecutor

def fetch_all_parallel(self, frequency=None, force=False, max_workers=8):
    """并行获取所有接口数据"""
    interfaces = self.get_interfaces_to_fetch(frequency)
    
    with ThreadPoolExecutor(max_workers=max_workers) as executor:
        futures = []
        for interface_name, info in interfaces:
            future = executor.submit(
                self.fetch_and_save_interface, 
                interface_name, 
                info
            )
            futures.append(future)
        
        # 等待所有任务完成
        for future in futures:
            future.result()
```

#### 优点
- ✅ 代码修改最小
- ✅ 资源占用相对较少

#### 缺点
- ⚠️ Python GIL限制，CPU密集型任务提升有限
- ⚠️ 适合IO密集型任务（API调用）

---

## 📈 性能对比

| 方案 | 实现难度 | 性能提升 | 资源占用 | 推荐度 |
|------|---------|---------|---------|--------|
| 串行执行（当前） | ⭐ | 1x | 低 | ⭐⭐ |
| 按数据库并行（crontab） | ⭐⭐ | 4-8x | 中 | ⭐⭐⭐⭐⭐ |
| 进程内并行（multiprocessing） | ⭐⭐⭐ | 4-8x | 中 | ⭐⭐⭐⭐ |
| 线程内并行（threading） | ⭐⭐ | 2-4x | 低 | ⭐⭐⭐ |

---

## 🎯 推荐实施方案

### 阶段1: 快速优化（本周）

**采用方案1: 按数据库并行执行**

1. 修改 `akshare_data_fetcher.py`，添加 `--database` 参数
2. 修改 `import_manager.py`，添加 `--database` 参数
3. 配置8个crontab任务
4. 测试并行执行效果

**预期效果**:
- 总耗时从2-4小时缩短到30-60分钟
- 性能提升4-8倍

### 阶段2: 深度优化（本月）

**实施增量更新优化**

参考 `code/duckdb_update.py` 的实现：

1. 添加 `update_log` 表记录更新历史
2. 实现 `get_last_update_date()` 获取上次更新日期
3. 只获取增量数据，避免重复下载
4. 实现断点续传功能

**预期效果**:
- 日常更新时间从30-60分钟缩短到5-10分钟
- 减少90%的数据传输量

### 阶段3: 极致优化（未来）

**实施其他优化**

1. 使用DuckDB的COPY命令加速导入
2. 实现智能API限流
3. 实现内存优化（流式处理）
4. 添加数据压缩

**预期效果**:
- 导入速度提升10-100倍
- 内存占用减少50%

---

## 💡 实施建议

### 优先级排序

1. **P0 - 立即实施**: 按数据库并行执行（方案1）
   - 实现简单，效果显著
   - 只需修改crontab配置
   - 预计1-2小时完成

2. **P1 - 本月实施**: 增量更新优化
   - 参考duckdb_update.py实现
   - 大幅减少日常更新时间
   - 预计4-6小时完成

3. **P2 - 未来实施**: 其他性能优化
   - 根据实际需求决定
   - 可选优化项

### 风险控制

1. **API限流风险**
   - 并行执行会增加API请求频率
   - 建议先测试小规模并行（2-4个数据库）
   - 监控API响应，如遇限流则降低并发数

2. **系统资源风险**
   - 8个进程同时运行需要足够的CPU和内存
   - 建议先在测试环境验证
   - 监控系统资源使用情况

3. **数据一致性风险**
   - 并行执行时确保各数据库独立
   - 避免多个进程同时写入同一个数据库
   - 使用独立的日志文件

---

## 📊 监控指标

### 性能指标

```bash
# 监控各数据库更新时间
tail -f logs/cron_stock.log | grep "更新完成"
tail -f logs/cron_macro.log | grep "更新完成"
# ...

# 监控系统资源
top -p $(pgrep -f akshare_data_fetcher)

# 监控API请求频率
tail -f logs/fetcher.log | grep "获取接口"
```

### 成功标准

- ✅ 总更新时间 < 60分钟
- ✅ 成功率 > 90%
- ✅ CPU使用率 < 80%
- ✅ 内存使用 < 4GB
- ✅ 无API限流错误

---

## 🔧 实施步骤

### 步骤1: 修改程序支持按数据库过滤

```python
# akshare_data_fetcher.py
parser.add_argument('--database', help='指定数据库')

# 在fetch_all中添加数据库过滤
if args.database:
    interfaces = [i for i in interfaces if i[1]['database'] == args.database]
```

### 步骤2: 配置并行crontab

```bash
crontab -e

# 添加8个并行任务
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/akshare_data_fetcher.py --frequency daily --database stock && python3 db_generator/import_manager.py --mode daily --database stock >> logs/cron_stock.log 2>&1
# ... 其他7个数据库
```

### 步骤3: 测试并行执行

```bash
# 手动测试2个数据库并行
python3 db_generator/akshare_data_fetcher.py --database qdii &
python3 db_generator/akshare_data_fetcher.py --database bond &

# 等待完成
wait

# 检查结果
tail logs/cron_qdii.log
tail logs/cron_bond.log
```

### 步骤4: 监控和调优

```bash
# 监控进程
watch -n 1 'ps aux | grep akshare_data_fetcher'

# 监控日志
tail -f logs/cron_*.log

# 检查成功率
grep "成功" logs/cron_*.log | wc -l
```

---

## 📚 参考资料

- [code/duckdb_update.py](../../code/duckdb_update.py) - 现有实现参考
- [Python multiprocessing文档](https://docs.python.org/3/library/multiprocessing.html)
- [Python concurrent.futures文档](https://docs.python.org/3/library/concurrent.futures.html)
- [Crontab并行执行](https://stackoverflow.com/questions/2366693/run-cron-job-only-if-it-isnt-already-running)

---

**创建时间**: 2026-02-20  
**文档版本**: 1.0  
**状态**: 待实施
