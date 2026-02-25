# 数据新鲜度检查报告

**检查时间**: 2026-02-24T20:50:47.434139
**新鲜度阈值**: 2 天

## 总体统计

- 检查数据库数: 9
- 总表数: 824
- 新鲜表数: 7
- 过期表数: 369
- 无日期字段表数: 236
- 空表数: 114
- 错误表数: 98

**新鲜度**: 1.9%

## 按数据库统计

### bond

- 总表数: 39
- 新鲜: 0
- 过期: 22
- 无日期字段: 10
- 空表: 6
- 错误: 1

### fund_private

- 总表数: 14
- 新鲜: 0
- 过期: 1
- 无日期字段: 5
- 空表: 8
- 错误: 0

### fund_public

- 总表数: 66
- 新鲜: 1
- 过期: 34
- 无日期字段: 22
- 空表: 5
- 错误: 4

### futures

- 总表数: 49
- 新鲜: 2
- 过期: 12
- 无日期字段: 13
- 空表: 19
- 错误: 3

### index

- 总表数: 87
- 新鲜: 0
- 过期: 59
- 无日期字段: 22
- 空表: 5
- 错误: 1

### macro

- 总表数: 214
- 新鲜: 0
- 过期: 110
- 无日期字段: 27
- 空表: 11
- 错误: 66

### qdii

- 总表数: 3
- 新鲜: 0
- 过期: 2
- 无日期字段: 0
- 空表: 1
- 错误: 0

### stock

- 总表数: 352
- 新鲜: 4
- 过期: 129
- 无日期字段: 137
- 空表: 59
- 错误: 23

### unknown

- 总表数: 0
- 新鲜: 0
- 过期: 0
- 无日期字段: 0
- 空表: 0
- 错误: 0

## 过期表详情

### bond

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| bond_info_cm | 2019-12-16 | 2262 | 发行日期 | 3 |
| bond_deal_summary_sse | 2021-01-04 | 1877 | 数据日期 | 14 |
| bond_cash_summary_sse | 2021-01-11 | 1870 | 数据日期 | 10 |
| bond_china_yield | 2021-01-22 | 1859 | 日期 | 738 |
| bond_cb_adj_logs_jsl | 2021-02-24 | 1826 | 新转股价生效日期 | 3 |
| bond_zh_hs_cov_daily | 2021-07-30 | 1670 | date | 4,806 |
| bond_zh_hs_daily | 2021-07-30 | 1670 | date | 4,806 |
| bond_local_government_issue_cninfo | 2021-11-03 | 1574 | 公告日期 | 1,449 |
| bond_treasure_issue_cninfo | 2021-11-08 | 1569 | 公告日期 | 104 |
| bond_cov_issue_cninfo | 2021-11-10 | 1567 | 公告日期 | 15 |
| bond_corporate_issue_cninfo | 2022-10-13 | 1230 | 公告日期 | 431 |
| bond_zh_cov_value_analysis | 2025-01-24 | 396 | 日期 | 1,457 |
| bond_zh_cov | 2026-02-05 | 19 | 申购日期 | 1,003 |
| bond_zh_cov_info_ths | 2026-02-05 | 19 | 申购日期 | 910 |
| bond_debt_nafmii | 2026-02-12 | 12 | 更新日期 | 50 |
| bond_buy_back_hist_em | 2026-02-13 | 11 | 日期 | 4,783 |
| bond_composite_index_cbond | 2026-02-13 | 11 | date | 6,036 |
| bond_cov_stock_issue_cninfo | 2026-02-13 | 11 | 公告日期 | 112 |
| bond_gb_us_sina | 2026-02-13 | 11 | date | 1,000 |
| bond_gb_zh_sina | 2026-02-13 | 11 | date | 1,000 |
| bond_new_composite_index_cbond | 2026-02-14 | 10 | date | 6,036 |
| bond_zh_us_rate | 2026-02-20 | 4 | 日期 | 9,195 |

### fund_private

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| amac_fund_abs | 2026-01-29 | 26 | 成立日期 | 11,040 |

### fund_public

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| fund_graded_fund_info_em | 2020-11-09 | 1933 | 净值日期 | 1,343 |
| fund_scale_structured_sina | 2021-01-01 | 1880 | 成立日期 | 402 |
| fund_etf_fund_info_em | 2021-08-03 | 1666 | 净值日期 | 1,568 |
| fund_linghuo_position_lg | 2023-11-03 | 844 | date | 304 |
| fund_announcement_personnel_em | 2024-12-28 | 423 | 公告日期 | 14 |
| fund_etf_scale_sse | 2025-01-15 | 405 | 统计日期 | 593 |
| fund_announcement_dividend_em | 2025-09-18 | 159 | 公告日期 | 15 |
| fund_balance_position_lg | 2025-12-12 | 74 | date | 414 |
| fund_etf_dividend_sina | 2025-12-17 | 69 | 日期 | 18 |
| fund_fh_rank_em | 2025-12-22 | 64 | 成立日期 | 7,524 |
| fund_scale_close_sina | 2025-12-26 | 60 | 成立日期 | 179 |
| fund_fh_em | 2025-12-31 | 55 | 除息日期 | 7,500 |
| fund_hold_structure_em | 2025-12-31 | 55 | 截止日期 | 44 |
| fund_scale_change_em | 2025-12-31 | 55 | 截止日期 | 111 |
| fund_announcement_report_em | 2026-01-22 | 33 | 公告日期 | 100 |
| fund_stock_position_lg | 2026-02-06 | 18 | date | 422 |
| fund_etf_scale_szse | 2026-02-12 | 12 | 上市日期 | 921 |
| fund_hk_fund_hist_em | 2026-02-12 | 12 | 净值日期 | 1,000 |
| fund_new_found_em | 2026-02-12 | 12 | 成立日期 | 5,786 |
| fund_aum_trend_em | 2026-02-13 | 11 | date | 21 |
| fund_etf_category_ths | 2026-02-13 | 11 | 查询日期 | 1,461 |
| fund_etf_hist_em | 2026-02-13 | 11 | 日期 | 1,035 |
| fund_etf_hist_sina | 2026-02-13 | 11 | date | 5,102 |
| fund_etf_spot_em | 2026-02-13 | 11 | 数据日期 | 1,383 |
| fund_etf_spot_ths | 2026-02-13 | 11 | 查询日期 | 1,461 |
| fund_exchange_rank_em | 2026-02-13 | 11 | 日期 | 1,418 |
| fund_info_index_em | 2026-02-13 | 11 | 日期 | 1,699 |
| fund_lof_hist_em | 2026-02-13 | 11 | 日期 | 2,953 |
| fund_open_fund_info_em | 2026-02-13 | 11 | 净值日期 | 3,495 |
| fund_open_fund_rank_em | 2026-02-13 | 11 | 日期 | 19,241 |
| fund_scale_open_sina | 2026-02-13 | 11 | 成立日期 | 6,344 |
| reits_hist_em | 2026-02-13 | 11 | 日期 | 294 |
| fund_hk_rank_em | 2026-02-16 | 8 | 日期 | 160 |
| fund_money_fund_info_em | 2026-02-20 | 4 | 净值日期 | 4,546 |

