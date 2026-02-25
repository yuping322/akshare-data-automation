# 数据标准化与自动更新方案

## 一、项目目标

1. **数据标准化**: 统一所有数据源的字段格式（日期、代码、数值等）
2. **数据导入**: 将已下载的数据导入到DuckDB数据库
3. **增量更新**: 按数据更新频率自动更新数据
4. **质量保证**: 数据验证、清洗、去重

## 二、现状分析

### 2.1 已有资源

1. **配置文件**
   - `unified_field_config.json` - 统一字段映射规范
   - `data_config/*.md.txt` - 850个接口定义

2. **已下载数据**
   - 位置: `/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data`
   - 分类: daily(693), monthly(68), quarterly(38), realtime(137), static(292), weekly(11), yearly(39)
   - 总计: ~1200个数据文件

3. **现有代码**
   - `bulk_downloader.py` - 批量下载器
   - `fix_format_issues.py` - 格式修复
   - 其他辅助脚本

4. **数据库**
   - 8个DuckDB数据库，847张空表

### 2.2 核心问题

1. **字段不统一**: 同一概念有多种字段名（日期、代码、名称等）
2. **格式不一致**: 日期格式混乱、数值精度不同
3. **数据分散**: 数据按频率分类存储，需要整合
4. **更新策略**: 不同频率数据需要不同的更新策略

## 三、技术方案

### 3.1 架构设计

```
┌─────────────────────────────────────────────────────────────┐
│                    数据标准化与更新系统                          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌──────────────┐    ┌──────────────┐    ┌──────────────┐ │
│  │  字段映射器   │───▶│  数据清洗器   │───▶│  数据导入器   │ │
│  │FieldMapper  │    │DataCleaner  │    │DataImporter │ │
│  └──────────────┘    └──────────────┘    └──────────────┘ │
│         │                   │                    │         │
│         ▼                   ▼                    ▼         │
│  ┌──────────────────────────────────────────────────────┐ │
│  │              统一数据格式层                            │ │
│  │  - 日期: YYYY-MM-DD                                   │ │
│  │  - 代码: 市场前缀+代码                                 │ │
│  │  - 数值: 统一精度                                      │ │
│  └──────────────────────────────────────────────────────┘ │
│         │                                                  │
│         ▼                                                  │
│  ┌──────────────────────────────────────────────────────┐ │
│  │              DuckDB数据库                             │ │
│  │  stock | index | fund_public | macro | ...           │ │
│  └──────────────────────────────────────────────────────┘ │
│         │                                                  │
│         ▼                                                  │
│  ┌──────────────┐    ┌──────────────┐    ┌──────────────┐ │
│  │  更新调度器   │───▶│  增量更新器   │───▶│  数据验证器   │ │
│  │UpdateScheduler│   │IncrementalUpdater│ │DataValidator│ │
│  └──────────────┘    └──────────────┘    └──────────────┘ │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 3.2 核心模块

#### 模块1: 字段映射器 (field_mapper.py)
**功能**: 根据 unified_field_config.json 统一字段名

```python
class FieldMapper:
    def map_columns(df, interface_name):
        """将原始列名映射到标准列名"""
        # 日期 -> date
        # 代码 -> symbol
        # 名称 -> name
        # ...
```

#### 模块2: 数据清洗器 (data_cleaner.py)
**功能**: 标准化数据格式

```python
class DataCleaner:
    def clean_date(value):
        """统一日期格式: YYYY-MM-DD"""
        
    def clean_symbol(value):
        """统一代码格式: sh000001, sz399001"""
        
    def clean_numeric(value, decimal_places=4):
        """统一数值精度"""
```

#### 模块3: 数据导入器 (data_importer.py)
**功能**: 批量导入已下载的数据

```python
class DataImporter:
    def import_by_frequency(frequency):
        """按频率导入数据"""
        # static -> yearly -> quarterly -> monthly -> weekly -> daily -> realtime
        
    def import_interface(interface_name, file_path):
        """导入单个接口数据"""
```

#### 模块4: 增量更新器 (incremental_updater.py)
**功能**: 按频率自动更新数据

```python
class IncrementalUpdater:
    def update_static():
        """更新静态数据 - 每月1次"""
        
    def update_yearly():
        """更新年度数据 - 每年1次"""
        
    def update_quarterly():
        """更新季度数据 - 每季度1次"""
        
    def update_monthly():
        """更新月度数据 - 每月1次"""
        
    def update_weekly():
        """更新周级数据 - 每周1次"""
        
    def update_daily():
        """更新日级数据 - 每天1次"""
        
    def update_realtime():
        """更新实时数据 - 每小时1次"""
