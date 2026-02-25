# 数据库表统计报告

**生成时间**: 2026-02-23T09:53:47.839810
**数据库目录**: /Users/yuping/Downloads/ossdata/duckdb_new

## 总体统计

- 数据库数: 8
- 总表数: 759
- 总行数: 2,066,762

## 按数据库统计

### bond

- 总表数: 34
- 总行数: 45,657
- 有日期字段: 24
- 无日期字段: 10
- 空表: 0

### fund_private

- 总表数: 6
- 总行数: 254,134
- 有日期字段: 1
- 无日期字段: 5
- 空表: 0

### fund_public

- 总表数: 68
- 总行数: 248,054
- 有日期字段: 43
- 无日期字段: 25
- 空表: 0

### futures

- 总表数: 33
- 总行数: 27,663
- 有日期字段: 17
- 无日期字段: 16
- 空表: 0

### index

- 总表数: 82
- 总行数: 99,760
- 有日期字段: 60
- 无日期字段: 22
- 空表: 0

### macro

- 总表数: 206
- 总行数: 235,400
- 有日期字段: 177
- 无日期字段: 29
- 空表: 0

### qdii

- 总表数: 2
- 总行数: 40
- 有日期字段: 2
- 无日期字段: 0
- 空表: 0

### stock

- 总表数: 328
- 总行数: 1,156,054
- 有日期字段: 179
- 无日期字段: 147
- 空表: 2

## 详细表信息

### bond

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| bond_zh_us_rate | 9,195 | 日期 | 1990-12-19 | 2026-02-20 | 12847 |
| bond_composite_index_cbond | 6,036 | date | 2002-01-03 | 2026-02-13 | 8807 |
| bond_new_composite_index_cbond | 6,036 | date | 2002-01-04 | 2026-02-14 | 8807 |
| bond_zh_hs_cov_daily | 4,806 | date | 2001-08-20 | 2021-07-30 | 7284 |
| bond_zh_hs_daily | 4,806 | date | 2001-08-20 | 2021-07-30 | 7284 |
| bond_buy_back_hist_em | 4,783 | 日期 | 2006-05-08 | 2026-02-13 | 7221 |
| bond_zh_cov_value_analysis | 1,457 | 日期 | 2019-01-24 | 2025-01-24 | 2192 |
| bond_local_government_issue_cninfo | 1,449 | 公告日期 | 2021-09-06 | 2021-11-03 | 58 |
| bond_zh_cov | 1,003 | 申购日期 | 2007-07-02 | 2026-02-05 | 6793 |
| bond_gb_us_sina | 1,000 | date | 2022-03-30 | 2026-02-13 | 1416 |
| bond_gb_zh_sina | 1,000 | date | 2022-03-10 | 2026-02-13 | 1436 |
| bond_zh_cov_info_ths | 910 | 上市日期 | 2017-04-05 | 2026-02-12 | 3235 |
| bond_china_yield | 738 | 日期 | 2020-02-04 | 2021-01-22 | 353 |
| bond_corporate_issue_cninfo | 431 | 公告日期 | 2020-11-26 | 2022-10-13 | 686 |
| bond_zh_hs_cov_spot | 389 | - | - | - | - |
| bond_cb_redeem_jsl | 374 | - | - | - | - |
| bond_cov_comparison | 371 | 上市日期 | - | - | - |
| bond_cb_index_jsl | 250 | - | - | - | - |
| bond_spot_deal | 207 | - | - | - | - |
| bond_cov_stock_issue_cninfo | 112 | 公告日期 | 2024-08-05 | 2026-02-13 | 557 |
| bond_treasure_issue_cninfo | 104 | 公告日期 | 2021-09-03 | 2021-11-08 | 66 |
| bond_debt_nafmii | 50 | 更新日期 | 2026-02-11 | 2026-02-12 | 1 |
| bond_cb_jsl | 30 | - | - | - | - |
| bond_cb_profile_sina | 25 | - | - | - | - |
| bond_cb_summary_sina | 15 | - | - | - | - |
| bond_cov_issue_cninfo | 15 | 公告日期 | 2021-09-10 | 2021-11-10 | 61 |
| bond_spot_quote | 15 | - | - | - | - |
| bond_deal_summary_sse | 14 | 数据日期 | 2021-01-04 | 2021-01-04 | 0 |
| bond_cash_summary_sse | 10 | 数据日期 | 2021-01-11 | 2021-01-11 | 0 |
| bond_sh_buy_back_em | 9 | - | - | - | - |
| bond_sz_buy_back_em | 9 | - | - | - | - |
| bond_cb_adj_logs_jsl | 3 | 新转股价生效日期 | 2019-11-21 | 2021-02-24 | 461 |
| bond_info_cm | 3 | 发行日期 | 2019-03-25 | 2019-12-16 | 266 |
| bond_zh_cov_info | 2 | DELIST_DATE | - | - | - |

### fund_private

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| amac_fund_info | 200,000 | - | - | - | - |
| amac_manager_classify_info | 19,137 | - | - | - | - |
| amac_manager_info | 19,137 | - | - | - | - |
| amac_fund_abs | 11,040 | 成立日期 | 2025-11-26 | 2026-01-29 | 64 |
| amac_member_info | 4,670 | - | - | - | - |
| amac_person_fund_org_list | 150 | - | - | - | - |

### fund_public

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| fund_manager_em | 33,605 | - | - | - | - |
| fund_name_em | 26,148 | - | - | - | - |
| fund_purchase_em | 25,852 | - | - | - | - |
| fund_open_fund_daily_em | 22,878 | - | - | - | - |
| fund_open_fund_rank_em | 19,241 | 日期 | 2024-05-27 | 2026-02-13 | 627 |
| fund_value_estimation_em | 18,755 | - | - | - | - |
| fund_rating_all | 15,449 | - | - | - | - |
| fund_rating_ja | 7,723 | 日期 | 2021-11-24 | 2026-02-23 | 1552 |
| fund_fh_rank_em | 7,524 | 成立日期 | 2001-09-21 | 2025-12-22 | 8858 |
| fund_fh_em | 7,500 | 除息日期 | 2025-01-02 | 2025-12-31 | 363 |
| fund_scale_open_sina | 6,344 | 成立日期 | 2002-11-08 | 2026-02-13 | 8498 |
| fund_new_found_em | 5,786 | 成立日期 | 2023-01-09 | 2026-02-12 | 1130 |
| fund_etf_hist_sina | 5,102 | date | 2005-02-23 | 2026-02-13 | 7660 |
| fund_rating_sh | 4,817 | 日期 | 2024-12-04 | 2026-02-13 | 436 |
| fund_money_fund_info_em | 4,548 | 净值日期 | 2013-03-25 | 2026-02-22 | 4717 |
| fund_report_stock_cninfo | 3,956 | - | - | - | - |
| fund_open_fund_info_em | 3,495 | 净值日期 | 2011-09-21 | 2026-02-13 | 5259 |
| fund_rating_zs | 3,324 | 日期 | 2024-08-23 | 2026-02-13 | 539 |
| fund_lof_hist_em | 2,953 | 日期 | 2011-04-29 | 2026-02-13 | 5404 |
| fund_info_index_em | 1,699 | 日期 | 2025-08-12 | 2026-02-13 | 185 |
| fund_etf_hist_min_em | 1,488 | 时间 | 2025-12-31 09:35:00 | 2026-02-13 15:00:00 | - |
| fund_lof_hist_min_em | 1,488 | 时间 | 2025-12-31 09:35:00 | 2026-02-13 15:00:00 | - |
| fund_etf_category_ths | 1,461 | 查询日期 | 2026-02-13 | 2026-02-13 | 0 |
| fund_etf_spot_ths | 1,461 | 查询日期 | 2026-02-13 | 2026-02-13 | 0 |
| fund_exchange_rank_em | 1,418 | 日期 | 2026-02-12 | 2026-02-13 | 1 |
| fund_etf_spot_em | 1,383 | 数据日期 | 2026-02-13 | 2026-02-13 | 0 |
| fund_etf_fund_daily_em | 1,367 | - | - | - | - |
| fund_graded_fund_info_em | 1,343 | 净值日期 | 2015-05-14 | 2020-11-09 | 2006 |
| fund_etf_hist_em | 1,035 | 日期 | 2021-11-12 | 2026-02-13 | 1554 |
| fund_hk_fund_hist_em | 1,000 | 净值日期 | 2021-11-16 | 2026-02-12 | 1549 |
| fund_etf_scale_szse | 921 | 上市日期 | 2004-12-20 | 2026-02-12 | 7724 |
| fund_etf_fund_info_em | 784 | 净值日期 | - | - | - |
| fund_etf_scale_sse | 593 | 统计日期 | 2025-01-15 | 2025-01-15 | 0 |
| fund_money_rank_em | 534 | 日期 | 2026-02-13 | 2026-02-23 | 10 |
| fund_money_fund_daily_em | 533 | 成立日期 | 2003-10-24 | 2025-12-11 | 8084 |
| fund_stock_position_lg | 423 | date | 2017-12-04 | 2026-02-13 | 2993 |
| fund_balance_position_lg | 414 | date | 2017-12-04 | 2025-12-12 | 2930 |
| fund_scale_structured_sina | 401 | 成立日期 | 2007-07-17 | 2021-01-01 | 4917 |
| fund_lof_spot_em | 390 | - | - | - | - |
| fund_etf_category_sina | 382 | - | - | - | - |
| fund_portfolio_hold_em | 369 | - | - | - | - |
| fund_linghuo_position_lg | 304 | date | 2017-12-04 | 2023-11-03 | 2160 |
| reits_hist_em | 294 | 日期 | 2024-12-03 | 2026-02-13 | 437 |
| fund_aum_em | 215 | 更新日期 | 01-08 | 12-31 | - |
| fund_aum_hist_em | 202 | - | - | - | - |
| fund_scale_close_sina | 179 | 成立日期 | 2008-10-24 | 2025-12-26 | 6272 |
| fund_hk_rank_em | 160 | 日期 | 2017-11-09 | 2026-02-16 | 3021 |
| fund_scale_change_em | 111 | 截止日期 | 1998-06-30 | 2025-12-31 | 10046 |
| fund_announcement_report_em | 100 | 公告日期 | 2012-07-18 | 2026-01-22 | 4936 |
| fund_cf_em | 96 | - | - | - | - |
| reits_realtime_em | 79 | - | - | - | - |
| fund_report_asset_allocation_cninfo | 74 | - | - | - | - |
| fund_portfolio_bond_hold_em | 68 | - | - | - | - |
| fund_portfolio_industry_allocation_em | 48 | - | - | - | - |
| fund_hold_structure_em | 44 | 截止日期 | 2004-06-30 | 2025-12-31 | 7854 |
| fund_portfolio_change_em | 40 | - | - | - | - |
| fund_individual_achievement_xq | 32 | - | - | - | - |
| fund_aum_trend_em | 21 | date | 2021-03-31 | 2026-02-13 | 1780 |
| fund_report_industry_allocation_cninfo | 19 | - | - | - | - |
| fund_etf_dividend_sina | 18 | 日期 | 2006-05-19 | 2025-12-17 | 7152 |
| fund_announcement_dividend_em | 15 | 公告日期 | 2007-01-11 | 2025-09-18 | 6825 |
| fund_announcement_personnel_em | 14 | 公告日期 | 2013-06-29 | 2024-12-28 | 4200 |
| fund_individual_basic_info_xq | 14 | - | - | - | - |
| fund_individual_detail_info_xq | 9 | - | - | - | - |
| fund_individual_profit_probability_xq | 4 | - | - | - | - |
| fund_individual_analysis_xq | 3 | - | - | - | - |
| fund_individual_detail_hold_xq | 3 | - | - | - | - |
| fund_overview_em | 1 | 发行日期 | 2022年05月12日 | 2022年05月12日 | - |

