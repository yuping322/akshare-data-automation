# 数据导入情况分析报告

生成时间: 2026-02-19 22:36

## 核心发现

你说得对！我们只导入了很少的数据。实际情况是：

### 总体统计

| 指标 | 数量 | 百分比 |
|------|------|--------|
| **配置文件定义接口总数** | **852个** | 100% |
| **数据库表总数** | **847张** | 99.4% |
| **有数据的表** | **19张** | **2.2%** ⚠️ |
| **空表** | **828张** | **97.8%** ⚠️ |
| **有CSV文件的接口** | **760个** | **89.2%** ✅ |
| **无CSV文件的接口** | **92个** | 10.8% |

### 关键问题

**只有19张表有数据，但有760个CSV文件可以导入！**

这意味着：
- 我们只导入了 19/760 = 2.5% 的可用数据
- 还有 741 个接口的CSV文件等待导入
- 数据库表结构已经创建好了，只是没有数据

---

## 按数据库详细分析

### 1. stock (股票数据)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 368 |
| 数据库表数 | 367 |
| 有数据表数 | **0** ⚠️ |
| 空表数 | 367 |
| 有CSV文件 | **327** ✅ |
| 无CSV文件 | 40 |

**状态**: 完全没有导入！327个CSV文件等待导入

**示例接口**:
- stock_zh_a_spot_em: 5,810行
- stock_zh_a_hist: 8,339行
- stock_zh_a_daily: 2,178行
- stock_sh_a_spot_em: 2,444行
- stock_sz_a_spot_em: 3,063行

---

### 2. index (指数数据)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 87 |
| 数据库表数 | 87 |
| 有数据表数 | **2** |
| 空表数 | 85 |
| 有CSV文件 | **80** ✅ |
| 无CSV文件 | 5 |

**状态**: 只导入了2个接口，还有80个CSV文件等待导入

**已导入**:
- drewry_wci_index: 512行 ✅
- index_analysis_weekly_sw: 9行 ✅

**待导入示例**:
- stock_zh_index_spot_em: 268行
- stock_zh_index_daily: 3,423行
- index_global_hist_em: 10,277行
- index_us_stock_sina: 5,568行

---

### 3. fund_public (公募基金)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 73 |
| 数据库表数 | 73 |
| 有数据表数 | **0** ⚠️ |
| 空表数 | 73 |
| 有CSV文件 | **68** ✅ |
| 无CSV文件 | 5 |

**状态**: 完全没有导入！68个CSV文件等待导入

**待导入示例**:
- fund_name_em: 26,148行
- fund_purchase_em: 25,852行
- fund_open_fund_daily_em: 22,878行
- fund_etf_spot_em: 1,383行

---

### 4. fund_private (私募基金)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 14 |
| 数据库表数 | 14 |
| 有数据表数 | **4** ✅ |
| 空表数 | 10 |
| 有CSV文件 | **2** |
| 无CSV文件 | 8 |

**状态**: 导入了4个接口，还有2个CSV文件等待导入

**已导入**:
- amac_fund_info: 200,000行 ✅
- amac_manager_classify_info: 19,137行 ✅
- amac_manager_info: 19,137行 ✅
- amac_fund_abs: 11,020行 ✅

**待导入**:
- amac_member_info: 4,670行
- amac_person_fund_org_list: 150行

---

### 5. bond (债券数据)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 40 |
| 数据库表数 | 39 |
| 有数据表数 | **9** ✅ |
| 空表数 | 30 |
| 有CSV文件 | **26** ✅ |
| 无CSV文件 | 5 |

**状态**: 导入了9个接口，还有26个CSV文件等待导入

**已导入**:
- bond_composite_index_cbond: 6,033行 ✅
- bond_new_composite_index_cbond: 6,033行 ✅
- bond_zh_hs_cov_spot: 389行 ✅
- bond_cb_index_jsl: 250行 ✅
- 等等...

**待导入示例**:
- bond_china_yield: 738行
- bond_zh_hs_daily: 4,806行
- bond_zh_cov_info_ths: 910行
- bond_buy_back_hist_em: 4,783行

---

### 6. futures (期货数据)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 52 |
| 数据库表数 | 50 |
| 有数据表数 | **0** ⚠️ |
| 空表数 | 50 |
| 有CSV文件 | **33** ✅ |
| 无CSV文件 | 17 |

