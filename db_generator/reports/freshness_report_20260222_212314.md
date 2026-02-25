# 数据新鲜度检查报告

**检查时间**: 2026-02-22T21:23:13.492434
**新鲜度阈值**: 7 天

## 总体统计

- 检查数据库数: 9
- 总表数: 759
- 新鲜表数: 9
- 过期表数: 384
- 无日期字段表数: 258
- 空表数: 2
- 错误表数: 106

**新鲜度**: 2.3%

## 按数据库统计

### bond

- 总表数: 34
- 新鲜: 0
- 过期: 22
- 无日期字段: 11
- 空表: 0
- 错误: 1

### fund_private

- 总表数: 6
- 新鲜: 0
- 过期: 1
- 无日期字段: 5
- 空表: 0
- 错误: 0

### fund_public

- 总表数: 68
- 新鲜: 2
- 过期: 36
- 无日期字段: 26
- 空表: 0
- 错误: 4

### futures

- 总表数: 33
- 新鲜: 2
- 过期: 12
- 无日期字段: 16
- 空表: 0
- 错误: 3

### index

- 总表数: 82
- 新鲜: 1
- 过期: 58
- 无日期字段: 22
- 空表: 0
- 错误: 1

### macro

- 总表数: 206
- 新鲜: 0
- 过期: 111
- 无日期字段: 29
- 空表: 0
- 错误: 66

### qdii

- 总表数: 2
- 新鲜: 0
- 过期: 2
- 无日期字段: 0
- 空表: 0
- 错误: 0

### stock

- 总表数: 328
- 新鲜: 4
- 过期: 142
- 无日期字段: 149
- 空表: 2
- 错误: 31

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
| bond_info_cm | 2019-12-16 | 2260 | 发行日期 | 3 |
| bond_deal_summary_sse | 2021-01-04 | 1875 | 数据日期 | 14 |
| bond_cash_summary_sse | 2021-01-11 | 1868 | 数据日期 | 10 |
| bond_china_yield | 2021-01-22 | 1857 | 日期 | 738 |
| bond_cb_adj_logs_jsl | 2021-02-24 | 1824 | 新转股价生效日期 | 3 |
| bond_zh_hs_cov_daily | 2021-07-30 | 1668 | date | 4,806 |
| bond_zh_hs_daily | 2021-07-30 | 1668 | date | 4,806 |
| bond_local_government_issue_cninfo | 2021-11-03 | 1572 | 公告日期 | 1,449 |
| bond_treasure_issue_cninfo | 2021-11-08 | 1567 | 公告日期 | 104 |
| bond_cov_issue_cninfo | 2021-11-10 | 1565 | 公告日期 | 15 |
| bond_corporate_issue_cninfo | 2022-10-13 | 1228 | 公告日期 | 431 |
| bond_zh_cov_value_analysis | 2025-01-24 | 394 | 日期 | 1,457 |
| bond_zh_cov | 2026-02-05 | 17 | 申购日期 | 1,003 |
| bond_zh_cov_info_ths | 2026-02-05 | 17 | 申购日期 | 910 |
| bond_cov_stock_issue_cninfo | 2026-02-10 | 12 | 公告日期 | 111 |
| bond_debt_nafmii | 2026-02-12 | 10 | 更新日期 | 50 |
| bond_buy_back_hist_em | 2026-02-13 | 9 | 日期 | 4,783 |
| bond_composite_index_cbond | 2026-02-13 | 9 | date | 6,036 |
| bond_gb_us_sina | 2026-02-13 | 9 | date | 1,000 |
| bond_gb_zh_sina | 2026-02-13 | 9 | date | 1,000 |
| bond_new_composite_index_cbond | 2026-02-14 | 8 | date | 6,036 |
| bond_zh_us_rate | 2026-02-14 | 8 | 日期 | 9,191 |

### fund_private

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| amac_fund_abs | 2026-01-29 | 24 | 成立日期 | 11,040 |