### futures

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| futures_zh_daily_sina | 4,103 | date | 2009-03-27 | 2026-02-13 | 6167 |
| futures_main_sina | 4,060 | 日期 | 2009-05-25 | 2026-02-13 | 6108 |
| futures_global_hist_em | 3,735 | 日期 | 2011-07-15 | 2026-02-23 | 5337 |
| futures_hist_em | 2,902 | 时间 | 2014-03-21 | 2026-02-13 | 4347 |
| futures_settlement_price_sgx | 2,549 | DATE | - | - | - |
| futures_foreign_hist | 2,545 | date | 2016-02-15 | 2026-02-20 | 3658 |
| futures_comex_inventory | 1,250 | 日期 | 2021-02-16 | 2026-02-20 | 1830 |
| futures_zh_minute_sina | 1,023 | datetime | 2020-08-17 13:58:00 | 2020-08-21 15:00:00 | - |
| futures_fees_info | 864 | - | - | - | - |
| futures_contract_info_cffex | 836 | - | - | - | - |
| futures_comm_info | 827 | - | - | - | - |
| futures_global_spot_em | 620 | - | - | - | - |
| index_hog_spot_price | 559 | 日期 | 2015-01-05 | 2026-02-09 | 4053 |
| futures_hog_core | 375 | date | 2025-02-14 | 2026-02-23 | 374 |
| futures_hog_cost | 375 | date | 2025-02-14 | 2026-02-23 | 374 |
| futures_contract_info_shfe | 276 | - | - | - | - |
| futures_contract_info_czce | 218 | - | - | - | - |
| futures_rule | 122 | - | - | - | - |
| futures_hog_supply | 90 | date | 2025-10-10 | 2026-01-07 | 89 |
| futures_inventory_em | 71 | 日期 | 2025-11-05 | 2026-02-13 | 100 |
| futures_contract_info_ine | 62 | - | - | - | - |
| futures_contract_info_gfex | 44 | - | - | - | - |
| futures_hq_subscribe_exchange_symbol | 30 | - | - | - | - |
| futures_delivery_match_czce | 27 | 配对日期 | 2021-01-06 | 2021-01-06 | 0 |
| futures_zh_realtime | 25 | tradedate | 2026-02-11 | 2026-02-13 | 2 |
| get_futures_daily | 21 | date | - | - | - |
| futures_news_shmet | 20 | - | - | - | - |
| futures_contract_detail | 15 | - | - | - | - |
| futures_delivery_czce | 7 | - | - | - | - |
| futures_spot_stock | 5 | - | - | - | - |
| futures_foreign_detail | 4 | - | - | - | - |
| futures_to_spot_czce | 2 | - | - | - | - |
| futures_foreign_commodity_realtime | 1 | 日期 | 2026-02-12 | 2026-02-12 | 0 |

### index

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| index_global_hist_em | 10,283 | 日期 | 1986-01-09 | 2026-02-23 | 14655 |
| index_hist_sw | 6,315 | 日期 | 1999-12-30 | 2026-02-13 | 9542 |
| index_us_stock_sina | 5,572 | date | 2004-01-02 | 2026-02-20 | 8085 |
| index_hist_fund_sw | 4,889 | 日期 | 2005-12-30 | 2026-02-12 | 7349 |
| index_sugar_msweet | 4,863 | 日期 | 2005-10-03 | 2026-02-13 | 7438 |
| index_cci_cx | 4,155 | 日期 | 2009-01-09 | 2026-02-13 | 6244 |
| spot_goods | 3,957 | 日期 | 2006-06-23 | 2026-02-11 | 7173 |
| index_inner_quote_sugar_msweet | 3,567 | 日期 | 2010-11-01 | 2025-12-26 | 5534 |
| stock_zh_index_daily | 3,423 | date | 2005-01-04 | 2019-01-30 | 5139 |
| stock_hk_index_daily_sina | 2,754 | date | 2014-12-15 | 2026-02-20 | 4085 |
| index_option_1000index_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_100etf_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_300etf_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_300index_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_500etf_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_50etf_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_50index_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_cyb_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_option_kcb_qvix | 2,671 | date | 2015-02-09 | 2026-02-13 | 4022 |
| index_bei_cx | 2,221 | 日期 | 2016-12-26 | 2026-02-13 | 3336 |
| index_qli_cx | 1,895 | 日期 | 2018-05-02 | 2026-02-13 | 2844 |
| index_outer_quote_sugar_msweet | 1,780 | 日期 | 2006-10-27 | 2023-01-31 | 5940 |
| index_zh_a_hist | 1,642 | 日期 | 2019-05-16 | 2026-02-13 | 2465 |
| stock_zh_index_hist_csindex | 1,464 | 日期 | 2018-05-26 | 2024-06-04 | 2201 |
| index_min_sw | 1,440 | 日期 | 2026-02-15 | 2026-02-15 | 0 |
| stock_zh_index_daily_em | 1,251 | date | 2020-12-21 | 2026-02-13 | 1880 |
| index_ai_cx | 1,243 | 日期 | 2020-12-31 | 2026-02-13 | 1870 |
| index_zh_a_hist_min_em | 1,205 | 时间 | 2026-02-09 09:30:00 | 2026-02-13 15:00:00 | - |
| stock_hk_index_daily_em | 1,205 | date | 2021-04-12 | 2026-02-20 | 1775 |
| index_all_cni | 959 | - | - | - | - |
| stock_zh_index_daily_tx | 670 | date | 2023-05-17 | 2026-02-13 | 1003 |
| stock_zh_index_spot_sina | 562 | - | - | - | - |
| index_price_cflp | 526 | 日期 | 2015-02-11 | 2026-02-11 | 4018 |
| drewry_wci_index | 514 | date | 2016-03-10 | 2026-02-19 | 3633 |
| index_detail_cni | 500 | 日期 | 2026-01-30 | 2026-01-30 | 0 |
| index_detail_hist_cni | 500 | 日期 | 2026-01-30 | 2026-01-30 | 0 |
| stock_hk_index_spot_em | 346 | - | - | - | - |
| index_stock_cons_csindex | 300 | 日期 | 2026-02-13 | 2026-02-13 | 0 |
| index_stock_cons_weight_csindex | 300 | 日期 | 2026-01-30 | 2026-01-30 | 0 |
| stock_zh_index_spot_em | 268 | - | - | - | - |
| sw_index_third_info | 258 | - | - | - | - |
| index_hist_cni | 242 | 日期 | 2023-01-16 | 2024-01-12 | 361 |
| index_option_1000index_min_qvix | 239 | - | - | - | - |
| index_option_100etf_min_qvix | 239 | - | - | - | - |
| index_option_300etf_min_qvix | 239 | - | - | - | - |
| index_option_300index_min_qvix | 239 | - | - | - | - |
| index_option_500etf_min_qvix | 239 | - | - | - | - |
| index_option_50etf_min_qvix | 239 | - | - | - | - |
| index_option_50index_min_qvix | 239 | - | - | - | - |
| index_option_cyb_min_qvix | 239 | - | - | - | - |
| index_option_kcb_min_qvix | 239 | - | - | - | - |
| index_pmi_com_cx | 142 | 日期 | 2014-04-30 | 2026-01-31 | 4294 |
| index_pmi_man_cx | 142 | 日期 | 2014-04-30 | 2026-01-31 | 4294 |
| index_pmi_ser_cx | 142 | 日期 | 2014-04-30 | 2026-01-31 | 4294 |
| index_awpr_cx | 126 | 日期 | 2015-08-01 | 2026-01-01 | 3806 |
| index_ci_cx | 126 | 日期 | 2015-08-01 | 2026-01-01 | 3806 |
| index_li_cx | 126 | 日期 | 2015-08-01 | 2026-01-01 | 3806 |
| index_neaw_cx | 126 | 日期 | 2015-08-01 | 2026-01-01 | 3806 |
| index_ti_cx | 126 | 日期 | 2015-08-01 | 2026-01-01 | 3806 |
| index_realtime_sw | 124 | - | - | - | - |
| sw_index_second_info | 124 | - | - | - | - |
| sw_index_third_cons | 124 | - | - | - | - |
| index_nei_cx | 117 | 日期 | 2016-05-01 | 2026-01-01 | 3532 |
| index_bi_cx | 110 | 日期 | 2016-01-01 | 2025-02-01 | 3319 |
| index_dei_cx | 110 | 日期 | 2016-01-01 | 2025-02-01 | 3319 |
| index_fi_cx | 110 | 日期 | 2016-01-01 | 2025-02-01 | 3319 |
| index_ii_cx | 110 | 日期 | 2016-01-01 | 2025-02-01 | 3319 |
| index_si_cx | 110 | 日期 | 2016-01-01 | 2025-02-01 | 3319 |
| index_global_spot_em | 56 | - | - | - | - |
| index_component_sw | 55 | 计入日期 | 2012-01-04 | 2026-01-05 | 5115 |
| index_volume_cflp | 55 | 日期 | 2016-01-31 | 2020-08-31 | 1674 |
| index_kq_fashion | 41 | 日期 | 2015-12-01 | 2025-12-31 | 3683 |
| index_stock_cons | 40 | 纳入日期 | 2011-11-15 | 2025-12-15 | 5144 |
| stock_hk_index_spot_sina | 38 | - | - | - | - |
| sw_index_first_info | 31 | - | - | - | - |
| index_neei_cx | 23 | 日期 | 2026-01-14 | 2026-02-13 | 30 |
| stock_zh_index_value_csindex | 22 | 日期 | 2026-01-14 | 2026-02-12 | 29 |
| index_yw | 11 | - | - | - | - |
| index_analysis_daily_sw | 9 | 发布日期 | 2022-11-03 | 2022-11-03 | 0 |
| index_analysis_monthly_sw | 9 | 发布日期 | 2022-10-31 | 2022-10-31 | 0 |
| index_analysis_weekly_sw | 9 | 发布日期 | 2022-11-04 | 2022-11-04 | 0 |
| index_realtime_fund_sw | 7 | - | - | - | - |

