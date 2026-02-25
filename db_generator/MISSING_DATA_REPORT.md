# 未导入数据分析报告

生成时间: 2026-02-19

## 📊 总体情况

| 指标 | 数量 | 说明 |
|------|------|------|
| **数据文件总数** | 1,264 | downloaded_data目录中的CSV文件 |
| **配置接口总数** | 980 | interface_file_mapping.json中的接口 |
| **可导入接口数** | 759 | 有数据库且文件存在的接口 |
| **已成功导入** | 702 | 最近一次导入成功的接口 |
| **导入失败** | 31 | 最近一次导入失败的接口 |
| **跳过导入** | 247 | 数据库未知或其他原因跳过 |

---

## ❌ 未导入数据的三大原因

### 1. 数据库未知 (221个接口，22.6%)

这些接口在配置文件中，但数据库字段为"unknown"，导致无法导入。

**按类型分类**:

| 类型 | 数量 | 说明 |
|------|------|------|
| **option** | 48 | 期权数据 |
| **stock** | 40 | 部分股票相关数据 |
| **futures** | 15 | 部分期货数据 |
| **spot** | 15 | 现货数据 |
| **get** | 14 | 各种获取函数 |
| **macro** | 11 | 部分宏观数据 |
| **car** | 9 | 汽车销售数据 |
| **movie** | 8 | 电影票房数据 |
| **energy** | 7 | 能源数据 |
| **crypto** | 3 | 加密货币数据 |
| **其他** | 51 | 空气质量、外汇、视频等 |

**示例接口**:
- `option_margin` - 期权保证金
- `stock_board_industry_name_ths` - 同花顺行业板块名称
- `get_us_stock_name` - 美股名称
- `car_cpca_data` - 汽车销售数据
- `movie_boxoffice_daily` - 电影票房数据
- `crypto_bitcoin_hold_report` - 比特币持仓报告

**解决方案**:
1. **创建新数据库**: 为option、crypto、energy等创建专门的数据库
2. **映射到现有数据库**: 将部分接口映射到现有数据库
   - stock相关的40个接口 → stock数据库
   - futures相关的15个接口 → futures数据库
   - macro相关的11个接口 → macro数据库
3. **忽略不需要的数据**: 如car、movie、air_quality等非金融数据

---

### 2. 文件存在但未配置 (284个文件，22.5%)

这些CSV文件存在于downloaded_data目录，但配置文件中没有对应的接口定义。

**按频率分类**:

| 频率 | 文件数 | 配置数 | 差异 |
|------|--------|--------|------|
| **static** | 290 | 110 | +180 |
| **daily** | 691 | 671 | +20 |
| **weekly** | 9 | 5 | +4 |
| **monthly** | 66 | 23 | +43 |
| **quarterly** | 36 | 7 | +29 |
| **yearly** | 37 | 29 | +8 |
| **realtime** | 135 | 135 | 0 |

**示例文件**:
- `daily/business_value_artist.csv` - 艺人商业价值
- `daily/stock_hk_profit_forecast_et.csv` - 港股盈利预测
- `daily/option_commodity_contract_sina.csv` - 商品期权合约
- `daily/futures_delivery_match_czce.csv` - 期货交割配对
- `static/` 目录下有180个文件未配置

**解决方案**:
1. **自动生成配置**: 扫描这284个文件，自动生成配置条目
2. **手动审核**: 检查这些文件是否需要导入
3. **更新配置文件**: 将需要的文件添加到interface_file_mapping.json

---

### 3. 导入失败 (31个接口)

这些接口有配置、有文件、有数据库，但导入时失败了。

**失败原因**:
- 列名不匹配
- 数据类型问题
- 特殊字符处理
- 表结构问题

**解决方案**: 已有修复程序 `fix_failed_imports.py`，需要进一步调试

---

## ✅ 已成功导入的数据

| 数据库 | 表数 | 数据行数 | 说明 |
|--------|------|----------|------|
| **stock** | 293/352 | 1,190,999 | 股票数据，最大数据集 |
| **macro** | 195/214 | 218,821 | 宏观数据，几乎完整 |
| **fund_public** | 61/66 | 188,643 | 公募基金数据 |
| **fund_private** | 6/14 | 254,134 | 私募基金数据 |
| **index** | 82/87 | 100,168 | 指数数据 |
| **bond** | 33/39 | 45,654 | 债券数据 |
| **futures** | 30/49 | 26,747 | 期货数据 |
| **qdii** | 2/3 | 40 | QDII数据 |
| **总计** | **702/824** | **2,025,206** | 202万行数据 |

---

## 📈 数据覆盖率分析

### 当前状态

```
总文件数: 1,264
├─ 已导入: 702 (55.5%)
├─ 导入失败: 31 (2.5%)
├─ 数据库未知: 221 (17.5%)
└─ 未配置: 284 (22.5%)
    └─ 配置缺失: 26 (2.0%)
```