### fund_public

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| fund_graded_fund_info_em | 2020-11-09 | 1931 | 净值日期 | 1,343 |
| fund_scale_structured_sina | 2021-01-01 | 1878 | 成立日期 | 401 |
| fund_linghuo_position_lg | 2023-11-03 | 842 | date | 304 |
| fund_announcement_personnel_em | 2024-12-28 | 421 | 公告日期 | 14 |
| fund_etf_scale_sse | 2025-01-15 | 403 | 统计日期 | 593 |
| fund_announcement_dividend_em | 2025-09-18 | 157 | 公告日期 | 15 |
| fund_money_fund_daily_em | 2025-12-11 | 73 | 成立日期 | 533 |
| fund_balance_position_lg | 2025-12-12 | 72 | date | 414 |
| fund_etf_dividend_sina | 2025-12-17 | 67 | 日期 | 18 |
| fund_fh_rank_em | 2025-12-22 | 62 | 成立日期 | 7,524 |
| fund_scale_close_sina | 2025-12-26 | 58 | 成立日期 | 179 |
| fund_fh_em | 2025-12-31 | 53 | 除息日期 | 7,500 |
| fund_hold_structure_em | 2025-12-31 | 53 | 截止日期 | 44 |
| fund_scale_change_em | 2025-12-31 | 53 | 截止日期 | 111 |
| fund_announcement_report_em | 2026-01-22 | 31 | 公告日期 | 100 |
| fund_stock_position_lg | 2026-02-06 | 16 | date | 422 |
| fund_etf_scale_szse | 2026-02-12 | 10 | 上市日期 | 921 |
| fund_hk_fund_hist_em | 2026-02-12 | 10 | 净值日期 | 1,000 |
| fund_hk_rank_em | 2026-02-12 | 10 | 日期 | 154 |
| fund_new_found_em | 2026-02-12 | 10 | 成立日期 | 5,786 |
| fund_aum_trend_em | 2026-02-13 | 9 | date | 21 |
| fund_etf_category_ths | 2026-02-13 | 9 | 查询日期 | 1,461 |
| fund_etf_hist_em | 2026-02-13 | 9 | 日期 | 1,035 |
| fund_etf_hist_sina | 2026-02-13 | 9 | date | 5,102 |
| fund_etf_spot_em | 2026-02-13 | 9 | 数据日期 | 1,383 |
| fund_etf_spot_ths | 2026-02-13 | 9 | 查询日期 | 1,461 |
| fund_exchange_rank_em | 2026-02-13 | 9 | 日期 | 1,418 |
| fund_info_index_em | 2026-02-13 | 9 | 日期 | 1,699 |
| fund_lof_hist_em | 2026-02-13 | 9 | 日期 | 2,953 |
| fund_open_fund_info_em | 2026-02-13 | 9 | 净值日期 | 3,495 |
| fund_open_fund_rank_em | 2026-02-13 | 9 | 日期 | 19,241 |
| fund_rating_sh | 2026-02-13 | 9 | 日期 | 4,817 |
| fund_rating_zs | 2026-02-13 | 9 | 日期 | 3,324 |
| fund_scale_open_sina | 2026-02-13 | 9 | 成立日期 | 6,344 |
| reits_hist_em | 2026-02-13 | 9 | 日期 | 294 |
| fund_money_fund_info_em | 2026-02-14 | 8 | 净值日期 | 4,540 |

### futures

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| futures_delivery_match_czce | 2021-01-06 | 1873 | 配对日期 | 27 |
| futures_hog_supply | 2026-01-07 | 46 | date | 90 |
| index_hog_spot_price | 2026-02-09 | 13 | 日期 | 559 |
| futures_zh_realtime | 2026-02-11 | 11 | tradedate | 13 |
| futures_comex_inventory | 2026-02-12 | 10 | 日期 | 1,246 |
| futures_foreign_commodity_realtime | 2026-02-12 | 10 | 日期 | 1 |
| futures_foreign_hist | 2026-02-13 | 9 | date | 2,540 |
| futures_global_hist_em | 2026-02-13 | 9 | 日期 | 3,729 |
| futures_hist_em | 2026-02-13 | 9 | 时间 | 2,902 |
| futures_inventory_em | 2026-02-13 | 9 | 日期 | 71 |
| futures_main_sina | 2026-02-13 | 9 | 日期 | 4,060 |
| futures_zh_daily_sina | 2026-02-13 | 9 | date | 4,103 |