### futures

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| futures_delivery_match_czce | 2021-01-06 | 1875 | 配对日期 | 27 |
| futures_hog_supply | 2026-01-07 | 48 | date | 90 |
| index_hog_spot_price | 2026-02-09 | 15 | 日期 | 559 |
| futures_comex_inventory | 2026-02-12 | 12 | 日期 | 1,246 |
| futures_foreign_commodity_realtime | 2026-02-12 | 12 | 日期 | 1 |
| futures_foreign_hist | 2026-02-13 | 11 | date | 2,540 |
| futures_hist_em | 2026-02-13 | 11 | 时间 | 2,902 |
| futures_inventory_em | 2026-02-13 | 11 | 日期 | 71 |
| futures_main_sina | 2026-02-13 | 11 | 日期 | 4,060 |
| futures_zh_daily_sina | 2026-02-13 | 11 | date | 4,103 |
| futures_zh_realtime | 2026-02-13 | 11 | tradedate | 25 |
| futures_global_hist_em | 2026-02-20 | 4 | 日期 | 3,734 |

### index

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| stock_zh_index_daily | 2019-01-30 | 2582 | date | 3,423 |
| index_volume_cflp | 2020-08-31 | 2003 | 日期 | 55 |
| index_analysis_monthly_sw | 2022-10-31 | 1212 | 发布日期 | 9 |
| index_analysis_daily_sw | 2022-11-03 | 1209 | 发布日期 | 9 |
| index_analysis_weekly_sw | 2022-11-04 | 1208 | 发布日期 | 9 |
| index_outer_quote_sugar_msweet | 2023-01-31 | 1120 | 日期 | 1,780 |
| index_hist_cni | 2024-01-12 | 774 | 日期 | 242 |
| stock_zh_index_hist_csindex | 2024-06-04 | 630 | 日期 | 1,464 |
| index_bi_cx | 2025-02-01 | 388 | 日期 | 110 |
| index_dei_cx | 2025-02-01 | 388 | 日期 | 110 |
| index_fi_cx | 2025-02-01 | 388 | 日期 | 110 |
| index_ii_cx | 2025-02-01 | 388 | 日期 | 110 |
| index_si_cx | 2025-02-01 | 388 | 日期 | 110 |
| index_stock_cons | 2025-12-15 | 71 | 纳入日期 | 40 |
| index_inner_quote_sugar_msweet | 2025-12-26 | 60 | 日期 | 3,567 |
| index_kq_fashion | 2025-12-31 | 55 | 日期 | 41 |
| index_awpr_cx | 2026-01-01 | 54 | 日期 | 126 |
| index_ci_cx | 2026-01-01 | 54 | 日期 | 126 |
| index_li_cx | 2026-01-01 | 54 | 日期 | 126 |
| index_neaw_cx | 2026-01-01 | 54 | 日期 | 126 |
| index_nei_cx | 2026-01-01 | 54 | 日期 | 117 |
| index_ti_cx | 2026-01-01 | 54 | 日期 | 126 |
| index_component_sw | 2026-01-05 | 50 | 计入日期 | 55 |
| index_detail_cni | 2026-01-30 | 25 | 日期 | 500 |
| index_detail_hist_cni | 2026-01-30 | 25 | 日期 | 500 |
| index_stock_cons_weight_csindex | 2026-01-30 | 25 | 日期 | 300 |
| index_pmi_com_cx | 2026-01-31 | 24 | 日期 | 142 |
| index_pmi_man_cx | 2026-01-31 | 24 | 日期 | 142 |
| index_pmi_ser_cx | 2026-01-31 | 24 | 日期 | 142 |
| index_price_cflp | 2026-02-11 | 13 | 日期 | 526 |
| spot_goods | 2026-02-11 | 13 | 日期 | 3,957 |
| index_hist_fund_sw | 2026-02-12 | 12 | 日期 | 4,889 |
| stock_zh_index_value_csindex | 2026-02-12 | 12 | 日期 | 22 |
| index_ai_cx | 2026-02-13 | 11 | 日期 | 1,243 |
| index_bei_cx | 2026-02-13 | 11 | 日期 | 2,221 |
| index_cci_cx | 2026-02-13 | 11 | 日期 | 4,155 |
| index_hist_sw | 2026-02-13 | 11 | 日期 | 6,315 |
| index_neei_cx | 2026-02-13 | 11 | 日期 | 23 |
| index_option_1000index_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_100etf_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_300etf_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_300index_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_500etf_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_50etf_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_50index_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_cyb_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_option_kcb_qvix | 2026-02-13 | 11 | date | 2,671 |
| index_qli_cx | 2026-02-13 | 11 | 日期 | 1,895 |
| index_stock_cons_csindex | 2026-02-13 | 11 | 日期 | 300 |
| index_sugar_msweet | 2026-02-13 | 11 | 日期 | 4,863 |
| index_zh_a_hist | 2026-02-13 | 11 | 日期 | 1,642 |
| stock_zh_index_daily_em | 2026-02-13 | 11 | date | 1,251 |
| stock_zh_index_daily_tx | 2026-02-13 | 11 | date | 670 |
| drewry_wci_index | 2026-02-19 | 5 | date | 514 |
| index_global_hist_em | 2026-02-20 | 4 | 日期 | 10,282 |
| index_us_stock_sina | 2026-02-20 | 4 | date | 5,572 |
| stock_hk_index_daily_em | 2026-02-20 | 4 | date | 1,205 |
| stock_hk_index_daily_sina | 2026-02-20 | 4 | date | 2,754 |
| index_min_sw | 2026-02-21 | 3 | 日期 | 2,910 |

