# 数据标准化与自动更新实施计划

## 项目概述

基于已有的1200+个数据文件和统一字段配置，实现数据标准化导入和自动更新系统。

## 当前进度

### ✅ 已完成

1. **数据库结构** - 8个数据库，847张表
2. **字段映射器** (`field_mapper.py`) - 156个字段映射
3. **数据清洗器** (`data_cleaner.py`) - 日期、代码、数值标准化
4. **配置文件** (`unified_field_config.json`) - 统一字段规范

### 🔄 进行中

数据导入和更新系统开发

### ⏳ 待完成

1. 数据导入器
2. 增量更新器
3. 更新调度器
4. 监控系统

## 详细实施计划

### 第1阶段: 数据导入器开发 (3天)

#### Day 1: 基础导入功能

**任务1.1**: 创建 `data_importer.py`
```python
class DataImporter:
    def __init__(self):
        self.field_mapper = FieldMapper()
        self.data_cleaner = DataCleaner()
    
    def import_csv(self, file_path, table_name, db_name):
        """导入单个CSV文件"""
        # 1. 读取CSV
        # 2. 字段映射
        # 3. 数据清洗
        # 4. 导入数据库
```

**任务1.2**: 实现批量导入
```python
def import_by_frequency(self, frequency):
    """按频率批量导入"""
    # static -> yearly -> quarterly -> monthly -> weekly -> daily -> realtime
```

**任务1.3**: 测试导入功能
- 测试10个不同类型的文件
- 验证数据正确性
- 性能测试

#### Day 2: 接口映射和配置

**任务2.1**: 创建接口频率配置
```json
{
  "stock_zh_a_spot_em": {
    "frequency": "realtime",
    "database": "stock",
    "table": "stock_zh_a_spot_em",
    "update_time": "hourly"
  }
}
```

**任务2.2**: 实现接口到表的映射
- 解析接口名称
- 确定目标数据库和表
- 处理特殊情况

**任务2.3**: 创建导入日志
- 记录导入进度
- 记录错误信息
- 生成导入报告

#### Day 3: 批量导入历史数据

**任务3.1**: 导入static数据 (292个文件)
```bash
python3 db_generator/import_manager.py --frequency static
```

**任务3.2**: 导入其他频率数据
```bash
# 按优先级顺序导入
python3 db_generator/import_manager.py --frequency yearly
python3 db_generator/import_manager.py --frequency quarterly
python3 db_generator/import_manager.py --frequency monthly
python3 db_generator/import_manager.py --frequency weekly
python3 db_generator/import_manager.py --frequency daily
python3 db_generator/import_manager.py --frequency realtime
```

**任务3.3**: 验证导入结果
- 检查每个表的行数
- 验证数据格式
- 生成导入报告

### 第2阶段: 增量更新器开发 (3天)

#### Day 4: 更新逻辑实现

**任务4.1**: 创建 `incremental_updater.py`
```python
class IncrementalUpdater:
    def update_table(self, table_name, interface_name):
        """更新单张表"""
        # 1. 查询最新日期
        # 2. 调用AKShare接口
        # 3. 过滤新数据
        # 4. 插入数据库
```

**任务4.2**: 实现各频率更新
```python
def update_realtime(self):
    """更新实时数据"""
    
def update_daily(self):
    """更新日级数据"""
    
def update_weekly(self):
    """更新周级数据"""
```

**任务4.3**: 实现去重逻辑
- 基于主键去重
- 基于日期+代码去重
- 处理重复数据

#### Day 5: 错误处理和重试

**任务5.1**: 实现错误处理
- 网络错误重试
- 接口错误记录
- 数据错误修复

**任务5.2**: 实现失败重试机制
```python
def retry_failed_updates(self):
    """重试失败的更新"""
    # 读取失败日志
    # 重新尝试更新
    # 更新状态
```

**任务5.3**: 创建更新日志
- 记录更新时间
- 记录更新行数
- 记录错误信息

#### Day 6: 更新测试

**任务6.1**: 测试各频率更新
- 测试实时更新
- 测试日级更新
- 测试其他频率

**任务6.2**: 性能优化
- 批量插入优化
- 并行更新优化
- 内存优化

**任务6.3**: 生成更新报告
- 更新统计
- 性能指标
- 错误分析

### 第3阶段: 调度系统开发 (2天)

#### Day 7: 调度器实现

**任务7.1**: 创建 `update_scheduler.py`
```python
class UpdateScheduler:
    def schedule_updates(self):
        """配置定时任务"""
        # 实时: 每小时
        # 日级: 每天17:00
        # 周级: 每周一08:00
        # 月度: 每月1日08:00
```

