# 数据新鲜度检查报告

**检查时间**: 2026-02-21T11:05:55.863712
**新鲜度阈值**: 30 天

## 总体统计

- 检查数据库数: 9
- 总表数: 824
- 新鲜表数: 184
- 过期表数: 192
- 无日期字段表数: 236
- 空表数: 114
- 错误表数: 98

**新鲜度**: 48.9%

## 按数据库统计

### bond

- 总表数: 39
- 新鲜: 10
- 过期: 12
- 无日期字段: 10
- 空表: 6
- 错误: 1

### fund_private

- 总表数: 14
- 新鲜: 1
- 过期: 0
- 无日期字段: 5
- 空表: 8
- 错误: 0

### fund_public

- 总表数: 66
- 新鲜: 21
- 过期: 14
- 无日期字段: 22
- 空表: 5
- 错误: 4

### futures

- 总表数: 49
- 新鲜: 12
- 过期: 2
- 无日期字段: 13
- 空表: 19
- 错误: 3

### index

- 总表数: 87
- 新鲜: 36
- 过期: 23
- 无日期字段: 22
- 空表: 5
- 错误: 1

### macro

- 总表数: 214
- 新鲜: 29
- 过期: 81
- 无日期字段: 27
- 空表: 11
- 错误: 66

### qdii

- 总表数: 3
- 新鲜: 2
- 过期: 0
- 无日期字段: 0
- 空表: 1
- 错误: 0

### stock

- 总表数: 352
- 新鲜: 73
- 过期: 60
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
| bond_info_cm | 2019-12-16 | 2259 | 发行日期 | 3 |
| bond_deal_summary_sse | 2021-01-04 | 1874 | 数据日期 | 14 |
| bond_cash_summary_sse | 2021-01-11 | 1867 | 数据日期 | 10 |
| bond_china_yield | 2021-01-22 | 1856 | 日期 | 738 |
| bond_cb_adj_logs_jsl | 2021-02-24 | 1823 | 新转股价生效日期 | 3 |
| bond_zh_hs_cov_daily | 2021-07-30 | 1667 | date | 4,806 |
| bond_zh_hs_daily | 2021-07-30 | 1667 | date | 4,806 |
| bond_local_government_issue_cninfo | 2021-11-03 | 1571 | 公告日期 | 1,449 |
| bond_treasure_issue_cninfo | 2021-11-08 | 1566 | 公告日期 | 104 |
| bond_cov_issue_cninfo | 2021-11-10 | 1564 | 公告日期 | 15 |
| bond_corporate_issue_cninfo | 2022-10-13 | 1227 | 公告日期 | 431 |
| bond_zh_cov_value_analysis | 2025-01-24 | 393 | 日期 | 1,457 |

### fund_public

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| fund_graded_fund_info_em | 2020-11-09 | 1930 | 净值日期 | 1,343 |
| fund_scale_structured_sina | 2021-01-01 | 1877 | 成立日期 | 402 |
| fund_etf_fund_info_em | 2021-08-03 | 1663 | 净值日期 | 1,568 |
| fund_linghuo_position_lg | 2023-11-03 | 841 | date | 304 |
| fund_announcement_personnel_em | 2024-12-28 | 420 | 公告日期 | 14 |
| fund_etf_scale_sse | 2025-01-15 | 402 | 统计日期 | 593 |
| fund_announcement_dividend_em | 2025-09-18 | 156 | 公告日期 | 15 |
| fund_balance_position_lg | 2025-12-12 | 71 | date | 414 |
| fund_etf_dividend_sina | 2025-12-17 | 66 | 日期 | 18 |
| fund_fh_rank_em | 2025-12-22 | 61 | 成立日期 | 7,524 |
| fund_scale_close_sina | 2025-12-26 | 57 | 成立日期 | 179 |
| fund_fh_em | 2025-12-31 | 52 | 除息日期 | 7,500 |
| fund_hold_structure_em | 2025-12-31 | 52 | 截止日期 | 44 |
| fund_scale_change_em | 2025-12-31 | 52 | 截止日期 | 111 |

### futures

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| futures_delivery_match_czce | 2021-01-06 | 1872 | 配对日期 | 27 |
| futures_hog_supply | 2026-01-07 | 45 | date | 90 |