### macro

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| macro_usa_lmci | 2017-07-10 | 3151 | 日期 | 34 |
| macro_china_daily_energy | 2019-06-21 | 2440 | 日期 | 1,207 |
| macro_euro_lme_holding | 2021-09-03 | 1635 | 日期 | 756 |
| macro_usa_rig_count | 2024-02-23 | 732 | 日期 | 1,896 |
| macro_china_yw_electronic_index | 2024-05-31 | 634 | 日期 | 862 |
| macro_china_construction_price_index | 2024-11-26 | 455 | 日期 | 4,732 |
| macro_china_gdp_yearly | 2025-07-15 | 224 | 日期 | 61 |
| macro_usa_cb_consumer_confidence | 2025-08-26 | 182 | 日期 | 672 |
| macro_usa_house_price_index | 2025-08-26 | 182 | 日期 | 414 |
| macro_usa_spcs20 | 2025-08-26 | 182 | 日期 | 298 |
| macro_usa_pending_home_sales | 2025-08-28 | 180 | 日期 | 295 |
| macro_usa_core_pce_price | 2025-08-29 | 179 | 日期 | 670 |
| macro_usa_personal_spending | 2025-08-29 | 179 | 日期 | 668 |
| macro_china_non_man_pmi | 2025-08-31 | 177 | 日期 | 226 |
| macro_china_pmi_yearly | 2025-08-31 | 177 | 日期 | 250 |
| macro_china_cx_pmi_yearly | 2025-09-01 | 176 | 日期 | 219 |
| macro_euro_unemployment_rate_mom | 2025-09-01 | 176 | 日期 | 331 |
| macro_usa_ism_pmi | 2025-09-02 | 175 | 日期 | 671 |
| macro_euro_ppi_mom | 2025-09-03 | 174 | 日期 | 538 |
| macro_usa_factory_orders | 2025-09-03 | 174 | 日期 | 403 |
| macro_euro_retail_sales_mom | 2025-09-04 | 173 | 日期 | 310 |
| macro_usa_adp_employment | 2025-09-04 | 173 | 日期 | 293 |
| macro_usa_ism_non_pmi | 2025-09-04 | 173 | 日期 | 342 |
| macro_usa_job_cuts | 2025-09-04 | 173 | 日期 | 382 |
| macro_usa_trade_balance | 2025-09-04 | 173 | 日期 | 670 |
| macro_euro_employment_change_qoq | 2025-09-05 | 172 | 日期 | 100 |
| macro_usa_non_farm | 2025-09-05 | 172 | 日期 | 669 |
| macro_usa_unemployment_rate | 2025-09-05 | 172 | 日期 | 669 |
| macro_china_fx_reserves_yearly | 2025-09-07 | 170 | 日期 | 132 |
| macro_china_exports_yoy | 2025-09-08 | 169 | 日期 | 542 |
| macro_china_imports_yoy | 2025-09-08 | 169 | 日期 | 381 |
| macro_china_trade_balance | 2025-09-08 | 169 | 日期 | 565 |
| macro_euro_sentix_investor_confidence | 2025-09-08 | 169 | 日期 | 280 |
| macro_usa_nfib_small_business | 2025-09-09 | 168 | 日期 | 525 |
| macro_china_cpi_monthly | 2025-09-10 | 167 | 日期 | 357 |
| macro_china_cpi_yearly | 2025-09-10 | 167 | 日期 | 477 |
| macro_china_ppi_yearly | 2025-09-10 | 167 | 日期 | 363 |
| macro_usa_api_crude_stock | 2025-09-10 | 167 | 日期 | 705 |
| macro_usa_core_ppi | 2025-09-10 | 167 | 日期 | 210 |
| macro_usa_eia_crude_rate | 2025-09-10 | 167 | 日期 | 1,228 |
| macro_usa_ppi | 2025-09-10 | 167 | 日期 | 213 |
| macro_usa_core_cpi_monthly | 2025-09-11 | 166 | 日期 | 669 |
| macro_usa_cpi_monthly | 2025-09-11 | 166 | 日期 | 669 |
| macro_usa_initial_jobless | 2025-09-11 | 166 | 日期 | 1,375 |
| macro_china_m2_yearly | 2025-09-12 | 165 | 日期 | 395 |
| macro_usa_michigan_consumer_sentiment | 2025-09-12 | 165 | 日期 | 811 |
| macro_china_industrial_production_yoy | 2025-09-15 | 162 | 日期 | 413 |
| macro_euro_trade_balance | 2025-09-15 | 162 | 日期 | 321 |
| macro_euro_industrial_production_mom | 2025-09-16 | 161 | 日期 | 421 |
| macro_euro_zew_economic_sentiment | 2025-09-16 | 161 | 日期 | 215 |
| macro_usa_business_inventories | 2025-09-16 | 161 | 日期 | 403 |
| macro_usa_export_price | 2025-09-16 | 161 | 日期 | 442 |
| macro_usa_import_price | 2025-09-16 | 161 | 日期 | 442 |
| macro_usa_industrial_production | 2025-09-16 | 161 | 日期 | 669 |
| macro_usa_nahb_house_market_index | 2025-09-16 | 161 | 日期 | 489 |
| macro_usa_retail_sales | 2025-09-16 | 161 | 日期 | 403 |
| macro_euro_cpi_mom | 2025-09-17 | 160 | 日期 | 495 |
| macro_euro_cpi_yoy | 2025-09-17 | 160 | 日期 | 630 |
| macro_euro_gdp_yoy | 2025-09-17 | 160 | 日期 | 495 |
| macro_usa_building_permits | 2025-09-17 | 160 | 日期 | 246 |
| macro_usa_house_starts | 2025-09-17 | 160 | 日期 | 667 |
| macro_euro_current_account_mom | 2025-09-18 | 159 | 日期 | 214 |
| macro_euro_manufacturing_pmi | 2025-09-23 | 154 | 日期 | 426 |
| macro_usa_current_account | 2025-09-23 | 154 | 日期 | 71 |
| macro_usa_exist_home_sales | 2025-09-23 | 154 | 日期 | 669 |
| macro_usa_pmi | 2025-09-23 | 154 | 日期 | 319 |
| macro_usa_new_home_sales | 2025-09-24 | 153 | 日期 | 669 |
| macro_usa_durable_goods_orders | 2025-09-25 | 152 | 日期 | 221 |
| macro_usa_gdp_monthly | 2025-09-25 | 152 | 日期 | 210 |
| macro_usa_real_consumer_spending | 2025-09-25 | 152 | 日期 | 146 |
| macro_china_cx_services_pmi_yearly | 2025-09-30 | 147 | 日期 | 166 |
| macro_euro_services_pmi | 2025-10-03 | 144 | 日期 | 425 |
| macro_usa_services_pmi | 2025-10-03 | 144 | 日期 | 303 |
| news_economic_baidu | 2025-11-26 | 90 | 日期 | 99 |
| macro_china_insurance_income | 2025-12-01 | 85 | 日期 | 257 |
| macro_china_mobile_number | 2025-12-01 | 85 | 日期 | 168 |
| macro_china_real_estate | 2025-12-01 | 85 | 日期 | 326 |
| macro_china_bank_financing | 2026-01-01 | 54 | 日期 | 265 |
| macro_china_lpi_index | 2026-01-01 | 54 | 日期 | 149 |
| macro_china_new_house_price | 2026-01-01 | 54 | 日期 | 362 |
| macro_china_lpr | 2026-01-20 | 35 | TRADE_DATE | 1,568 |
| macro_usa_cpi_yoy | 2026-02-01 | 23 | 时间 | 217 |
| macro_china_freight_index | 2026-02-12 | 12 | 截止日期 | 4,969 |
| macro_china_market_margin_sz | 2026-02-12 | 12 | 日期 | 3,656 |
| macro_china_au_report | 2026-02-13 | 11 | 日期 | 35,581 |
| macro_china_market_margin_sh | 2026-02-13 | 11 | 日期 | 3,855 |
| macro_usa_crude_inner | 2026-02-13 | 11 | 日期 | 2,247 |
| macro_china_agricultural_product | 2026-02-14 | 10 | 日期 | 5,586 |
| macro_china_shibor_all | 2026-02-14 | 10 | 日期 | 2,225 |
| macro_china_vegetable_basket | 2026-02-14 | 10 | 日期 | 5,586 |
| macro_china_hk_market_info | 2026-02-16 | 8 | 日期 | 2,191 |
| macro_usa_cftc_c_holding | 2026-02-17 | 7 | 日期 | 1,906 |
| macro_usa_cftc_merchant_currency_holding | 2026-02-17 | 7 | 日期 | 1,906 |
| macro_usa_cftc_merchant_goods_holding | 2026-02-17 | 7 | 日期 | 1,906 |
| macro_usa_cftc_nc_holding | 2026-02-17 | 7 | 日期 | 1,906 |
| macro_cons_gold | 2026-02-19 | 5 | 日期 | 2,750 |
| macro_china_agricultural_index | 2026-02-20 | 4 | 日期 | 4,393 |
| macro_china_bdti_index | 2026-02-20 | 4 | 日期 | 5,874 |
| macro_china_bsi_index | 2026-02-20 | 4 | 日期 | 4,931 |
| macro_china_commodity_price_index | 2026-02-20 | 4 | 日期 | 4,394 |
| macro_china_construction_index | 2026-02-20 | 4 | 日期 | 3,871 |
| macro_china_energy_index | 2026-02-20 | 4 | 日期 | 4,393 |
| macro_cons_silver | 2026-02-20 | 4 | 日期 | 1,556 |
| macro_euro_lme_stock | 2026-02-20 | 4 | 日期 | 2,617 |
| macro_global_sox_index | 2026-02-20 | 4 | 日期 | 7,937 |
| macro_shipping_bci | 2026-02-20 | 4 | 日期 | 6,717 |
| macro_shipping_bcti | 2026-02-20 | 4 | 日期 | 5,877 |
| macro_shipping_bdi | 2026-02-20 | 4 | 日期 | 9,397 |
| macro_shipping_bpi | 2026-02-20 | 4 | 日期 | 6,680 |
| macro_usa_cme_merchant_goods_holding | 2026-02-20 | 4 | 日期 | 30,209 |

