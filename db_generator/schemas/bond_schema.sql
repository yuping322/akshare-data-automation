-- ============================================
-- 数据库: bond
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 40
-- ============================================


-- 接口: bond_info_cm
-- 描述: 中国外汇交易中心暨全国银行间同业拆借中心-数据-债券信息-信息查询
-- 目标地址: https://www.chinamoney.com.cn/chinese/scsjzqxx/

CREATE TABLE IF NOT EXISTS bond_info_cm (
    债券简称 VARCHAR,
    债券代码 VARCHAR,
    发行人_受托机构 VARCHAR,
    债券类型 VARCHAR,
    发行日期 VARCHAR,
    最新债项评级 VARCHAR,
    查询代码 VARCHAR
);


-- 接口: bond_info_detail_cm
-- 描述: 中国外汇交易中心暨全国银行间同业拆借中心-数据-债券信息-信息查询-债券详情
-- 目标地址: https://www.chinamoney.com.cn/chinese/zqjc/?bondDefinedCode=egfjh08154

CREATE TABLE IF NOT EXISTS bond_info_detail_cm (
    name VARCHAR,
    value VARCHAR
);


-- 接口: bond_cash_summary_sse
-- 描述: 上登债券信息网-市场数据-市场统计-市场概览-债券现券市场概览
-- 目标地址: https://bond.sse.com.cn/data/statistics/overview/bondow/

CREATE TABLE IF NOT EXISTS bond_cash_summary_sse (
    债券现货 VARCHAR,
    托管只数 BIGINT,
    托管市值 DOUBLE,
    托管面值 DOUBLE,
    数据日期 VARCHAR
);


-- 接口: bond_deal_summary_sse
-- 描述: 上登债券信息网-市场数据-市场统计-市场概览-债券成交概览
-- 目标地址: http://bond.sse.com.cn/data/statistics/overview/turnover/

CREATE TABLE IF NOT EXISTS bond_deal_summary_sse (
    债券类型 VARCHAR,
    当日成交笔数 BIGINT,
    当日成交金额 DOUBLE,
    当年成交笔数 BIGINT,
    当年成交金额 DOUBLE,
    数据日期 VARCHAR
);


-- 接口: bond_debt_nafmii
-- 描述: 中国银行间市场交易商协会-非金融企业债务融资工具注册信息系统
-- 目标地址: http://zhuce.nafmii.org.cn/fans/publicQuery/manager

CREATE TABLE IF NOT EXISTS bond_debt_nafmii (
    债券名称 VARCHAR,
    品种 VARCHAR,
    注册或备案 VARCHAR,
    金额 DOUBLE,
    注册通知书文号 VARCHAR,
    更新日期 VARCHAR,
    项目状态 VARCHAR
);


-- 接口: bond_spot_quote
-- 描述: 中国外汇交易中心暨全国银行间同业拆借中心-市场数据-市场行情-债券市场行情-现券市场做市报价
-- 目标地址: https://www.chinamoney.com.cn/chinese/mkdatabond/

CREATE TABLE IF NOT EXISTS bond_spot_quote (
    报价机构 VARCHAR,
    债券简称 VARCHAR,
    买入净价 DOUBLE,
    卖出净价 DOUBLE,
    买入收益率 DOUBLE,
    卖出收益率 DOUBLE
);


-- 接口: bond_spot_deal
-- 描述: 中国外汇交易中心暨全国银行间同业拆借中心-市场数据-市场行情-债券市场行情-现券市场成交行情
-- 目标地址: https://www.chinamoney.com.cn/chinese/mkdatabond/

CREATE TABLE IF NOT EXISTS bond_spot_deal (
    债券简称 VARCHAR,
    成交净价 DOUBLE,
    最新收益率 DOUBLE,
    涨跌 DOUBLE,
    加权收益率 DOUBLE,
    交易量 DOUBLE
);