```

#### 模块5: 更新调度器 (update_scheduler.py)
**功能**: 定时任务管理

```python
class UpdateScheduler:
    def schedule_updates():
        """配置定时任务"""
        # 实时数据: 每小时
        # 日级数据: 每天17:00
        # 周级数据: 每周一
        # 月度数据: 每月1日
        # 季度数据: 每季度首日
        # 年度数据: 每年1月1日
        # 静态数据: 每月1日
```

#### 模块6: 数据验证器 (data_validator.py)
**功能**: 数据质量检查

```python
class DataValidator:
    def validate_completeness():
        """检查数据完整性"""
        
    def validate_format():
        """检查数据格式"""
        
    def validate_duplicates():
        """检查重复数据"""
```

## 四、实施步骤

### 阶段1: 数据标准化 (第1周)

**任务1.1**: 创建字段映射器
- 解析 unified_field_config.json
- 实现字段名映射逻辑
- 测试常见字段映射

**任务1.2**: 创建数据清洗器
- 实现日期格式统一
- 实现代码格式统一
- 实现数值精度统一

**任务1.3**: 测试标准化流程
- 选择10个接口测试
- 验证数据格式正确性
- 修复发现的问题

### 阶段2: 历史数据导入 (第2周)

**任务2.1**: 创建数据导入器
- 实现CSV文件读取
- 实现字段映射
- 实现数据清洗
- 实现批量导入

**任务2.2**: 按频率导入数据
- 导入static数据 (292个文件)
- 导入yearly数据 (39个文件)
- 导入quarterly数据 (38个文件)
- 导入monthly数据 (68个文件)
- 导入weekly数据 (11个文件)
- 导入daily数据 (693个文件)
- 导入realtime数据 (137个文件)

**任务2.3**: 数据验证
- 检查导入行数
- 检查数据格式
- 检查重复数据
- 生成导入报告

### 阶段3: 增量更新系统 (第3周)

**任务3.1**: 创建增量更新器
- 实现各频率更新逻辑
- 实现数据去重
- 实现错误处理

**任务3.2**: 创建更新调度器
- 配置crontab定时任务
- 实现更新日志
- 实现失败重试

**任务3.3**: 测试更新流程
- 测试各频率更新
- 验证数据正确性
- 优化性能

### 阶段4: 监控与优化 (第4周)

**任务4.1**: 创建监控系统
- 数据更新监控
- 数据质量监控
- 系统性能监控

**任务4.2**: 性能优化
- 批量插入优化
- 索引优化
- 查询优化

**任务4.3**: 文档完善
- 使用文档
- API文档
- 运维文档

## 五、数据更新频率策略

| 频率 | 更新时间 | 数据类型 | 示例 |
|------|---------|---------|------|
| realtime | 每小时 | 实时行情 | stock_zh_a_spot_em |
| daily | 每天17:00 | 日线数据 | stock_zh_a_hist |
| weekly | 每周一08:00 | 周线数据 | stock_zh_a_hist_weekly |
| monthly | 每月1日08:00 | 月线数据 | macro_china_cpi |
| quarterly | 每季度首日 | 季报数据 | stock_financial_report |
| yearly | 每年1月1日 | 年报数据 | stock_financial_report_yearly |
| static | 每月1日 | 静态数据 | stock_info_sh_name_code |

## 六、目录结构

```
db_generator/
├── field_mapper.py              # 字段映射器
├── data_cleaner.py              # 数据清洗器
├── data_importer.py             # 数据导入器
├── incremental_updater.py       # 增量更新器
├── update_scheduler.py          # 更新调度器
├── data_validator.py            # 数据验证器
├── import_manager.py            # 导入管理器（主程序）
├── update_manager.py            # 更新管理器（主程序）
├── config/
│   ├── unified_field_config.json    # 字段映射配置
│   ├── update_schedule.json         # 更新调度配置
│   └── interface_frequency.json     # 接口频率配置
├── logs/
│   ├── import_YYYYMMDD.log         # 导入日志
│   ├── update_YYYYMMDD.log         # 更新日志
│   └── error_YYYYMMDD.log          # 错误日志
└── reports/
    ├── import_report.md            # 导入报告
    ├── update_report.md            # 更新报告
    └── quality_report.md           # 质量报告