### index

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| stock_zh_index_daily | 2019-01-30 | 2579 | date | 3,423 |
| index_volume_cflp | 2020-08-31 | 2000 | 日期 | 55 |
| index_analysis_monthly_sw | 2022-10-31 | 1209 | 发布日期 | 9 |
| index_analysis_daily_sw | 2022-11-03 | 1206 | 发布日期 | 9 |
| index_analysis_weekly_sw | 2022-11-04 | 1205 | 发布日期 | 9 |
| index_outer_quote_sugar_msweet | 2023-01-31 | 1117 | 日期 | 1,780 |
| index_hist_cni | 2024-01-12 | 771 | 日期 | 242 |
| stock_zh_index_hist_csindex | 2024-06-04 | 627 | 日期 | 1,464 |
| index_bi_cx | 2025-02-01 | 385 | 日期 | 110 |
| index_dei_cx | 2025-02-01 | 385 | 日期 | 110 |
| index_fi_cx | 2025-02-01 | 385 | 日期 | 110 |
| index_ii_cx | 2025-02-01 | 385 | 日期 | 110 |
| index_si_cx | 2025-02-01 | 385 | 日期 | 110 |
| index_stock_cons | 2025-12-15 | 68 | 纳入日期 | 40 |
| index_inner_quote_sugar_msweet | 2025-12-26 | 57 | 日期 | 3,567 |
| index_kq_fashion | 2025-12-31 | 52 | 日期 | 41 |
| index_awpr_cx | 2026-01-01 | 51 | 日期 | 126 |
| index_ci_cx | 2026-01-01 | 51 | 日期 | 126 |
| index_li_cx | 2026-01-01 | 51 | 日期 | 126 |
| index_neaw_cx | 2026-01-01 | 51 | 日期 | 126 |
| index_nei_cx | 2026-01-01 | 51 | 日期 | 117 |
| index_ti_cx | 2026-01-01 | 51 | 日期 | 126 |
| index_component_sw | 2026-01-05 | 47 | 计入日期 | 55 |