-- 接口: bond_china_yield
-- 描述: 中国债券信息网-国债及其他债券收益率曲线
-- 目标地址: https://yield.chinabond.com.cn/cbweb-pbc-web/pbc/historyQuery?startDate=2019-02-07&endDate=2020-02-04&gjqx=0&qxId=ycqx&locale=cn_ZH

CREATE TABLE IF NOT EXISTS bond_china_yield (
    曲线名称 VARCHAR,
    日期 VARCHAR,
    col_3月 DOUBLE,
    col_6月 DOUBLE,
    col_1年 DOUBLE,
    col_3年 DOUBLE,
    col_5年 DOUBLE,
    col_7年 DOUBLE,
    col_10年 DOUBLE,
    col_30年 DOUBLE
);


-- 接口: bond_zh_hs_spot
-- 描述: 新浪财经-债券-沪深债券-实时行情数据
-- 目标地址: https://vip.stock.finance.sina.com.cn/mkt/#hs_z

CREATE TABLE IF NOT EXISTS bond_zh_hs_spot (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    买入 DOUBLE,
    卖出 DOUBLE,
    昨收 DOUBLE,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 BIGINT,
    成交额 BIGINT
);


-- 接口: bond_zh_hs_daily
-- 描述: 新浪财经-债券-沪深债券-历史行情数据, 历史数据按日频率更新
-- 目标地址: https://money.finance.sina.com.cn/bond/quotes/sh019315.html