**状态**: 完全没有导入！33个CSV文件等待导入

**待导入示例**:
- futures_fees_info: 864行
- futures_comm_info: 827行
- futures_zh_daily_sina: 4,103行
- futures_hist_em: 2,902行

---

### 7. macro (宏观数据)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 215 |
| 数据库表数 | 214 |
| 有数据表数 | **4** |
| 空表数 | 210 |
| 有CSV文件 | **201** ✅ |
| 无CSV文件 | 9 |

**状态**: 只导入了4个接口，还有201个CSV文件等待导入

**已导入**:
- macro_usa_rig_count: 1,896行 ✅
- macro_canada_cpi_yearly: 217行 ✅
- macro_canada_core_cpi_yearly: 216行 ✅
- macro_australia_cpi_yearly: 73行 ✅

**待导入示例**:
- macro_china_lpr: 1,568行
- macro_china_urban_unemployment: 648行
- macro_china_trade_balance: 565行
- macro_china_exports_yoy: 542行

---

### 8. qdii (QDII数据)

| 指标 | 数量 |
|------|------|
| 配置接口数 | 3 |
| 数据库表数 | 3 |
| 有数据表数 | **0** ⚠️ |
| 空表数 | 3 |
| 有CSV文件 | **2** ✅ |
| 无CSV文件 | 1 |

**状态**: 完全没有导入！2个CSV文件等待导入

**待导入**:
- qdii_e_index_jsl: 20行
- qdii_a_index_jsl: 20行

---

## 问题原因分析

### 为什么只导入了19个接口？

查看 `config/interface_file_mapping.json`，我们发现：

**该配置文件只包含31个接口！**

```json
{
  "air_city_table": {...},
  "amac_fund_abs": {...},
  "bond_composite_index_cbond": {...},
  ...
  // 总共只有31个接口
}
```

而实际上：
- 配置文件定义了 **852个接口**
- 有CSV文件的接口有 **760个**
- 但 `interface_file_mapping.json` 只配置了 **31个**

### 根本原因

`interface_file_mapping.json` 是手动创建的测试配置，只包含了少量接口用于测试导入功能。

---

## 解决方案

### 方案1: 自动生成完整的 interface_file_mapping.json

创建一个程序，扫描所有CSV文件，自动生成完整的映射配置：

```python
# 伪代码
for each csv_file in downloaded_data:
    interface_name = csv_file.stem
    frequency = csv_file.parent.name
    database = determine_database_from_config(interface_name)
    
    add_to_mapping({
        "interface_name": interface_name,
        "frequency": frequency,
        "database": database,
        "table": interface_name,
        "file_path": csv_file.relative_path
    })
```

### 方案2: 修改导入器，直接从CSV文件扫描

不依赖 `interface_file_mapping.json`，直接：
1. 扫描 `downloaded_data` 目录下的所有CSV文件
2. 根据文件名从配置文件中查找对应的数据库
3. 直接导入

### 方案3: 批量生成映射配置（推荐）

1. 解析所有 `data_config/*.md.txt` 文件，提取接口定义
2. 扫描 `downloaded_data` 目录，匹配CSV文件
3. 自动生成完整的 `interface_file_mapping.json`
4. 运行全量导入

---

## 下一步行动

### 立即执行

1. **创建自动映射生成器**
   - 扫描所有CSV文件
   - 匹配配置文件中的接口定义
   - 生成完整的 `interface_file_mapping.json`

2. **执行全量导入**
   - 使用新生成的映射配置
   - 导入所有760个有CSV文件的接口

3. **验证导入结果**
   - 检查数据完整性
   - 对比CSV行数和数据库行数

### 预期结果

完成后应该有：
- **760张表有数据**（而不是现在的19张）
- **数据覆盖率**: 89.2%（760/852）
- **总数据量**: 预计数百万行

---

## 总结

你的观察完全正确！我们确实只导入了很少的数据：

- ❌ 当前: 19张表有数据（2.2%）
- ✅ 应该: 760张表有数据（89.2%）
- 📊 差距: 741个接口未导入

问题的根源是 `interface_file_mapping.json` 只是一个测试配置，包含31个接口。我们需要生成完整的映射配置，然后执行全量导入。

**下一步**: 创建自动映射生成器，生成完整配置，然后导入所有数据！