### 潜在可导入数据

如果解决上述问题，理论上可以导入:
- **当前**: 702个接口，202万行数据
- **修复失败**: +31个接口
- **配置unknown**: +221个接口（需要创建数据库或映射）
- **添加配置**: +284个文件（需要审核和配置）
- **理论最大**: 1,238个接口（702+31+221+284）

---

## 🎯 行动计划

### 优先级1: 修复31个失败的导入 ⭐⭐⭐

**目标**: 将成功率从92.4%提升到96.5%

**方法**:
```bash
# 查看失败详情
grep "❌ 导入失败" db_generator/import_final_log.txt

# 运行修复程序
python3 db_generator/fix_failed_imports.py
```

**预期收益**: +31个接口，约10-20万行数据

---

### 优先级2: 处理221个unknown数据库接口 ⭐⭐

**目标**: 将这些接口映射到合适的数据库

**方法**:

1. **创建新数据库** (推荐):
   ```python
   # 创建option数据库 (48个接口)
   # 创建crypto数据库 (3个接口)
   # 创建energy数据库 (7个接口)
   ```

2. **映射到现有数据库**:
   ```python
   # stock相关的40个接口 → stock数据库
   # futures相关的15个接口 → futures数据库
   # macro相关的11个接口 → macro数据库
   ```

3. **忽略非金融数据**:
   - car (9个)
   - movie (8个)
   - air_quality (4个)
   - video (2个)

**预期收益**: +150-200个接口（排除非金融数据）

---

### 优先级3: 配置284个未配置文件 ⭐

**目标**: 将这些文件添加到配置中

**方法**:
```bash
# 创建自动配置生成程序
python3 db_generator/generate_missing_config.py

# 审核生成的配置
# 更新interface_file_mapping.json
```

**预期收益**: +100-200个接口（需要审核哪些是有用的）

---

## 📋 详细数据

### Unknown数据库接口完整列表

**Option相关 (48个)**:
- option_margin
- option_comm_symbol
- option_sse_list_sina
- option_cffex_sz50_list_sina
- option_contract_info_ctp
- option_finance_board
- option_cffex_zz1000_list_sina
- option_cffex_hs300_list_sina
- option_comm_info
- ... (共48个)

**Stock相关 (40个)**:
- stock_board_industry_name_ths
- stock_js_weibo_report
- stock_financial_benefit_ths
- stock_info_cjzc_em
- stock_js_weibo_nlp_time
- stock_info_global_em
- stock_info_global_futu
- stock_info_global_sina
- stock_financial_cash_ths
- ... (共40个)

**其他类型**: 见 `db_generator/reports/missing_data_analysis.json`

---

## 🔍 根本原因分析

### 为什么会有这么多数据未导入？

1. **配置文件不完整**:
   - 原始配置只有31个接口
   - 后来自动生成了980个接口
   - 但仍有284个文件未配置

2. **数据库分类不完整**:
   - 只定义了8个数据库
   - 但akshare提供的数据类型更多（期权、加密货币、能源等）
   - 221个接口无法分类

3. **数据源持续更新**:
   - akshare不断添加新接口
   - 配置文件没有同步更新
   - 导致新数据无法导入

---

## 💡 建议

### 短期 (1-2天)

1. ✅ 修复31个失败的导入
2. ✅ 将stock/futures/macro相关的unknown接口映射到现有数据库
3. ✅ 创建option数据库，导入48个期权接口

### 中期 (1周)

1. 审核284个未配置文件，添加有用的到配置
2. 创建crypto、energy等新数据库（如需要）
3. 建立自动化配置更新机制

### 长期 (持续)

1. 定期同步akshare的新接口
2. 自动检测新增的CSV文件
3. 自动生成配置并提示审核

---

## 📊 数据质量评估

### 当前数据质量: ⭐⭐⭐⭐ (4/5星)

**优点**:
- ✅ 核心金融数据完整（股票、宏观、基金、债券、期货）
- ✅ 数据量充足（202万行）
- ✅ 数据结构清晰
- ✅ 导入速度快

**不足**:
- ❌ 期权数据缺失
- ❌ 部分股票数据未导入
- ❌ 配置文件不完整

**改进后预期**: ⭐⭐⭐⭐⭐ (5/5星)
- 修复失败 + 配置unknown + 添加新配置
- 预计可达到 900+ 个接口，300+ 万行数据

---

## 📁 相关文件

- **分析报告**: `db_generator/reports/missing_data_analysis.json`
- **配置文件**: `db_generator/config/interface_file_mapping.json`
- **导入日志**: `db_generator/import_final_log.txt`
- **数据库状态**: `db_generator/reports/database_status_20260219_225939.json`

---

**报告生成**: 2026-02-19  
**数据来源**: /Users/yuping/Downloads/akshare/akshare_analysis_tools/data_downloader/downloaded_data  
**分析工具**: db_generator/analyze_missing_data.py