### macro

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| macro_china_au_report | 35,581 | 日期 | 2014-09-05 | 2026-02-13 | 4179 |
| macro_usa_cme_merchant_goods_holding | 30,209 | 日期 | 2020-02-14 | 2026-02-20 | 2198 |
| macro_shipping_bdi | 9,397 | 日期 | 1988-10-19 | 2026-02-20 | 13638 |
| macro_global_sox_index | 7,937 | 日期 | 1994-05-04 | 2026-02-20 | 11615 |
| macro_shipping_bci | 6,717 | 日期 | 1999-04-30 | 2026-02-20 | 9793 |
| macro_shipping_bpi | 6,680 | 日期 | 1998-12-31 | 2026-02-20 | 9913 |
| macro_shipping_bcti | 5,877 | 日期 | 2001-12-27 | 2026-02-20 | 8821 |
| macro_china_bdti_index | 5,874 | 日期 | 2001-12-27 | 2026-02-20 | 8821 |
| macro_china_agricultural_product | 5,586 | 日期 | 2005-09-27 | 2026-02-14 | 7445 |
| macro_china_vegetable_basket | 5,586 | 日期 | 2005-09-27 | 2026-02-14 | 7445 |
| macro_china_freight_index | 4,969 | 截止日期 | 2005-12-07 | 2026-02-12 | 7372 |
| macro_china_bsi_index | 4,931 | 日期 | 2006-01-03 | 2026-02-20 | 7353 |
| macro_china_construction_price_index | 4,732 | 日期 | 2010-06-15 | 2024-11-26 | 5278 |
| macro_china_commodity_price_index | 4,396 | 日期 | 2011-12-05 | 2026-02-22 | 5193 |
| macro_china_agricultural_index | 4,395 | 日期 | 2011-12-05 | 2026-02-22 | 5193 |
| macro_china_energy_index | 4,394 | 日期 | 2011-12-05 | 2026-02-21 | 5192 |
| macro_china_construction_index | 3,872 | 日期 | 2011-12-05 | 2026-02-21 | 5192 |
| macro_china_market_margin_sh | 3,855 | 日期 | 2010-03-31 | 2026-02-13 | 5798 |
| macro_china_market_margin_sz | 3,656 | 日期 | 2010-03-31 | 2026-02-12 | 5797 |
| macro_cons_gold | 2,750 | 日期 | 2004-11-19 | 2026-02-19 | 7762 |
| macro_euro_lme_stock | 2,617 | 日期 | 2014-07-02 | 2026-02-20 | 4251 |
| macro_usa_crude_inner | 2,247 | 日期 | 1983-01-07 | 2026-02-13 | 15743 |
| macro_china_shibor_all | 2,225 | 日期 | 2015-05-08 | 2026-02-14 | 3935 |
| macro_china_hk_market_info | 2,191 | 日期 | 2017-03-20 | 2026-02-16 | 3255 |
| macro_usa_cftc_c_holding | 1,906 | 日期 | 1986-01-15 | 2026-02-17 | 14643 |
| macro_usa_cftc_merchant_currency_holding | 1,906 | 日期 | 1986-01-15 | 2026-02-17 | 14643 |
| macro_usa_cftc_merchant_goods_holding | 1,906 | 日期 | 1986-01-15 | 2026-02-17 | 14643 |
| macro_usa_cftc_nc_holding | 1,906 | 日期 | 1986-01-15 | 2026-02-17 | 14643 |
| macro_usa_rig_count | 1,896 | 日期 | 1987-07-17 | 2024-02-23 | 13370 |
| macro_china_lpr | 1,568 | TRADE_DATE | 1991-04-21 | 2026-01-20 | 12693 |
| macro_cons_silver | 1,556 | 日期 | 2014-12-02 | 2026-02-20 | 4098 |
| macro_usa_initial_jobless | 1,375 | 日期 | 1970-01-01 | 2025-09-11 | 20342 |
| macro_usa_eia_crude_rate | 1,228 | 日期 | 1982-09-01 | 2025-09-10 | 15715 |
| macro_china_daily_energy | 1,207 | 日期 | 2016-01-01 | 2019-06-21 | 1267 |
| macro_china_yw_electronic_index | 862 | 日期 | 2006-09-08 | 2024-05-31 | 6475 |
| macro_usa_michigan_consumer_sentiment | 811 | 日期 | 1970-03-01 | 2025-09-12 | 20284 |
| macro_china_rmb | 791 | 日期 | 2018-02-06 | 2021-05-13 | 1192 |
| macro_euro_lme_holding | 756 | 日期 | 2015-10-22 | 2021-09-03 | 2143 |
| macro_usa_api_crude_stock | 705 | 日期 | 2012-03-28 | 2025-09-10 | 4914 |
| macro_usa_cb_consumer_confidence | 672 | 日期 | 1970-01-01 | 2025-08-26 | 20326 |
| macro_usa_ism_pmi | 671 | 日期 | 1970-01-01 | 2025-09-02 | 20333 |
| macro_usa_core_pce_price | 670 | 日期 | 1970-01-01 | 2025-08-29 | 20329 |
| macro_usa_trade_balance | 670 | 日期 | 1970-01-01 | 2025-09-04 | 20335 |
| macro_usa_core_cpi_monthly | 669 | 日期 | 1970-01-01 | 2025-09-11 | 20342 |
| macro_usa_cpi_monthly | 669 | 日期 | 1970-01-01 | 2025-09-11 | 20342 |
| macro_usa_exist_home_sales | 669 | 日期 | 1970-01-01 | 2025-09-23 | 20354 |
| macro_usa_industrial_production | 669 | 日期 | 1970-01-01 | 2025-09-16 | 20347 |
| macro_usa_new_home_sales | 669 | 日期 | 1970-01-01 | 2025-09-24 | 20355 |
| macro_usa_non_farm | 669 | 日期 | 1970-01-02 | 2025-09-05 | 20335 |
| macro_usa_unemployment_rate | 669 | 日期 | 1970-01-01 | 2025-09-05 | 20336 |
| macro_usa_personal_spending | 668 | 日期 | 1970-01-01 | 2025-08-29 | 20329 |
| macro_usa_house_starts | 667 | 日期 | 1970-01-01 | 2025-09-17 | 20348 |
| macro_china_urban_unemployment | 648 | date | - | - | - |
| macro_euro_cpi_yoy | 630 | 日期 | 1991-02-01 | 2025-09-17 | 12647 |
| macro_china_supply_of_money | 576 | - | - | - | - |
| macro_china_trade_balance | 565 | 日期 | 1981-02-01 | 2025-09-08 | 16290 |
| macro_china_exports_yoy | 542 | 日期 | 1982-02-01 | 2025-09-08 | 15925 |
| macro_euro_ppi_mom | 538 | 日期 | 1981-03-01 | 2025-09-03 | 16257 |
| macro_usa_nfib_small_business | 525 | 日期 | 1975-02-01 | 2025-09-09 | 18483 |
| macro_euro_cpi_mom | 495 | 日期 | 1990-03-01 | 2025-09-17 | 12984 |
| macro_euro_gdp_yoy | 495 | 日期 | 1990-03-01 | 2025-09-17 | 12984 |
| macro_usa_nahb_house_market_index | 489 | 日期 | 1985-02-01 | 2025-09-16 | 14837 |
| macro_china_cpi_yearly | 477 | 日期 | 1986-02-01 | 2025-09-10 | 14466 |
| macro_usa_export_price | 442 | 日期 | 1989-02-01 | 2025-09-16 | 13376 |
| macro_usa_import_price | 442 | 日期 | 1989-02-01 | 2025-09-16 | 13376 |
| macro_euro_manufacturing_pmi | 426 | 日期 | 2008-02-22 | 2025-09-23 | 6423 |
| macro_euro_services_pmi | 425 | 日期 | 2008-02-22 | 2025-10-03 | 6433 |
| macro_euro_industrial_production_mom | 421 | 日期 | 1991-03-01 | 2025-09-16 | 12618 |
| macro_usa_house_price_index | 414 | 日期 | 1991-03-01 | 2025-08-26 | 12597 |
| macro_china_industrial_production_yoy | 413 | 日期 | 1990-03-01 | 2025-09-15 | 12982 |
| macro_china_foreign_exchange_gold | 412 | - | - | - | - |
| macro_usa_business_inventories | 403 | 日期 | 1992-03-01 | 2025-09-16 | 12252 |
| macro_usa_factory_orders | 403 | 日期 | 1992-04-01 | 2025-09-03 | 12208 |
| macro_usa_retail_sales | 403 | 日期 | 1992-03-01 | 2025-09-16 | 12252 |
| macro_china_m2_yearly | 395 | 日期 | 1998-02-01 | 2025-09-12 | 10085 |
| macro_usa_job_cuts | 382 | 日期 | 1994-02-01 | 2025-09-04 | 11538 |
| macro_china_imports_yoy | 381 | 日期 | 1996-02-01 | 2025-09-08 | 10812 |
| macro_china_ppi_yearly | 363 | 日期 | 1995-08-01 | 2025-09-10 | 10998 |
| macro_china_new_house_price | 362 | 日期 | 2011-01-01 | 2026-01-01 | 5479 |
| macro_china_cpi_monthly | 357 | 日期 | 1996-02-01 | 2025-09-10 | 10814 |
| macro_china_central_bank_balance | 348 | - | - | - | - |
| macro_usa_ism_non_pmi | 342 | 日期 | 1997-08-01 | 2025-09-04 | 10261 |
| macro_euro_unemployment_rate_mom | 331 | 日期 | 1998-05-01 | 2025-09-01 | 9985 |
| macro_china_real_estate | 326 | 日期 | 1998-01-01 | 2025-12-01 | 10196 |
| macro_euro_trade_balance | 321 | 日期 | 1999-02-01 | 2025-09-15 | 9723 |
| macro_usa_pmi | 319 | 日期 | 2012-06-01 | 2025-09-23 | 4862 |
| macro_euro_retail_sales_mom | 310 | 日期 | 2000-03-01 | 2025-09-04 | 9318 |
| macro_usa_services_pmi | 303 | 日期 | 2012-07-01 | 2025-10-03 | 4842 |
| macro_usa_spcs20 | 298 | 日期 | 2001-02-01 | 2025-08-26 | 8972 |
| macro_usa_pending_home_sales | 295 | 日期 | 2001-03-01 | 2025-08-28 | 8946 |
| macro_usa_adp_employment | 293 | 日期 | 2001-06-01 | 2025-09-04 | 8861 |
| macro_euro_sentix_investor_confidence | 280 | 日期 | 2002-08-01 | 2025-09-08 | 8439 |
| macro_china_bank_financing | 265 | 日期 | 2000-03-01 | 2026-01-01 | 9437 |
| macro_china_insurance_income | 257 | 日期 | 2004-07-01 | 2025-12-01 | 7823 |
| macro_china_qyspjg | 252 | - | - | - | - |
| macro_china_pmi_yearly | 250 | 日期 | 2005-02-01 | 2025-08-31 | 7516 |
| macro_usa_building_permits | 246 | 日期 | 2008-02-20 | 2025-09-17 | 6419 |
| macro_china_ppi | 241 | - | - | - | - |
| macro_china_society_electricity | 235 | - | - | - | - |
| macro_china_xfzxx | 228 | - | - | - | - |
| macro_china_non_man_pmi | 226 | 日期 | 2007-02-01 | 2025-08-31 | 6786 |
| macro_usa_durable_goods_orders | 221 | 日期 | 2008-02-27 | 2025-09-25 | 6420 |
| macro_china_cx_pmi_yearly | 219 | 日期 | 2012-01-20 | 2025-09-01 | 4973 |
| macro_swiss_svme | 219 | 时间 | 2007年12月 | 2026年02月 | - |
| macro_china_stock_market_cap | 218 | 数据日期 | 2008年01月份 | 2026年02月份 | - |
| macro_germany_ifo | 218 | 时间 | 2008年01月 | 2026年02月 | - |
| macro_germany_zew | 218 | 时间 | 2008年01月 | 2026年02月 | - |
| macro_uk_halifax_monthly | 218 | 时间 | 2008年01月 | 2026年02月 | - |
| macro_uk_halifax_yearly | 218 | 时间 | 2008年01月 | 2026年02月 | - |
| macro_australia_unemployment_rate | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_canada_cpi_yearly | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_canada_new_house_rate | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_canada_unemployment_rate | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_china_cpi | 217 | - | - | - | - |
| macro_china_fx_gold | 217 | - | - | - | - |
| macro_china_hk_building_amount | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_china_hk_building_volume | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_china_hk_rate_of_unemployment | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_china_money_supply | 217 | - | - | - | - |
| macro_china_new_financial_credit | 217 | - | - | - | - |
| macro_china_pmi | 217 | - | - | - | - |
| macro_china_whxd | 217 | - | - | - | - |
| macro_germany_cpi_yearly | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_germany_retail_sale_monthly | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_japan_core_cpi_yearly | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_japan_cpi_yearly | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_japan_unemployment_rate | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_uk_core_cpi_yearly | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_uk_cpi_yearly | 217 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_usa_cpi_yoy | 217 | 时间 | 2008-01-01 | 2026-02-01 | 6606 |
| macro_canada_core_cpi_monthly | 216 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_canada_core_cpi_yearly | 216 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_canada_trade | 216 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_china_hgjck | 216 | - | - | - | - |
| macro_china_hk_trade_diff_ratio | 216 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_china_wbck | 216 | - | - | - | - |
| macro_germany_cpi_monthly | 216 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_germany_trade_adjusted | 216 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_japan_head_indicator | 216 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_uk_retail_monthly | 216 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_uk_trade | 216 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_uk_unemployment_rate | 216 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_canada_cpi_monthly | 215 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_canada_gdp_monthly | 215 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_euro_zew_economic_sentiment | 215 | 日期 | 2008-02-12 | 2025-09-16 | 6426 |
| macro_euro_current_account_mom | 214 | 日期 | 1999-02-01 | 2025-09-18 | 9726 |
| macro_uk_core_cpi_monthly | 214 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_uk_cpi_monthly | 214 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_uk_retail_yearly | 213 | 时间 | 2008年01月 | 2025年12月 | - |
| macro_usa_ppi | 213 | 日期 | 2008-02-26 | 2025-09-10 | 6406 |
| macro_australia_retail_rate_monthly | 210 | 时间 | 2008年01月 | 2025年06月 | - |
| macro_usa_core_ppi | 210 | 日期 | 2008-03-18 | 2025-09-10 | 6385 |
| macro_usa_gdp_monthly | 210 | 日期 | 2008-02-28 | 2025-09-25 | 6419 |
| macro_usa_phs | 210 | 时间 | 2008年01月 | 2026年01月 | - |
| macro_china_czsr | 209 | - | - | - | - |
| macro_china_consumer_goods_retail | 202 | - | - | - | - |
| macro_china_gdzctz | 198 | - | - | - | - |
| macro_china_gyzjz | 198 | - | - | - | - |
| macro_japan_bank_rate | 196 | 时间 | 2008年02月 | 2026年03月 | - |
| macro_uk_rightmove_monthly | 195 | 时间 | 2008年01月 | 2026年02月 | - |
| macro_uk_rightmove_yearly | 195 | 时间 | 2008年01月 | 2026年02月 | - |
| macro_australia_bank_rate | 194 | 时间 | 2008年01月 | 2025年07月 | - |
| macro_australia_trade | 188 | 时间 | 2008年01月 | 2023年08月 | - |
| macro_china_fdi | 185 | - | - | - | - |
| macro_uk_bank_rate | 182 | 时间 | 2008年01月 | 2026年03月 | - |
| macro_canada_bank_rate | 174 | 时间 | 2008年01月 | 2026年03月 | - |
| macro_china_hk_cpi | 172 | 时间 | 2008年01月 | 2022年04月 | - |
| macro_china_hk_cpi_ratio | 172 | 时间 | 2008年01月 | 2022年04月 | - |
| macro_china_mobile_number | 168 | 日期 | 2012-01-01 | 2025-12-01 | 5083 |
| macro_china_cx_services_pmi_yearly | 166 | 日期 | 2012-04-05 | 2025-09-30 | 4926 |
| macro_china_lpi_index | 149 | 日期 | 2013-07-01 | 2026-01-01 | 4567 |
| macro_usa_real_consumer_spending | 146 | 日期 | 2013-11-07 | 2025-09-25 | 4340 |
| macro_china_fx_reserves_yearly | 132 | 日期 | 2014-01-15 | 2025-09-07 | 4253 |
| macro_euro_employment_change_qoq | 100 | 日期 | 2008-03-17 | 2025-09-05 | 6381 |
| news_economic_baidu | 99 | 日期 | 2025-11-26 | 2025-11-26 | 0 |
| macro_china_enterprise_boom_index | 83 | - | - | - | - |
| macro_china_national_tax_receipts | 82 | - | - | - | - |
| macro_china_gdp | 80 | - | - | - | - |
| macro_cnbs | 80 | - | - | - | - |
| macro_cons_opec_month | 75 | 日期 | 2016/12 | 2023/05 | - |
| macro_australia_cpi_quarterly | 73 | 时间 | 2008第1季度 | 2026第1季度 | - |
| macro_australia_cpi_yearly | 73 | 时间 | 2008年03月 | 2026年03月 | - |
| macro_australia_ppi_quarterly | 73 | 时间 | 2008年03月 | 2026年03月 | - |
| macro_canada_retail_rate_monthly | 73 | 时间 | 2017年04月 | 2023年04月 | - |
| macro_swiss_gbd_bank_rate | 73 | 时间 | 2008年03月 | 2026年03月 | - |
| macro_swiss_gdp_quarterly | 73 | 时间 | 2007年12月 | 2025年12月 | - |
| macro_swiss_trade | 73 | 时间 | 2007第4季度 | 2025第4季度 | - |
| macro_china_hk_gbp | 72 | 时间 | 2008第1季度 | 2025第4季度 | - |
| macro_china_hk_gbp_ratio | 72 | 时间 | 2008第1季度 | 2025第4季度 | - |
| macro_china_hk_ppi | 72 | 时间 | 2008第1季度 | 2025第4季度 | - |
| macro_germany_gdp | 71 | 时间 | 2008第1季度 | 2025第3季度 | - |
| macro_usa_current_account | 71 | 日期 | 2008-03-17 | 2025-09-23 | 6399 |
| macro_uk_gdp_quarterly | 69 | 时间 | 2008第1季度 | 2025第3季度 | - |
| macro_china_bond_public | 61 | 发行日期 | 02-24 | 02-27 | - |
| macro_china_gdp_yearly | 61 | 日期 | 2011-01-20 | 2025-07-15 | 5290 |
| macro_china_reserve_requirement_ratio | 58 | - | - | - | - |
| macro_swiss_gbd_yearly | 58 | 时间 | 2007年12月 | 2025年12月 | - |
| macro_usa_lmci | 34 | 日期 | 2014-10-06 | 2017-07-10 | 1008 |
| macro_rmb_deposit | 30 | - | - | - | - |
| macro_rmb_loan | 30 | - | - | - | - |
| macro_stock_finance | 30 | - | - | - | - |
| macro_info_ws | 28 | 时间 | 2024-05-14 01:00:00 | 2024-05-15 00:00:00 | - |
| macro_swiss_cpi_yearly | 19 | 时间 | 2007第4季度 | 2025第4季度 | - |
| macro_germany_retail_sale_yearly | 18 | 时间 | 2008年12月 | 2025年12月 | - |
| macro_uk_gdp_yearly | 16 | 时间 | 2009第4季度 | 2024第4季度 | - |
| macro_china_nbs_nation | 4 | - | - | - | - |

