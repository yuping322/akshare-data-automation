-- ============================================
-- 数据库: macro
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 215
-- ============================================


-- 接口: macro_cnbs
-- 描述: 中国国家金融与发展实验室-中国宏观杠杆率数据
-- 目标地址: http://114.115.232.154:8080/

CREATE TABLE IF NOT EXISTS macro_cnbs (
    年份 VARCHAR,
    居民部门 DOUBLE,
    非金融企业部门 DOUBLE,
    政府部门 DOUBLE,
    中央政府 DOUBLE,
    地方政府 DOUBLE,
    实体经济部门 DOUBLE,
    金融部门资产方 DOUBLE,
    金融部门负债方 DOUBLE
);


-- 接口: macro_china_qyspjg
-- 描述: 东方财富-经济数据一览-中国-企业商品价格指数, 数据区间从 20050101-至今
-- 目标地址: http://data.eastmoney.com/cjsj/qyspjg.html

CREATE TABLE IF NOT EXISTS macro_china_qyspjg (
    月份 VARCHAR,
    总指数_指数值 DOUBLE,
    总指数_同比增长 DOUBLE,
    总指数_环比增长 DOUBLE,
    农产品_指数值 DOUBLE,
    农产品_同比增长 DOUBLE,
    农产品_环比增长 DOUBLE,
    矿产品_指数值 DOUBLE,
    矿产品_同比增长 DOUBLE,
    矿产品_环比增长 DOUBLE,
    煤油电_指数值 DOUBLE,
    煤油电_同比增长 DOUBLE,
    煤油电_环比增长 DOUBLE
);


-- 接口: macro_china_fdi
-- 描述: 东方财富-经济数据一览-中国-外商直接投资数据, 数据区间从 200801-202307
-- 目标地址: https://data.eastmoney.com/cjsj/fdi.html

CREATE TABLE IF NOT EXISTS macro_china_fdi (
    月份 VARCHAR,
    当月 BIGINT,
    当月_同比增长 DOUBLE,
    当月_环比增长 DOUBLE,
    累计 DOUBLE,
    累计_同比增长 DOUBLE
);


-- 接口: macro_china_lpr
-- 描述: 中国 LPR 品种数据, 数据区间从 19910421-至今
-- 目标地址: https://data.eastmoney.com/cjsj/globalRateLPR.html

CREATE TABLE IF NOT EXISTS macro_china_lpr (
    TRADE_DATE VARCHAR,
    LPR1Y DOUBLE,
    LPR5Y DOUBLE,
    RATE_1 DOUBLE,
    RATE_2 DOUBLE
);


-- 接口: macro_china_urban_unemployment
-- 描述: 国家统计局-月度数据-城镇调查失业率
-- 目标地址: https://data.stats.gov.cn/easyquery.htm?cn=A01&zb=A0203&sj=202304

CREATE TABLE IF NOT EXISTS macro_china_urban_unemployment (
    date VARCHAR,
    item VARCHAR,
    value DOUBLE
);


-- 接口: macro_china_shrzgm
-- 描述: 商务数据中心-国内贸易-社会融资规模增量统计, 数据区间从 201501-至今
-- 目标地址: http://data.mofcom.gov.cn/gnmy/shrzgm.shtml

CREATE TABLE IF NOT EXISTS macro_china_shrzgm (
    月份 VARCHAR,
    社会融资规模增量 DOUBLE,
    其中_人民币贷款 DOUBLE,
    其中_委托贷款外币贷款 DOUBLE,
    其中_委托贷款 DOUBLE,
    其中_信托贷款 DOUBLE,
    其中_未贴现银行承兑汇票 DOUBLE,
    其中_企业债券 DOUBLE,
    其中_非金融企业境内股票融资 DOUBLE
);


-- 接口: macro_china_gdp_yearly
-- 描述: 金十数据中心-中国 GDP 年率报告, 数据区间从 20110120-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_gdp_yoy

CREATE TABLE IF NOT EXISTS macro_china_gdp_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_cpi_yearly
-- 描述: 中国年度 CPI 数据, 数据区间从 19860201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_cpi_yoy

CREATE TABLE IF NOT EXISTS macro_china_cpi_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_cpi_monthly
-- 描述: 中国月度 CPI 数据, 数据区间从 19960201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_cpi_mom

CREATE TABLE IF NOT EXISTS macro_china_cpi_monthly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_ppi_yearly
-- 描述: 中国年度 PPI 数据, 数据区间从 19950801-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_ppi_yoy

CREATE TABLE IF NOT EXISTS macro_china_ppi_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_exports_yoy
-- 描述: 中国以美元计算出口年率报告, 数据区间从 19820201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_exports_yoy