### qdii

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| qdii_e_index_jsl | 2026-02-12 | 12 | 净值日期 | 20 |
| qdii_a_index_jsl | 2026-02-13 | 11 | 净值日期 | 20 |

### stock

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| stock_profile_cninfo | 1995-10-25 | 11080 | 成立日期 | 1 |
| stock_ipo_summary_cninfo | 2002-12-13 | 8474 | 招股公告日期 | 1 |
| stock_hk_company_profile_em | 2005-08-31 | 7482 | 公司成立日期 | 1 |
| stock_info_sz_delist | 2019-10-29 | 2310 | 上市日期 | 200 |
| stock_zh_ah_daily | 2019-12-31 | 2247 | 日期 | 7,412 |
| stock_yysj_em | 2020-05-06 | 2120 | 一次变更日期 | 3,622 |
| stock_info_sh_delist | 2020-06-23 | 2072 | 上市日期 | 149 |
| stock_restricted_release_queue_sina | 2020-09-04 | 1999 | 解禁日期 | 8 |
| stock_hold_num_cninfo | 2021-06-30 | 1700 | 变动日期 | 4,151 |
| stock_share_hold_change_sse | 2021-07-15 | 1685 | 变动日期 | 27 |
| stock_cg_equity_mortgage_cninfo | 2021-09-30 | 1608 | 公告日期 | 103 |
| stock_industry_change_cninfo | 2021-12-17 | 1530 | 变更日期 | 11 |
| stock_dzjy_mrmx | 2022-01-04 | 1512 | 交易日期 | 3 |
| stock_dzjy_mrtj | 2022-01-05 | 1511 | 交易日期 | 80 |
| stock_allotment_cninfo | 2022-02-10 | 1475 | 上市公告日期 | 1 |
| stock_board_industry_hist_em | 2022-04-01 | 1425 | 日期 | 82 |
| stock_notice_report | 2022-05-11 | 1385 | 公告日期 | 2,407 |
| stock_add_stock | 2022-11-24 | 1188 | 公告日期 | 1 |
| stock_board_concept_hist_em | 2022-11-28 | 1184 | 日期 | 218 |
| stock_share_hold_change_bse | 2023-07-28 | 942 | 变动日期 | 8 |
| stock_zdhtmx_em | 2023-08-14 | 925 | 签署日期 | 4,077 |
| stock_rank_forecast_cninfo | 2023-08-17 | 922 | 发布日期 | 391 |
| stock_yjkb_em | 2023-08-18 | 921 | 公告日期 | 1,657 |
| stock_zh_a_gdhs | 2023-11-14 | 833 | 公告日期 | 5,081 |
| stock_pg_em | 2023-11-30 | 817 | 缴款起始日期 | 991 |
| stock_board_industry_index_ths | 2024-01-08 | 778 | 日期 | 975 |
| stock_hsgt_stock_statistics_em | 2024-01-10 | 776 | 持股日期 | 2 |
| stock_hk_hist | 2024-03-11 | 715 | 日期 | 4,851 |
| stock_hold_management_person_em | 2024-04-12 | 683 | 日期 | 4 |
| stock_lhb_jgmmtj_em | 2024-04-30 | 665 | 上榜日期 | 377 |
| stock_sy_yq_em | 2024-07-13 | 591 | 公告日期 | 4 |
| stock_hsgt_individual_em | 2024-08-16 | 557 | 持股日期 | 1,672 |
| stock_share_change_cninfo | 2024-08-29 | 544 | 公告日期 | 41 |
| stock_gpzy_pledge_ratio_em | 2024-09-06 | 536 | 交易日期 | 2,294 |
| stock_fhps_em | 2024-11-07 | 474 | 最新公告日期 | 3,860 |
| stock_yzxdr_em | 2024-11-08 | 473 | 公告日期 | 4,620 |
| stock_board_concept_index_ths | 2025-02-28 | 361 | 日期 | 1,248 |
| stock_fhps_detail_em | 2025-04-01 | 329 | 业绩披露日期 | 11 |
| stock_history_dividend_detail | 2025-04-01 | 329 | 公告日期 | 35 |
| stock_lhb_yyb_detail_em | 2025-06-13 | 256 | 交易日期 | 103 |
| stock_hk_dividend_payout_em | 2025-06-20 | 249 | 最新公告日期 | 19 |
| stock_zygc_em | 2025-06-30 | 239 | 报告日期 | 73 |
| stock_shareholder_change_ths | 2025-08-05 | 203 | 公告日期 | 10 |
| stock_management_change_ths | 2025-09-12 | 165 | 变动日期 | 19 |
| stock_history_dividend | 2025-09-26 | 151 | 上市日期 | 5,675 |
| stock_zcfz_bj_em | 2025-09-29 | 148 | 公告日期 | 284 |
| stock_circulate_stock_holder | 2025-09-30 | 147 | 截止日期 | 870 |
| stock_financial_abstract_new_ths | 2025-09-30 | 147 | report_date | 1,200 |
| stock_financial_benefit_new_ths | 2025-09-30 | 147 | report_date | 2,550 |
| stock_financial_cash_new_ths | 2025-09-30 | 147 | report_date | 4,500 |
| stock_financial_debt_new_ths | 2025-09-30 | 147 | report_date | 5,950 |
| stock_zh_a_gdhs_detail_em | 2025-10-25 | 122 | 股东户数公告日期 | 64 |
| stock_fhps_detail_ths | 2025-10-29 | 118 | 董事会日期 | 21 |
| stock_hk_fhpx_detail_ths | 2025-11-13 | 103 | 公告日期 | 91 |
| news_trade_notify_suspend_baidu | 2025-11-26 | 90 | 公告日期 | 8 |
| stock_analyst_detail_em | 2025-11-26 | 90 | 调入日期 | 4 |
| stock_zh_a_gbjg_em | 2025-12-17 | 69 | 变更日期 | 13 |
| stock_main_stock_holder | 2025-12-26 | 60 | 截至日期 | 813 |
| stock_industry_clf_hist_sw | 2025-12-29 | 57 | start_date | 12,717 |
| stock_fund_stock_holder | 2025-12-31 | 55 | 截止日期 | 992 |
| stock_esg_zd_sina | 2026-01-31 | 24 | 评分日期 | 8,020 |
| stock_yjbb_em | 2026-01-31 | 24 | 最新公告日期 | 5,095 |
| stock_zcfz_em | 2026-01-31 | 24 | 公告日期 | 5,078 |
| stock_info_sz_name_code | 2026-02-03 | 21 | A股上市日期 | 2,883 |
| stock_qbzf_em | 2026-02-05 | 19 | 发行日期 | 5,720 |
| stock_register_sh | 2026-02-08 | 16 | 更新日期 | 891 |
| stock_info_sh_name_code | 2026-02-10 | 14 | 上市日期 | 1,703 |
| stock_dxsyl_em | 2026-02-11 | 13 | 上市日期 | 3,628 |
| stock_register_kcb | 2026-02-11 | 13 | 更新日期 | 909 |
| stock_a_high_low_statistics | 2026-02-12 | 12 | date | 500 |
| stock_a_ttm_lyr | 2026-02-12 | 12 | date | 5,125 |
| stock_gpzy_pledge_ratio_detail_em | 2026-02-12 | 12 | 公告日期 | 124,441 |
| stock_hk_profit_forecast_et | 2026-02-12 | 12 | 更新日期 | 78 |
| stock_hold_management_detail_cninfo | 2026-02-12 | 12 | 截止日期 | 6,966 |
| stock_info_bj_name_code | 2026-02-12 | 12 | 上市日期 | 294 |
| stock_margin_account_info | 2026-02-12 | 12 | 日期 | 3,249 |
| stock_new_ipo_cninfo | 2026-02-12 | 12 | 上市日期 | 529 |
| stock_register_sz | 2026-02-12 | 12 | 更新日期 | 516 |
| stock_xgsr_ths | 2026-02-12 | 12 | 上市日期 | 3,765 |
| stock_a_all_pb | 2026-02-13 | 11 | date | 5,124 |
| stock_a_congestion_lg | 2026-02-13 | 11 | date | 968 |
| stock_a_gxl_lg | 2026-02-13 | 11 | 日期 | 5,131 |
| stock_buffett_index_lg | 2026-02-13 | 11 | 日期 | 5,068 |
| stock_comment_detail_scrd_desire_em | 2026-02-13 | 11 | 交易日期 | 5 |
| stock_concept_fund_flow_hist | 2026-02-13 | 11 | 日期 | 120 |
| stock_dzjy_sctj | 2026-02-13 | 11 | 交易日期 | 4,500 |
| stock_ebs_lg | 2026-02-13 | 11 | 日期 | 5,065 |
| stock_gpzy_profile_em | 2026-02-13 | 11 | 交易日期 | 610 |
| stock_hold_management_detail_em | 2026-02-13 | 11 | 日期 | 166,021 |
| stock_hsgt_fund_min_em | 2026-02-13 | 11 | 日期 | 241 |
| stock_hsgt_hist_em | 2026-02-13 | 11 | 日期 | 2,616 |
| stock_index_pb_lg | 2026-02-13 | 11 | 日期 | 5,130 |
| stock_index_pe_lg | 2026-02-13 | 11 | 日期 | 5,070 |
| stock_individual_fund_flow | 2026-02-13 | 11 | 日期 | 120 |
| stock_info_sz_change_name | 2026-02-13 | 11 | 变更日期 | 1,731 |
| stock_inner_trade_xq | 2026-02-13 | 11 | 变动日期 | 17,604 |
| stock_ipo_declare_em | 2026-02-13 | 11 | 更新日期 | 3,775 |
| stock_jgdy_tj_em | 2026-02-13 | 11 | 接待日期 | 23,884 |
| stock_lhb_jgmx_sina | 2026-02-13 | 11 | 交易日期 | 190 |
| stock_lrb_em | 2026-02-13 | 11 | 公告日期 | 5,163 |
| stock_market_fund_flow | 2026-02-13 | 11 | 日期 | 120 |
| stock_register_all_em | 2026-02-13 | 11 | 更新日期 | 4,211 |
| stock_register_bj | 2026-02-13 | 11 | 更新日期 | 760 |
| stock_register_cyb | 2026-02-13 | 11 | 更新日期 | 1,135 |
| stock_sector_fund_flow_hist | 2026-02-13 | 11 | 日期 | 120 |
| stock_sgt_reference_exchange_rate_sse | 2026-02-13 | 11 | 适用日期 | 2,000 |
| stock_sgt_reference_exchange_rate_szse | 2026-02-13 | 11 | 适用日期 | 2,175 |
| stock_sgt_settlement_exchange_rate_sse | 2026-02-13 | 11 | 适用日期 | 2,000 |
| stock_sgt_settlement_exchange_rate_szse | 2026-02-13 | 11 | 适用日期 | 2,168 |
| stock_sy_em | 2026-02-13 | 11 | 公告日期 | 2,618 |
| stock_value_em | 2026-02-13 | 11 | 数据日期 | 1,676 |
| stock_xjll_em | 2026-02-13 | 11 | 公告日期 | 5,157 |
| stock_zh_a_cdr_daily | 2026-02-13 | 11 | date | 1,288 |
| stock_zh_a_daily | 2026-02-13 | 11 | date | 2,178 |
| stock_zh_a_hist | 2026-02-13 | 11 | 日期 | 8,339 |
| stock_zh_a_hist_tx | 2026-02-13 | 11 | date | 8,350 |
| stock_zh_b_daily | 2026-02-13 | 11 | date | 7,792 |
| stock_zh_kcb_daily | 2026-02-13 | 11 | date | 1,504 |
| stock_hold_change_cninfo | 2026-02-14 | 10 | 公告日期 | 5,584 |
| stock_institute_recommend_detail | 2026-02-14 | 10 | 评级日期 | 681 |
| stock_ipo_tutor_em | 2026-02-14 | 10 | 备案日期 | 5,228 |
| stock_repurchase_em | 2026-02-14 | 10 | 最新公告日期 | 4,978 |
| stock_esg_msci_sina | 2026-02-20 | 4 | 评级日期 | 5,669 |
| stock_hk_daily | 2026-02-20 | 4 | date | 5,391 |
| stock_us_daily | 2026-02-20 | 4 | date | 2,659 |
| stock_us_hist | 2026-02-20 | 4 | 日期 | 10,065 |
| stock_us_valuation_baidu | 2026-02-20 | 4 | date | 257 |
| stock_hk_valuation_baidu | 2026-02-21 | 3 | date | 375 |
| stock_zh_valuation_baidu | 2026-02-21 | 3 | date | 375 |