### index

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| stock_zh_index_daily | 2019-01-30 | 2580 | date | 3,423 |
| index_volume_cflp | 2020-08-31 | 2001 | 日期 | 55 |
| index_analysis_monthly_sw | 2022-10-31 | 1210 | 发布日期 | 9 |
| index_analysis_daily_sw | 2022-11-03 | 1207 | 发布日期 | 9 |
| index_analysis_weekly_sw | 2022-11-04 | 1206 | 发布日期 | 9 |
| index_outer_quote_sugar_msweet | 2023-01-31 | 1118 | 日期 | 1,780 |
| index_hist_cni | 2024-01-12 | 772 | 日期 | 242 |
| stock_zh_index_hist_csindex | 2024-06-04 | 628 | 日期 | 1,464 |
| index_bi_cx | 2025-02-01 | 386 | 日期 | 110 |
| index_dei_cx | 2025-02-01 | 386 | 日期 | 110 |
| index_fi_cx | 2025-02-01 | 386 | 日期 | 110 |
| index_ii_cx | 2025-02-01 | 386 | 日期 | 110 |
| index_si_cx | 2025-02-01 | 386 | 日期 | 110 |
| index_stock_cons | 2025-12-15 | 69 | 纳入日期 | 40 |
| index_inner_quote_sugar_msweet | 2025-12-26 | 58 | 日期 | 3,567 |
| index_kq_fashion | 2025-12-31 | 53 | 日期 | 41 |
| index_awpr_cx | 2026-01-01 | 52 | 日期 | 126 |
| index_ci_cx | 2026-01-01 | 52 | 日期 | 126 |
| index_li_cx | 2026-01-01 | 52 | 日期 | 126 |
| index_neaw_cx | 2026-01-01 | 52 | 日期 | 126 |
| index_nei_cx | 2026-01-01 | 52 | 日期 | 117 |
| index_ti_cx | 2026-01-01 | 52 | 日期 | 126 |
| index_component_sw | 2026-01-05 | 48 | 计入日期 | 55 |
| index_detail_cni | 2026-01-30 | 23 | 日期 | 500 |
| index_detail_hist_cni | 2026-01-30 | 23 | 日期 | 500 |
| index_stock_cons_weight_csindex | 2026-01-30 | 23 | 日期 | 300 |
| index_pmi_com_cx | 2026-01-31 | 22 | 日期 | 142 |
| index_pmi_man_cx | 2026-01-31 | 22 | 日期 | 142 |
| index_pmi_ser_cx | 2026-01-31 | 22 | 日期 | 142 |
| drewry_wci_index | 2026-02-05 | 17 | date | 512 |
| stock_zh_index_value_csindex | 2026-02-10 | 12 | 日期 | 20 |
| index_price_cflp | 2026-02-11 | 11 | 日期 | 526 |
| spot_goods | 2026-02-11 | 11 | 日期 | 3,957 |
| index_hist_fund_sw | 2026-02-12 | 10 | 日期 | 4,889 |
| index_ai_cx | 2026-02-13 | 9 | 日期 | 1,243 |
| index_bei_cx | 2026-02-13 | 9 | 日期 | 2,221 |
| index_cci_cx | 2026-02-13 | 9 | 日期 | 4,155 |
| index_global_hist_em | 2026-02-13 | 9 | 日期 | 10,277 |
| index_hist_sw | 2026-02-13 | 9 | 日期 | 6,315 |
| index_neei_cx | 2026-02-13 | 9 | 日期 | 23 |
| index_option_1000index_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_100etf_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_300etf_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_300index_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_500etf_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_50etf_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_50index_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_cyb_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_option_kcb_qvix | 2026-02-13 | 9 | date | 2,671 |
| index_qli_cx | 2026-02-13 | 9 | 日期 | 1,895 |
| index_stock_cons_csindex | 2026-02-13 | 9 | 日期 | 300 |
| index_sugar_msweet | 2026-02-13 | 9 | 日期 | 4,863 |
| index_us_stock_sina | 2026-02-13 | 9 | date | 5,568 |
| index_zh_a_hist | 2026-02-13 | 9 | 日期 | 1,642 |
| stock_hk_index_daily_em | 2026-02-13 | 9 | date | 1,200 |
| stock_hk_index_daily_sina | 2026-02-13 | 9 | date | 2,752 |
| stock_zh_index_daily_em | 2026-02-13 | 9 | date | 1,251 |
| stock_zh_index_daily_tx | 2026-02-13 | 9 | date | 670 |

