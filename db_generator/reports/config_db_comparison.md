# 配置文件与数据库对比报告

生成时间: 2026-02-19 22:36:08

## 总体汇总

- 配置文件定义接口总数: 852
- 数据库表总数: 847
- 有数据的表: 19
- 空表: 828
- 有CSV文件的接口: 760
- 无CSV文件的接口: 92

## 按数据库详细信息

### stock

- 配置接口数: 368
- 数据库表数: 367
- 有数据表数: 0
- 空表数: 367

#### 状态分布

| 状态 | 数量 |
|------|------|
| 空表且无CSV | 40 |
| 空表但有CSV | 327 |
| 表不存在 | 1 |

#### 需要导入的接口 (327个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| stock_sse_summary | 8 | stock_sse_summary.csv |
| stock_szse_summary | 14 | stock_szse_summary.csv |
| stock_szse_area_summary | 34 | stock_szse_area_summary.csv |
| stock_szse_sector_summary | 20 | stock_szse_sector_summary.csv |
| stock_sse_deal_daily | 8 | stock_sse_deal_daily.csv |
| stock_individual_info_em | 9 | stock_individual_info_em.csv |
| stock_bid_ask_em | 36 | stock_bid_ask_em.csv |
| stock_zh_a_spot_em | 5810 | stock_zh_a_spot_em.csv |
| stock_sh_a_spot_em | 2444 | stock_sh_a_spot_em.csv |
| stock_sz_a_spot_em | 3063 | stock_sz_a_spot_em.csv |
| stock_bj_a_spot_em | 303 | stock_bj_a_spot_em.csv |
| stock_new_a_spot_em | 88 | stock_new_a_spot_em.csv |
| stock_cy_a_spot_em | 1431 | stock_cy_a_spot_em.csv |
| stock_kc_a_spot_em | 606 | stock_kc_a_spot_em.csv |
| stock_zh_ab_comparison_em | 72 | stock_zh_ab_comparison_em.csv |
| stock_zh_a_spot | 5482 | stock_zh_a_spot.csv |
| stock_zh_a_hist | 8339 | stock_zh_a_hist.csv |
| stock_zh_a_daily | 2178 | stock_zh_a_daily.csv |
| stock_zh_a_hist_tx | 8350 | stock_zh_a_hist_tx.csv |
| stock_zh_a_minute | 1970 | stock_zh_a_minute.csv |

... 还有 307 个接口

### qdii

- 配置接口数: 3
- 数据库表数: 3
- 有数据表数: 0
- 空表数: 3

#### 状态分布

| 状态 | 数量 |
|------|------|
| 空表且无CSV | 1 |
| 空表但有CSV | 2 |

#### 需要导入的接口 (2个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| qdii_e_index_jsl | 20 | qdii_e_index_jsl.csv |
| qdii_a_index_jsl | 20 | qdii_a_index_jsl.csv |

### bond

- 配置接口数: 40
- 数据库表数: 39
- 有数据表数: 9
- 空表数: 30

#### 状态分布

| 状态 | 数量 |
|------|------|
| 已导入且匹配 | 9 |
| 空表且无CSV | 5 |
| 空表但有CSV | 26 |

#### 需要导入的接口 (26个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| bond_info_cm | 3 | bond_info_cm.csv |
| bond_cash_summary_sse | 10 | bond_cash_summary_sse.csv |
| bond_debt_nafmii | 50 | bond_debt_nafmii.csv |
| bond_china_yield | 738 | bond_china_yield.csv |
| bond_zh_hs_daily | 4806 | bond_zh_hs_daily.csv |
| bond_cb_profile_sina | 25 | bond_cb_profile_sina.csv |
| bond_cb_summary_sina | 15 | bond_cb_summary_sina.csv |
| bond_zh_hs_cov_daily | 4806 | bond_zh_hs_cov_daily.csv |
| bond_zh_cov | 1003 | bond_zh_cov.csv |
| bond_zh_cov_info | 1 | bond_zh_cov_info.csv |
| bond_zh_cov_info_ths | 910 | bond_zh_cov_info_ths.csv |
| bond_cov_comparison | 375 | bond_cov_comparison.csv |
| bond_zh_cov_value_analysis | 1457 | bond_zh_cov_value_analysis.csv |
| bond_zh_cov_value_analysis | 1457 | bond_zh_cov_value_analysis.csv |
| bond_sh_buy_back_em | 9 | bond_sh_buy_back_em.csv |
| bond_sz_buy_back_em | 9 | bond_sz_buy_back_em.csv |
| bond_buy_back_hist_em | 4783 | bond_buy_back_hist_em.csv |
| bond_cb_redeem_jsl | 374 | bond_cb_redeem_jsl.csv |
| bond_zh_us_rate | 9191 | bond_zh_us_rate.csv |
| bond_gb_zh_sina | 1000 | bond_gb_zh_sina.csv |

