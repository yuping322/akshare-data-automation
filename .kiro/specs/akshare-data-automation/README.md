# AKShare数据获取与自动化更新系统 - Spec文档

## 📋 文档概览

本规格说明（Spec）为AKShare数据获取与自动化更新系统提供完整的需求、设计和任务规划。

### 文档列表

1. **[requirements.md](requirements.md)** - 需求文档
2. **[design.md](design.md)** - 设计文档  
3. **[tasks.md](tasks.md)** - 任务列表
4. **[OPTIMIZATION.md](OPTIMIZATION.md)** - 性能优化方案 ⭐
5. **[FIELD_POLICY.md](FIELD_POLICY.md)** - 字段处理策略 ⭐ 新增

---

## 📄 需求文档 (requirements.md)

### 核心内容

**项目目标**:
- 从AKShare API自动获取金融数据
- 将数据标准化并导入到DuckDB数据库
- 实现自动化定期更新机制
- 提供完整的监控和验证功能

**数据规模**:
- 接口总数: 851个（data_config中定义）
- 可导入: 760个（排除unknown数据库）
- 已导入: 702个（92.4%成功率）
- 数据行数: 2,025,206行（202万行）

**4个核心用户故事**:
1. **数据获取** - 从AKShare API获取最新金融数据
2. **数据导入** - 将CSV数据导入到DuckDB数据库（保持原始字段名）
3. **自动化更新** - 系统自动定期更新数据
4. **监控和验证** - 监控数据获取和导入状态

**4个功能模块**:
1. 数据获取模块 (akshare_data_fetcher.py)
2. 数据导入模块 (import_manager.py)
3. 数据验证和导入模块 (data_importer.py)
4. 自动更新模块 (auto_updater.py)

**验收标准**:
- ✅ 数据获取程序可以正常运行
- ✅ 数据导入程序可以正常运行
- ✅ 自动更新程序可以正常运行
- ⏳ static数据全部获取并导入（90%+成功率）
- ⏳ daily数据全部获取并导入（90%+成功率）
- ⏳ 自动化更新配置完成

---

## 🚀 性能优化方案 (OPTIMIZATION.md)

### 核心优化

参考 `code/duckdb_update.py` 的实现，提出三大优化方案：

**方案1: 按数据库并行执行（推荐）⭐⭐⭐⭐⭐**
- 8个crontab任务同时运行
- 总耗时从2-4小时缩短到30-60分钟
- 性能提升4-8倍

**方案2: 进程内并行（multiprocessing）⭐⭐⭐⭐**
- 使用Python多进程
- 单个crontab任务
- 性能提升4-8倍

**方案3: 线程内并行（threading）⭐⭐⭐**
- 使用Python多线程
- 适合IO密集型任务
- 性能提升2-4倍

### 性能对比

```
串行执行（当前）:
stock(352) → macro(214) → ... → qdii(3)
总耗时 = 2-4小时

并行执行（推荐）:
stock(352)  ┐
macro(214)  ├─ 同时执行
fund_pub(66)├─ 
...         ┘
总耗时 = 30-60分钟（提升4-8倍）
```

### 实施步骤

1. **修改程序**: 添加 `--database` 参数
2. **配置crontab**: 8个并行任务
3. **测试验证**: 监控性能和资源
4. **增量优化**: 实现智能增量更新

详见 [OPTIMIZATION.md](OPTIMIZATION.md)

---

## 🏗️ 设计文档 (design.md)

### 系统架构

```
Auto Updater (调度器)
    ↓
    ├─→ Data Fetcher (数据获取器)
    │   └─→ AKShare API
    │
    └─→ Import Manager (导入管理器)
        ├─→ Field Mapper (字段映射器)
        ├─→ Data Cleaner (数据清洗器)
        └─→ Data Importer (数据导入器)
            └─→ DuckDB (8个数据库)
```

### 核心设计

**数据获取器**:
- 支持全量/增量/单个接口获取
- API限流保护（0.5秒延迟）
- 错误处理和重试机制
- 统计和报告生成

**数据导入器**:
- 保持原始字段名（与AKShare接口完全一致）
- 基本数据验证（类型检查、空值处理）
- 批量插入（提高性能）
- 事务管理（保证一致性）

**自动更新器**:
- 智能调度（按频率判断是否需要更新）
- 状态持久化（记录上次更新时间）
- 一次性运行模式
- 守护进程模式

**更新频率**:
- daily: 每天更新一次
- weekly: 每周更新一次
- monthly: 每月更新一次
- static: 每月更新一次

### 接口设计

**命令行接口**:
```bash
# 数据获取
python3 db_generator/akshare_data_fetcher.py --frequency daily

# 数据导入
python3 db_generator/import_manager.py --mode daily --force

# 自动更新
python3 db_generator/auto_updater.py --run-once --frequency daily
```

**部署方案**:
- Crontab定时任务（推荐）
- 守护进程模式（可选）

---

## ✅ 任务列表 (tasks.md)

### 任务统计

**总任务数**: 107个
**已完成**: 46个（43%）
**待完成**: 61个

### 任务分类

| 阶段 | 任务数 | 预计时间 | 状态 |
|------|--------|----------|------|
| 核心开发 | 38 | 已完成 | ✅ |
| 测试验证 | 9 | 2-3小时 | ⏳ |
| 数据获取 | 15 | 4-6小时 | ⏳ |
| 自动化配置 | 8 | 1小时 | ⏳ |
| 监控维护 | 6 | 2小时 | ⏳ |
| 文档培训 | 8 | 已完成 | ✅ |
| 优化增强 | 15 | 可选 | - |
| 验收交付 | 8 | 1小时 | ⏳ |

### 优先级任务