```

## 七、配置文件示例

### update_schedule.json
```json
{
  "realtime": {
    "cron": "0 * * * *",
    "description": "每小时更新"
  },
  "daily": {
    "cron": "0 17 * * *",
    "description": "每天17:00更新"
  },
  "weekly": {
    "cron": "0 8 * * 1",
    "description": "每周一08:00更新"
  },
  "monthly": {
    "cron": "0 8 1 * *",
    "description": "每月1日08:00更新"
  },
  "quarterly": {
    "cron": "0 8 1 1,4,7,10 *",
    "description": "每季度首日08:00更新"
  },
  "yearly": {
    "cron": "0 8 1 1 *",
    "description": "每年1月1日08:00更新"
  },
  "static": {
    "cron": "0 8 1 * *",
    "description": "每月1日08:00更新"
  }
}
```

## 八、关键技术点

### 8.1 字段映射
```python
# 示例: 将多种日期字段统一为 date
date_fields = ["日期", "DATE", "TRADE_DATE", "年月", "时间"]
for col in df.columns:
    if col in date_fields:
        df.rename(columns={col: 'date'}, inplace=True)
```

### 8.2 日期标准化
```python
def standardize_date(value):
    """统一日期格式为 YYYY-MM-DD"""
    if pd.isna(value):
        return None
    
    # 处理各种日期格式
    formats = [
        '%Y-%m-%d', '%Y/%m/%d', '%Y%m%d',
        '%Y-%m-%d %H:%M:%S', '%Y/%m/%d %H:%M:%S'
    ]
    
    for fmt in formats:
        try:
            return pd.to_datetime(value, format=fmt).strftime('%Y-%m-%d')
        except:
            continue
    
    return None
```

### 8.3 代码标准化
```python
def standardize_symbol(value, market=None):
    """统一代码格式"""
    if pd.isna(value):
        return None
    
    value = str(value).strip()
    
    # 如果已有市场前缀，直接返回
    if value.startswith(('sh', 'sz', 'bj')):
        return value.lower()
    
    # 根据代码判断市场
    if value.startswith('6'):
        return f'sh{value}'
    elif value.startswith(('0', '3')):
        return f'sz{value}'
    elif value.startswith(('4', '8')):
        return f'bj{value}'
    
    return value
```

### 8.4 增量更新
```python
def incremental_update(table_name, new_data):
    """增量更新数据"""
    # 1. 查询数据库中最新日期
    last_date = con.execute(
        f"SELECT MAX(date) FROM {table_name}"
    ).fetchone()[0]
    
    # 2. 过滤新数据
    if last_date:
        new_data = new_data[new_data['date'] > last_date]
    
    # 3. 插入新数据
    if len(new_data) > 0:
        con.execute(f"INSERT INTO {table_name} SELECT * FROM new_data")
```

## 九、性能优化

1. **批量插入**: 使用事务批量插入，提高性能
2. **并行处理**: 多进程并行导入不同表
3. **索引优化**: 为常用查询字段创建索引
4. **分区表**: 对大表按日期分区
5. **压缩存储**: 使用DuckDB的压缩功能

## 十、监控指标

1. **数据完整性**: 每日数据是否完整
2. **更新及时性**: 数据更新是否及时
3. **数据质量**: 异常值、缺失值比例
4. **系统性能**: 导入速度、查询速度
5. **错误率**: 更新失败率

## 十一、风险与应对

| 风险 | 影响 | 应对措施 |
|------|------|---------|
| 接口变更 | 数据获取失败 | 版本锁定、异常监控 |
| 数据格式变化 | 导入失败 | 格式验证、自动修复 |
| 网络问题 | 更新失败 | 重试机制、离线模式 |
| 磁盘空间不足 | 系统崩溃 | 空间监控、自动清理 |
| 性能瓶颈 | 更新缓慢 | 性能优化、资源扩容 |

## 十二、预期成果

1. **数据标准化**: 所有数据字段格式统一
2. **历史数据导入**: ~1200个数据文件全部导入
3. **自动更新**: 7种频率自动更新
4. **数据质量**: 完整性>99%, 准确性>99.9%
5. **系统稳定性**: 可用性>99.5%

## 十三、时间计划

- **第1周**: 数据标准化模块开发与测试
- **第2周**: 历史数据批量导入
- **第3周**: 增量更新系统开发与测试
- **第4周**: 监控优化与文档完善

**总计**: 4周完成全部开发和部署