## 空表列表

### bond

- bond_china_close_return
- bond_info_detail_cm
- bond_zh_cov_info
- bond_zh_hs_cov_min
- bond_zh_hs_cov_pre_min
- bond_zh_hs_spot

### fund_private

- amac_aoin_info
- amac_fund_account_info
- amac_fund_sub_info
- amac_futures_info
- amac_manager_cancelled_info
- amac_member_sub_info
- amac_person_bond_org_list
- amac_securities_info

### fund_public

- fund_fee_em
- fund_financial_fund_daily_em
- fund_financial_fund_info_em
- fund_graded_fund_daily_em
- fund_lcx_rank_em

### futures

- futures_contract_detail_em
- futures_contract_info_dce
- futures_delivery_dce
- futures_delivery_match_dce
- futures_delivery_shfe
- futures_fees_info
- futures_foreign_detail
- futures_gfex_warehouse_receipt
- futures_hold_pos_sina
- futures_index_ccidx
- futures_inventory_99
- futures_shfe_warehouse_receipt
- futures_spot_sys
- futures_stock_shfe_js
- futures_to_spot_dce
- futures_to_spot_shfe
- futures_warehouse_receipt_czce
- futures_warehouse_receipt_dce
- futures_zh_spot

### index

- index_detail_hist_adjust_cni
- index_eri
- index_global_hist_sina
- index_kq_fz
- index_news_sentiment_scope