**P0 - 必须完成（本周）**:
- [ ] 修复失败的导入（31个接口）
- [ ] 获取static数据（110个接口）
- [ ] 获取daily数据（671个接口）
- [ ] 配置crontab自动更新

**P1 - 应该完成（本月）**:
- [ ] 获取其他频率数据（weekly、monthly）
- [ ] 配置日志监控
- [ ] 配置数据验证

**P2 - 可以完成（未来）**:
- [ ] 性能优化（并行获取）
- [ ] 功能增强（Web界面、告警）
- [ ] 处理unknown数据库接口

---

## 🚀 快速开始

### 1. 查看需求
```bash
# 阅读需求文档，了解系统目标和功能
cat .kiro/specs/akshare-data-automation/requirements.md
```

### 2. 理解设计
```bash
# 阅读设计文档，了解系统架构和实现方案
cat .kiro/specs/akshare-data-automation/design.md
```

### 3. 执行任务
```bash
# 打开任务列表，按优先级执行任务
cat .kiro/specs/akshare-data-automation/tasks.md
```

### 4. 测试系统
```bash
# 测试完整流程
python3 db_generator/test_complete_flow.py
```

### 5. 开始获取数据
```bash
# 获取static数据（110个接口）
python3 db_generator/akshare_data_fetcher.py --frequency static --force
python3 db_generator/import_manager.py --mode static --force

# 获取daily数据（671个接口）
python3 db_generator/akshare_data_fetcher.py --frequency daily
python3 db_generator/import_manager.py --mode daily --force
```

### 6. 配置自动更新
```bash
# 编辑crontab
crontab -e

# 添加定时任务（每天凌晨2点更新daily数据）
0 2 * * * cd /Users/yuping/Downloads/ossdata && python3 db_generator/auto_updater.py --run-once --frequency daily >> /Users/yuping/Downloads/ossdata/db_generator/logs/cron.log 2>&1
```

---

## 📊 当前状态

### 已完成的工作 ✅

1. **核心程序开发**（38个任务）
   - ✅ 数据获取程序 (akshare_data_fetcher.py)
   - ✅ 自动更新程序 (auto_updater.py)
   - ✅ 导入管理器 (import_manager.py)
   - ✅ 字段映射器 (field_mapper.py)
   - ✅ 数据清洗器 (data_cleaner.py)
   - ✅ 数据导入器 (data_importer.py)

2. **文档编写**（8个任务）
   - ✅ 需求文档 (requirements.md)
   - ✅ 设计文档 (design.md)
   - ✅ 任务列表 (tasks.md)
   - ✅ 快速开始指南 (QUICKSTART_COMPLETE.md)
   - ✅ 完整解决方案 (COMPLETE_SOLUTION.md)
   - ✅ 实施报告 (IMPLEMENTATION_COMPLETE.md)

3. **测试验证**
   - ✅ 单个接口测试通过
   - ✅ 已导入702个接口（92.4%成功率）
   - ✅ 数据量：2,025,206行（202万行）

### 待完成的工作 ⏳

1. **修复失败的导入**（31个接口）
2. **获取static数据**（110个接口）
3. **获取daily数据**（671个接口）
4. **配置自动化更新**（crontab或守护进程）
5. **配置监控和验证**

---

## 📚 相关文档

### Spec文档（本目录）
- [requirements.md](requirements.md) - 需求文档
- [design.md](design.md) - 设计文档
- [tasks.md](tasks.md) - 任务列表

### 实施文档（db_generator目录）
- [QUICKSTART_COMPLETE.md](../../../db_generator/QUICKSTART_COMPLETE.md) - 快速开始指南
- [COMPLETE_SOLUTION.md](../../../db_generator/COMPLETE_SOLUTION.md) - 完整解决方案
- [IMPLEMENTATION_COMPLETE.md](../../../db_generator/IMPLEMENTATION_COMPLETE.md) - 实施完成报告
- [MISSING_DATA_REPORT.md](../../../db_generator/MISSING_DATA_REPORT.md) - 未导入数据分析

### 程序文件（db_generator目录）
- akshare_data_fetcher.py - 数据获取程序
- auto_updater.py - 自动更新程序
- import_manager.py - 导入管理器
- data_importer.py - 数据导入器
- field_mapper.py - 字段映射器
- data_cleaner.py - 数据清洗器

---

## 🎯 下一步行动

### 立即执行（今天）

1. **测试完整流程**
   ```bash
   python3 db_generator/test_complete_flow.py
   ```

2. **获取static数据**（预计15-30分钟）
   ```bash
   python3 db_generator/akshare_data_fetcher.py --frequency static --force
   python3 db_generator/import_manager.py --mode static --force
   python3 db_generator/verify_import.py
   ```

### 短期执行（本周）

3. **获取daily数据**（预计2-4小时）
   ```bash
   python3 db_generator/akshare_data_fetcher.py --frequency daily
   python3 db_generator/import_manager.py --mode daily --force
   python3 db_generator/verify_import.py
   ```

4. **配置自动化更新**（预计10分钟）
   ```bash
   crontab -e
   # 添加定时任务
   ```

### 中期执行（本月）

5. **获取其他频率数据**（预计1-2小时）
6. **监控和优化**

---

## 💡 提示

- 所有spec文档都是中文的，便于阅读和理解
- 任务列表提供了清晰的执行路径和优先级
- 设计文档提供了详细的技术实现方案
- 需求文档提供了完整的功能和验收标准

**现在可以开始执行任务了！** 打开 [tasks.md](tasks.md) 查看详细的任务列表。

---

**创建时间**: 2026-02-20  
**文档版本**: 1.0  
**状态**: ✅ Spec完成，准备执行