**任务7.2**: 配置crontab
```bash
# 实时数据 - 每小时
0 * * * * python3 /path/to/update_manager.py --frequency realtime

# 日级数据 - 每天17:00
0 17 * * * python3 /path/to/update_manager.py --frequency daily

# 周级数据 - 每周一08:00
0 8 * * 1 python3 /path/to/update_manager.py --frequency weekly

# 月度数据 - 每月1日08:00
0 8 1 * * python3 /path/to/update_manager.py --frequency monthly

# 季度数据 - 每季度首日08:00
0 8 1 1,4,7,10 * python3 /path/to/update_manager.py --frequency quarterly

# 年度数据 - 每年1月1日08:00
0 8 1 1 * python3 /path/to/update_manager.py --frequency yearly

# 静态数据 - 每月1日08:00
0 8 1 * * python3 /path/to/update_manager.py --frequency static
```

**任务7.3**: 测试调度系统
- 测试定时触发
- 测试并发控制
- 测试异常处理

#### Day 8: 监控系统

**任务8.1**: 创建 `data_monitor.py`
```python
class DataMonitor:
    def check_data_freshness(self):
        """检查数据新鲜度"""
        
    def check_data_quality(self):
        """检查数据质量"""
        
    def generate_report(self):
        """生成监控报告"""
```

**任务8.2**: 实现告警机制
- 更新失败告警
- 数据异常告警
- 系统异常告警

**任务8.3**: 创建监控面板
- 数据更新状态
- 系统运行状态
- 性能指标

## 代码结构

```
db_generator/
├── field_mapper.py              # ✅ 字段映射器
├── data_cleaner.py              # ✅ 数据清洗器
├── data_importer.py             # 🔄 数据导入器
├── incremental_updater.py       # ⏳ 增量更新器
├── update_scheduler.py          # ⏳ 更新调度器
├── data_monitor.py              # ⏳ 数据监控器
├── import_manager.py            # ⏳ 导入管理器（主程序）
├── update_manager.py            # ⏳ 更新管理器（主程序）
├── config/
│   ├── unified_field_config.json        # ✅ 字段映射配置
│   ├── interface_frequency.json         # ⏳ 接口频率配置
│   ├── interface_database_mapping.json  # ⏳ 接口数据库映射
│   └── update_schedule.json             # ⏳ 更新调度配置
├── logs/
│   ├── import/                          # 导入日志
│   ├── update/                          # 更新日志
│   └── monitor/                         # 监控日志
└── reports/
    ├── import_report.md                 # 导入报告
    ├── update_report.md                 # 更新报告
    └── monitor_report.md                # 监控报告
```

## 关键命令

### 数据导入
```bash
# 导入所有历史数据
python3 db_generator/import_manager.py --all

# 按频率导入
python3 db_generator/import_manager.py --frequency daily

# 导入指定接口
python3 db_generator/import_manager.py --interface stock_zh_a_spot_em
```

### 数据更新
```bash
# 更新所有数据
python3 db_generator/update_manager.py --all

# 按频率更新
python3 db_generator/update_manager.py --frequency daily

# 更新指定接口
python3 db_generator/update_manager.py --interface stock_zh_a_spot_em
```

### 数据监控
```bash
# 检查数据状态
python3 db_generator/data_monitor.py --check

# 生成监控报告
python3 db_generator/data_monitor.py --report

# 检查特定数据库
python3 db_generator/data_monitor.py --database stock
```

## 性能目标

| 指标 | 目标值 |
|------|--------|
| 导入速度 | >10,000行/秒 |
| 更新延迟 | <5分钟 |
| 数据完整性 | >99% |
| 数据准确性 | >99.9% |
| 系统可用性 | >99.5% |

## 风险控制

1. **数据备份**: 每日自动备份
2. **版本控制**: 代码版本管理
3. **监控告警**: 实时监控异常
4. **回滚机制**: 支持数据回滚
5. **文档完善**: 详细操作文档

## 时间表

| 阶段 | 时间 | 任务 | 状态 |
|------|------|------|------|
| 准备 | Day 0 | 环境准备、配置检查 | ✅ |
| 阶段1 | Day 1-3 | 数据导入器开发 | 🔄 |
| 阶段2 | Day 4-6 | 增量更新器开发 | ⏳ |
| 阶段3 | Day 7-8 | 调度监控系统 | ⏳ |
| 测试 | Day 9 | 全面测试 | ⏳ |
| 上线 | Day 10 | 正式上线 | ⏳ |

## 下一步行动

1. **立即开始**: 创建 `data_importer.py`
2. **配置文件**: 创建接口频率配置
3. **测试导入**: 导入10个测试文件
4. **批量导入**: 导入所有历史数据
5. **开发更新**: 实现增量更新逻辑

## 联系方式

如有问题，请查看:
- 详细方案: `DATA_STANDARDIZATION_PLAN.md`
- 快速参考: `QUICK_REFERENCE.md`
- 项目总结: `SUMMARY.md`