### macro

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| macro_usa_lmci | 2017-07-10 | 3149 | 日期 | 34 |
| macro_china_daily_energy | 2019-06-21 | 2438 | 日期 | 1,207 |
| macro_china_rmb | 2021-05-13 | 1746 | 日期 | 791 |
| macro_euro_lme_holding | 2021-09-03 | 1633 | 日期 | 756 |
| macro_usa_rig_count | 2024-02-23 | 730 | 日期 | 1,896 |
| macro_china_yw_electronic_index | 2024-05-31 | 632 | 日期 | 862 |
| macro_china_construction_price_index | 2024-11-26 | 453 | 日期 | 4,732 |
| macro_china_gdp_yearly | 2025-07-15 | 222 | 日期 | 61 |
| macro_usa_cb_consumer_confidence | 2025-08-26 | 180 | 日期 | 672 |
| macro_usa_house_price_index | 2025-08-26 | 180 | 日期 | 414 |
| macro_usa_spcs20 | 2025-08-26 | 180 | 日期 | 298 |
| macro_usa_pending_home_sales | 2025-08-28 | 178 | 日期 | 295 |
| macro_usa_core_pce_price | 2025-08-29 | 177 | 日期 | 670 |
| macro_usa_personal_spending | 2025-08-29 | 177 | 日期 | 668 |
| macro_china_non_man_pmi | 2025-08-31 | 175 | 日期 | 226 |
| macro_china_pmi_yearly | 2025-08-31 | 175 | 日期 | 250 |
| macro_china_cx_pmi_yearly | 2025-09-01 | 174 | 日期 | 219 |
| macro_euro_unemployment_rate_mom | 2025-09-01 | 174 | 日期 | 331 |
| macro_usa_ism_pmi | 2025-09-02 | 173 | 日期 | 671 |
| macro_euro_ppi_mom | 2025-09-03 | 172 | 日期 | 538 |
| macro_usa_factory_orders | 2025-09-03 | 172 | 日期 | 403 |
| macro_euro_retail_sales_mom | 2025-09-04 | 171 | 日期 | 310 |
| macro_usa_adp_employment | 2025-09-04 | 171 | 日期 | 293 |
| macro_usa_ism_non_pmi | 2025-09-04 | 171 | 日期 | 342 |
| macro_usa_job_cuts | 2025-09-04 | 171 | 日期 | 382 |
| macro_usa_trade_balance | 2025-09-04 | 171 | 日期 | 670 |
| macro_euro_employment_change_qoq | 2025-09-05 | 170 | 日期 | 100 |
| macro_usa_non_farm | 2025-09-05 | 170 | 日期 | 669 |
| macro_usa_unemployment_rate | 2025-09-05 | 170 | 日期 | 669 |
| macro_china_fx_reserves_yearly | 2025-09-07 | 168 | 日期 | 132 |
| macro_china_exports_yoy | 2025-09-08 | 167 | 日期 | 542 |
| macro_china_imports_yoy | 2025-09-08 | 167 | 日期 | 381 |
| macro_china_trade_balance | 2025-09-08 | 167 | 日期 | 565 |
| macro_euro_sentix_investor_confidence | 2025-09-08 | 167 | 日期 | 280 |
| macro_usa_nfib_small_business | 2025-09-09 | 166 | 日期 | 525 |
| macro_china_cpi_monthly | 2025-09-10 | 165 | 日期 | 357 |
| macro_china_cpi_yearly | 2025-09-10 | 165 | 日期 | 477 |
| macro_china_ppi_yearly | 2025-09-10 | 165 | 日期 | 363 |
| macro_usa_api_crude_stock | 2025-09-10 | 165 | 日期 | 705 |
| macro_usa_core_ppi | 2025-09-10 | 165 | 日期 | 210 |
| macro_usa_eia_crude_rate | 2025-09-10 | 165 | 日期 | 1,228 |
| macro_usa_ppi | 2025-09-10 | 165 | 日期 | 213 |
| macro_usa_core_cpi_monthly | 2025-09-11 | 164 | 日期 | 669 |
| macro_usa_cpi_monthly | 2025-09-11 | 164 | 日期 | 669 |
| macro_usa_initial_jobless | 2025-09-11 | 164 | 日期 | 1,375 |
| macro_china_m2_yearly | 2025-09-12 | 163 | 日期 | 395 |
| macro_usa_michigan_consumer_sentiment | 2025-09-12 | 163 | 日期 | 811 |
| macro_china_industrial_production_yoy | 2025-09-15 | 160 | 日期 | 413 |
| macro_euro_trade_balance | 2025-09-15 | 160 | 日期 | 321 |
| macro_euro_industrial_production_mom | 2025-09-16 | 159 | 日期 | 421 |
| macro_euro_zew_economic_sentiment | 2025-09-16 | 159 | 日期 | 215 |
| macro_usa_business_inventories | 2025-09-16 | 159 | 日期 | 403 |
| macro_usa_export_price | 2025-09-16 | 159 | 日期 | 442 |
| macro_usa_import_price | 2025-09-16 | 159 | 日期 | 442 |
| macro_usa_industrial_production | 2025-09-16 | 159 | 日期 | 669 |
| macro_usa_nahb_house_market_index | 2025-09-16 | 159 | 日期 | 489 |
| macro_usa_retail_sales | 2025-09-16 | 159 | 日期 | 403 |
| macro_euro_cpi_mom | 2025-09-17 | 158 | 日期 | 495 |
| macro_euro_cpi_yoy | 2025-09-17 | 158 | 日期 | 630 |
| macro_euro_gdp_yoy | 2025-09-17 | 158 | 日期 | 495 |
| macro_usa_building_permits | 2025-09-17 | 158 | 日期 | 246 |
| macro_usa_house_starts | 2025-09-17 | 158 | 日期 | 667 |
| macro_euro_current_account_mom | 2025-09-18 | 157 | 日期 | 214 |
| macro_euro_manufacturing_pmi | 2025-09-23 | 152 | 日期 | 426 |
| macro_usa_current_account | 2025-09-23 | 152 | 日期 | 71 |
| macro_usa_exist_home_sales | 2025-09-23 | 152 | 日期 | 669 |
| macro_usa_pmi | 2025-09-23 | 152 | 日期 | 319 |
| macro_usa_new_home_sales | 2025-09-24 | 151 | 日期 | 669 |
| macro_usa_durable_goods_orders | 2025-09-25 | 150 | 日期 | 221 |
| macro_usa_gdp_monthly | 2025-09-25 | 150 | 日期 | 210 |
| macro_usa_real_consumer_spending | 2025-09-25 | 150 | 日期 | 146 |
| macro_china_cx_services_pmi_yearly | 2025-09-30 | 145 | 日期 | 166 |
| macro_euro_services_pmi | 2025-10-03 | 142 | 日期 | 425 |
| macro_usa_services_pmi | 2025-10-03 | 142 | 日期 | 303 |
| news_economic_baidu | 2025-11-26 | 88 | 日期 | 99 |
| macro_china_insurance_income | 2025-12-01 | 83 | 日期 | 257 |
| macro_china_mobile_number | 2025-12-01 | 83 | 日期 | 168 |
| macro_china_real_estate | 2025-12-01 | 83 | 日期 | 326 |
| macro_china_bank_financing | 2026-01-01 | 52 | 日期 | 265 |
| macro_china_lpi_index | 2026-01-01 | 52 | 日期 | 149 |
| macro_china_new_house_price | 2026-01-01 | 52 | 日期 | 362 |
| macro_china_lpr | 2026-01-20 | 33 | TRADE_DATE | 1,568 |
| macro_usa_cpi_yoy | 2026-02-01 | 21 | 时间 | 217 |
| macro_usa_crude_inner | 2026-02-06 | 16 | 日期 | 2,246 |
| macro_china_freight_index | 2026-02-10 | 12 | 截止日期 | 4,967 |
| macro_china_hk_market_info | 2026-02-10 | 12 | 日期 | 2,187 |
| macro_usa_cftc_c_holding | 2026-02-10 | 12 | 日期 | 1,905 |
| macro_usa_cftc_merchant_currency_holding | 2026-02-10 | 12 | 日期 | 1,905 |
| macro_usa_cftc_merchant_goods_holding | 2026-02-10 | 12 | 日期 | 1,905 |
| macro_usa_cftc_nc_holding | 2026-02-10 | 12 | 日期 | 1,905 |
| macro_china_market_margin_sh | 2026-02-12 | 10 | 日期 | 3,854 |
| macro_china_market_margin_sz | 2026-02-12 | 10 | 日期 | 3,656 |
| macro_china_au_report | 2026-02-13 | 9 | 日期 | 35,581 |
| macro_china_bdti_index | 2026-02-13 | 9 | 日期 | 5,869 |
| macro_china_bsi_index | 2026-02-13 | 9 | 日期 | 4,926 |
| macro_cons_gold | 2026-02-13 | 9 | 日期 | 2,748 |
| macro_cons_silver | 2026-02-13 | 9 | 日期 | 1,552 |
| macro_euro_lme_stock | 2026-02-13 | 9 | 日期 | 2,612 |
| macro_global_sox_index | 2026-02-13 | 9 | 日期 | 7,933 |
| macro_shipping_bci | 2026-02-13 | 9 | 日期 | 6,712 |
| macro_shipping_bcti | 2026-02-13 | 9 | 日期 | 5,872 |
| macro_shipping_bdi | 2026-02-13 | 9 | 日期 | 9,392 |
| macro_shipping_bpi | 2026-02-13 | 9 | 日期 | 6,675 |
| macro_usa_cme_merchant_goods_holding | 2026-02-13 | 9 | 日期 | 30,129 |
| macro_china_agricultural_index | 2026-02-14 | 8 | 日期 | 4,387 |
| macro_china_agricultural_product | 2026-02-14 | 8 | 日期 | 5,586 |
| macro_china_commodity_price_index | 2026-02-14 | 8 | 日期 | 4,388 |
| macro_china_construction_index | 2026-02-14 | 8 | 日期 | 3,865 |
| macro_china_energy_index | 2026-02-14 | 8 | 日期 | 4,387 |
| macro_china_shibor_all | 2026-02-14 | 8 | 日期 | 2,225 |
| macro_china_vegetable_basket | 2026-02-14 | 8 | 日期 | 5,586 |