### macro

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| macro_usa_lmci | 2017-07-10 | 3148 | 日期 | 34 |
| macro_china_daily_energy | 2019-06-21 | 2437 | 日期 | 1,207 |
| macro_euro_lme_holding | 2021-09-03 | 1632 | 日期 | 756 |
| macro_usa_rig_count | 2024-02-23 | 729 | 日期 | 1,896 |
| macro_china_yw_electronic_index | 2024-05-31 | 631 | 日期 | 862 |
| macro_china_construction_price_index | 2024-11-26 | 452 | 日期 | 4,732 |
| macro_china_gdp_yearly | 2025-07-15 | 221 | 日期 | 61 |
| macro_usa_cb_consumer_confidence | 2025-08-26 | 179 | 日期 | 672 |
| macro_usa_house_price_index | 2025-08-26 | 179 | 日期 | 414 |
| macro_usa_spcs20 | 2025-08-26 | 179 | 日期 | 298 |
| macro_usa_pending_home_sales | 2025-08-28 | 177 | 日期 | 295 |
| macro_usa_core_pce_price | 2025-08-29 | 176 | 日期 | 670 |
| macro_usa_personal_spending | 2025-08-29 | 176 | 日期 | 668 |
| macro_china_non_man_pmi | 2025-08-31 | 174 | 日期 | 226 |
| macro_china_pmi_yearly | 2025-08-31 | 174 | 日期 | 250 |
| macro_china_cx_pmi_yearly | 2025-09-01 | 173 | 日期 | 219 |
| macro_euro_unemployment_rate_mom | 2025-09-01 | 173 | 日期 | 331 |
| macro_usa_ism_pmi | 2025-09-02 | 172 | 日期 | 671 |
| macro_euro_ppi_mom | 2025-09-03 | 171 | 日期 | 538 |
| macro_usa_factory_orders | 2025-09-03 | 171 | 日期 | 403 |
| macro_euro_retail_sales_mom | 2025-09-04 | 170 | 日期 | 310 |
| macro_usa_adp_employment | 2025-09-04 | 170 | 日期 | 293 |
| macro_usa_ism_non_pmi | 2025-09-04 | 170 | 日期 | 342 |
| macro_usa_job_cuts | 2025-09-04 | 170 | 日期 | 382 |
| macro_usa_trade_balance | 2025-09-04 | 170 | 日期 | 670 |
| macro_euro_employment_change_qoq | 2025-09-05 | 169 | 日期 | 100 |
| macro_usa_non_farm | 2025-09-05 | 169 | 日期 | 669 |
| macro_usa_unemployment_rate | 2025-09-05 | 169 | 日期 | 669 |
| macro_china_fx_reserves_yearly | 2025-09-07 | 167 | 日期 | 132 |
| macro_china_exports_yoy | 2025-09-08 | 166 | 日期 | 542 |
| macro_china_imports_yoy | 2025-09-08 | 166 | 日期 | 381 |
| macro_china_trade_balance | 2025-09-08 | 166 | 日期 | 565 |
| macro_euro_sentix_investor_confidence | 2025-09-08 | 166 | 日期 | 280 |
| macro_usa_nfib_small_business | 2025-09-09 | 165 | 日期 | 525 |
| macro_china_cpi_monthly | 2025-09-10 | 164 | 日期 | 357 |
| macro_china_cpi_yearly | 2025-09-10 | 164 | 日期 | 477 |
| macro_china_ppi_yearly | 2025-09-10 | 164 | 日期 | 363 |
| macro_usa_api_crude_stock | 2025-09-10 | 164 | 日期 | 705 |
| macro_usa_core_ppi | 2025-09-10 | 164 | 日期 | 210 |
| macro_usa_eia_crude_rate | 2025-09-10 | 164 | 日期 | 1,228 |
| macro_usa_ppi | 2025-09-10 | 164 | 日期 | 213 |
| macro_usa_core_cpi_monthly | 2025-09-11 | 163 | 日期 | 669 |
| macro_usa_cpi_monthly | 2025-09-11 | 163 | 日期 | 669 |
| macro_usa_initial_jobless | 2025-09-11 | 163 | 日期 | 1,375 |
| macro_china_m2_yearly | 2025-09-12 | 162 | 日期 | 395 |
| macro_usa_michigan_consumer_sentiment | 2025-09-12 | 162 | 日期 | 811 |
| macro_china_industrial_production_yoy | 2025-09-15 | 159 | 日期 | 413 |
| macro_euro_trade_balance | 2025-09-15 | 159 | 日期 | 321 |
| macro_euro_industrial_production_mom | 2025-09-16 | 158 | 日期 | 421 |
| macro_euro_zew_economic_sentiment | 2025-09-16 | 158 | 日期 | 215 |
| macro_usa_business_inventories | 2025-09-16 | 158 | 日期 | 403 |
| macro_usa_export_price | 2025-09-16 | 158 | 日期 | 442 |
| macro_usa_import_price | 2025-09-16 | 158 | 日期 | 442 |
| macro_usa_industrial_production | 2025-09-16 | 158 | 日期 | 669 |
| macro_usa_nahb_house_market_index | 2025-09-16 | 158 | 日期 | 489 |
| macro_usa_retail_sales | 2025-09-16 | 158 | 日期 | 403 |
| macro_euro_cpi_mom | 2025-09-17 | 157 | 日期 | 495 |
| macro_euro_cpi_yoy | 2025-09-17 | 157 | 日期 | 630 |
| macro_euro_gdp_yoy | 2025-09-17 | 157 | 日期 | 495 |
| macro_usa_building_permits | 2025-09-17 | 157 | 日期 | 246 |
| macro_usa_house_starts | 2025-09-17 | 157 | 日期 | 667 |
| macro_euro_current_account_mom | 2025-09-18 | 156 | 日期 | 214 |
| macro_euro_manufacturing_pmi | 2025-09-23 | 151 | 日期 | 426 |
| macro_usa_current_account | 2025-09-23 | 151 | 日期 | 71 |
| macro_usa_exist_home_sales | 2025-09-23 | 151 | 日期 | 669 |
| macro_usa_pmi | 2025-09-23 | 151 | 日期 | 319 |
| macro_usa_new_home_sales | 2025-09-24 | 150 | 日期 | 669 |
| macro_usa_durable_goods_orders | 2025-09-25 | 149 | 日期 | 221 |
| macro_usa_gdp_monthly | 2025-09-25 | 149 | 日期 | 210 |
| macro_usa_real_consumer_spending | 2025-09-25 | 149 | 日期 | 146 |
| macro_china_cx_services_pmi_yearly | 2025-09-30 | 144 | 日期 | 166 |
| macro_euro_services_pmi | 2025-10-03 | 141 | 日期 | 425 |
| macro_usa_services_pmi | 2025-10-03 | 141 | 日期 | 303 |
| news_economic_baidu | 2025-11-26 | 87 | 日期 | 99 |
| macro_china_insurance_income | 2025-12-01 | 82 | 日期 | 257 |
| macro_china_mobile_number | 2025-12-01 | 82 | 日期 | 168 |
| macro_china_real_estate | 2025-12-01 | 82 | 日期 | 326 |
| macro_china_bank_financing | 2026-01-01 | 51 | 日期 | 265 |
| macro_china_lpi_index | 2026-01-01 | 51 | 日期 | 149 |
| macro_china_new_house_price | 2026-01-01 | 51 | 日期 | 362 |
| macro_china_lpr | 2026-01-20 | 32 | TRADE_DATE | 1,568 |