... 还有 6 个接口

### index

- 配置接口数: 87
- 数据库表数: 87
- 有数据表数: 2
- 空表数: 85

#### 状态分布

| 状态 | 数量 |
|------|------|
| 已导入且匹配 | 2 |
| 空表且无CSV | 5 |
| 空表但有CSV | 80 |

#### 需要导入的接口 (80个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| stock_zh_index_spot_em | 268 | stock_zh_index_spot_em.csv |
| stock_zh_index_spot_sina | 562 | stock_zh_index_spot_sina.csv |
| stock_zh_index_daily | 3423 | stock_zh_index_daily.csv |
| stock_zh_index_daily_tx | 670 | stock_zh_index_daily_tx.csv |
| stock_zh_index_daily_em | 1251 | stock_zh_index_daily_em.csv |
| index_zh_a_hist | 1642 | index_zh_a_hist.csv |
| index_zh_a_hist_min_em | 1205 | index_zh_a_hist_min_em.csv |
| stock_hk_index_spot_sina | 38 | stock_hk_index_spot_sina.csv |
| stock_hk_index_daily_sina | 2752 | stock_hk_index_daily_sina.csv |
| stock_hk_index_spot_em | 346 | stock_hk_index_spot_em.csv |
| stock_hk_index_daily_em | 1200 | stock_hk_index_daily_em.csv |
| index_us_stock_sina | 5568 | index_us_stock_sina.csv |
| index_global_spot_em | 56 | index_global_spot_em.csv |
| index_global_hist_em | 10277 | index_global_hist_em.csv |
| index_stock_cons | 40 | index_stock_cons.csv |
| index_stock_cons_csindex | 300 | index_stock_cons_csindex.csv |
| index_stock_cons_weight_csindex | 300 | index_stock_cons_weight_csindex.csv |
| index_all_cni | 1388 | index_all_cni.csv |
| index_hist_cni | 242 | index_hist_cni.csv |
| index_detail_cni | 500 | index_detail_cni.csv |

... 还有 60 个接口

### futures

- 配置接口数: 52
- 数据库表数: 50
- 有数据表数: 0
- 空表数: 50

#### 状态分布

| 状态 | 数量 |
|------|------|
| 空表且无CSV | 17 |
| 空表但有CSV | 33 |
| 表不存在 | 2 |

#### 需要导入的接口 (33个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| futures_fees_info | 864 | futures_fees_info.csv |
| futures_comm_info | 827 | futures_comm_info.csv |
| futures_rule | 122 | futures_rule.csv |
| futures_inventory_em | 71 | futures_inventory_em.csv |
| futures_to_spot_czce | 2 | futures_to_spot_czce.csv |
| futures_delivery_czce | 7 | futures_delivery_czce.csv |
| futures_delivery_match_czce | 27 | futures_delivery_match_czce.csv |
| futures_contract_info_shfe | 276 | futures_contract_info_shfe.csv |
| futures_contract_info_ine | 62 | futures_contract_info_ine.csv |
| futures_contract_info_czce | 218 | futures_contract_info_czce.csv |
| futures_contract_info_gfex | 44 | futures_contract_info_gfex.csv |
| futures_contract_info_cffex | 836 | futures_contract_info_cffex.csv |
| futures_zh_realtime | 13 | futures_zh_realtime.csv |
| futures_zh_minute_sina | 1023 | futures_zh_minute_sina.csv |
| futures_hist_em | 2902 | futures_hist_em.csv |
| futures_zh_daily_sina | 4103 | futures_zh_daily_sina.csv |
| get_futures_daily | 21 | get_futures_daily.csv |
| futures_hq_subscribe_exchange_symbol | 30 | futures_hq_subscribe_exchange_symbol.csv |
| futures_foreign_commodity_realtime | 1 | futures_foreign_commodity_realtime.csv |
| futures_global_spot_em | 620 | futures_global_spot_em.csv |

... 还有 13 个接口

### fund_public

- 配置接口数: 73
- 数据库表数: 73
- 有数据表数: 0
- 空表数: 73

#### 状态分布