### macro

- macro_china_insurance
- macro_china_international_tourism_fx
- macro_china_money_supply
- macro_china_nbs_nation
- macro_china_nbs_region
- macro_china_passenger_load_factor
- macro_china_postal_telecommunicational
- macro_china_retail_price_index
- macro_china_shrzgm
- macro_china_society_traffic_volume
- macro_china_swap_rate

### qdii

- qdii_e_comm_jsl

### stock

- news_report_time_baidu
- stock_a_below_net_asset_statistics
- stock_balance_sheet_by_report_delisted_em
- stock_balance_sheet_by_report_em
- stock_balance_sheet_by_yearly_em
- stock_cash_flow_sheet_by_quarterly_em
- stock_cash_flow_sheet_by_report_delisted_em
- stock_cash_flow_sheet_by_report_em
- stock_cash_flow_sheet_by_yearly_em
- stock_cg_lawsuit_cninfo
- stock_concept_cons_futu
- stock_dividend_cninfo
- stock_esg_rft_sina
- stock_financial_analysis_indicator
- stock_gdfx_free_holding_change_em
- stock_gdfx_free_holding_statistics_em
- stock_gdfx_holding_change_em
- stock_gdfx_holding_statistics_em
- stock_gpzy_distribute_statistics_bank_em
- stock_gpzy_distribute_statistics_company_em
- stock_hk_gxl_lg
- stock_hk_indicator_eniu
- stock_hsgt_individual_detail_em
- stock_hsgt_institution_statistics_em
- stock_individual_basic_info_hk_xq
- stock_individual_basic_info_us_xq
- stock_individual_basic_info_xq
- stock_individual_fund_flow_rank
- stock_individual_spot_xq
- stock_industry_pe_ratio_cninfo
- stock_institute_hold_detail
- stock_institute_recommend
- stock_intraday_sina
- stock_ipo_benefit_ths
- stock_jgdy_detail_em
- stock_market_pb_lg
- stock_market_pe_lg
- stock_new_gh_cninfo
- stock_price_js
- stock_profit_sheet_by_quarterly_em
- stock_profit_sheet_by_report_delisted_em
- stock_profit_sheet_by_report_em
- stock_profit_sheet_by_yearly_em
- stock_sector_fund_flow_summary
- stock_share_hold_change_szse
- stock_sns_sseinfo
- stock_sy_hy_em
- stock_sy_jz_em
- stock_us_spot
- stock_yjyg_em
- stock_zh_a_stop_em
- stock_zh_a_tick_tx
- stock_zh_kcb_report_em
- stock_zt_pool_dtgc_em
- stock_zt_pool_em
- stock_zt_pool_previous_em
- stock_zt_pool_strong_em
- stock_zt_pool_sub_new_em
- stock_zt_pool_zbgc_em