### qdii

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| qdii_a_index_jsl | 20 | 净值日期 | 2026-02-13 | 2026-02-13 | 0 |
| qdii_e_index_jsl | 20 | 净值日期 | 2026-02-12 | 2026-02-12 | 0 |

### stock

| 表名 | 行数 | 日期字段 | 最早日期 | 最新日期 | 日期跨度(天) |
|------|------|----------|----------|----------|-------------|
| stock_hold_management_detail_em | 166,021 | 日期 | 2004-11-29 | 2026-02-13 | 7746 |
| stock_gpzy_pledge_ratio_detail_em | 124,261 | 公告日期 | 2001-11-24 | 2026-02-14 | 8848 |
| stock_ggcg_em | 80,489 | - | - | - | - |
| stock_gdfx_holding_analyse_em | 62,691 | - | - | - | - |
| stock_gdfx_free_holding_detail_em | 51,736 | - | - | - | - |
| stock_gdfx_free_holding_analyse_em | 49,024 | - | - | - | - |
| stock_esg_rate_sina | 44,000 | - | - | - | - |
| stock_jgdy_tj_em | 23,884 | 公告日期 | 2025-02-16 | 2026-02-13 | 362 |
| stock_gdfx_free_holding_teamwork_em | 18,912 | - | - | - | - |
| stock_inner_trade_xq | 17,604 | 变动日期 | 2025-01-02 | 2026-02-13 | 407 |
| stock_gdfx_holding_teamwork_em | 16,547 | - | - | - | - |
| stock_us_spot_em | 12,936 | - | - | - | - |
| stock_industry_clf_hist_sw | 12,717 | start_date | 1990-01-01 | 2025-12-29 | 13146 |
| stock_esg_hz_sina | 12,500 | 日期 | - | - | - |
| stock_us_hist | 10,065 | 日期 | 1986-03-13 | 2026-02-20 | 14589 |
| stock_zh_a_hist_tx | 8,350 | date | 1991-04-03 | 2026-02-13 | 12735 |
| stock_zh_a_hist | 8,339 | 日期 | 1991-04-03 | 2026-02-13 | 12735 |
| stock_esg_zd_sina | 8,020 | 评分日期 | 2026-01-31 | 2026-01-31 | 0 |
| stock_zh_b_daily | 7,792 | date | 1992-02-21 | 2026-02-13 | 12411 |
| stock_zh_ah_daily | 7,412 | 日期 | 2004-06-24 | 2019-12-31 | 5668 |
| stock_hold_management_detail_cninfo | 6,966 | 公告日期 | 2025-02-13 | 2026-02-13 | 365 |
| stock_financial_debt_new_ths | 5,950 | report_date | 2013-06-30 | 2025-09-30 | 4475 |
| stock_zh_a_spot_em | 5,810 | - | - | - | - |
| stock_qbzf_em | 5,720 | 发行日期 | 2010-12-16 | 2026-02-05 | 5530 |
| stock_history_dividend | 5,675 | 上市日期 | 1990-12-01 | 2025-09-26 | 12718 |
| stock_esg_msci_sina | 5,669 | 评级日期 | 2023-10-20 | 2026-02-20 | 854 |
| stock_hold_change_cninfo | 5,584 | 公告日期 | 2025-06-24 | 2026-02-14 | 235 |
| stock_hot_deal_xq | 5,564 | - | - | - | - |
| stock_hot_follow_xq | 5,564 | - | - | - | - |
| stock_hot_tweet_xq | 5,564 | - | - | - | - |
| stock_restricted_release_detail_em | 5,522 | - | - | - | - |
| stock_info_a_code_name | 5,484 | - | - | - | - |
| stock_zh_a_spot | 5,482 | - | - | - | - |
| stock_hk_spot | 5,473 | 日期时间 | 2026-02-23 08:55:00 | 2026/02/13 16:08:15 | - |
| stock_hk_daily | 5,391 | date | 2004-03-18 | 2026-02-20 | 8009 |
| stock_main_fund_flow | 5,270 | - | - | - | - |
| stock_individual_fund_flow_rank | 5,259 | - | - | - | - |
| stock_ipo_tutor_em | 5,228 | 备案日期 | 2010-12-20 | 2026-02-14 | 5535 |
| stock_fund_flow_individual | 5,180 | - | - | - | - |
| stock_comment_em | 5,165 | - | - | - | - |
| stock_lrb_em | 5,163 | 公告日期 | 2024-05-10 | 2026-02-13 | 644 |
| stock_xjll_em | 5,157 | 公告日期 | 2024-05-10 | 2026-02-13 | 644 |
| stock_a_gxl_lg | 5,131 | 日期 | 2005-01-04 | 2026-02-13 | 7710 |
| stock_index_pb_lg | 5,130 | 日期 | 2005-01-05 | 2026-02-13 | 7709 |
| stock_a_ttm_lyr | 5,125 | date | 2005-01-05 | 2026-02-12 | 7708 |
| stock_a_all_pb | 5,124 | date | 2005-01-04 | 2026-02-13 | 7710 |
| stock_ipo_review_em | 5,102 | 公告日期 | 2006-06-03 | 2026-02-12 | 7194 |
| stock_yjbb_em | 5,095 | 最新公告日期 | 2020-04-10 | 2026-01-31 | 2122 |
| stock_zh_a_gdhs | 5,081 | 公告日期 | 2023-10-11 | 2023-11-14 | 34 |
| stock_zcfz_em | 5,078 | 公告日期 | 2024-04-03 | 2026-01-31 | 668 |
| stock_index_pe_lg | 5,070 | 日期 | 2005-04-08 | 2026-02-13 | 7616 |
| stock_buffett_index_lg | 5,068 | 日期 | 2005-04-08 | 2026-02-13 | 7616 |
| stock_ebs_lg | 5,065 | 日期 | 2005-04-08 | 2026-02-13 | 7616 |
| stock_fund_flow_big_deal | 5,000 | - | - | - | - |
| stock_repurchase_em | 4,978 | 最新公告日期 | 2006-03-02 | 2026-02-14 | 7289 |
| stock_hk_hist | 4,851 | 日期 | 1998-01-02 | 2024-03-11 | 9565 |
| stock_yzxdr_em | 4,620 | 公告日期 | 2024-10-11 | 2024-11-08 | 28 |
| stock_hk_spot_em | 4,618 | - | - | - | - |
| stock_report_disclosure | 4,599 | - | - | - | - |
| stock_dzjy_sctj | 4,500 | 交易日期 | 2000-08-29 | 2026-02-13 | 9299 |
| stock_financial_cash_new_ths | 4,500 | report_date | 2013-06-30 | 2025-09-30 | 4475 |
| stock_rank_xstp_ths | 4,353 | - | - | - | - |
| stock_register_all_em | 4,211 | 更新日期 | 2017-01-05 | 2026-02-13 | 3326 |
| stock_intraday_em | 4,205 | 时间 | 09:15:00 | 15:00:00 | - |
| stock_hold_num_cninfo | 4,151 | 变动日期 | 2021-06-30 | 2021-06-30 | 0 |
| stock_gdfx_holding_detail_em | 4,104 | - | - | - | - |
| stock_zdhtmx_em | 4,077 | 公告日期 | 2020-08-19 | 2023-08-18 | 1094 |
| stock_xgsglb_em | 3,929 | 上市日期 | 2010-01-13 00:00:00 | 2026-02-12 00:00:00 | - |
| stock_fhps_em | 3,860 | 最新公告日期 | 2024-02-21 | 2024-11-07 | 260 |
| stock_board_concept_cons_em | 3,784 | - | - | - | - |
| stock_ipo_declare_em | 3,775 | 更新日期 | 2017-01-05 | 2026-02-13 | 3326 |
| stock_xgsr_ths | 3,765 | 上市日期 | 2010-01-06 | 2026-02-12 | 5881 |
| stock_hk_indicator_eniu | 3,740 | date | 2007-04-12 | 2022-07-13 | 5571 |
| stock_dxsyl_em | 3,628 | 上市日期 | 2010-01-13 | 2026-02-11 | 5873 |
| stock_yysj_em | 3,613 | 一次变更日期 | 2020-04-10 | 2020-05-06 | 26 |
| stock_us_hist_min_em | 3,519 | 时间 | 2026-02-09 22:30:00 | 2026-02-21 05:00:00 | - |
| stock_margin_account_info | 3,249 | 日期 | 2012-09-27 | 2026-02-12 | 4886 |
| stock_cg_guarantee_cninfo | 3,105 | - | - | - | - |
| stock_sz_a_spot_em | 3,063 | - | - | - | - |
| stock_profit_forecast_em | 2,930 | - | - | - | - |
| stock_info_sz_name_code | 2,883 | A股上市日期 | 1990-12-01 | 2026-02-03 | 12848 |
| stock_us_daily | 2,659 | date | 2012-05-18 | 2026-02-20 | 5026 |
| stock_sy_em | 2,618 | 公告日期 | 2025-01-25 | 2026-02-13 | 384 |
| stock_hsgt_hist_em | 2,616 | 日期 | 2014-11-17 | 2026-02-13 | 4106 |
| stock_financial_benefit_new_ths | 2,550 | report_date | 2013-06-30 | 2025-09-30 | 4475 |
| stock_hk_main_board_spot_em | 2,540 | - | - | - | - |
| stock_rank_ljqd_ths | 2,472 | - | - | - | - |
| stock_sh_a_spot_em | 2,444 | - | - | - | - |
| stock_yjyg_em | 2,387 | 公告日期 | 2020-01-16 | 2020-07-08 | 174 |
| stock_notice_report | 2,378 | 公告日期 | 2022-05-11 | 2022-05-11 | 0 |
| stock_gpzy_pledge_ratio_em | 2,294 | 交易日期 | 2024-09-06 | 2024-09-06 | 0 |
| stock_report_fund_hold | 2,271 | - | - | - | - |
| stock_rank_xxtp_ths | 2,206 | - | - | - | - |
| stock_zh_a_daily | 2,178 | date | 2016-09-05 | 2026-02-13 | 3448 |
| stock_sgt_reference_exchange_rate_szse | 2,175 | 适用日期 | 2016-12-05 | 2026-02-13 | 3357 |
| stock_sgt_settlement_exchange_rate_szse | 2,168 | 适用日期 | 2016-12-05 | 2026-02-13 | 3357 |
| stock_hk_hist_min_em | 2,138 | 时间 | 2026-02-09 09:30:00 | 2026-02-23 09:30:00 | - |
| stock_margin_ratio_pa | 2,055 | - | - | - | - |
| stock_margin_sse | 2,000 | 信用交易日期 | - | - | - |
| stock_sgt_reference_exchange_rate_sse | 2,000 | 适用日期 | 2017-11-22 | 2026-02-13 | 3005 |
| stock_sgt_settlement_exchange_rate_sse | 2,000 | 适用日期 | 2017-08-28 | 2026-02-13 | 3091 |
| stock_zh_a_minute | 1,970 | - | - | - | - |
| stock_zh_b_minute | 1,970 | - | - | - | - |
| stock_margin_detail_szse | 1,811 | - | - | - | - |
| stock_margin_detail_sse | 1,740 | 信用交易日期 | - | - | - |
| stock_info_sz_change_name | 1,731 | 变更日期 | 1992-02-28 | 2026-02-13 | 12404 |
| stock_info_sh_name_code | 1,703 | 上市日期 | 1990-12-19 | 2026-02-10 | 12837 |
| stock_margin_underlying_info_szse | 1,681 | - | - | - | - |
| stock_value_em | 1,676 | 数据日期 | 2019-03-25 | 2026-02-13 | 2517 |
| stock_hsgt_individual_em | 1,672 | 持股日期 | 2017-03-16 | 2024-08-16 | 2710 |
| stock_yjkb_em | 1,657 | 公告日期 | 2022-01-06 | 2023-08-18 | 589 |
| stock_changes_em | 1,534 | 时间 | 09:25:01 | 14:55:45 | - |
| stock_zh_kcb_daily | 1,504 | date | 2019-12-05 | 2026-02-13 | 2262 |
| stock_board_concept_hist_min_em | 1,488 | 日期时间 | 2025-12-31 09:35 | 2026-02-13 15:00 | - |
| stock_board_industry_hist_min_em | 1,488 | 日期时间 | 2025-12-31 09:35 | 2026-02-13 15:00 | - |
| stock_zh_a_hist_min_em | 1,488 | 时间 | 2025-12-31 09:35:00 | 2026-02-13 15:00:00 | - |
| stock_dzjy_hygtj | 1,434 | - | - | - | - |
| stock_cy_a_spot_em | 1,431 | - | - | - | - |
| stock_dzjy_yybph | 1,417 | - | - | - | - |
| stock_hsgt_hold_stock_em | 1,336 | 日期 | 2024-08-16 | 2024-08-16 | 0 |
| stock_zh_a_cdr_daily | 1,288 | date | 2020-10-29 | 2026-02-13 | 1933 |
| stock_board_concept_index_ths | 1,248 | 日期 | 2020-01-02 | 2025-02-28 | 1884 |
| stock_financial_abstract_new_ths | 1,200 | report_date | 2013-06-30 | 2025-09-30 | 4475 |
| stock_rank_ljqs_ths | 1,168 | - | - | - | - |
| stock_lhb_traderstatistic_em | 1,137 | - | - | - | - |
| stock_lhb_yybph_em | 1,135 | - | - | - | - |
| stock_register_cyb | 1,135 | 更新日期 | 2020-07-24 | 2026-02-13 | 2030 |
| stock_financial_hk_report_em | 1,069 | REPORT_DATE | 2001-12-31 00:00:00 | 2024-12-31 00:00:00 | - |
| stock_fund_stock_holder | 992 | 截止日期 | 2024-06-30 | 2025-12-31 | 549 |
| stock_pg_em | 991 | 缴款起始日期 | 1991-06-01 | 2023-11-30 | 11870 |
| stock_board_change_em | 980 | - | - | - | - |
| stock_board_industry_index_ths | 975 | 日期 | 2020-01-02 | 2024-01-08 | 1467 |
| stock_a_congestion_lg | 968 | date | 2022-02-16 | 2026-02-13 | 1458 |
| stock_rank_cxsl_ths | 953 | - | - | - | - |
| stock_us_pink_spot_em | 951 | - | - | - | - |
| stock_register_kcb | 909 | 更新日期 | 2019-06-18 | 2026-02-11 | 2430 |
| stock_register_sh | 891 | 更新日期 | 2017-01-05 | 2026-02-08 | 3321 |
| stock_circulate_stock_holder | 870 | 公告日期 | 2019-08-24 | 2025-10-31 | 2260 |
| stock_main_stock_holder | 797 | 公告日期 | 2005-04-29 | 2025-12-30 | 7550 |
| stock_register_bj | 760 | 更新日期 | 2020-05-13 | 2026-02-13 | 2102 |
| stock_lhb_stock_statistic_em | 732 | - | - | - | - |
| stock_tfp_em | 709 | - | - | - | - |
| stock_institute_recommend_detail | 681 | 评级日期 | 2023-05-26 | 2026-02-14 | 995 |
| stock_financial_us_report_em | 655 | REPORT_DATE | 2007-12-31 00:00:00 | 2025-12-31 00:00:00 | - |
| stock_lhb_detail_em | 637 | - | - | - | - |
| stock_lhb_yytj_sina | 615 | - | - | - | - |
| stock_gpzy_profile_em | 610 | 交易日期 | 2014-03-07 | 2026-02-13 | 4361 |
| stock_kc_a_spot_em | 606 | - | - | - | - |
| stock_institute_hold | 605 | - | - | - | - |
| stock_zh_kcb_spot | 604 | - | - | - | - |
| stock_industry_category_cninfo | 588 | 终止日期 | - | - | - |
| stock_hk_ggt_components_em | 569 | - | - | - | - |
| stock_hsgt_sh_hk_spot_em | 569 | - | - | - | - |
| stock_gddh_em | 537 | - | - | - | - |
| stock_new_ipo_cninfo | 529 | 上市日期 | 2023-02-14 | 2026-02-12 | 1094 |
| stock_lhb_jgstatistic_em | 528 | - | - | - | - |
| stock_register_sz | 516 | 更新日期 | 2017-01-05 | 2026-02-12 | 3325 |
| stock_a_high_low_statistics | 500 | date | 2024-01-22 | 2026-02-12 | 752 |
| stock_board_industry_name_em | 498 | - | - | - | - |
| stock_sector_fund_flow_rank | 498 | - | - | - | - |
| stock_board_concept_name_em | 466 | - | - | - | - |
| stock_rank_forecast_cninfo | 391 | 发布日期 | 2023-08-17 | 2023-08-17 | 0 |
| stock_fund_flow_concept | 387 | - | - | - | - |
| stock_lhb_jgmmtj_em | 377 | 上榜日期 | 2024-04-17 | 2024-04-30 | 13 |
| stock_hk_valuation_baidu | 376 | date | 2025-02-12 | 2026-02-22 | 375 |
| stock_zh_valuation_baidu | 376 | date | 2025-02-12 | 2026-02-22 | 375 |
| stock_hot_rank_detail_em | 374 | 时间 | 2025-02-15 | 2026-02-23 | 373 |
| stock_irm_cninfo | 344 | - | - | - | - |
| stock_bj_a_spot_em | 303 | - | - | - | - |
| stock_info_bj_name_code | 294 | 上市日期 | 2020-07-27 | 2026-02-12 | 2026 |
| stock_zcfz_bj_em | 284 | 公告日期 | 2024-04-11 | 2025-09-29 | 536 |
| stock_lhb_hyyyb_em | 276 | - | - | - | - |
| stock_zh_a_stop_em | 275 | - | - | - | - |
| stock_us_valuation_baidu | 257 | date | 2025-02-12 | 2026-02-20 | 373 |
| stock_zh_a_hist_pre_min_em | 256 | 时间 | 2026-02-13 09:15:00 | 2026-02-13 15:00:00 | - |
| stock_hsgt_fund_min_em | 241 | 日期 | 2026-02-13 | 2026-02-13 | 0 |
| stock_dzjy_hyyybtj | 237 | - | - | - | - |
| stock_research_report_em | 224 | 日期 | 2017-03-07 | 2025-10-28 | 3157 |
| stock_board_concept_hist_em | 218 | 日期 | 2022-01-04 | 2022-11-28 | 328 |
| stock_register_db | 206 | - | - | - | - |
| stock_info_sz_delist | 200 | 上市日期 | 1990-12-10 | 2019-10-29 | 10550 |
| stock_lhb_jgmx_sina | 190 | 交易日期 | 2026-02-09 | 2026-02-13 | 4 |
| stock_lhb_ggtj_sina | 184 | - | - | - | - |
| stock_zh_ah_name | 180 | - | - | - | - |
| stock_zh_ah_spot | 180 | - | - | - | - |
| stock_zh_ah_spot_em | 180 | - | - | - | - |
| stock_zh_a_st_em | 178 | - | - | - | - |
| stock_sector_detail | 167 | - | - | - | - |
| stock_lh_yyb_capital | 163 | - | - | - | - |
| stock_lh_yyb_most | 163 | - | - | - | - |
| stock_hot_rank_detail_realtime_em | 162 | 时间 | 2026-02-15 00:00:00 | 2026-02-23 09:20:00 | - |
| stock_hk_hot_rank_detail_realtime_em | 160 | 时间 | 2026-02-15 00:00:00 | 2026-02-23 09:10:00 | - |
| stock_lh_yyb_control | 154 | - | - | - | - |
| stock_info_sh_delist | 149 | 上市日期 | 1990-12-19 | 2020-06-23 | 10779 |
| stock_hk_hot_rank_detail_em | 128 | 时间 | 2025-10-19 | 2026-02-23 | 127 |
| stock_gpzy_industry_data_em | 127 | - | - | - | - |
| stock_lhb_jgzz_sina | 124 | - | - | - | - |
| stock_concept_fund_flow_hist | 120 | 日期 | 2025-08-20 | 2026-02-13 | 177 |
| stock_individual_fund_flow | 120 | 日期 | 2025-08-20 | 2026-02-13 | 177 |
| stock_market_fund_flow | 120 | 日期 | 2025-08-20 | 2026-02-13 | 177 |
| stock_sector_fund_flow_hist | 120 | 日期 | 2025-08-20 | 2026-02-13 | 177 |
| stock_zh_a_new | 119 | - | - | - | - |
| stock_rank_cxfl_ths | 115 | - | - | - | - |
| stock_financial_report_sina | 114 | 报告日 | - | - | - |
| stock_zh_b_spot_em | 114 | - | - | - | - |
| stock_cg_equity_mortgage_cninfo | 103 | 公告日期 | 2021-09-30 | 2021-09-30 | 0 |
| stock_lhb_yyb_detail_em | 103 | 交易日期 | 2006-07-17 | 2025-06-13 | 6906 |
| stock_account_statistics_em | 101 | 数据日期 | 2015-04 | 2023-08 | - |
| stock_analyst_rank_em | 100 | 更新日期 | 2024-12-31 | 2024-12-31 | 0 |
| stock_balance_sheet_by_report_em | 100 | REPORT_DATE | 1998-12-31 00:00:00 | 2025-09-30 00:00:00 | - |
| stock_esg_rft_sina | 100 | ESG评分日期 | 2026-01-30 | 2026-01-30 | 0 |
| stock_hk_famous_spot_em | 100 | - | - | - | - |
| stock_hk_hot_rank_em | 100 | - | - | - | - |
| stock_hot_rank_em | 100 | - | - | - | - |
| stock_hot_up_em | 100 | - | - | - | - |
| stock_news_main_cx | 100 | - | - | - | - |
| stock_profit_sheet_by_report_em | 100 | REPORT_DATE | 1998-12-31 00:00:00 | 2025-09-30 00:00:00 | - |
| stock_staq_net_stop | 100 | - | - | - | - |
| stock_cash_flow_sheet_by_report_em | 96 | REPORT_DATE | 2000-12-31 00:00:00 | 2025-09-30 00:00:00 | - |
| stock_profit_sheet_by_quarterly_em | 95 | REPORT_DATE | 2002-03-31 00:00:00 | 2025-09-30 00:00:00 | - |
| stock_cash_flow_sheet_by_quarterly_em | 91 | REPORT_DATE | 2003-03-31 00:00:00 | 2025-09-30 00:00:00 | - |
| stock_hk_fhpx_detail_ths | 91 | 公告日期 | 2004-08-19 | 2025-11-13 | 7756 |
| stock_board_industry_summary_ths | 90 | - | - | - | - |
| stock_cyq_em | 90 | 日期 | 2025-10-09 | 2026-02-13 | 127 |
| stock_fund_flow_industry | 90 | - | - | - | - |
| stock_new_a_spot_em | 88 | 上市日期 | 2025-03-03 | 2026-02-11 | 345 |
| stock_zh_a_new_em | 88 | - | - | - | - |
| stock_hsgt_board_rank_em | 86 | - | - | - | - |
| stock_board_industry_hist_em | 82 | 日期 | 2021-12-01 | 2022-04-01 | 121 |
| stock_dzjy_mrtj | 80 | 交易日期 | 2022-01-05 | 2022-01-05 | 0 |
| stock_financial_abstract | 80 | - | - | - | - |
| stock_zh_b_spot | 79 | - | - | - | - |
| stock_hk_profit_forecast_et | 78 | 更新日期 | 2025-08-17 | 2026-02-12 | 179 |
| stock_zygc_em | 73 | 报告日期 | 2018-12-31 | 2025-06-30 | 2373 |
| stock_zh_ab_comparison_em | 72 | - | - | - | - |
| stock_gsrl_gsdt_em | 70 | - | - | - | - |
| news_report_time_baidu | 67 | 发布日期 | 2025-11-26 | 2025-11-26 | 0 |
| stock_zh_a_gdhs_detail_em | 64 | 股东户数公告日期 | 2013-03-08 | 2025-10-25 | 4614 |
| stock_lhb_detail_daily_sina | 55 | - | - | - | - |
| stock_sector_spot | 49 | - | - | - | - |
| stock_comment_detail_zlkp_jgcyd_em | 43 | - | - | - | - |
| stock_share_change_cninfo | 41 | 公告日期 | 2011-08-23 | 2024-08-29 | 4755 |
| stock_profit_sheet_by_report_delisted_em | 39 | REPORT_DATE | 1991-12-31 | 2009-12-31 | 6575 |
| stock_balance_sheet_by_report_delisted_em | 38 | REPORT_DATE | 1991-12-31 | 2009-12-31 | 6575 |
| stock_qsjy_em | 38 | - | - | - | - |
| stock_zh_a_disclosure_report_cninfo | 38 | - | - | - | - |
| stock_bid_ask_em | 36 | - | - | - | - |
| stock_history_dividend_detail | 35 | 公告日期 | 1991-05-27 | 2025-04-01 | 12363 |
| stock_szse_area_summary | 34 | - | - | - | - |
| stock_comment_detail_scrd_focus_em | 30 | - | - | - | - |
| stock_comment_detail_zhpj_lspf_em | 30 | - | - | - | - |
| stock_restricted_release_summary_em | 29 | - | - | - | - |
| stock_us_famous_spot_em | 29 | - | - | - | - |
| stock_dividend_cninfo | 27 | 实施方案公告日期 | 1998-11-28 | 2025-10-10 | 9813 |
| stock_profit_sheet_by_yearly_em | 27 | REPORT_DATE | 1998-12-31 00:00:00 | 2024-12-31 00:00:00 | - |
| stock_share_hold_change_sse | 27 | 变动日期 | 2018-07-11 | 2021-07-15 | 1100 |
| stock_balance_sheet_by_yearly_em | 26 | REPORT_DATE | 1999-12-31 00:00:00 | 2024-12-31 00:00:00 | - |
| stock_cash_flow_sheet_by_yearly_em | 25 | REPORT_DATE | 2000-12-31 00:00:00 | 2024-12-31 00:00:00 | - |
| stock_board_industry_cons_em | 24 | - | - | - | - |
| stock_financial_analysis_indicator_em | 22 | REPORT_DATE | 2018-12-31 00:00:00 | 2025-09-30 00:00:00 | - |
| stock_cash_flow_sheet_by_report_delisted_em | 21 | REPORT_DATE | 1998-12-31 | 2007-12-31 | 3287 |
| stock_fhps_detail_ths | 21 | 董事会日期 | 2017-03-28 | 2025-10-29 | 3137 |
| stock_financial_us_analysis_indicator_em | 20 | NOTICE_DATE | 2010-01-29 00:00:00 | 2026-01-29 00:00:00 | - |
| stock_hot_rank_relate_em | 20 | 时间 | 2026-02-15 16:00:00 | 2026-02-23 07:00:00 | - |
| stock_szse_sector_summary | 20 | - | - | - | - |
| stock_hk_dividend_payout_em | 19 | 最新公告日期 | 2007-05-14 | 2025-06-20 | 6612 |
| stock_management_change_ths | 19 | 变动日期 | 2022-09-01 | 2025-09-12 | 1107 |
| stock_hot_keyword_em | 18 | 时间 | 2026-02-15 17:00:00 | 2026-02-23 09:00:00 | - |
| stock_rank_xzjp_ths | 18 | - | - | - | - |
| stock_ipo_info | 17 | - | - | - | - |
| stock_sy_profile_em | 17 | - | - | - | - |
| news_trade_notify_dividend_baidu | 15 | - | - | - | - |
| stock_szse_summary | 14 | - | - | - | - |
| stock_zh_a_gbjg_em | 13 | 变更日期 | 2016-06-24 | 2025-12-17 | 3463 |
| stock_hot_search_baidu | 12 | - | - | - | - |
| stock_market_activity_legu | 12 | - | - | - | - |
| stock_fhps_detail_em | 11 | 业绩披露日期 | 2011-03-31 | 2025-04-01 | 5115 |
| stock_industry_change_cninfo | 11 | 变更日期 | 2011-06-08 | 2021-12-17 | 3845 |
| stock_board_concept_info_ths | 10 | - | - | - | - |
| stock_board_concept_spot_em | 10 | - | - | - | - |
| stock_board_industry_spot_em | 10 | - | - | - | - |
| stock_gdfx_free_top_10_em | 10 | - | - | - | - |
| stock_gdfx_top_10_em | 10 | - | - | - | - |
| stock_hk_hot_rank_latest_em | 10 | - | - | - | - |
| stock_hot_rank_latest_em | 10 | - | - | - | - |
| stock_lhb_stock_detail_em | 10 | - | - | - | - |
| stock_news_em | 10 | - | - | - | - |
| stock_report_fund_hold_detail | 10 | - | - | - | - |
| stock_shareholder_change_ths | 10 | 公告日期 | 2021-08-11 | 2025-08-05 | 1455 |
| stock_zh_a_disclosure_relation_cninfo | 10 | - | - | - | - |
| stock_financial_hk_analysis_indicator_em | 9 | REPORT_DATE | 2016-12-31 00:00:00 | 2024-12-31 00:00:00 | - |
| stock_individual_info_em | 9 | - | - | - | - |
| news_trade_notify_suspend_baidu | 8 | 公告日期 | 2025-11-26 | 2025-11-26 | 0 |
| stock_restricted_release_queue_sina | 8 | 公告日期 | 2006-05-09 | 2017-09-06 | 4138 |
| stock_share_hold_change_bse | 8 | 变动日期 | 2023-06-14 | 2023-07-28 | 44 |
| stock_sse_deal_daily | 8 | - | - | - | - |
| stock_sse_summary | 8 | - | - | - | - |
| stock_zh_dupont_comparison_em | 8 | - | - | - | - |
| stock_zh_growth_comparison_em | 8 | - | - | - | - |
| stock_zh_valuation_comparison_em | 8 | - | - | - | - |
| stock_info_change_name | 7 | - | - | - | - |
| stock_comment_detail_scrd_desire_em | 5 | 交易日期 | 2026-02-09 | 2026-02-13 | 4 |
| stock_analyst_detail_em | 4 | 调入日期 | 2024-05-07 | 2025-11-26 | 568 |
| stock_hold_management_person_em | 4 | 日期 | 2022-06-17 | 2024-04-12 | 665 |
| stock_hsgt_fund_flow_summary_em | 4 | - | - | - | - |
| stock_restricted_release_queue_em | 4 | - | - | - | - |
| stock_sy_yq_em | 4 | 公告日期 | 2024-07-09 | 2024-07-13 | 4 |
| stock_zh_vote_baidu | 4 | - | - | - | - |
| stock_dzjy_mrmx | 3 | 交易日期 | 2022-01-04 | 2022-01-04 | 0 |
| stock_profit_forecast_ths | 3 | - | - | - | - |
| stock_hsgt_stock_statistics_em | 2 | 持股日期 | 2024-01-10 | 2024-01-10 | 0 |
| stock_restricted_release_stockholder_em | 2 | - | - | - | - |
| stock_add_stock | 1 | 公告日期 | 2022-11-24 | 2022-11-24 | 0 |
| stock_allotment_cninfo | 1 | 公告日期 | 2022-01-14 | 2022-01-14 | 0 |
| stock_hk_company_profile_em | 1 | 公司成立日期 | 2005-08-31 | 2005-08-31 | 0 |
| stock_hk_financial_indicator_em | 1 | - | - | - | - |
| stock_hk_growth_comparison_em | 1 | - | - | - | - |
| stock_hk_scale_comparison_em | 1 | - | - | - | - |
| stock_hk_security_profile_em | 1 | 上市日期 | 2006-07-13 00:00:00 | 2006-07-13 00:00:00 | - |
| stock_hk_valuation_comparison_em | 1 | - | - | - | - |
| stock_ipo_summary_cninfo | 1 | 上市日期 | 2003-01-06 | 2003-01-06 | 0 |
| stock_irm_ans_cninfo | 1 | - | - | - | - |
| stock_margin_szse | 1 | - | - | - | - |
| stock_profile_cninfo | 1 | 成立日期 | 1995-10-25 | 1995-10-25 | 0 |
| stock_zh_scale_comparison_em | 1 | - | - | - | - |
| stock_zyjs_ths | 1 | - | - | - | - |
| stock_hold_control_cninfo | 0 | - | - | - | - |
| stock_us_spot | 0 | - | - | - | - |

