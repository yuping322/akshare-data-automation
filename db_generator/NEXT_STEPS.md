# 下一步工作指南

## 当前状态

✅ **已完成的工作**:
1. 数据库结构生成 - 8个数据库，847张表
2. 字段映射器 - 156个字段映射规则
3. 数据清洗器 - 日期、代码、数值标准化
4. 完整方案文档

📊 **现有资源**:
- 已下载数据: ~1200个文件
- 配置文件: unified_field_config.json
- 接口定义: 850个接口
- 下载代码: bulk_downloader.py等

## 立即可以开始的工作

### 选项1: 快速验证（推荐先做）

**目标**: 验证整个流程可行性

**步骤**:
1. 选择10个代表性接口
2. 手动导入测试数据
3. 验证字段映射和数据清洗
4. 确认数据库写入正确

**命令**:
```bash
# 测试字段映射
python3 db_generator/field_mapper.py

# 测试数据清洗
python3 db_generator/data_cleaner.py

# 查看已下载的数据
ls -lh /Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data/daily/ | head -20
```

**预计时间**: 2-3小时

### 选项2: 开发数据导入器

**目标**: 实现批量数据导入

**步骤**:
1. 创建 `data_importer.py`
2. 实现CSV读取和处理
3. 实现批量导入逻辑
4. 测试导入功能

**关键代码框架**:
```python
class DataImporter:
    def __init__(self):
        self.field_mapper = FieldMapper()
        self.data_cleaner = DataCleaner()
    
    def import_csv_file(self, csv_path, interface_name):
        """导入单个CSV文件"""
        # 1. 读取CSV
        df = pd.read_csv(csv_path)
        
        # 2. 字段映射
        df = self.field_mapper.map_columns(df, interface_name)
        
        # 3. 获取字段类型
        field_types = {}
        for col in df.columns:
            field_types[col] = self.field_mapper.get_field_type(col)
        
        # 4. 数据清洗
        df = self.data_cleaner.clean_dataframe(df, field_types)
        
        # 5. 导入数据库
        self._import_to_db(df, interface_name)
```

**预计时间**: 1天

### 选项3: 创建接口配置文件

**目标**: 建立接口到数据库表的映射

**步骤**:
1. 分析已下载数据的文件名
2. 匹配到接口定义
3. 确定目标数据库和表
4. 生成配置文件

**配置文件格式**:
```json
{
  "stock_zh_a_spot_em": {
    "frequency": "realtime",
    "database": "stock",
    "table": "stock_zh_a_spot_em",
    "data_file": "daily/stock_zh_a_spot_em.csv",
    "update_schedule": "0 * * * *"
  }
}
```

**预计时间**: 半天

## 推荐的工作顺序

### 第1步: 快速验证（今天）
```bash
# 1. 测试现有模块
python3 db_generator/field_mapper.py
python3 db_generator/data_cleaner.py

# 2. 查看已下载数据
ls /Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data/daily/ | head -10

# 3. 选择一个文件手动测试
# 例如: stock_zh_a_spot_em.csv
```

### 第2步: 创建接口映射（明天上午）
```bash
# 创建配置文件
vim db_generator/config/interface_database_mapping.json

# 或者写脚本自动生成
python3 db_generator/generate_interface_mapping.py
```

### 第3步: 开发导入器（明天下午）
```bash
# 创建导入器
vim db_generator/data_importer.py

# 测试导入
python3 db_generator/data_importer.py --test
```

### 第4步: 批量导入（后天）
```bash
# 按频率导入
python3 db_generator/import_manager.py --frequency static
python3 db_generator/import_manager.py --frequency daily
# ...
```

## 需要的辅助脚本

### 1. 数据文件分析脚本
```python
# analyze_downloaded_data.py
"""分析已下载数据，生成接口映射"""

import os
import json
from pathlib import Path

data_dir = Path("/Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data")

mapping = {}
for freq_dir in data_dir.iterdir():
    if freq_dir.is_dir():
        frequency = freq_dir.name
        for csv_file in freq_dir.glob("*.csv"):
            interface_name = csv_file.stem
            mapping[interface_name] = {
                "frequency": frequency,
                "file_path": str(csv_file),
                "file_size": csv_file.stat().st_size
            }

print(json.dumps(mapping, indent=2, ensure_ascii=False))
```

### 2. 接口数据库映射生成脚本
```python
# generate_interface_mapping.py
"""根据接口名称生成数据库映射"""

# 规则:
# stock_* -> stock.duckdb
# index_* -> index.duckdb
# fund_* -> fund_public.duckdb 或 fund_private.duckdb
# bond_* -> bond.duckdb
# futures_* -> futures.duckdb
# macro_* -> macro.duckdb
```

### 3. 快速测试脚本
```python
# quick_test.py
"""快速测试导入流程"""

from field_mapper import FieldMapper
from data_cleaner import DataCleaner
import pandas as pd

# 读取一个测试文件
df = pd.read_csv("test_data.csv")

# 字段映射
mapper = FieldMapper()
df = mapper.map_columns(df, "test_interface")

# 数据清洗
cleaner = DataCleaner()
field_types = {col: mapper.get_field_type(col) for col in df.columns}
df = cleaner.clean_dataframe(df, field_types)

print(df.head())
```

## 常见问题

### Q1: 如何确定接口对应哪个数据库？
**A**: 根据接口名称前缀判断:
- `stock_*` -> stock.duckdb
- `index_*` -> index.duckdb
- `fund_*` -> fund_public.duckdb
- `bond_*` -> bond.duckdb
- `futures_*` -> futures.duckdb
- `macro_*` -> macro.duckdb

### Q2: 如何处理字段名不在映射表中的情况？
**A**: 保持原字段名，记录到日志中，后续手动添加映射规则

### Q3: 如何处理数据格式错误？
**A**: 
1. 记录错误到日志
2. 尝试自动修复
3. 修复失败则跳过该行
4. 生成错误报告

### Q4: 如何避免重复导入？
**A**: 
1. 检查表中是否已有数据
2. 基于日期+代码去重
3. 记录导入状态

## 参考文档

1. **方案文档**: `DATA_STANDARDIZATION_PLAN.md` - 完整技术方案
2. **实施计划**: `IMPLEMENTATION_PLAN.md` - 详细实施步骤
3. **快速参考**: `QUICK_REFERENCE.md` - 常用命令
4. **项目总结**: `SUMMARY.md` - 项目概况

## 联系与支持

如遇到问题:
1. 查看日志文件
2. 检查配置文件
3. 运行测试脚本
4. 查看文档

## 预期成果

完成后将实现:
- ✅ 1200+个数据文件全部导入
- ✅ 数据格式完全统一
- ✅ 自动增量更新
- ✅ 数据质量监控
- ✅ 完整的运维文档

**开始时间**: 现在  
**预计完成**: 10天  
**当前进度**: 30%（基础设施已完成）