## 错误表列表

### bond

- bond_cov_comparison: time data '20260226' does not match format '%Y-%m-%d'

### fund_public

- fund_aum_em: time data '12-31' does not match format '%Y-%m-%d'
- fund_etf_hist_min_em: unconverted data remains:  15:00:00
- fund_lof_hist_min_em: unconverted data remains:  15:00:00
- fund_overview_em: time data '2022年05月12日' does not match format '%Y-%m-%d'

### futures

- futures_settlement_price_sgx: 'int' object has no attribute 'strftime'
- futures_zh_minute_sina: unconverted data remains:  15:00:00
- get_futures_daily: time data '20220208' does not match format '%Y-%m-%d'

### index

- index_zh_a_hist_min_em: unconverted data remains:  15:00:00

### macro

- macro_australia_bank_rate: time data '2025年07月' does not match format '%Y-%m-%d'
- macro_australia_cpi_quarterly: time data '2026第1季度' does not match format '%Y-%m-%d'
- macro_australia_cpi_yearly: time data '2026年03月' does not match format '%Y-%m-%d'
- macro_australia_ppi_quarterly: time data '2026年03月' does not match format '%Y-%m-%d'
- macro_australia_retail_rate_monthly: time data '2025年06月' does not match format '%Y-%m-%d'
- macro_australia_trade: time data '2023年08月' does not match format '%Y-%m-%d'
- macro_australia_unemployment_rate: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_canada_bank_rate: time data '2026年03月' does not match format '%Y-%m-%d'
- macro_canada_core_cpi_monthly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_canada_core_cpi_yearly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_canada_cpi_monthly: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_canada_cpi_yearly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_canada_gdp_monthly: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_canada_new_house_rate: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_canada_retail_rate_monthly: time data '2023年04月' does not match format '%Y-%m-%d'
- macro_canada_trade: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_canada_unemployment_rate: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_china_bond_public: time data '02-27' does not match format '%Y-%m-%d'
- macro_china_hk_building_amount: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_china_hk_building_volume: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_china_hk_cpi: time data '2022年04月' does not match format '%Y-%m-%d'
- macro_china_hk_cpi_ratio: time data '2022年04月' does not match format '%Y-%m-%d'
- macro_china_hk_gbp: time data '2025第4季度' does not match format '%Y-%m-%d'
- macro_china_hk_gbp_ratio: time data '2025第4季度' does not match format '%Y-%m-%d'
- macro_china_hk_ppi: time data '2025第4季度' does not match format '%Y-%m-%d'
- macro_china_hk_rate_of_unemployment: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_china_hk_trade_diff_ratio: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_china_stock_market_cap: time data '2026年02月份' does not match format '%Y-%m-%d'
- macro_china_urban_unemployment: time data '202601' does not match format '%Y-%m-%d'
- macro_cons_opec_month: time data '2023/05' does not match format '%Y-%m-%d'
- macro_germany_cpi_monthly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_germany_cpi_yearly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_germany_gdp: time data '2025第3季度' does not match format '%Y-%m-%d'
- macro_germany_ifo: time data '2026年02月' does not match format '%Y-%m-%d'
- macro_germany_retail_sale_monthly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_germany_retail_sale_yearly: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_germany_trade_adjusted: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_germany_zew: time data '2026年02月' does not match format '%Y-%m-%d'
- macro_info_ws: unconverted data remains:  00:00:00
- macro_japan_bank_rate: time data '2026年03月' does not match format '%Y-%m-%d'
- macro_japan_core_cpi_yearly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_japan_cpi_yearly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_japan_head_indicator: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_japan_unemployment_rate: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_swiss_cpi_yearly: time data '2025第4季度' does not match format '%Y-%m-%d'
- macro_swiss_gbd_bank_rate: time data '2026年03月' does not match format '%Y-%m-%d'
- macro_swiss_gbd_yearly: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_swiss_gdp_quarterly: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_swiss_svme: time data '2026年02月' does not match format '%Y-%m-%d'
- macro_swiss_trade: time data '2025第4季度' does not match format '%Y-%m-%d'
- macro_uk_bank_rate: time data '2026年03月' does not match format '%Y-%m-%d'
- macro_uk_core_cpi_monthly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_uk_core_cpi_yearly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_uk_cpi_monthly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_uk_cpi_yearly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_uk_gdp_quarterly: time data '2025第3季度' does not match format '%Y-%m-%d'
- macro_uk_gdp_yearly: time data '2024第4季度' does not match format '%Y-%m-%d'
- macro_uk_halifax_monthly: time data '2026年02月' does not match format '%Y-%m-%d'
- macro_uk_halifax_yearly: time data '2026年02月' does not match format '%Y-%m-%d'
- macro_uk_retail_monthly: time data '2026年01月' does not match format '%Y-%m-%d'
- macro_uk_retail_yearly: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_uk_rightmove_monthly: time data '2026年02月' does not match format '%Y-%m-%d'
- macro_uk_rightmove_yearly: time data '2026年02月' does not match format '%Y-%m-%d'
- macro_uk_trade: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_uk_unemployment_rate: time data '2025年12月' does not match format '%Y-%m-%d'
- macro_usa_phs: time data '2026年01月' does not match format '%Y-%m-%d'

