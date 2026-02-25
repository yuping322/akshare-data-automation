# 导入问题修复建议

## 1. 表不存在问题

共 3 个接口

### 修复方案

需要更新 `interface_file_mapping.json` 中的表名，或者重新生成数据库schema。

### 详细列表

| 接口名 | 数据库 | 期望表名 | 建议 |
|--------|--------|----------|------|
| amac_fund_abs | fund_public | amac_fund_abs | 需要创建表 |
| amac_fund_info | fund_public | amac_fund_info | 需要创建表 |
| index_analysis_week_month_sw | index | index_analysis_week_month_sw | 需要创建表 |

## 2. 列不匹配问题

共 2 个接口

### 修复方案

需要调整CSV列或数据库表结构，使其匹配。

### 详细列表

#### bond_cb_index_jsl

- 数据库: bond.bond_cb_index_jsl
- CSV列数: 30
- DB列数: 29
- CSV多出的列: temperature

#### bond_zh_hs_cov_spot

- 数据库: bond.bond_zh_hs_cov_spot
- CSV列数: 15
- DB列数: 1
- CSV多出的列: symbol, name, trade, pricechange, changepercent, buy, sell, settlement, open, high, low, volume, amount, code, ticktime
- DB多出的列: _

## 3. 数据库未知问题

共 13 个接口

### 修复方案

需要根据接口名称判断所属数据库，更新配置。

### 建议映射

| 接口名 | 建议数据库 |
|--------|------------|
| air_city_table | 需要手动判断 |
| air_quality_hebei | 需要手动判断 |
| air_quality_hist | 需要手动判断 |
| air_quality_rank | 需要手动判断 |
| car_sale_rank_gasgoo | 需要手动判断 |
| fx_pair_quote | 需要手动判断 |
| business_value_artist | 需要手动判断 |
| amac_manager_classify_info | 需要手动判断 |
| amac_manager_info | 需要手动判断 |
| movie_boxoffice_cinema_weekly | 需要手动判断 |
| movie_boxoffice_weekly | 需要手动判断 |
| hf_sp_500 | 需要手动判断 |
| hurun_rank | 需要手动判断 |