CREATE TABLE IF NOT EXISTS macro_china_exports_yoy (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_imports_yoy
-- 描述: 中国以美元计算进口年率报告, 数据区间从 19960201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_imports_yoy

CREATE TABLE IF NOT EXISTS macro_china_imports_yoy (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_trade_balance
-- 描述: 中国以美元计算贸易帐报告, 数据区间从19810201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_trade_balance

CREATE TABLE IF NOT EXISTS macro_china_trade_balance (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_gyzjz
-- 描述: 东方财富-中国工业增加值增长, 数据区间从 2008 - 至今
-- 目标地址: https://data.eastmoney.com/cjsj/gyzjz.html

CREATE TABLE IF NOT EXISTS macro_china_gyzjz (
    月份 VARCHAR,
    同比增长 DOUBLE,
    累计增长 DOUBLE,
    发布时间 VARCHAR
);


-- 接口: macro_china_industrial_production_yoy
-- 描述: 中国规模以上工业增加值年率报告, 数据区间从 19900301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_industrial_production_yoy

CREATE TABLE IF NOT EXISTS macro_china_industrial_production_yoy (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_pmi_yearly
-- 描述: 中国年度PMI数据, 数据区间从 20050201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_manufacturing_pmi

CREATE TABLE IF NOT EXISTS macro_china_pmi_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_cx_pmi_yearly
-- 描述: 中国年度财新 PMI 数据, 数据区间从 20120120-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_caixin_manufacturing_pmi

CREATE TABLE IF NOT EXISTS macro_china_cx_pmi_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_cx_services_pmi_yearly
-- 描述: 中国财新服务业 PMI 报告, 数据区间从 20120405-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_caixin_services_pmi

CREATE TABLE IF NOT EXISTS macro_china_cx_services_pmi_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_non_man_pmi
-- 描述: 中国官方非制造业 PMI, 数据区间从 20160101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_non_manufacturing_pmi

CREATE TABLE IF NOT EXISTS macro_china_non_man_pmi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_fx_reserves_yearly
-- 描述: 中国年度外汇储备数据, 数据区间从 20140115-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_fx_reserves

CREATE TABLE IF NOT EXISTS macro_china_fx_reserves_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_m2_yearly
-- 描述: 中国年度 M2 数据, 数据区间从 19980201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_chinese_m2_money_supply_yoy

CREATE TABLE IF NOT EXISTS macro_china_m2_yearly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_china_new_house_price
-- 描述: 中国新房价指数月度数据, 数据区间从 201101-至今
-- 目标地址: http://data.eastmoney.com/cjsj/newhouse.html

CREATE TABLE IF NOT EXISTS macro_china_new_house_price (
    日期 VARCHAR,
    城市 VARCHAR,
    新建商品住宅价格指数_环比 DOUBLE,
    新建商品住宅价格指数_同比 DOUBLE,
    新建商品住宅价格指数_定基 DOUBLE,
    二手住宅价格指数_环比 DOUBLE,
    二手住宅价格指数_同比 DOUBLE,
    二手住宅价格指数_定基 DOUBLE
);


-- 接口: macro_china_enterprise_boom_index
-- 描述: 中国企业景气及企业家信心指数数据, 数据区间从 2005 一季度-至今
-- 目标地址: http://data.eastmoney.com/cjsj/qyjqzs.html

CREATE TABLE IF NOT EXISTS macro_china_enterprise_boom_index (
    季度 VARCHAR,
    企业景气指数_指数 DOUBLE,
    企业景气指数_同比 DOUBLE,
    企业景气指数_环比 DOUBLE,
    企业家信心指数_指数 DOUBLE,
    企业家信心指数_同比 DOUBLE,
    企业家信心指数_环比 DOUBLE
);


-- 接口: macro_china_national_tax_receipts
-- 描述: 中国全国税收收入数据, 数据区间从 2005 一季度-至今
-- 目标地址: http://data.eastmoney.com/cjsj/nationaltaxreceipts.aspx

CREATE TABLE IF NOT EXISTS macro_china_national_tax_receipts (
    季度 VARCHAR,
    税收收入合计 DOUBLE,
    较上年同期 DOUBLE,
    季度环比 DOUBLE
);


-- 接口: macro_china_bank_financing
-- 描述: 银行理财产品发行数量, 数据区间从 2000 一月-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI01516267.html

CREATE TABLE IF NOT EXISTS macro_china_bank_financing (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_insurance_income
-- 描述: 原保险保费收入, 数据区间从 200407-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMM00088870.html

CREATE TABLE IF NOT EXISTS macro_china_insurance_income (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_mobile_number
-- 描述: 手机出货量, 数据区间从 201201-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00225823.html

CREATE TABLE IF NOT EXISTS macro_china_mobile_number (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_vegetable_basket
-- 描述: 菜篮子产品批发价格指数, 数据区间从 20050927-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00009275.html

CREATE TABLE IF NOT EXISTS macro_china_vegetable_basket (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_agricultural_product
-- 描述: 农产品批发价格总指数, 数据区间从 20050927-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00009274.html

CREATE TABLE IF NOT EXISTS macro_china_agricultural_product (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_agricultural_index
-- 描述: 农副指数数据, 数据区间从 20111205-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00662543.html

CREATE TABLE IF NOT EXISTS macro_china_agricultural_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_energy_index
-- 描述: 能源指数数据, 数据区间从 20111205-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00662539.html

CREATE TABLE IF NOT EXISTS macro_china_energy_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_commodity_price_index
-- 描述: 大宗商品价格数据, 数据区间从 20111205-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00662535.html

CREATE TABLE IF NOT EXISTS macro_china_commodity_price_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_global_sox_index
-- 描述: 费城半导体指数数据, 数据区间从 19940504-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00055562.html

CREATE TABLE IF NOT EXISTS macro_global_sox_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_yw_electronic_index
-- 描述: 义乌小商品指数-电子元器件数据, 数据区间从 20060911-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00055551.html

CREATE TABLE IF NOT EXISTS macro_china_yw_electronic_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_construction_index
-- 描述: 建材指数数据, 数据区间从 20111205-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00662541.html

CREATE TABLE IF NOT EXISTS macro_china_construction_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_construction_price_index
-- 描述: 建材价格指数数据, 数据区间从 20100615-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00237146.html

CREATE TABLE IF NOT EXISTS macro_china_construction_price_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_lpi_index
-- 描述: 物流景气指数数据, 数据区间从 20130701-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00352262.html

CREATE TABLE IF NOT EXISTS macro_china_lpi_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_bdti_index
-- 描述: 原油运输指数数据, 数据区间从 20011227-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00107668.html

CREATE TABLE IF NOT EXISTS macro_china_bdti_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_bsi_index
-- 描述: 超灵便型船运价指数数据, 数据区间从 20060103-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00107667.html

CREATE TABLE IF NOT EXISTS macro_china_bsi_index (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_shipping_bci
-- 描述: 海岬型运费指数, 数据区间从 19990430-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00107666.html

CREATE TABLE IF NOT EXISTS macro_shipping_bci (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_shipping_bdi
-- 描述: 波罗的海干散货指数, 数据区间从 19881019-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00107664.html

CREATE TABLE IF NOT EXISTS macro_shipping_bdi (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_shipping_bpi
-- 描述: 巴拿马型运费指数, 数据区间从 19981231-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00107665.html

CREATE TABLE IF NOT EXISTS macro_shipping_bpi (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_shipping_bcti
-- 描述: 成品油运输指数, 数据区间从 20011217-至今
-- 目标地址: https://data.eastmoney.com/cjsj/hyzs_list_EMI00107669.html

CREATE TABLE IF NOT EXISTS macro_shipping_bcti (
    日期 VARCHAR,
    最新值 BIGINT,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_new_financial_credit
-- 描述: 中国新增信贷数据数据, 数据区间从 200801 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/xzxd.html

CREATE TABLE IF NOT EXISTS macro_china_new_financial_credit (
    月份 VARCHAR,
    当月 DOUBLE,
    当月_同比增长 DOUBLE,
    当月_环比增长 DOUBLE,
    累计 DOUBLE,
    累计_同比增长 DOUBLE
);


-- 接口: macro_china_cpi
-- 描述: 中国居民消费价格指数, 数据区间从 200801 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/cpi.html

CREATE TABLE IF NOT EXISTS macro_china_cpi (
    月份 VARCHAR,
    全国_当月 DOUBLE,
    全国_同比增长 DOUBLE,
    全国_环比增长 DOUBLE,
    全国_累计 DOUBLE,
    城市_当月 DOUBLE,
    城市_同比增长 DOUBLE,
    城市_环比增长 DOUBLE,
    城市_累计 DOUBLE,
    农村_当月 DOUBLE,
    农村_同比增长 DOUBLE,
    农村_环比增长 DOUBLE,
    农村_累计 DOUBLE
);


-- 接口: macro_china_gdp
-- 描述: 中国国内生产总值, 数据区间从 200601 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/gdp.html

CREATE TABLE IF NOT EXISTS macro_china_gdp (
    季度 VARCHAR,
    国内生产总值_绝对值 DOUBLE,
    国内生产总值_同比增长 DOUBLE,
    第一产业_绝对值 DOUBLE,
    第一产业_同比增长 DOUBLE,
    第二产业_绝对值 DOUBLE,
    第二产业_同比增长 DOUBLE,
    第三产业_绝对值 DOUBLE,
    第三产业_同比增长 DOUBLE
);


-- 接口: macro_china_ppi
-- 描述: 工业品出厂价格指数, 数据区间从 200601 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/ppi.html

CREATE TABLE IF NOT EXISTS macro_china_ppi (
    月份 VARCHAR,
    当月 DOUBLE,
    当月同比增长 DOUBLE,
    累计 DOUBLE
);


-- 接口: macro_china_pmi
-- 描述: 采购经理人指数, 数据区间从 200801 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/pmi.html

CREATE TABLE IF NOT EXISTS macro_china_pmi (
    月份 VARCHAR,
    制造业_指数 DOUBLE,
    制造业_同比增长 DOUBLE,
    非制造业_指数 DOUBLE,
    非制造业_同比增长 DOUBLE
);


-- 接口: macro_china_gdzctz
-- 描述: 中国城镇固定资产投资, 数据区间从 200802 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/gdzctz.html

CREATE TABLE IF NOT EXISTS macro_china_gdzctz (
    月份 VARCHAR,
    当月 DOUBLE,
    同比增长 DOUBLE,
    环比增长 DOUBLE,
    自年初累计 DOUBLE
);


-- 接口: macro_china_hgjck
-- 描述: 中国海关进出口增减情况一览表, 数据区间从 200801 至今, 月度数据
-- 目标地址: https://data.eastmoney.com/cjsj/hgjck.html

CREATE TABLE IF NOT EXISTS macro_china_hgjck (
    月份 VARCHAR,
    当月出口额_金额 DOUBLE,
    当月出口额_同比增长 DOUBLE,
    当月出口额_环比增长 DOUBLE,
    当月进口额_金额 DOUBLE,
    当月进口额_同比增长 DOUBLE,
    当月进口额_环比增长 DOUBLE,
    累计出口额_金额 DOUBLE,
    累计出口额_同比增长 DOUBLE,
    累计进口额_金额 DOUBLE,
    累计进口额_同比增长 DOUBLE
);


-- 接口: macro_china_czsr
-- 描述: 中国财政收入, 数据区间从 200801 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/czsr.html

CREATE TABLE IF NOT EXISTS macro_china_czsr (
    月份 VARCHAR,
    当月 DOUBLE,
    当月_同比增长 DOUBLE,
    当月_环比增长 DOUBLE,
    累计 DOUBLE,
    累计_同比增长 DOUBLE
);


-- 接口: macro_china_whxd
-- 描述: 外汇贷款数据, 数据区间从 200802 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/whxd.html

CREATE TABLE IF NOT EXISTS macro_china_whxd (
    月份 VARCHAR,
    当月 DOUBLE,
    同比增长 DOUBLE,
    环比增长 DOUBLE,
    累计 DOUBLE
);


-- 接口: macro_china_wbck
-- 描述: 本外币存款, 数据区间从 200802 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/wbck.html

CREATE TABLE IF NOT EXISTS macro_china_wbck (
    月份 VARCHAR,
    当月 DOUBLE,
    同比增长 DOUBLE,
    环比增长 DOUBLE,
    累计 DOUBLE
);


-- 接口: macro_china_bond_public
-- 描述: 中国外汇交易中心暨全国银行间同业拆借中心-债券信息披露-新债发行; 近期债券发行数据
-- 目标地址: https://www.chinamoney.com.cn/chinese/xzjfx/

CREATE TABLE IF NOT EXISTS macro_china_bond_public (
    债券全称 VARCHAR,
    债券类型 VARCHAR,
    发行日期 VARCHAR,
    计息方式 VARCHAR,
    价格 DOUBLE,
    债券期限 VARCHAR,
    计划发行量 DOUBLE,
    债券评级 VARCHAR
);


-- 接口: macro_china_xfzxx
-- 描述: 东方财富网-消费者信心指数
-- 目标地址: https://data.eastmoney.com/cjsj/xfzxx.html

CREATE TABLE IF NOT EXISTS macro_china_xfzxx (
    月份 VARCHAR,
    消费者信心指数_指数值 DOUBLE,
    消费者信心指数_同比增长 DOUBLE,
    消费者信心指数_环比增长 DOUBLE,
    消费者满意指数_指数值 DOUBLE,
    消费者满意指数_同比增长 DOUBLE,
    消费者满意指数_环比增长 DOUBLE,
    消费者预期指数_指数值 DOUBLE,
    消费者预期指数_同比增长 DOUBLE,
    消费者预期指数_环比增长 DOUBLE
);


-- 接口: macro_china_reserve_requirement_ratio
-- 描述: 国家统计局-存款准备金率
-- 目标地址: https://data.eastmoney.com/cjsj/ckzbj.html

CREATE TABLE IF NOT EXISTS macro_china_reserve_requirement_ratio (
    公布时间 VARCHAR,
    生效时间 VARCHAR,
    大型金融机构_调整前 DOUBLE,
    大型金融机构_调整后 DOUBLE,
    大型金融机构_调整幅度 DOUBLE,
    中小金融机构_调整前 DOUBLE,
    中小金融机构_调整后 DOUBLE,
    中小金融机构_调整幅度 DOUBLE,
    消息公布次日指数涨跌_上证 DOUBLE,
    消息公布次日指数涨跌_深证 DOUBLE,
    备注 VARCHAR
);


-- 接口: macro_china_consumer_goods_retail
-- 描述: 东方财富-经济数据-社会消费品零售总额
-- 目标地址: http://data.eastmoney.com/cjsj/xfp.html

CREATE TABLE IF NOT EXISTS macro_china_consumer_goods_retail (
    月份 VARCHAR,
    当月 DOUBLE,
    同比增长 DOUBLE,
    环比增长 DOUBLE,
    累计 DOUBLE,
    累计_同比增长 DOUBLE
);


-- 接口: macro_china_society_electricity
-- 描述: 国家统计局-全社会用电分类情况表
-- 目标地址: http://finance.sina.com.cn/mac/#industry-6-0-31-1

CREATE TABLE IF NOT EXISTS macro_china_society_electricity (
    统计时间 VARCHAR,
    全社会用电量 DOUBLE,
    全社会用电量同比 DOUBLE,
    各行业用电量合计 DOUBLE,
    各行业用电量合计同比 DOUBLE,
    第一产业用电量 DOUBLE,
    第一产业用电量同比 DOUBLE,
    第二产业用电量 DOUBLE,
    第二产业用电量同比 DOUBLE,
    第三产业用电量 DOUBLE,
    第三产业用电量同比 DOUBLE,
    城乡居民生活用电量合计 DOUBLE,
    城乡居民生活用电量合计同比 DOUBLE,
    城镇居民用电量 DOUBLE,
    城镇居民用电量同比 DOUBLE,
    乡村居民用电量 DOUBLE,
    乡村居民用电量同比 DOUBLE
);


-- 接口: macro_china_society_traffic_volume
-- 描述: 国家统计局-全社会客货运输量-非累计
-- 目标地址: http://finance.sina.com.cn/mac/#industry-10-0-31-1

CREATE TABLE IF NOT EXISTS macro_china_society_traffic_volume (
    统计时间 VARCHAR,
    统计对象 VARCHAR,
    货运量 DOUBLE,
    货运量同比增长 DOUBLE,
    货物周转量 DOUBLE,
    公里货物周转量同比增长 DOUBLE,
    客运量 DOUBLE,
    客运量同比增长 DOUBLE,
    旅客周转量 DOUBLE,
    公里旅客周转量同比增长 DOUBLE,
    沿海主要港口货物吞吐量 DOUBLE,
    沿海主要港口货物吞吐量同比增长 DOUBLE,
    其中_外贸货物吞吐量 DOUBLE,
    其中_外贸货物吞吐量同比增长 DOUBLE,
    民航总周转量 DOUBLE,
    公里民航总周转 DOUBLE
);


-- 接口: macro_china_postal_telecommunicational
-- 描述: 国家统计局-邮电业务基本情况-非累计
-- 目标地址: http://finance.sina.com.cn/mac/#industry-11-0-31-1

CREATE TABLE IF NOT EXISTS macro_china_postal_telecommunicational (
    统计时间 VARCHAR,
    邮电业务总量 DOUBLE,
    邮电业务总量同比增长 DOUBLE,
    邮政业务总量 DOUBLE,
    邮政业务总量同比增长 DOUBLE,
    电信业务总量 DOUBLE,
    电信业务总量同比增长 DOUBLE,
    函件总数 DOUBLE,
    函件总数同比增长 DOUBLE,
    包件 DOUBLE,
    包件同比增长 DOUBLE,
    特快专递 DOUBLE,
    特快专递同比增长 DOUBLE,
    汇票 DOUBLE,
    汇票同比增长 DOUBLE,
    订销报纸累计数 DOUBLE,
    订销报纸累计数同比增长 DOUBLE,
    订销杂志累计数 DOUBLE,
    订销杂志累计数同比增长 DOUBLE,
    集邮业务 DOUBLE,
    集邮业务同比增长 DOUBLE,
    邮政储蓄期末余额 DOUBLE,
    邮政储蓄期末余额同比增长 DOUBLE,
    长途电话通话时长 DOUBLE,
    钟长途电话通话时长同比增长 DOUBLE,
    本地电话期末用户数 DOUBLE,
    本地电话期末用户数同比增长 DOUBLE,
    城市电话用户数 DOUBLE,
    城市电话用户数同比增长 DOUBLE,
    乡村电话用户数 DOUBLE,
    乡村电话用户数同比增长 DOUBLE,
    无线寻呼用户数 DOUBLE,
    无线寻呼用户数同比增长 DOUBLE,
    移动电话用户数 DOUBLE,
    移动电话用户数同比增长 DOUBLE,
    固定电话用 DOUBLE,
    固定电话用户数同比增长 DOUBLE,
    城市住宅电话用户 DOUBLE,
    城市住宅电话用户同比增长 DOUBLE,
    乡村住宅电话用户 DOUBLE,
    乡村住宅电话用户同比增长 DOUBLE
);


-- 接口: macro_china_international_tourism_fx
-- 描述: 国家统计局-国际旅游外汇收入构成
-- 目标地址: http://finance.sina.com.cn/mac/#industry-15-0-31-3

CREATE TABLE IF NOT EXISTS macro_china_international_tourism_fx (
    统计年度 VARCHAR,
    指标 VARCHAR,
    数量 DOUBLE,
    比重 DOUBLE
);


-- 接口: macro_china_passenger_load_factor
-- 描述: 国家统计局-民航客座率及载运率
-- 目标地址: http://finance.sina.com.cn/mac/#industry-20-0-31-1

CREATE TABLE IF NOT EXISTS macro_china_passenger_load_factor (
    统计年度 VARCHAR,
    客座率 DOUBLE,
    载运率 DOUBLE
);


-- 接口: macro_china_freight_index
-- 描述: 新浪财经-中国宏观经济数据-航贸运价指数
-- 目标地址: http://finance.sina.com.cn/mac/#industry-22-0-31-2

CREATE TABLE IF NOT EXISTS macro_china_freight_index (
    截止日期 VARCHAR,
    波罗的海好望角型船运价指数BCI DOUBLE,
    灵便型船综合运价指数BHMI DOUBLE,
    波罗的海超级大灵便型船BSI指数 DOUBLE,
    波罗的海综合运价指数BDI DOUBLE,
    HRCI国际集装箱租船指数 DOUBLE,
    油轮运价指数成品油运价指数BCTI DOUBLE,
    油轮运价指数原油运价指数BDTI DOUBLE
);


-- 接口: macro_china_central_bank_balance
-- 描述: 新浪财经-中国宏观经济数据-央行货币当局资产负债
-- 目标地址: http://finance.sina.com.cn/mac/#fininfo-8-0-31-2

CREATE TABLE IF NOT EXISTS macro_china_central_bank_balance (
    统计时间 VARCHAR,
    国外资产 DOUBLE,
    外汇 DOUBLE,
    货币黄金 DOUBLE,
    其他国外资产 DOUBLE,
    对政府债权 DOUBLE,
    其中_中央政府 DOUBLE,
    对其他存款性公司债权 DOUBLE,
    对其他金融性公司债权 DOUBLE,
    对非货币金融机构债权 DOUBLE,
    对非金融性公司债权 DOUBLE,
    其他资产 DOUBLE,
    总资产 DOUBLE,
    储备货币 DOUBLE,
    发行货币 DOUBLE,
    金融性公司存款 DOUBLE,
    其他存款性公司 DOUBLE,
    其他金融性公司 DOUBLE,
    对金融机构负债 DOUBLE,
    准备金存款 DOUBLE,
    非金融性公司存款 DOUBLE,
    活期存款 DOUBLE,
    债券 DOUBLE,
    国外负债 DOUBLE,
    政府存款 DOUBLE,
    自有资金 DOUBLE,
    其他负债 DOUBLE,
    总负债 DOUBLE
);


-- 接口: macro_china_insurance
-- 描述: 新浪财经-中国宏观经济数据-保险业经营情况
-- 目标地址: http://finance.sina.com.cn/mac/#fininfo-19-0-31-3

CREATE TABLE IF NOT EXISTS macro_china_insurance (
    统计时间 VARCHAR,
    省市地区 VARCHAR,
    原保险保费收入 DOUBLE,
    财产险保费收入 DOUBLE,
    人身险保费收入 DOUBLE,
    人身险_寿险保费收入 DOUBLE,
    人身险_健康险保费收入 DOUBLE,
    人身险_意外险保费收入 DOUBLE,
    养老保险公司企业年金缴费 DOUBLE,
    原保险赔付支出 DOUBLE,
    财产险保费赔付支出 DOUBLE,
    人身险保费赔付支出 DOUBLE,
    人身险_寿险赔付支出 DOUBLE,
    人身险_健康险赔付支出 DOUBLE,
    人身险_意外险赔付支出 DOUBLE,
    业务及管理费 DOUBLE,
    银行存款 DOUBLE,
    投资 DOUBLE,
    资产总额 DOUBLE,
    养老保险公司企业年金受托管理资产 DOUBLE,
    养老保险公司企业年金投资管理资产 DOUBLE
);


-- 接口: macro_china_supply_of_money
-- 描述: 新浪财经-中国宏观经济数据-货币供应量
-- 目标地址: http://finance.sina.com.cn/mac/#fininfo-1-0-31-1

CREATE TABLE IF NOT EXISTS macro_china_supply_of_money (
    统计时间 VARCHAR,
    货币和准货币_广义货币M2_ DOUBLE,
    货币和准货币_广义货币M2_同比增长 DOUBLE,
    货币_狭义货币M1_ DOUBLE,
    货币_狭义货币M1_同比增长 DOUBLE,
    流通中现金_M0_ DOUBLE,
    流通中现金_M0_同比增长 DOUBLE,
    活期存款 DOUBLE,
    活期存款同比增长 DOUBLE,
    准货币 DOUBLE,
    准货币同比增长 DOUBLE,
    定期存款 DOUBLE,
    定期存款同比增长 DOUBLE,
    储蓄存款出 DOUBLE,
    储蓄存款同比增长 DOUBLE,
    其他存款 DOUBLE,
    其他存款同比增长 DOUBLE
);


-- 接口: macro_china_swap_rate
-- 描述: 国家统计局-FR007利率互换曲线历史数据
-- 目标地址: https://www.chinamoney.com.cn/chinese/bkcurvfxhis/?cfgItemType=72&curveType=FR007

CREATE TABLE IF NOT EXISTS macro_china_swap_rate (
    日期 VARCHAR,
    曲线名称 VARCHAR,
    时刻 VARCHAR,
    价格类型 VARCHAR,
    col_1M DOUBLE,
    col_3M DOUBLE,
    col_6M DOUBLE,
    col_9M DOUBLE,
    col_1Y DOUBLE,
    col_2Y DOUBLE,
    col_3Y DOUBLE,
    col_4Y DOUBLE,
    col_5Y DOUBLE,
    col_7Y DOUBLE,
    col_10Y DOUBLE
);


-- 接口: macro_china_foreign_exchange_gold
-- 描述: 国家统计局-央行黄金和外汇储备, 比东财接口数据时间长
-- 目标地址: http://finance.sina.com.cn/mac/#fininfo-5-0-31-2

CREATE TABLE IF NOT EXISTS macro_china_foreign_exchange_gold (
    统计时间 VARCHAR,
    黄金储备 DOUBLE,
    国家外汇储备 DOUBLE
);


-- 接口: macro_china_retail_price_index
-- 描述: 国家统计局-商品零售价格指数
-- 目标地址: http://finance.sina.com.cn/mac/#price-12-0-31-1

CREATE TABLE IF NOT EXISTS macro_china_retail_price_index (
    统计月份 VARCHAR,
    居民消费项目 VARCHAR,
    零售商品价格指数 DOUBLE
);


-- 接口: macro_china_real_estate
-- 描述: 国家统计局-国房景气指数
-- 目标地址: http://data.eastmoney.com/cjsj/hyzs_list_EMM00121987.html

CREATE TABLE IF NOT EXISTS macro_china_real_estate (
    日期 VARCHAR,
    最新值 DOUBLE,
    涨跌幅 DOUBLE,
    近3月涨跌幅 DOUBLE,
    近6月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE,
    近2年涨跌幅 DOUBLE,
    近3年涨跌幅 DOUBLE
);


-- 接口: macro_china_fx_gold
-- 描述: 中国外汇和黄金储备, 数据区间从 200801 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/hjwh.html

CREATE TABLE IF NOT EXISTS macro_china_fx_gold (
    月份 VARCHAR,
    黄金储备_数值 DOUBLE,
    黄金储备_同比 DOUBLE,
    黄金储备_环比 DOUBLE,
    国家外汇储备_数值 DOUBLE,
    国家外汇储备_同比 DOUBLE,
    国家外汇储备_环比 DOUBLE
);


-- 接口: macro_china_money_supply
-- 描述: 东方财富-经济数据-中国宏观-中国货币供应量; 数据区间从 200801 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/hbgyl.html

CREATE TABLE IF NOT EXISTS macro_china_money_supply (
    月份 VARCHAR,
    货币和准货币_M2__数量_亿元_ DOUBLE,
    货币和准货币_M2__同比增长 DOUBLE,
    货币和准货币_M2__环比增长 DOUBLE,
    货币_M1__数量_亿元_ DOUBLE,
    货币_M1__同比增长 DOUBLE,
    货币_M1__环比增长 DOUBLE,
    流通中的现金_M0__数量_亿元_ DOUBLE,
    流通中的现金_M0__同比增长 DOUBLE,
    流通中的现金_M0__环比增长 DOUBLE
);


-- 接口: macro_china_stock_market_cap
-- 描述: 全国股票交易统计表, 数据区间从 200801 至今, 月度数据
-- 目标地址: http://data.eastmoney.com/cjsj/gpjytj.html

CREATE TABLE IF NOT EXISTS macro_china_stock_market_cap (
    数据日期 VARCHAR,
    发行总股本_上海 DOUBLE,
    发行总股本_深圳 DOUBLE,
    市价总值_上海 DOUBLE,
    市价总值_深圳 DOUBLE,
    成交金额_上海 DOUBLE,
    成交金额_深圳 DOUBLE,
    成交量_上海 DOUBLE,
    成交量_深圳 DOUBLE,
    A股最高综合股价指数_上海 DOUBLE,
    A股最高综合股价指数_深圳 DOUBLE,
    A股最低综合股价指数_上海 DOUBLE,
    A股最低综合股价指数_深圳 DOUBLE
);


-- 接口: macro_china_shibor_all
-- 描述: 上海银行业同业拆借报告, 数据区间从 20170317-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_shibor

CREATE TABLE IF NOT EXISTS macro_china_shibor_all (
    日期 VARCHAR,
    O_N_定价 DOUBLE,
    O_N_涨跌幅 DOUBLE,
    col_1W_定价 DOUBLE,
    col_1W_涨跌幅 DOUBLE,
    col_2W_定价 DOUBLE,
    col_2W_涨跌幅 DOUBLE,
    col_1M_定价 DOUBLE,
    col_1M_涨跌幅 DOUBLE,
    col_3M_定价 DOUBLE,
    col_3M_涨跌幅 DOUBLE,
    col_6M_定价 DOUBLE,
    col_6M_涨跌幅 DOUBLE,
    col_9M_定价 DOUBLE,
    col_9M_涨跌幅 DOUBLE,
    col_1Y_定价 DOUBLE,
    col_1Y_涨跌幅 DOUBLE,
    ON_定价 DOUBLE,
    ON_涨跌幅 DOUBLE,
    col_2M_定价 DOUBLE,
    col_2M_涨跌幅 DOUBLE
);


-- 接口: macro_china_hk_market_info
-- 描述: 香港同业拆借报告, 数据区间从 20170320-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_hk_market_info

CREATE TABLE IF NOT EXISTS macro_china_hk_market_info (
    日期 VARCHAR,
    O_N_定价 DOUBLE,
    O_N_涨跌幅 DOUBLE,
    col_1W_定价 DOUBLE,
    col_1W_涨跌幅 DOUBLE,
    col_2W_定价 DOUBLE,
    col_2W_涨跌幅 DOUBLE,
    col_1M_定价 DOUBLE,
    col_1M_涨跌幅 DOUBLE,
    col_3M_定价 DOUBLE,
    col_3M_涨跌幅 DOUBLE,
    col_6M_定价 DOUBLE,
    col_6M_涨跌幅 DOUBLE,
    col_9M_定价 DOUBLE,
    col_9M_涨跌幅 DOUBLE,
    col_1Y_定价 DOUBLE,
    col_1Y_涨跌幅 DOUBLE,
    ON_定价 DOUBLE,
    ON_涨跌幅 DOUBLE,
    col_2M_定价 DOUBLE,
    col_2M_涨跌幅 DOUBLE
);


-- 接口: macro_china_daily_energy
-- 描述: 中国日度沿海六大电库存数据, 数据区间从20160101-至今, 不再更新, 只能获得历史数据
-- 目标地址: https://datacenter.jin10.com/reportType/dc_qihuo_energy_report

CREATE TABLE IF NOT EXISTS macro_china_daily_energy (
    日期 VARCHAR,
    沿海六大电库存 DOUBLE,
    日耗 DOUBLE,
    存煤可用天数 DOUBLE
);


-- 接口: macro_china_rmb
-- 描述: 中国人民币汇率中间价报告, 数据区间从 20170103-20210513
-- 目标地址: https://datacenter.jin10.com/reportType/dc_rmb_data

CREATE TABLE IF NOT EXISTS macro_china_rmb (
    日期 VARCHAR,
    美元_人民币_中间价 DOUBLE,
    美元_人民币_涨跌幅 DOUBLE,
    欧元_人民币_中间价 DOUBLE,
    欧元_人民币_涨跌幅 DOUBLE,
    col_100日元_人民币_中间价 DOUBLE,
    col_100日元_人民币_涨跌幅 DOUBLE,
    港元_人民币_中间价 DOUBLE,
    港元_人民币_涨跌幅 DOUBLE,
    英镑_人民币_中间价 DOUBLE,
    英镑_人民币_涨跌幅 DOUBLE,
    澳元_人民币_中间价 DOUBLE,
    澳元_人民币_涨跌幅 DOUBLE,
    新西兰元_人民币_中间价 DOUBLE,
    新西兰元_人民币_涨跌幅 DOUBLE,
    新加坡元_人民币_中间价 DOUBLE,
    新加坡元_人民币_涨跌幅 DOUBLE,
    瑞郎_人民币_中间价 DOUBLE,
    瑞郎_人民币_涨跌幅 DOUBLE,
    加元_人民币_中间价 DOUBLE,
    加元_人民币_涨跌幅 DOUBLE,
    人民币_马来西亚林吉特_中间价 DOUBLE,
    人民币_马来西亚林吉特_涨跌幅 DOUBLE,
    人民币_俄罗斯卢布_中间价 DOUBLE,
    人民币_俄罗斯卢布_涨跌幅 DOUBLE,
    人民币_南非兰特_中间价 DOUBLE,
    人民币_南非兰特_涨跌幅 DOUBLE,
    人民币_韩元_中间价 DOUBLE,
    人民币_韩元_涨跌幅 DOUBLE,
    人民币_阿联酋迪拉姆_中间价 DOUBLE,
    人民币_阿联酋迪拉姆_涨跌幅 DOUBLE,
    人民币_沙特里亚尔_中间价 DOUBLE,
    人民币_沙特里亚尔_涨跌幅 DOUBLE,
    人民币_匈牙利福林_中间价 DOUBLE,
    人民币_匈牙利福林_涨跌幅 DOUBLE,
    人民币_波兰兹罗提_中间价 DOUBLE,
    人民币_波兰兹罗提_涨跌幅 DOUBLE,
    人民币_丹麦克朗_中间价 DOUBLE,
    人民币_丹麦克朗_涨跌幅 DOUBLE,
    人民币_瑞典克朗_中间价 DOUBLE,
    人民币_瑞典克朗_涨跌幅 DOUBLE,
    人民币_丹麦克朗_中间价 DOUBLE,
    人民币_丹麦克朗_涨跌幅 DOUBLE,
    人民币_挪威克朗_中间价 DOUBLE,
    人民币_挪威克朗_涨跌幅 DOUBLE,
    人民币_土耳其里拉_中间价 DOUBLE,
    人民币_土耳其里拉_涨跌幅 DOUBLE,
    人民币_墨西哥比索_中间价 DOUBLE,
    人民币_墨西哥比索_涨跌幅 DOUBLE,
    人民币_泰铢_中间价 DOUBLE,
    人民币_泰铢_涨跌幅 DOUBLE
);


-- 接口: macro_china_market_margin_sz
-- 描述: 深圳融资融券报告, 数据区间从 20100331-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_market_margin_sz

CREATE TABLE IF NOT EXISTS macro_china_market_margin_sz (
    日期 VARCHAR,
    融资买入额 DOUBLE,
    融资余额 DOUBLE,
    融券卖出量 DOUBLE,
    融券余量 DOUBLE,
    融券余额 DOUBLE,
    融资融券余额 DOUBLE
);


-- 接口: macro_china_market_margin_sh
-- 描述: 上海融资融券报告, 数据区间从 20100331-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_market_margin_sse

CREATE TABLE IF NOT EXISTS macro_china_market_margin_sh (
    日期 VARCHAR,
    融资余额 BIGINT,
    融资买入额 BIGINT,
    融券余量 BIGINT,
    融券余额 BIGINT,
    融券卖出量 BIGINT,
    融资融券余额 BIGINT
);


-- 接口: macro_china_au_report
-- 描述: 上海黄金交易所报告, 数据区间从 20140905-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_sge_report

CREATE TABLE IF NOT EXISTS macro_china_au_report (
    日期 VARCHAR,
    商品 VARCHAR,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    收盘价 DOUBLE,
    涨跌 DOUBLE,
    涨跌幅 DOUBLE,
    加权平均价 DOUBLE,
    成交量 DOUBLE,
    成交金额 DOUBLE,
    持仓量 DOUBLE,
    交收方向 VARCHAR,
    交收量 DOUBLE
);


-- 接口: macro_china_nbs_nation
-- 描述: 国家统计局全国数据通用接口，包括月度数据、季度数据、年度数据，具体指标见数据官网。
-- 目标地址: https://data.stats.gov.cn/easyquery.htm

CREATE TABLE IF NOT EXISTS macro_china_nbs_nation (
    _ VARCHAR
);


-- 接口: macro_china_nbs_region
-- 描述: 国家统计局地区数据通用接口，包括分省月度数据、分省季度数据、分省年度数据、主要城市月度价格、主要城市年度数据、港澳台月度数据、港澳台年度数据，具体指标见数据官网。
-- 目标地址: https://data.stats.gov.cn/easyquery.htm

CREATE TABLE IF NOT EXISTS macro_china_nbs_region (
    _ VARCHAR
);


-- 接口: macro_stock_finance
-- 描述: 同花顺-数据中心-宏观数据-股票筹资
-- 目标地址: https://data.10jqka.com.cn/macro/finance/

CREATE TABLE IF NOT EXISTS macro_stock_finance (
    月份 VARCHAR,
    募集资金 DOUBLE,
    首发募集资金 DOUBLE,
    增发募集资金 DOUBLE,
    配股募集资金 DOUBLE
);


-- 接口: macro_rmb_loan
-- 描述: 同花顺-数据中心-宏观数据-新增人民币贷款
-- 目标地址: https://data.10jqka.com.cn/macro/loan/

CREATE TABLE IF NOT EXISTS macro_rmb_loan (
    月份 VARCHAR,
    新增人民币贷款_总额 DOUBLE,
    新增人民币贷款_同比 VARCHAR,
    新增人民币贷款_环比 VARCHAR,
    累计人民币贷款_总额 DOUBLE,
    累计人民币贷款_同比 VARCHAR
);


-- 接口: macro_rmb_deposit
-- 描述: 同花顺-数据中心-宏观数据-人民币存款余额
-- 目标地址: https://data.10jqka.com.cn/macro/rmb/

CREATE TABLE IF NOT EXISTS macro_rmb_deposit (
    月份 VARCHAR,
    新增存款_数量 DOUBLE,
    新增存款_同比 VARCHAR,
    新增存款_环比 VARCHAR,
    新增企业存款_数量 DOUBLE,
    新增企业存款_同比 VARCHAR,
    新增企业存款_环比 VARCHAR,
    新增储蓄存款_数量 DOUBLE,
    新增储蓄存款_同比 VARCHAR,
    新增储蓄存款_环比 VARCHAR,
    新增其他存款_数量 DOUBLE,
    新增其他存款_同比 VARCHAR,
    新增其他存款_环比 VARCHAR
);


-- 接口: macro_china_hk_cpi
-- 描述: 东方财富-经济数据一览-中国香港-消费者物价指数
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_0.html

CREATE TABLE IF NOT EXISTS macro_china_hk_cpi (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_cpi_ratio
-- 描述: 东方财富-经济数据一览-中国香港-消费者物价指数年率
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_1.html

CREATE TABLE IF NOT EXISTS macro_china_hk_cpi_ratio (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_rate_of_unemployment
-- 描述: 东方财富-经济数据一览-中国香港-失业率
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_2.html

CREATE TABLE IF NOT EXISTS macro_china_hk_rate_of_unemployment (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_gbp
-- 描述: 东方财富-经济数据一览-中国香港-香港 GDP
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_3.html

CREATE TABLE IF NOT EXISTS macro_china_hk_gbp (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_gbp_ratio
-- 描述: 东方财富-经济数据一览-中国香港-香港 GDP 同比
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_4.html

CREATE TABLE IF NOT EXISTS macro_china_hk_gbp_ratio (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_building_volume
-- 描述: 东方财富-经济数据一览-中国香港-香港楼宇买卖合约数量
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_5.html

CREATE TABLE IF NOT EXISTS macro_china_hk_building_volume (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_building_amount
-- 描述: 东方财富-经济数据一览-中国香港-香港楼宇买卖合约成交金额
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_6.html

CREATE TABLE IF NOT EXISTS macro_china_hk_building_amount (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_trade_diff_ratio
-- 描述: 东方财富-经济数据一览-中国香港-香港商品贸易差额年率
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_7.html

CREATE TABLE IF NOT EXISTS macro_china_hk_trade_diff_ratio (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_china_hk_ppi
-- 描述: 东方财富-经济数据一览-中国香港-香港制造业PPI年率
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_8_8.html

CREATE TABLE IF NOT EXISTS macro_china_hk_ppi (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_usa_gdp_monthly
-- 描述: 美国国内生产总值(GDP)报告, 数据区间从 20080228-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_gdp

CREATE TABLE IF NOT EXISTS macro_usa_gdp_monthly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_cpi_monthly
-- 描述: 美国 CPI 月率报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_cpi

CREATE TABLE IF NOT EXISTS macro_usa_cpi_monthly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_cpi_yoy
-- 描述: 东方财富-经济数据一览-美国-CPI年率, 数据区间从2008-至今
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_0_12.html

CREATE TABLE IF NOT EXISTS macro_usa_cpi_yoy (
    时间 VARCHAR,
    发布日期 VARCHAR,
    现值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_core_cpi_monthly
-- 描述: 美国核心 CPI 月率报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_core_cpi

CREATE TABLE IF NOT EXISTS macro_usa_core_cpi_monthly (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_personal_spending
-- 描述: 美国个人支出月率报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_personal_spending

CREATE TABLE IF NOT EXISTS macro_usa_personal_spending (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_retail_sales
-- 描述: 美国零售销售月率报告, 数据区间从 19920301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_retail_sales

CREATE TABLE IF NOT EXISTS macro_usa_retail_sales (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_import_price
-- 描述: 美国进口物价指数报告, 数据区间从 19890201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_import_price

CREATE TABLE IF NOT EXISTS macro_usa_import_price (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_export_price
-- 描述: 美国出口价格指数报告, 数据区间从 19890201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_export_price

CREATE TABLE IF NOT EXISTS macro_usa_export_price (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_lmci
-- 描述: 美联储劳动力市场状况指数报告, 数据区间从 20141006-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_lmci

CREATE TABLE IF NOT EXISTS macro_usa_lmci (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_unemployment_rate
-- 描述: 美国失业率报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_unemployment_rate

CREATE TABLE IF NOT EXISTS macro_usa_unemployment_rate (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_job_cuts
-- 描述: 美国挑战者企业裁员人数报告, 数据区间从 19940201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_job_cuts

CREATE TABLE IF NOT EXISTS macro_usa_job_cuts (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_non_farm
-- 描述: 美国非农就业人数报告, 数据区间从 19700102-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_nonfarm_payrolls

CREATE TABLE IF NOT EXISTS macro_usa_non_farm (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_adp_employment
-- 描述: 美国 ADP 就业人数报告, 数据区间从 20010601-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_adp_nonfarm_employment

CREATE TABLE IF NOT EXISTS macro_usa_adp_employment (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_core_pce_price
-- 描述: 美国核心 PCE 物价指数年率报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_core_pce_price

CREATE TABLE IF NOT EXISTS macro_usa_core_pce_price (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_real_consumer_spending
-- 描述: 美国实际个人消费支出季率初值报告, 数据区间从 20131107-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_real_consumer_spending

CREATE TABLE IF NOT EXISTS macro_usa_real_consumer_spending (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_trade_balance
-- 描述: 美国贸易帐报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_trade_balance

CREATE TABLE IF NOT EXISTS macro_usa_trade_balance (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_current_account
-- 描述: 美国经常帐报告, 数据区间从 20080317-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_current_account

CREATE TABLE IF NOT EXISTS macro_usa_current_account (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_rig_count
-- 描述: 贝克休斯钻井报告, 数据区间从 19870717-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_rig_count_summary

CREATE TABLE IF NOT EXISTS macro_usa_rig_count (
    日期 VARCHAR,
    钻井总数_钻井数 DOUBLE,
    钻井总数_变化 DOUBLE,
    美国石油钻井_钻井数 DOUBLE,
    美国石油钻井_变化 DOUBLE,
    混合钻井_钻井数 DOUBLE,
    混合钻井_变化 DOUBLE,
    美国天然气钻井_钻井数 DOUBLE,
    美国天然气钻井_变化 DOUBLE
);


-- 接口: macro_usa_ppi
-- 描述: 美国生产者物价指数(PPI)报告, 数据区间从 20080226-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_ppi

CREATE TABLE IF NOT EXISTS macro_usa_ppi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_core_ppi
-- 描述: 美国核心生产者物价指数(PPI)报告, 数据区间从 20080318-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_core_ppi

CREATE TABLE IF NOT EXISTS macro_usa_core_ppi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_api_crude_stock
-- 描述: 美国 API 原油库存报告, 数据区间从 20120328-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_api_crude_stock

CREATE TABLE IF NOT EXISTS macro_usa_api_crude_stock (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_pmi
-- 描述: 美国 Markit 制造业 PMI 初值报告, 数据区间从 20120601-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_pmi

CREATE TABLE IF NOT EXISTS macro_usa_pmi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_ism_pmi
-- 描述: 美国 ISM 制造业 PMI 报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_ism_pmi

CREATE TABLE IF NOT EXISTS macro_usa_ism_pmi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_industrial_production
-- 描述: 美国工业产出月率报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_industrial_production

CREATE TABLE IF NOT EXISTS macro_usa_industrial_production (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_durable_goods_orders
-- 描述: 美国耐用品订单月率报告, 数据区间从 20080227-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_durable_goods_orders

CREATE TABLE IF NOT EXISTS macro_usa_durable_goods_orders (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_factory_orders
-- 描述: 美国工厂订单月率报告, 数据区间从 19920401-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_factory_orders

CREATE TABLE IF NOT EXISTS macro_usa_factory_orders (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_services_pmi
-- 描述: 美国Markit服务业PMI初值报告, 数据区间从 20120701-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_services_pmi

CREATE TABLE IF NOT EXISTS macro_usa_services_pmi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_business_inventories
-- 描述: 美国商业库存月率报告, 数据区间从 19920301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_business_inventories

CREATE TABLE IF NOT EXISTS macro_usa_business_inventories (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_ism_non_pmi
-- 描述: 美国 ISM 非制造业 PMI 报告, 数据区间从 19970801-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_ism_non_pmi

CREATE TABLE IF NOT EXISTS macro_usa_ism_non_pmi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_nahb_house_market_index
-- 描述: 美国 NAHB 房产市场指数报告, 数据区间从 19850201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_nahb_house_market_index

CREATE TABLE IF NOT EXISTS macro_usa_nahb_house_market_index (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_house_starts
-- 描述: 美国新屋开工总数年化报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_house_starts

CREATE TABLE IF NOT EXISTS macro_usa_house_starts (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_new_home_sales
-- 描述: 美国新屋销售总数年化报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_new_home_sales

CREATE TABLE IF NOT EXISTS macro_usa_new_home_sales (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_building_permits
-- 描述: 美国营建许可总数报告, 数据区间从 20080220-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_building_permits

CREATE TABLE IF NOT EXISTS macro_usa_building_permits (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_exist_home_sales
-- 描述: 美国成屋销售总数年化报告, 数据区间从 19700101-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_exist_home_sales

CREATE TABLE IF NOT EXISTS macro_usa_exist_home_sales (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_house_price_index
-- 描述: 美国 FHFA 房价指数月率报告, 数据区间从 19910301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_house_price_index

CREATE TABLE IF NOT EXISTS macro_usa_house_price_index (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_spcs20
-- 描述: 美国S&P/CS20座大城市房价指数年率报告, 数据区间从 20010201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_spcs20

CREATE TABLE IF NOT EXISTS macro_usa_spcs20 (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_pending_home_sales
-- 描述: 美国成屋签约销售指数月率报告, 数据区间从 20010301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_usa_pending_home_sales

CREATE TABLE IF NOT EXISTS macro_usa_pending_home_sales (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_phs
-- 描述: 东方财富-经济数据一览-美国-未决房屋销售月率, 数据区间从 20080201-至今
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_0_5.html

CREATE TABLE IF NOT EXISTS macro_usa_phs (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_usa_cb_consumer_confidence
-- 描述: 美国谘商会消费者信心指数报告, 数据区间从 19700101-至今
-- 目标地址: https://cdn.jin10.com/dc/reports/dc_usa_cb_consumer_confidence_all.js?v=1578576859

CREATE TABLE IF NOT EXISTS macro_usa_cb_consumer_confidence (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_nfib_small_business
-- 描述: 美国NFIB小型企业信心指数报告, 数据区间从 19750201-至今
-- 目标地址: https://cdn.jin10.com/dc/reports/dc_usa_nfib_small_business_all.js?v=1578576631

CREATE TABLE IF NOT EXISTS macro_usa_nfib_small_business (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_michigan_consumer_sentiment
-- 描述: 美国密歇根大学消费者信心指数初值报告, 数据区间从 19700301-至今
-- 目标地址: https://cdn.jin10.com/dc/reports/dc_usa_michigan_consumer_sentiment_all.js?v=1578576228

CREATE TABLE IF NOT EXISTS macro_usa_michigan_consumer_sentiment (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_eia_crude_rate
-- 描述: 美国EIA原油库存报告, 数据区间从 19950801-至今
-- 目标地址: https://cdn.jin10.com/dc/reports/dc_usa_michigan_consumer_sentiment_all.js?v=1578576228

CREATE TABLE IF NOT EXISTS macro_usa_eia_crude_rate (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_initial_jobless
-- 描述: 美国初请失业金人数报告, 数据区间从 19700101-至今
-- 目标地址: https://cdn.jin10.com/dc/reports/dc_usa_michigan_consumer_sentiment_all.js?v=1578576228

CREATE TABLE IF NOT EXISTS macro_usa_initial_jobless (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_usa_crude_inner
-- 描述: 美国原油产量报告, 数据区间从 19830107-至今, 每周三公布(美国节假日除外), 美国能源信息署(EIA)
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eia_crude_oil_produce

CREATE TABLE IF NOT EXISTS macro_usa_crude_inner (
    日期 VARCHAR,
    美国国内原油总量_产量 DOUBLE,
    美国国内原油总量_变化 DOUBLE,
    美国本土48州原油产量_产量 DOUBLE,
    美国本土48州原油产量_变化 DOUBLE,
    美国阿拉斯加州原油产量_产量 DOUBLE,
    美国阿拉斯加州原油产量_变化 DOUBLE
);


-- 接口: macro_euro_gdp_yoy
-- 描述: 欧元区季度 GDP 年率报告, 数据区间从 20131114-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_gdp_yoy

CREATE TABLE IF NOT EXISTS macro_euro_gdp_yoy (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_cpi_mom
-- 描述: 欧元区 CPI 月率报告, 数据区间从 19900301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_cpi_mom

CREATE TABLE IF NOT EXISTS macro_euro_cpi_mom (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_cpi_yoy
-- 描述: 欧元区 CPI 年率报告, 数据区间从 19910201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_cpi_yoy

CREATE TABLE IF NOT EXISTS macro_euro_cpi_yoy (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_ppi_mom
-- 描述: 欧元区 PPI 月率报告, 数据区间从 19810301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_ppi_mom

CREATE TABLE IF NOT EXISTS macro_euro_ppi_mom (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_retail_sales_mom
-- 描述: 欧元区零售销售月率报告, 数据区间从 20000301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_retail_sales_mom

CREATE TABLE IF NOT EXISTS macro_euro_retail_sales_mom (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_employment_change_qoq
-- 描述: 欧元区季调后就业人数季率报告, 数据区间从 20083017-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_employment_change_qoq

CREATE TABLE IF NOT EXISTS macro_euro_employment_change_qoq (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_unemployment_rate_mom
-- 描述: 欧元区失业率报告, 数据区间从 19980501-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_unemployment_rate_mom

CREATE TABLE IF NOT EXISTS macro_euro_unemployment_rate_mom (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_trade_balance
-- 描述: 欧元区未季调贸易帐报告, 数据区间从 19990201-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_trade_balance_mom

CREATE TABLE IF NOT EXISTS macro_euro_trade_balance (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_current_account_mom
-- 描述: 欧元区经常帐报告, 数据区间从 20080221-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_current_account_mom

CREATE TABLE IF NOT EXISTS macro_euro_current_account_mom (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_industrial_production_mom
-- 描述: 欧元区工业产出月率报告, 数据区间从 19910301-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_industrial_production_mom

CREATE TABLE IF NOT EXISTS macro_euro_industrial_production_mom (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_manufacturing_pmi
-- 描述: 欧元区制造业 PMI 初值报告, 数据区间从 20080222-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_manufacturing_pmi

CREATE TABLE IF NOT EXISTS macro_euro_manufacturing_pmi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_services_pmi
-- 描述: 欧元区服务业 PMI 终值报告, 数据区间从 20080222-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_services_pmi

CREATE TABLE IF NOT EXISTS macro_euro_services_pmi (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_zew_economic_sentiment
-- 描述: 欧元区 ZEW 经济景气指数报告, 数据区间从 20080212-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_zew_economic_sentiment

CREATE TABLE IF NOT EXISTS macro_euro_zew_economic_sentiment (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_euro_sentix_investor_confidence
-- 描述: 欧元区 Sentix 投资者信心指数报告, 数据区间从 20020801-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_eurozone_sentix_investor_confidence

CREATE TABLE IF NOT EXISTS macro_euro_sentix_investor_confidence (
    商品 VARCHAR,
    日期 VARCHAR,
    今值 DOUBLE,
    预测值 DOUBLE,
    前值 DOUBLE
);


-- 接口: macro_germany_ifo
-- 描述: 东方财富-数据中心-经济数据一览-IFO商业景气指数
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_0.html

CREATE TABLE IF NOT EXISTS macro_germany_ifo (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_germany_cpi_monthly
-- 描述: 东方财富-数据中心-经济数据一览-德国-消费者物价指数月率终值
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_1.html

CREATE TABLE IF NOT EXISTS macro_germany_cpi_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_germany_cpi_yearly
-- 描述: 东方财富-数据中心-经济数据一览-德国-消费者物价指数年率终值
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_2.html

CREATE TABLE IF NOT EXISTS macro_germany_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_germany_trade_adjusted
-- 描述: 东方财富-数据中心-经济数据一览-德国-贸易帐(季调后)
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_3.html

CREATE TABLE IF NOT EXISTS macro_germany_trade_adjusted (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_germany_gdp
-- 描述: 东方财富-数据中心-经济数据一览-德国-GDP
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_4.html

CREATE TABLE IF NOT EXISTS macro_germany_gdp (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_germany_retail_sale_monthly
-- 描述: 东方财富-数据中心-经济数据一览-德国-实际零售销售月率
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_5.html

CREATE TABLE IF NOT EXISTS macro_germany_retail_sale_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_germany_retail_sale_yearly
-- 描述: 东方财富-数据中心-经济数据一览-德国-实际零售销售年率
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_6.html

CREATE TABLE IF NOT EXISTS macro_germany_retail_sale_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_germany_zew
-- 描述: 东方财富-数据中心-经济数据一览-德国-ZEW 经济景气指数
-- 目标地址: https://data.eastmoney.com/cjsj/foreign_1_7.html

CREATE TABLE IF NOT EXISTS macro_germany_zew (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_swiss_svme
-- 描述: 东方财富-经济数据-瑞士-SVME采购经理人指数
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_0.html

CREATE TABLE IF NOT EXISTS macro_swiss_svme (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_swiss_trade
-- 描述: 东方财富-经济数据-瑞士-贸易帐
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_1.html

CREATE TABLE IF NOT EXISTS macro_swiss_trade (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_swiss_cpi_yearly
-- 描述: 东方财富-经济数据-瑞士-消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_2.html

CREATE TABLE IF NOT EXISTS macro_swiss_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_swiss_gdp_quarterly
-- 描述: 东方财富-经济数据-瑞士-GDP 季率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_3.html

CREATE TABLE IF NOT EXISTS macro_swiss_gdp_quarterly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_swiss_gbd_yearly
-- 描述: 东方财富-经济数据-瑞士-GDP 年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_4.html

CREATE TABLE IF NOT EXISTS macro_swiss_gbd_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_swiss_gbd_bank_rate
-- 描述: 东方财富-经济数据-瑞士-央行公布利率决议
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_5.html

CREATE TABLE IF NOT EXISTS macro_swiss_gbd_bank_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_japan_bank_rate
-- 描述: 东方财富-经济数据-日本-央行公布利率决议
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_3_0.html

CREATE TABLE IF NOT EXISTS macro_japan_bank_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_japan_cpi_yearly
-- 描述: 东方财富-经济数据-日本-全国消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_3_1.html

CREATE TABLE IF NOT EXISTS macro_japan_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_japan_core_cpi_yearly
-- 描述: 东方财富-经济数据-日本-全国核心消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_2.html

CREATE TABLE IF NOT EXISTS macro_japan_core_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_japan_unemployment_rate
-- 描述: 东方财富-经济数据-日本-失业率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_2_3.html

CREATE TABLE IF NOT EXISTS macro_japan_unemployment_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_japan_head_indicator
-- 描述: 东方财富-经济数据-日本-领先指标终值
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_3_4.html

CREATE TABLE IF NOT EXISTS macro_japan_head_indicator (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_halifax_monthly
-- 描述: 东方财富-经济数据-英国-Halifax 房价指数月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_0.html

CREATE TABLE IF NOT EXISTS macro_uk_halifax_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_halifax_yearly
-- 描述: 东方财富-经济数据-英国-Halifax 房价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_1.html

CREATE TABLE IF NOT EXISTS macro_uk_halifax_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_trade
-- 描述: 东方财富-经济数据-英国-贸易帐
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_2.html

CREATE TABLE IF NOT EXISTS macro_uk_trade (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_bank_rate
-- 描述: 东方财富-经济数据-英国-央行公布利率决议
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_3.html

CREATE TABLE IF NOT EXISTS macro_uk_bank_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_core_cpi_yearly
-- 描述: 东方财富-经济数据-英国-核心消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_4.html

CREATE TABLE IF NOT EXISTS macro_uk_core_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_core_cpi_monthly
-- 描述: 东方财富-经济数据-英国-核心消费者物价指数月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_7.html

CREATE TABLE IF NOT EXISTS macro_uk_core_cpi_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_cpi_yearly
-- 描述: 东方财富-经济数据-英国-消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_6.html

CREATE TABLE IF NOT EXISTS macro_uk_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_cpi_monthly
-- 描述: 东方财富-经济数据-英国-消费者物价指数月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_7.html

CREATE TABLE IF NOT EXISTS macro_uk_cpi_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_retail_monthly
-- 描述: 东方财富-经济数据-英国-零售销售月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_8.html

CREATE TABLE IF NOT EXISTS macro_uk_retail_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_retail_yearly
-- 描述: 东方财富-经济数据-英国-零售销售年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_9.html

CREATE TABLE IF NOT EXISTS macro_uk_retail_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_rightmove_yearly
-- 描述: 东方财富-经济数据-英国-Rightmove 房价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_10.html

CREATE TABLE IF NOT EXISTS macro_uk_rightmove_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_rightmove_monthly
-- 描述: 东方财富-经济数据-英国-Rightmove 房价指数月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_11.html

CREATE TABLE IF NOT EXISTS macro_uk_rightmove_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_gdp_quarterly
-- 描述: 东方财富-经济数据-英国-GDP 季率初值
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_12.html

CREATE TABLE IF NOT EXISTS macro_uk_gdp_quarterly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_gdp_yearly
-- 描述: 东方财富-经济数据-英国-GDP 年率初值
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_13.html

CREATE TABLE IF NOT EXISTS macro_uk_gdp_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_uk_unemployment_rate
-- 描述: 东方财富-经济数据-英国-失业率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_4_14.html

CREATE TABLE IF NOT EXISTS macro_uk_unemployment_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_australia_retail_rate_monthly
-- 描述: 东方财富-经济数据-澳大利亚-零售销售月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_5_0.html

CREATE TABLE IF NOT EXISTS macro_australia_retail_rate_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_australia_trade
-- 描述: 东方财富-经济数据-澳大利亚-贸易帐
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_5_1.html

CREATE TABLE IF NOT EXISTS macro_australia_trade (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_australia_unemployment_rate
-- 描述: 东方财富-经济数据-澳大利亚-失业率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_5_2.html

CREATE TABLE IF NOT EXISTS macro_australia_unemployment_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_australia_ppi_quarterly
-- 描述: 东方财富-经济数据-澳大利亚-生产者物价指数季率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_5_3.html

CREATE TABLE IF NOT EXISTS macro_australia_ppi_quarterly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_australia_cpi_quarterly
-- 描述: 东方财富-经济数据-澳大利亚-消费者物价指数季率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_5_4.html

CREATE TABLE IF NOT EXISTS macro_australia_cpi_quarterly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_australia_cpi_yearly
-- 描述: 东方财富-经济数据-澳大利亚-消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_5_5.html

CREATE TABLE IF NOT EXISTS macro_australia_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_australia_bank_rate
-- 描述: 东方财富-经济数据-澳大利亚-央行公布利率决议
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_5_6.html

CREATE TABLE IF NOT EXISTS macro_australia_bank_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_new_house_rate
-- 描述: 东方财富-经济数据-加拿大-新屋开工
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_0.html

CREATE TABLE IF NOT EXISTS macro_canada_new_house_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_unemployment_rate
-- 描述: 东方财富-经济数据-加拿大-失业率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_1.html

CREATE TABLE IF NOT EXISTS macro_canada_unemployment_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_trade
-- 描述: 东方财富-经济数据-加拿大-贸易帐
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_2.html

CREATE TABLE IF NOT EXISTS macro_canada_trade (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_retail_rate_monthly
-- 描述: 东方财富-经济数据-加拿大-零售销售月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_3.html

CREATE TABLE IF NOT EXISTS macro_canada_retail_rate_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_bank_rate
-- 描述: 东方财富-经济数据-加拿大-央行公布利率决议
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_4.html

CREATE TABLE IF NOT EXISTS macro_canada_bank_rate (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_core_cpi_yearly
-- 描述: 东方财富-经济数据-加拿大-核心消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_5.html

CREATE TABLE IF NOT EXISTS macro_canada_core_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_core_cpi_monthly
-- 描述: 东方财富-经济数据-加拿大-核心消费者物价指数月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_6.html

CREATE TABLE IF NOT EXISTS macro_canada_core_cpi_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_cpi_yearly
-- 描述: 东方财富-经济数据-加拿大-消费者物价指数年率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_7.html

CREATE TABLE IF NOT EXISTS macro_canada_cpi_yearly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_cpi_monthly
-- 描述: 东方财富-经济数据-加拿大-消费者物价指数月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_8.html

CREATE TABLE IF NOT EXISTS macro_canada_cpi_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_canada_gdp_monthly
-- 描述: 东方财富-经济数据-加拿大-GDP 月率
-- 目标地址: http://data.eastmoney.com/cjsj/foreign_7_9.html

CREATE TABLE IF NOT EXISTS macro_canada_gdp_monthly (
    时间 VARCHAR,
    前值 DOUBLE,
    现值 DOUBLE,
    发布日期 VARCHAR
);


-- 接口: macro_cons_gold
-- 描述: 全球最大黄金 ETF—SPDR Gold Trust 持仓报告, 数据区间从 20041119-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_etf_gold

CREATE TABLE IF NOT EXISTS macro_cons_gold (
    商品 VARCHAR,
    日期 VARCHAR,
    总库存 DOUBLE,
    增持_减持 DOUBLE,
    总价值 DOUBLE
);


-- 接口: macro_cons_silver
-- 描述: 全球最大白银 ETF--iShares Silver Trust 持仓报告, 数据区间从 20041202-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_etf_sliver

CREATE TABLE IF NOT EXISTS macro_cons_silver (
    商品 VARCHAR,
    日期 VARCHAR,
    总库存 DOUBLE,
    增持_减持 DOUBLE,
    总价值 DOUBLE
);


-- 接口: macro_cons_opec_month
-- 描述: 欧佩克报告, 数据区间从 20170118-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_opec_report

CREATE TABLE IF NOT EXISTS macro_cons_opec_month (
    日期 VARCHAR,
    阿尔及利亚 DOUBLE,
    安哥拉 DOUBLE,
    厄瓜多尔 DOUBLE,
    加蓬 DOUBLE,
    伊朗 DOUBLE,
    伊拉克 DOUBLE,
    科威特 DOUBLE,
    利比亚 DOUBLE,
    尼日利亚 DOUBLE,
    沙特 DOUBLE,
    阿联酋 DOUBLE,
    委内瑞拉 DOUBLE,
    欧佩克产量 DOUBLE
);


-- 接口: macro_euro_lme_holding
-- 描述: 伦敦金属交易所(LME)-持仓报告, 数据区间从 20151022-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_lme_traders_report

CREATE TABLE IF NOT EXISTS macro_euro_lme_holding (
    日期 VARCHAR,
    铜_多头仓位 VARCHAR,
    ___ VARCHAR,
    铝_净仓位 VARCHAR
);


-- 接口: macro_euro_lme_stock
-- 描述: 伦敦金属交易所(LME)-库存报告, 数据区间从 20140702-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_lme_report

CREATE TABLE IF NOT EXISTS macro_euro_lme_stock (
    日期 VARCHAR,
    铜_库存 VARCHAR,
    ___ VARCHAR,
    镍_注销仓单 VARCHAR
);


-- 接口: macro_usa_cftc_nc_holding
-- 描述: 美国商品期货交易委员会CFTC外汇类非商业持仓报告, 数据区间从 19830107-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_cftc_nc_report

CREATE TABLE IF NOT EXISTS macro_usa_cftc_nc_holding (
    日期 VARCHAR,
    美元_多头仓位 DOUBLE,
    ___ VARCHAR,
    澳元_净仓位 DOUBLE
);


-- 接口: macro_usa_cftc_c_holding
-- 描述: 美国商品期货交易委员会CFTC商品类非商业持仓报告, 数据区间从 19830107-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_cftc_c_report

CREATE TABLE IF NOT EXISTS macro_usa_cftc_c_holding (
    日期 VARCHAR,
    纽约原油_多头仓位 DOUBLE,
    ___ VARCHAR,
    玉米_净仓位 DOUBLE
);


-- 接口: macro_usa_cftc_merchant_currency_holding
-- 描述: 美国商品期货交易委员会CFTC外汇类商业持仓报告, 数据区间从 19860115-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_cftc_merchant_currency

CREATE TABLE IF NOT EXISTS macro_usa_cftc_merchant_currency_holding (
    日期 VARCHAR,
    美元_多头仓位 DOUBLE,
    ___ VARCHAR,
    澳元_净仓位 DOUBLE
);


-- 接口: macro_usa_cftc_merchant_goods_holding
-- 描述: 美国商品期货交易委员会 CFTC 商品类商业持仓报告, 数据区间从 19860115-至今
-- 目标地址: https://datacenter.jin10.com/reportType/dc_cftc_merchant_goods

CREATE TABLE IF NOT EXISTS macro_usa_cftc_merchant_goods_holding (
    日期 VARCHAR,
    纽约原油_多头仓位 DOUBLE,
    ___ VARCHAR,
    玉米_净仓位 DOUBLE
);


-- 接口: macro_usa_cme_merchant_goods_holding
-- 描述: CME-贵金属, 数据区间从 20180405-至今
-- 目标地址: https://datacenter.jin10.com/org

CREATE TABLE IF NOT EXISTS macro_usa_cme_merchant_goods_holding (
    日期 VARCHAR,
    品种 VARCHAR,
    成交量 DOUBLE
);


-- 接口: macro_info_ws
-- 描述: 华尔街见闻-日历-宏观
-- 目标地址: https://wallstreetcn.com/calendar

CREATE TABLE IF NOT EXISTS macro_info_ws (
    时间 VARCHAR,
    地区 VARCHAR,
    事件 VARCHAR,
    重要性 BIGINT,
    今值 DOUBLE,
    预期 DOUBLE,
    前值 DOUBLE,
    链接 VARCHAR
);


-- 接口: news_economic_baidu
-- 描述: 全球宏观指标重大事件
-- 目标地址: https://gushitong.baidu.com/calendar

CREATE TABLE IF NOT EXISTS news_economic_baidu (
    日期 VARCHAR,
    时间 VARCHAR,
    地区 VARCHAR,
    事件 VARCHAR,
    公布 DOUBLE,
    预期 DOUBLE,
    前值 DOUBLE,
    重要性 DOUBLE
);