### qdii

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| qdii_e_index_jsl | 2026-02-12 | 10 | 净值日期 | 20 |
| qdii_a_index_jsl | 2026-02-13 | 9 | 净值日期 | 20 |

### stock

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| stock_profile_cninfo | 1995-10-25 | 11078 | 成立日期 | 1 |
| stock_ipo_summary_cninfo | 2002-12-13 | 8472 | 招股公告日期 | 1 |
| stock_hk_company_profile_em | 2005-08-31 | 7480 | 公司成立日期 | 1 |
| stock_cash_flow_sheet_by_report_delisted_em | 2007-12-31 | 6628 | REPORT_DATE | 21 |
| stock_balance_sheet_by_report_delisted_em | 2009-12-31 | 5897 | REPORT_DATE | 38 |
| stock_profit_sheet_by_report_delisted_em | 2009-12-31 | 5897 | REPORT_DATE | 39 |
| stock_info_sz_delist | 2019-10-29 | 2308 | 上市日期 | 200 |
| stock_zh_ah_daily | 2019-12-31 | 2245 | 日期 | 7,412 |
| stock_yysj_em | 2020-05-06 | 2118 | 一次变更日期 | 3,613 |
| stock_info_sh_delist | 2020-06-23 | 2070 | 上市日期 | 149 |
| stock_yjyg_em | 2020-07-08 | 2055 | 公告日期 | 2,387 |
| stock_restricted_release_queue_sina | 2020-09-04 | 1997 | 解禁日期 | 8 |
| stock_hold_num_cninfo | 2021-06-30 | 1698 | 变动日期 | 4,151 |
| stock_share_hold_change_sse | 2021-07-15 | 1683 | 变动日期 | 27 |
| stock_cg_equity_mortgage_cninfo | 2021-09-30 | 1606 | 公告日期 | 103 |
| stock_industry_change_cninfo | 2021-12-17 | 1528 | 变更日期 | 11 |
| stock_dzjy_mrmx | 2022-01-04 | 1510 | 交易日期 | 3 |
| stock_dzjy_mrtj | 2022-01-05 | 1509 | 交易日期 | 80 |
| stock_allotment_cninfo | 2022-02-10 | 1473 | 上市公告日期 | 1 |
| stock_board_industry_hist_em | 2022-04-01 | 1423 | 日期 | 82 |
| stock_notice_report | 2022-05-11 | 1383 | 公告日期 | 2,378 |
| stock_hk_indicator_eniu | 2022-07-13 | 1320 | date | 3,740 |
| stock_add_stock | 2022-11-24 | 1186 | 公告日期 | 1 |
| stock_board_concept_hist_em | 2022-11-28 | 1182 | 日期 | 218 |
| stock_share_hold_change_bse | 2023-07-28 | 940 | 变动日期 | 8 |
| stock_zdhtmx_em | 2023-08-14 | 923 | 签署日期 | 4,077 |
| stock_rank_forecast_cninfo | 2023-08-17 | 920 | 发布日期 | 391 |
| stock_yjkb_em | 2023-08-18 | 919 | 公告日期 | 1,657 |
| stock_zh_a_gdhs | 2023-11-14 | 831 | 公告日期 | 5,081 |
| stock_pg_em | 2023-11-30 | 815 | 缴款起始日期 | 991 |
| stock_board_industry_index_ths | 2024-01-08 | 776 | 日期 | 975 |
| stock_hsgt_stock_statistics_em | 2024-01-10 | 774 | 持股日期 | 2 |
| stock_hk_hist | 2024-03-11 | 713 | 日期 | 4,851 |
| stock_hold_management_person_em | 2024-04-12 | 681 | 日期 | 4 |
| stock_lhb_jgmmtj_em | 2024-04-30 | 663 | 上榜日期 | 377 |
| stock_sy_yq_em | 2024-07-13 | 589 | 公告日期 | 4 |
| stock_hsgt_hold_stock_em | 2024-08-16 | 555 | 日期 | 1,336 |
| stock_hsgt_individual_em | 2024-08-16 | 555 | 持股日期 | 1,672 |
| stock_share_change_cninfo | 2024-08-29 | 542 | 公告日期 | 41 |
| stock_gpzy_pledge_ratio_em | 2024-09-06 | 534 | 交易日期 | 2,294 |
| stock_fhps_em | 2024-11-07 | 472 | 最新公告日期 | 3,860 |
| stock_yzxdr_em | 2024-11-08 | 471 | 公告日期 | 4,620 |
| stock_analyst_rank_em | 2024-12-31 | 418 | 更新日期 | 100 |
| stock_board_concept_index_ths | 2025-02-28 | 359 | 日期 | 1,248 |
| stock_fhps_detail_em | 2025-04-01 | 327 | 业绩披露日期 | 11 |
| stock_history_dividend_detail | 2025-04-01 | 327 | 公告日期 | 35 |
| stock_lhb_yyb_detail_em | 2025-06-13 | 254 | 交易日期 | 103 |
| stock_hk_dividend_payout_em | 2025-06-20 | 247 | 最新公告日期 | 19 |
| stock_zygc_em | 2025-06-30 | 237 | 报告日期 | 73 |
| stock_shareholder_change_ths | 2025-08-05 | 201 | 公告日期 | 10 |
| stock_management_change_ths | 2025-09-12 | 163 | 变动日期 | 19 |
| stock_history_dividend | 2025-09-26 | 149 | 上市日期 | 5,675 |
| stock_zcfz_bj_em | 2025-09-29 | 146 | 公告日期 | 284 |
| stock_circulate_stock_holder | 2025-09-30 | 145 | 截止日期 | 870 |
| stock_financial_abstract_new_ths | 2025-09-30 | 145 | report_date | 1,200 |
| stock_financial_benefit_new_ths | 2025-09-30 | 145 | report_date | 2,550 |
| stock_financial_cash_new_ths | 2025-09-30 | 145 | report_date | 4,500 |
| stock_financial_debt_new_ths | 2025-09-30 | 145 | report_date | 5,950 |
| stock_dividend_cninfo | 2025-10-10 | 135 | 实施方案公告日期 | 27 |
| stock_zh_a_gdhs_detail_em | 2025-10-25 | 120 | 股东户数公告日期 | 64 |
| stock_research_report_em | 2025-10-28 | 117 | 日期 | 224 |
| stock_fhps_detail_ths | 2025-10-29 | 116 | 董事会日期 | 21 |
| stock_hk_fhpx_detail_ths | 2025-11-13 | 101 | 公告日期 | 91 |
| news_report_time_baidu | 2025-11-26 | 88 | 发布日期 | 67 |
| news_trade_notify_suspend_baidu | 2025-11-26 | 88 | 公告日期 | 8 |
| stock_analyst_detail_em | 2025-11-26 | 88 | 调入日期 | 4 |
| stock_zh_a_gbjg_em | 2025-12-17 | 67 | 变更日期 | 13 |
| stock_main_stock_holder | 2025-12-26 | 58 | 截至日期 | 797 |
| stock_industry_clf_hist_sw | 2025-12-29 | 55 | start_date | 12,717 |
| stock_fund_stock_holder | 2025-12-31 | 53 | 截止日期 | 992 |
| stock_esg_rft_sina | 2026-01-30 | 23 | ESG评分日期 | 100 |
| stock_esg_zd_sina | 2026-01-31 | 22 | 评分日期 | 8,020 |
| stock_yjbb_em | 2026-01-31 | 22 | 最新公告日期 | 5,095 |
| stock_zcfz_em | 2026-01-31 | 22 | 公告日期 | 5,078 |
| stock_info_sz_name_code | 2026-02-03 | 19 | A股上市日期 | 2,883 |
| stock_hk_profit_forecast_et | 2026-02-05 | 17 | 更新日期 | 56 |
| stock_qbzf_em | 2026-02-05 | 17 | 发行日期 | 5,720 |
| stock_info_sz_change_name | 2026-02-06 | 16 | 变更日期 | 1,730 |
| stock_register_sh | 2026-02-08 | 14 | 更新日期 | 891 |
| stock_hold_management_detail_cninfo | 2026-02-10 | 12 | 截止日期 | 6,941 |
| stock_info_bj_name_code | 2026-02-10 | 12 | 上市日期 | 293 |
| stock_info_sh_name_code | 2026-02-10 | 12 | 上市日期 | 1,703 |
| stock_us_valuation_baidu | 2026-02-10 | 12 | date | 250 |
| stock_dxsyl_em | 2026-02-11 | 11 | 上市日期 | 3,628 |
| stock_hk_valuation_baidu | 2026-02-11 | 11 | date | 365 |
| stock_new_a_spot_em | 2026-02-11 | 11 | 上市日期 | 88 |
| stock_register_kcb | 2026-02-11 | 11 | 更新日期 | 909 |
| stock_us_daily | 2026-02-11 | 11 | date | 2,657 |
| stock_xgsr_ths | 2026-02-11 | 11 | 上市日期 | 3,764 |
| stock_zh_valuation_baidu | 2026-02-11 | 11 | date | 365 |
| stock_a_high_low_statistics | 2026-02-12 | 10 | date | 500 |
| stock_a_ttm_lyr | 2026-02-12 | 10 | date | 5,125 |
| stock_gpzy_pledge_ratio_detail_em | 2026-02-12 | 10 | 质押开始日期 | 124,261 |
| stock_hold_change_cninfo | 2026-02-12 | 10 | 公告日期 | 5,563 |
| stock_margin_account_info | 2026-02-12 | 10 | 日期 | 3,249 |
| stock_new_ipo_cninfo | 2026-02-12 | 10 | 上市日期 | 529 |
| stock_register_sz | 2026-02-12 | 10 | 更新日期 | 516 |
| stock_a_all_pb | 2026-02-13 | 9 | date | 5,124 |
| stock_a_congestion_lg | 2026-02-13 | 9 | date | 968 |
| stock_a_gxl_lg | 2026-02-13 | 9 | 日期 | 5,131 |
| stock_buffett_index_lg | 2026-02-13 | 9 | 日期 | 5,068 |
| stock_comment_detail_scrd_desire_em | 2026-02-13 | 9 | 交易日期 | 5 |
| stock_concept_fund_flow_hist | 2026-02-13 | 9 | 日期 | 120 |
| stock_cyq_em | 2026-02-13 | 9 | 日期 | 90 |
| stock_dzjy_sctj | 2026-02-13 | 9 | 交易日期 | 4,500 |
| stock_ebs_lg | 2026-02-13 | 9 | 日期 | 5,065 |
| stock_esg_msci_sina | 2026-02-13 | 9 | 评级日期 | 5,071 |
| stock_gpzy_profile_em | 2026-02-13 | 9 | 交易日期 | 610 |
| stock_hk_daily | 2026-02-13 | 9 | date | 5,389 |
| stock_hold_management_detail_em | 2026-02-13 | 9 | 日期 | 166,021 |
| stock_hsgt_fund_min_em | 2026-02-13 | 9 | 日期 | 241 |
| stock_hsgt_hist_em | 2026-02-13 | 9 | 日期 | 2,616 |
| stock_index_pb_lg | 2026-02-13 | 9 | 日期 | 5,130 |
| stock_index_pe_lg | 2026-02-13 | 9 | 日期 | 5,070 |
| stock_individual_fund_flow | 2026-02-13 | 9 | 日期 | 120 |
| stock_inner_trade_xq | 2026-02-13 | 9 | 变动日期 | 17,604 |
| stock_ipo_declare_em | 2026-02-13 | 9 | 更新日期 | 3,775 |
| stock_jgdy_tj_em | 2026-02-13 | 9 | 接待日期 | 23,884 |
| stock_lhb_jgmx_sina | 2026-02-13 | 9 | 交易日期 | 190 |
| stock_lrb_em | 2026-02-13 | 9 | 公告日期 | 5,163 |
| stock_market_fund_flow | 2026-02-13 | 9 | 日期 | 120 |
| stock_register_all_em | 2026-02-13 | 9 | 更新日期 | 4,211 |
| stock_register_bj | 2026-02-13 | 9 | 更新日期 | 760 |
| stock_register_cyb | 2026-02-13 | 9 | 更新日期 | 1,135 |
| stock_sector_fund_flow_hist | 2026-02-13 | 9 | 日期 | 120 |
| stock_sgt_reference_exchange_rate_sse | 2026-02-13 | 9 | 适用日期 | 2,000 |
| stock_sgt_reference_exchange_rate_szse | 2026-02-13 | 9 | 适用日期 | 2,175 |
| stock_sgt_settlement_exchange_rate_sse | 2026-02-13 | 9 | 适用日期 | 2,000 |
| stock_sgt_settlement_exchange_rate_szse | 2026-02-13 | 9 | 适用日期 | 2,168 |
| stock_sy_em | 2026-02-13 | 9 | 公告日期 | 2,618 |
| stock_us_hist | 2026-02-13 | 9 | 日期 | 10,061 |
| stock_value_em | 2026-02-13 | 9 | 数据日期 | 1,676 |
| stock_xjll_em | 2026-02-13 | 9 | 公告日期 | 5,157 |
| stock_zh_a_cdr_daily | 2026-02-13 | 9 | date | 1,288 |
| stock_zh_a_daily | 2026-02-13 | 9 | date | 2,178 |
| stock_zh_a_hist | 2026-02-13 | 9 | 日期 | 8,339 |
| stock_zh_a_hist_tx | 2026-02-13 | 9 | date | 8,350 |
| stock_zh_b_daily | 2026-02-13 | 9 | date | 7,792 |
| stock_zh_kcb_daily | 2026-02-13 | 9 | date | 1,504 |
| stock_institute_recommend_detail | 2026-02-14 | 8 | 评级日期 | 681 |
| stock_ipo_tutor_em | 2026-02-14 | 8 | 备案日期 | 5,228 |
| stock_repurchase_em | 2026-02-14 | 8 | 最新公告日期 | 4,978 |