### stock

- stock_account_statistics_em: time data '2023-08' does not match format '%Y-%m-%d'
- stock_board_concept_hist_min_em: unconverted data remains:  15:00
- stock_board_industry_hist_min_em: unconverted data remains:  15:00
- stock_changes_em: time data '14:55:45' does not match format '%Y-%m-%d'
- stock_financial_analysis_indicator_em: unconverted data remains:  00:00:00
- stock_financial_hk_analysis_indicator_em: unconverted data remains:  00:00:00
- stock_financial_hk_report_em: unconverted data remains:  00:00:00
- stock_financial_us_analysis_indicator_em: unconverted data remains:  00:00:00
- stock_financial_us_report_em: unconverted data remains:  00:00:00
- stock_hk_hist_min_em: unconverted data remains:  16:00:00
- stock_hk_hot_rank_detail_realtime_em: unconverted data remains:  08:40:00
- stock_hk_security_profile_em: unconverted data remains:  00:00:00
- stock_hk_spot: time data '2026/02/13 16:08:15' does not match format '%Y-%m-%d'
- stock_hold_control_cninfo: time data '71.43' does not match format '%Y-%m-%d'
- stock_hot_keyword_em: unconverted data remains:  08:00:00
- stock_hot_rank_detail_realtime_em: unconverted data remains:  08:40:00
- stock_hot_rank_relate_em: unconverted data remains:  07:00:00
- stock_intraday_em: time data '15:00:00' does not match format '%Y-%m-%d'
- stock_margin_detail_sse: time data '20230922' does not match format '%Y-%m-%d'
- stock_margin_sse: time data '20230922' does not match format '%Y-%m-%d'
- stock_us_hist_min_em: unconverted data remains:  05:00:00
- stock_zh_a_hist_min_em: unconverted data remains:  15:00:00
- stock_zh_a_hist_pre_min_em: unconverted data remains:  15:00:00