### stock

| 表名 | 最新日期 | 距今天数 | 日期字段 | 行数 |
|------|----------|----------|----------|------|
| stock_profile_cninfo | 1995-10-25 | 11077 | 成立日期 | 1 |
| stock_ipo_summary_cninfo | 2002-12-13 | 8471 | 招股公告日期 | 1 |
| stock_hk_company_profile_em | 2005-08-31 | 7479 | 公司成立日期 | 1 |
| stock_info_sz_delist | 2019-10-29 | 2307 | 上市日期 | 200 |
| stock_zh_ah_daily | 2019-12-31 | 2244 | 日期 | 7,412 |
| stock_yysj_em | 2020-05-06 | 2117 | 一次变更日期 | 3,622 |
| stock_info_sh_delist | 2020-06-23 | 2069 | 上市日期 | 149 |
| stock_restricted_release_queue_sina | 2020-09-04 | 1996 | 解禁日期 | 8 |
| stock_hold_num_cninfo | 2021-06-30 | 1697 | 变动日期 | 4,151 |
| stock_share_hold_change_sse | 2021-07-15 | 1682 | 变动日期 | 27 |
| stock_cg_equity_mortgage_cninfo | 2021-09-30 | 1605 | 公告日期 | 103 |
| stock_industry_change_cninfo | 2021-12-17 | 1527 | 变更日期 | 11 |
| stock_dzjy_mrmx | 2022-01-04 | 1509 | 交易日期 | 3 |
| stock_dzjy_mrtj | 2022-01-05 | 1508 | 交易日期 | 80 |
| stock_allotment_cninfo | 2022-02-10 | 1472 | 上市公告日期 | 1 |
| stock_board_industry_hist_em | 2022-04-01 | 1422 | 日期 | 82 |
| stock_notice_report | 2022-05-11 | 1382 | 公告日期 | 2,407 |
| stock_add_stock | 2022-11-24 | 1185 | 公告日期 | 1 |
| stock_board_concept_hist_em | 2022-11-28 | 1181 | 日期 | 218 |
| stock_share_hold_change_bse | 2023-07-28 | 939 | 变动日期 | 8 |
| stock_zdhtmx_em | 2023-08-14 | 922 | 签署日期 | 4,077 |
| stock_rank_forecast_cninfo | 2023-08-17 | 919 | 发布日期 | 391 |
| stock_yjkb_em | 2023-08-18 | 918 | 公告日期 | 1,657 |
| stock_zh_a_gdhs | 2023-11-14 | 830 | 公告日期 | 5,081 |
| stock_pg_em | 2023-11-30 | 814 | 缴款起始日期 | 991 |
| stock_board_industry_index_ths | 2024-01-08 | 775 | 日期 | 975 |
| stock_hsgt_stock_statistics_em | 2024-01-10 | 773 | 持股日期 | 2 |
| stock_hk_hist | 2024-03-11 | 712 | 日期 | 4,851 |
| stock_hold_management_person_em | 2024-04-12 | 680 | 日期 | 4 |
| stock_lhb_jgmmtj_em | 2024-04-30 | 662 | 上榜日期 | 377 |
| stock_sy_yq_em | 2024-07-13 | 588 | 公告日期 | 4 |
| stock_hsgt_individual_em | 2024-08-16 | 554 | 持股日期 | 1,672 |
| stock_share_change_cninfo | 2024-08-29 | 541 | 公告日期 | 41 |
| stock_gpzy_pledge_ratio_em | 2024-09-06 | 533 | 交易日期 | 2,294 |
| stock_fhps_em | 2024-11-07 | 471 | 最新公告日期 | 3,860 |
| stock_yzxdr_em | 2024-11-08 | 470 | 公告日期 | 4,620 |
| stock_board_concept_index_ths | 2025-02-28 | 358 | 日期 | 1,248 |
| stock_fhps_detail_em | 2025-04-01 | 326 | 业绩披露日期 | 11 |
| stock_history_dividend_detail | 2025-04-01 | 326 | 公告日期 | 35 |
| stock_lhb_yyb_detail_em | 2025-06-13 | 253 | 交易日期 | 103 |
| stock_hk_dividend_payout_em | 2025-06-20 | 246 | 最新公告日期 | 19 |
| stock_zygc_em | 2025-06-30 | 236 | 报告日期 | 73 |
| stock_shareholder_change_ths | 2025-08-05 | 200 | 公告日期 | 10 |
| stock_management_change_ths | 2025-09-12 | 162 | 变动日期 | 19 |
| stock_history_dividend | 2025-09-26 | 148 | 上市日期 | 5,675 |
| stock_zcfz_bj_em | 2025-09-29 | 145 | 公告日期 | 284 |
| stock_circulate_stock_holder | 2025-09-30 | 144 | 截止日期 | 870 |
| stock_financial_abstract_new_ths | 2025-09-30 | 144 | report_date | 1,200 |
| stock_financial_benefit_new_ths | 2025-09-30 | 144 | report_date | 2,550 |
| stock_financial_cash_new_ths | 2025-09-30 | 144 | report_date | 4,500 |
| stock_financial_debt_new_ths | 2025-09-30 | 144 | report_date | 5,950 |
| stock_zh_a_gdhs_detail_em | 2025-10-25 | 119 | 股东户数公告日期 | 64 |
| stock_fhps_detail_ths | 2025-10-29 | 115 | 董事会日期 | 21 |
| stock_hk_fhpx_detail_ths | 2025-11-13 | 100 | 公告日期 | 91 |
| news_trade_notify_suspend_baidu | 2025-11-26 | 87 | 公告日期 | 8 |
| stock_analyst_detail_em | 2025-11-26 | 87 | 调入日期 | 4 |
| stock_zh_a_gbjg_em | 2025-12-17 | 66 | 变更日期 | 13 |
| stock_main_stock_holder | 2025-12-26 | 57 | 截至日期 | 813 |
| stock_industry_clf_hist_sw | 2025-12-29 | 54 | start_date | 12,717 |
| stock_fund_stock_holder | 2025-12-31 | 52 | 截止日期 | 992 |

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
- stock_hk_hot_rank_detail_realtime_em: unconverted data remains:  09:40:00
- stock_hk_security_profile_em: unconverted data remains:  00:00:00
- stock_hk_spot: time data '2026/02/13 16:08:15' does not match format '%Y-%m-%d'
- stock_hold_control_cninfo: time data '71.43' does not match format '%Y-%m-%d'
- stock_hot_keyword_em: unconverted data remains:  09:00:00
- stock_hot_rank_detail_realtime_em: unconverted data remains:  09:40:00
- stock_hot_rank_relate_em: unconverted data remains:  08:00:00
- stock_intraday_em: time data '15:00:00' does not match format '%Y-%m-%d'
- stock_margin_detail_sse: time data '20230922' does not match format '%Y-%m-%d'
- stock_margin_sse: time data '20230922' does not match format '%Y-%m-%d'
- stock_us_hist_min_em: unconverted data remains:  05:00:00
- stock_zh_a_hist_min_em: unconverted data remains:  15:00:00
- stock_zh_a_hist_pre_min_em: unconverted data remains:  15:00:00