| 状态 | 数量 |
|------|------|
| 空表且无CSV | 5 |
| 空表但有CSV | 68 |

#### 需要导入的接口 (68个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| fund_name_em | 26148 | fund_name_em.csv |
| fund_individual_basic_info_xq | 14 | fund_individual_basic_info_xq.csv |
| fund_info_index_em | 1699 | fund_info_index_em.csv |
| fund_purchase_em | 25852 | fund_purchase_em.csv |
| fund_etf_spot_em | 1383 | fund_etf_spot_em.csv |
| fund_etf_category_ths | 1461 | fund_etf_category_ths.csv |
| fund_etf_spot_ths | 1461 | fund_etf_spot_ths.csv |
| fund_lof_spot_em | 390 | fund_lof_spot_em.csv |
| fund_etf_category_sina | 1430 | fund_etf_category_sina.csv |
| fund_etf_hist_min_em | 1488 | fund_etf_hist_min_em.csv |
| fund_lof_hist_min_em | 1488 | fund_lof_hist_min_em.csv |
| fund_etf_hist_em | 1035 | fund_etf_hist_em.csv |
| fund_lof_hist_em | 2953 | fund_lof_hist_em.csv |
| fund_etf_hist_sina | 5102 | fund_etf_hist_sina.csv |
| fund_open_fund_daily_em | 22878 | fund_open_fund_daily_em.csv |
| fund_open_fund_info_em | 3495 | fund_open_fund_info_em.csv |
| fund_money_fund_daily_em | 534 | fund_money_fund_daily_em.csv |
| fund_money_fund_info_em | 4540 | fund_money_fund_info_em.csv |
| fund_graded_fund_info_em | 1343 | fund_graded_fund_info_em.csv |
| fund_etf_fund_daily_em | 1416 | fund_etf_fund_daily_em.csv |

... 还有 48 个接口

### fund_private

- 配置接口数: 14
- 数据库表数: 14
- 有数据表数: 4
- 空表数: 10

#### 状态分布

| 状态 | 数量 |
|------|------|
| 已导入且匹配 | 4 |
| 空表且无CSV | 8 |
| 空表但有CSV | 2 |

#### 需要导入的接口 (2个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| amac_member_info | 4670 | amac_member_info.csv |
| amac_person_fund_org_list | 150 | amac_person_fund_org_list.csv |

### macro

- 配置接口数: 215
- 数据库表数: 214
- 有数据表数: 4
- 空表数: 210

#### 状态分布

| 状态 | 数量 |
|------|------|
| 已导入且匹配 | 4 |
| 空表且无CSV | 9 |
| 空表但有CSV | 201 |
| 表不存在 | 1 |

#### 需要导入的接口 (201个)

| 接口名称 | CSV行数 | CSV路径 |
|---------|---------|----------|
| macro_cnbs | 80 | macro_cnbs.csv |
| macro_china_qyspjg | 252 | macro_china_qyspjg.csv |
| macro_china_fdi | 185 | macro_china_fdi.csv |
| macro_china_lpr | 1568 | macro_china_lpr.csv |
| macro_china_urban_unemployment | 648 | macro_china_urban_unemployment.csv |
| macro_china_gdp_yearly | 61 | macro_china_gdp_yearly.csv |
| macro_china_cpi_yearly | 477 | macro_china_cpi_yearly.csv |
| macro_china_cpi_monthly | 357 | macro_china_cpi_monthly.csv |
| macro_china_ppi_yearly | 363 | macro_china_ppi_yearly.csv |
| macro_china_exports_yoy | 542 | macro_china_exports_yoy.csv |
| macro_china_imports_yoy | 381 | macro_china_imports_yoy.csv |
| macro_china_trade_balance | 565 | macro_china_trade_balance.csv |
| macro_china_gyzjz | 198 | macro_china_gyzjz.csv |
| macro_china_industrial_production_yoy | 413 | macro_china_industrial_production_yoy.csv |
| macro_china_pmi_yearly | 250 | macro_china_pmi_yearly.csv |
| macro_china_cx_pmi_yearly | 219 | macro_china_cx_pmi_yearly.csv |
| macro_china_cx_services_pmi_yearly | 166 | macro_china_cx_services_pmi_yearly.csv |
| macro_china_non_man_pmi | 226 | macro_china_non_man_pmi.csv |
| macro_china_fx_reserves_yearly | 132 | macro_china_fx_reserves_yearly.csv |
| macro_china_m2_yearly | 395 | macro_china_m2_yearly.csv |

... 还有 181 个接口