## 空表列表

### stock

- stock_hold_control_cninfo
- stock_us_spot

## 错误表列表

### bond

- bond_cov_comparison: 'int' object has no attribute 'strftime'

### fund_public

- fund_aum_em: time data '12-31' does not match format '%Y-%m-%d'
- fund_etf_hist_min_em: unconverted data remains:  15:00:00
- fund_lof_hist_min_em: unconverted data remains:  15:00:00
- fund_overview_em: time data '2022年05月12日' does not match format '%Y-%m-%d'

### futures

- futures_settlement_price_sgx: 'int' object has no attribute 'strftime'
- futures_zh_minute_sina: unconverted data remains:  15:00:00
- get_futures_daily: 'int' object has no attribute 'strftime'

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
- macro_china_urban_unemployment: 'int' object has no attribute 'strftime'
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
- stock_balance_sheet_by_report_em: unconverted data remains:  00:00:00
- stock_balance_sheet_by_yearly_em: unconverted data remains:  00:00:00
- stock_board_concept_hist_min_em: unconverted data remains:  15:00
- stock_board_industry_hist_min_em: unconverted data remains:  15:00
- stock_cash_flow_sheet_by_quarterly_em: unconverted data remains:  00:00:00
- stock_cash_flow_sheet_by_report_em: unconverted data remains:  00:00:00
- stock_cash_flow_sheet_by_yearly_em: unconverted data remains:  00:00:00
- stock_changes_em: time data '14:55:45' does not match format '%Y-%m-%d'
- stock_financial_analysis_indicator_em: unconverted data remains:  00:00:00
- stock_financial_hk_analysis_indicator_em: unconverted data remains:  00:00:00
- stock_financial_hk_report_em: unconverted data remains:  00:00:00
- stock_financial_report_sina: 'int' object has no attribute 'strftime'
- stock_financial_us_analysis_indicator_em: unconverted data remains:  00:00:00
- stock_financial_us_report_em: unconverted data remains:  00:00:00
- stock_hk_hist_min_em: unconverted data remains:  16:00:00
- stock_hk_hot_rank_detail_realtime_em: unconverted data remains:  17:10:00
- stock_hk_security_profile_em: unconverted data remains:  00:00:00
- stock_hk_spot: time data '2026/02/13 16:08:15' does not match format '%Y-%m-%d'
- stock_hot_keyword_em: unconverted data remains:  17:00:00
- stock_hot_rank_detail_realtime_em: unconverted data remains:  17:20:00
- stock_hot_rank_relate_em: unconverted data remains:  16:00:00
- stock_intraday_em: time data '15:00:00' does not match format '%Y-%m-%d'
- stock_margin_detail_sse: 'int' object has no attribute 'strftime'
- stock_margin_sse: 'int' object has no attribute 'strftime'
- stock_profit_sheet_by_quarterly_em: unconverted data remains:  00:00:00
- stock_profit_sheet_by_report_em: unconverted data remains:  00:00:00
- stock_profit_sheet_by_yearly_em: unconverted data remains:  00:00:00
- stock_us_hist_min_em: unconverted data remains:  05:00:00
- stock_zh_a_hist_min_em: unconverted data remains:  15:00:00
- stock_zh_a_hist_pre_min_em: unconverted data remains:  15:00:00