CREATE TABLE IF NOT EXISTS bond_zh_hs_daily (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: bond_cb_profile_sina
-- 描述: 新浪财经-债券-可转债-详情资料
-- 目标地址: https://money.finance.sina.com.cn/bond/info/sz128039.html

CREATE TABLE IF NOT EXISTS bond_cb_profile_sina (
    item VARCHAR,
    value VARCHAR
);


-- 接口: bond_cb_summary_sina
-- 描述: 新浪财经-债券-可转债-债券概况
-- 目标地址: https://money.finance.sina.com.cn/bond/quotes/sh155255.html

CREATE TABLE IF NOT EXISTS bond_cb_summary_sina (
    item VARCHAR,
    value VARCHAR
);


-- 接口: bond_zh_hs_cov_spot
-- 描述: 新浪财经-沪深可转债数据
-- 目标地址: https://vip.stock.finance.sina.com.cn/mkt/#hskzz_z

CREATE TABLE IF NOT EXISTS bond_zh_hs_cov_spot (
    symbol VARCHAR,
    name VARCHAR,
    trade DOUBLE,
    pricechange DOUBLE,
    changepercent DOUBLE,
    buy DOUBLE,
    sell DOUBLE,
    settlement DOUBLE,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    volume BIGINT,
    amount DOUBLE,
    code VARCHAR,
    ticktime VARCHAR
);


-- 接口: bond_zh_hs_cov_daily
-- 描述: 新浪财经-历史行情数据，日频率更新, 新上的标的需要次日更新数据
-- 目标地址: https://biz.finance.sina.com.cn/suggest/lookup_n.php?q=sh110048

CREATE TABLE IF NOT EXISTS bond_zh_hs_cov_daily (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: bond_zh_hs_cov_min
-- 描述: 东方财富网-可转债-分时行情
-- 目标地址: https://quote.eastmoney.com/concept/sz128039.html

CREATE TABLE IF NOT EXISTS bond_zh_hs_cov_min (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    最新价 DOUBLE
);


-- 接口: bond_zh_hs_cov_pre_min
-- 描述: 东方财富网-可转债-分时行情-盘前分时
-- 目标地址: https://quote.eastmoney.com/concept/sz128039.html

CREATE TABLE IF NOT EXISTS bond_zh_hs_cov_pre_min (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    最新价 DOUBLE
);


-- 接口: bond_zh_cov
-- 描述: 东方财富网-数据中心-新股数据-可转债数据一览表
-- 目标地址: https://data.eastmoney.com/kzz/default.html

CREATE TABLE IF NOT EXISTS bond_zh_cov (
    债券代码 VARCHAR,
    债券简称 VARCHAR,
    申购日期 VARCHAR,
    申购代码 VARCHAR,
    申购上限 DOUBLE,
    正股代码 VARCHAR,
    正股简称 VARCHAR,
    正股价 DOUBLE,
    转股价 DOUBLE,
    转股价值 DOUBLE,
    债现价 DOUBLE,
    转股溢价率 DOUBLE,
    原股东配售_股权登记日 DOUBLE,
    原股东配售_每股配售额 VARCHAR,
    发行规模 DOUBLE,
    中签号发布日 VARCHAR,
    中签率 DOUBLE,
    上市时间 VARCHAR,
    信用评级 VARCHAR
);


-- 接口: bond_zh_cov_info
-- 描述: 东方财富网-数据中心-新股数据-可转债详情
-- 目标地址: https://data.eastmoney.com/kzz/detail/123121.html

CREATE TABLE IF NOT EXISTS bond_zh_cov_info (
    债券代码 VARCHAR
);


-- 接口: bond_zh_cov_info_ths
-- 描述: 同花顺-数据中心-可转债
-- 目标地址: https://data.10jqka.com.cn/ipo/bond/

CREATE TABLE IF NOT EXISTS bond_zh_cov_info_ths (
    债券代码 VARCHAR,
    债券简称 VARCHAR,
    申购日期 VARCHAR,
    申购代码 VARCHAR,
    原股东配售码 VARCHAR,
    每股获配额 DOUBLE,
    计划发行量 DOUBLE,
    实际发行量 DOUBLE,
    中签公布日 VARCHAR,
    中签号 VARCHAR,
    上市日期 VARCHAR,
    正股代码 VARCHAR,
    正股简称 VARCHAR,
    转股价格 DOUBLE,
    到期时间 VARCHAR,
    中签率 VARCHAR
);


-- 接口: bond_cov_comparison
-- 描述: 东方财富网-行情中心-债券市场-可转债比价表
-- 目标地址: https://quote.eastmoney.com/center/fullscreenlist.html#convertible_comparison

CREATE TABLE IF NOT EXISTS bond_cov_comparison (
    序号 INTEGER,
    转债代码 VARCHAR,
    转债名称 VARCHAR,
    转债最新价 VARCHAR,
    转债涨跌幅 VARCHAR,
    正股代码 VARCHAR,
    正股名称 VARCHAR,
    正股最新价 VARCHAR,
    正股涨跌幅 VARCHAR,
    转股价 VARCHAR,
    转股价值 VARCHAR,
    转股溢价率 VARCHAR,
    纯债溢价率 VARCHAR,
    回售触发价 VARCHAR,
    强赎触发价 VARCHAR,
    到期赎回价 VARCHAR,
    纯债价值 DOUBLE,
    开始转股日 VARCHAR,
    上市日期 VARCHAR,
    申购日期 VARCHAR
);


-- 接口: bond_zh_cov_value_analysis
-- 描述: 东方财富网-行情中心-新股数据-可转债数据-可转债价值分析
-- 目标地址: https://data.eastmoney.com/kzz/detail/113527.html

CREATE TABLE IF NOT EXISTS bond_zh_cov_value_analysis (
    日期 VARCHAR,
    收盘价 DOUBLE,
    纯债价值 DOUBLE,
    转股价值 DOUBLE,
    纯债溢价率 DOUBLE,
    转股溢价率 DOUBLE
);


-- 接口: bond_zh_cov_value_analysis
-- 描述: 东方财富网-行情中心-新股数据-可转债数据-可转债溢价率分析
-- 目标地址: https://data.eastmoney.com/kzz/detail/113527.html

CREATE TABLE IF NOT EXISTS bond_zh_cov_value_analysis (
    日期 VARCHAR,
    收盘价 DOUBLE,
    纯债价值 DOUBLE,
    转股价值 DOUBLE,
    纯债溢价率 DOUBLE,
    转股溢价率 DOUBLE
);


-- 接口: bond_sh_buy_back_em
-- 描述: 东方财富网-行情中心-债券市场-上证质押式回购
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#bond_sh_buyback

CREATE TABLE IF NOT EXISTS bond_sh_buy_back_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    昨收 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: bond_sz_buy_back_em
-- 描述: 东方财富网-行情中心-债券市场-深证质押式回购
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#bond_sz_buyback

CREATE TABLE IF NOT EXISTS bond_sz_buy_back_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    昨收 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: bond_buy_back_hist_em
-- 描述: 东方财富网-行情中心-债券市场-质押式回购-历史数据
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#bond_sh_buyback

CREATE TABLE IF NOT EXISTS bond_buy_back_hist_em (
    日期 BIGINT,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: bond_cb_jsl
-- 描述: 集思录可转债实时数据，包含行情数据（涨跌幅，成交量和换手率等）及可转债基本信息（转股价，溢价率和到期收益率等）
-- 目标地址: https://www.jisilu.cn/data/cbnew/#cb

CREATE TABLE IF NOT EXISTS bond_cb_jsl (
    代码 VARCHAR,
    转债名称 VARCHAR,
    现价 DOUBLE,
    涨跌幅 DOUBLE,
    正股代码 VARCHAR,
    正股名称 VARCHAR,
    正股价 DOUBLE,
    正股涨跌 DOUBLE,
    正股PB DOUBLE,
    转股价 DOUBLE,
    转股价值 DOUBLE,
    转股溢价率 DOUBLE,
    债券评级 VARCHAR,
    回售触发价 DOUBLE,
    强赎触发价 DOUBLE,
    转债占比 DOUBLE,
    到期时间 VARCHAR,
    剩余年限 DOUBLE,
    剩余规模 DOUBLE,
    成交额 DOUBLE,
    换手率 DOUBLE,
    到期税前收益 DOUBLE,
    双低 DOUBLE
);


-- 接口: bond_cb_redeem_jsl
-- 描述: 集思录可转债-强赎
-- 目标地址: https://www.jisilu.cn/data/cbnew/#redeem

CREATE TABLE IF NOT EXISTS bond_cb_redeem_jsl (
    代码 VARCHAR,
    名称 VARCHAR,
    现价 DOUBLE,
    正股代码 VARCHAR,
    正股名称 VARCHAR,
    规模 DOUBLE,
    剩余规模 DOUBLE,
    转股起始日 VARCHAR,
    最后交易日 VARCHAR,
    到期日 VARCHAR,
    转股价 DOUBLE,
    强赎触发比 BIGINT,
    强赎触发价 DOUBLE,
    正股价 DOUBLE,
    强赎价 DOUBLE,
    强赎天计数 VARCHAR,
    强赎条款 VARCHAR,
    强赎状态 VARCHAR
);


-- 接口: bond_cb_index_jsl
-- 描述: 可转债-集思录可转债等权指数
-- 目标地址: https://www.jisilu.cn/web/data/cb/index

CREATE TABLE IF NOT EXISTS bond_cb_index_jsl (
    price_dt VARCHAR,
    price DOUBLE,
    amount DOUBLE,
    volume DOUBLE,
    count BIGINT,
    increase_val DOUBLE,
    increase_rt DOUBLE,
    avg_price DOUBLE,
    mid_price DOUBLE,
    mid_convert_value DOUBLE,
    avg_dblow DOUBLE,
    avg_premium_rt DOUBLE,
    mid_premium_rt DOUBLE,
    avg_ytm_rt DOUBLE,
    turnover_rt DOUBLE,
    price_90 BIGINT,
    price_90_100 BIGINT,
    price_100_110 BIGINT,
    price_110_120 BIGINT,
    price_120_130 BIGINT,
    price_130 BIGINT,
    increase_rt_90 DOUBLE,
    increase_rt_90_100 DOUBLE,
    increase_rt_100_110 DOUBLE,
    increase_rt_110_120 DOUBLE,
    increase_rt_120_130 DOUBLE,
    increase_rt_130 DOUBLE,
    idx_price DOUBLE,
    idx_increase_rt DOUBLE
);


-- 接口: bond_cb_adj_logs_jsl
-- 描述: 集思录-单个可转债的转股价格-调整记录
-- 目标地址: https://app.jisilu.cn/data/cbnew/#cb; 点击带红色星号的转股价会弹出转股价调整记录

CREATE TABLE IF NOT EXISTS bond_cb_adj_logs_jsl (
    转债名称 VARCHAR,
    股东大会日 VARCHAR,
    下修前转股价 DOUBLE,
    下修后转股价 DOUBLE,
    新转股价生效日期 VARCHAR,
    下修底价 DOUBLE
);


-- 接口: bond_china_close_return
-- 描述: 收盘收益率曲线历史数据, 该接口只能获取近 3 个月的数据，且每次获取的数据不超过 1 个月
-- 目标地址: https://www.chinamoney.com.cn/chinese/bkcurvclosedyhis/?bondType=CYCC000&reference=1

CREATE TABLE IF NOT EXISTS bond_china_close_return (
    日期 VARCHAR,
    期限 DOUBLE,
    到期收益率 DOUBLE,
    即期收益率 DOUBLE,
    远期收益率 DOUBLE
);


-- 接口: bond_zh_us_rate
-- 描述: 东方财富网-数据中心-经济数据-中美国债收益率历史数据
-- 目标地址: https://data.eastmoney.com/cjsj/zmgzsyl.html

CREATE TABLE IF NOT EXISTS bond_zh_us_rate (
    日期 VARCHAR,
    中国国债收益率2年 DOUBLE,
    中国国债收益率5年 DOUBLE,
    中国国债收益率10年 DOUBLE,
    中国国债收益率30年 DOUBLE,
    中国国债收益率10年_2年 DOUBLE,
    中国GDP年增率 DOUBLE,
    美国国债收益率2年 DOUBLE,
    美国国债收益率5年 DOUBLE,
    美国国债收益率10年 DOUBLE,
    美国国债收益率30年 DOUBLE,
    美国国债收益率10年_2年 DOUBLE,
    美国GDP年增率 DOUBLE
);


-- 接口: bond_gb_zh_sina
-- 描述: 新浪财经-债券-中国国债收益率行情数据
-- 目标地址: https://stock.finance.sina.com.cn/forex/globalbd/cn10yt.html

CREATE TABLE IF NOT EXISTS bond_gb_zh_sina (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT
);


-- 接口: bond_gb_us_sina
-- 描述: 新浪财经-债券-美国国债收益率行情数据
-- 目标地址: https://stock.finance.sina.com.cn/forex/globalbd/cn10yt.html

CREATE TABLE IF NOT EXISTS bond_gb_us_sina (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT
);


-- 接口: bond_treasure_issue_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-债券报表-债券发行-国债发行
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS bond_treasure_issue_cninfo (
    债券代码 VARCHAR,
    债券简称 VARCHAR,
    发行起始日 VARCHAR,
    发行终止日 VARCHAR,
    计划发行总量 DOUBLE,
    实际发行总量 DOUBLE,
    发行价格 DOUBLE,
    单位面值 BIGINT,
    缴款日 VARCHAR,
    增发次数 BIGINT,
    交易市场 VARCHAR,
    发行方式 VARCHAR,
    发行对象 VARCHAR,
    公告日期 VARCHAR,
    债券名称 VARCHAR
);


-- 接口: bond_local_government_issue_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-债券报表-债券发行-地方债发行
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS bond_local_government_issue_cninfo (
    债券代码 VARCHAR,
    债券简称 VARCHAR,
    发行起始日 VARCHAR,
    发行终止日 VARCHAR,
    计划发行总量 DOUBLE,
    实际发行总量 DOUBLE,
    发行价格 DOUBLE,
    单位面值 BIGINT,
    缴款日 VARCHAR,
    增发次数 BIGINT,
    交易市场 VARCHAR,
    发行方式 VARCHAR,
    发行对象 VARCHAR,
    公告日期 VARCHAR,
    债券名称 VARCHAR
);


-- 接口: bond_corporate_issue_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-债券报表-债券发行-企业债发行
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS bond_corporate_issue_cninfo (
    债券代码 VARCHAR,
    债券简称 VARCHAR,
    公告日期 VARCHAR,
    交易所网上发行起始日 VARCHAR,
    交易所网上发行终止日 VARCHAR,
    计划发行总量 DOUBLE,
    实际发行总量 DOUBLE,
    发行面值 DOUBLE,
    发行价格 BIGINT,
    发行方式 VARCHAR,
    发行对象 VARCHAR,
    发行范围 VARCHAR,
    承销方式 VARCHAR,
    最小认购单位 DOUBLE,
    募资用途说明 VARCHAR,
    最低认购额 DOUBLE,
    债券名称 VARCHAR
);


-- 接口: bond_cov_issue_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-债券报表-债券发行-可转债发行
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS bond_cov_issue_cninfo (
    债券代码 VARCHAR,
    债券简称 VARCHAR,
    公告日期 VARCHAR,
    发行起始日 VARCHAR,
    发行终止日 VARCHAR,
    计划发行总量 DOUBLE,
    实际发行总量 DOUBLE,
    发行面值 BIGINT,
    发行价格 DOUBLE,
    发行方式 VARCHAR,
    发行对象 VARCHAR,
    发行范围 VARCHAR,
    承销方式 VARCHAR,
    募资用途说明 VARCHAR,
    初始转股价格 DOUBLE,
    转股开始日期 VARCHAR,
    转股终止日期 VARCHAR,
    网上申购日期 VARCHAR,
    网上申购代码 VARCHAR,
    网上申购简称 VARCHAR,
    网上申购数量上限 DOUBLE,
    网上申购数量下限 DOUBLE,
    网上申购单位 DOUBLE,
    网上申购中签结果公告日及退款日 VARCHAR,
    优先申购日 VARCHAR,
    配售价格 DOUBLE,
    债权登记日 VARCHAR,
    优先申购缴款日 VARCHAR,
    转股代码 VARCHAR,
    交易市场 VARCHAR,
    债券名称 VARCHAR
);


-- 接口: bond_cov_stock_issue_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-债券报表-债券发行-可转债转股
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS bond_cov_stock_issue_cninfo (
    债券代码 VARCHAR,
    债券简称 VARCHAR,
    公告日期 VARCHAR,
    转股代码 VARCHAR,
    转股简称 VARCHAR,
    转股价格 DOUBLE,
    自愿转换期起始日 VARCHAR,
    自愿转换期终止日 VARCHAR,
    标的股票 VARCHAR,
    债券名称 VARCHAR
);


-- 接口: bond_new_composite_index_cbond
-- 描述: 中国债券信息网-中债指数-中债指数族系-总指数-综合类指数-中债-新综合指数
-- 目标地址: https://yield.chinabond.com.cn/cbweb-mn/indices/single_index_query

CREATE TABLE IF NOT EXISTS bond_new_composite_index_cbond (
    date VARCHAR,
    value DOUBLE
);


-- 接口: bond_composite_index_cbond
-- 描述: 中国债券信息网-中债指数-中债指数族系-总指数-综合类指数-中债-综合指数
-- 目标地址: https://yield.chinabond.com.cn/cbweb-mn/indices/single_index_query

CREATE TABLE IF NOT EXISTS bond_composite_index_cbond (
    date VARCHAR,
    value DOUBLE
);

