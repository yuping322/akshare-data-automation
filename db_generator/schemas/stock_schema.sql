-- ============================================
-- 数据库: stock
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 368
-- ============================================


-- 接口: stock_sse_summary
-- 描述: 上海证券交易所-股票数据总貌
-- 目标地址: http://www.sse.com.cn/market/stockdata/statistic/

CREATE TABLE IF NOT EXISTS stock_sse_summary (
    项目 VARCHAR,
    股票 VARCHAR,
    科创板 VARCHAR,
    主板 VARCHAR
);


-- 接口: stock_szse_summary
-- 描述: 深圳证券交易所-市场总貌-证券类别统计
-- 目标地址: http://www.szse.cn/market/overview/index.html

CREATE TABLE IF NOT EXISTS stock_szse_summary (
    证券类别 VARCHAR,
    数量 BIGINT,
    成交金额 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE
);


-- 接口: stock_szse_area_summary
-- 描述: 深圳证券交易所-市场总貌-地区交易排序
-- 目标地址: http://www.szse.cn/market/overview/index.html

CREATE TABLE IF NOT EXISTS stock_szse_area_summary (
    序号 BIGINT,
    地区 VARCHAR,
    总交易额 DOUBLE,
    占市场 DOUBLE,
    股票交易额 DOUBLE,
    基金交易额 DOUBLE,
    债券交易额 DOUBLE
);


-- 接口: stock_szse_sector_summary
-- 描述: 深圳证券交易所-统计资料-股票行业成交数据
-- 目标地址: http://docs.static.szse.cn/www/market/periodical/month/W020220511355248518608.html

CREATE TABLE IF NOT EXISTS stock_szse_sector_summary (
    项目名称 VARCHAR,
    项目名称_英文 VARCHAR,
    交易天数 BIGINT,
    成交金额_人民币元 BIGINT,
    成交金额_占总计 DOUBLE,
    成交股数_股数 BIGINT,
    成交股数_占总计 DOUBLE,
    成交笔数_笔 BIGINT,
    成交笔数_占总计 DOUBLE
);


-- 接口: stock_sse_deal_daily
-- 描述: 上海证券交易所-数据-股票数据-成交概况-股票成交概况-每日股票情况
-- 目标地址: http://www.sse.com.cn/market/stockdata/overview/day/

CREATE TABLE IF NOT EXISTS stock_sse_deal_daily (
    单日情况 VARCHAR,
    股票 DOUBLE,
    主板A DOUBLE,
    主板B DOUBLE,
    科创板 DOUBLE,
    股票回购 DOUBLE
);


-- 接口: stock_individual_info_em
-- 描述: 东方财富-个股-股票信息
-- 目标地址: http://quote.eastmoney.com/concept/sh603777.html?from=classic

CREATE TABLE IF NOT EXISTS stock_individual_info_em (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_individual_basic_info_xq
-- 描述: 雪球财经-个股-公司概况-公司简介
-- 目标地址: https://xueqiu.com/snowman/S/SH601127/detail#/GSJJ

CREATE TABLE IF NOT EXISTS stock_individual_basic_info_xq (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_bid_ask_em
-- 描述: 东方财富-行情报价
-- 目标地址: https://quote.eastmoney.com/sz000001.html

CREATE TABLE IF NOT EXISTS stock_bid_ask_em (
    item VARCHAR,
    value DOUBLE
);


-- 接口: stock_zh_a_spot_em
-- 描述: 东方财富网-沪深京 A 股-实时行情数据
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#hs_a_board

CREATE TABLE IF NOT EXISTS stock_zh_a_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_sh_a_spot_em
-- 描述: 东方财富网-沪 A 股-实时行情数据
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#sh_a_board

CREATE TABLE IF NOT EXISTS stock_sh_a_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_sz_a_spot_em
-- 描述: 东方财富网-深 A 股-实时行情数据
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#sz_a_board

CREATE TABLE IF NOT EXISTS stock_sz_a_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_bj_a_spot_em
-- 描述: 东方财富网-京 A 股-实时行情数据
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#bj_a_board

CREATE TABLE IF NOT EXISTS stock_bj_a_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_new_a_spot_em
-- 描述: 东方财富网-新股-实时行情数据
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#newshares

CREATE TABLE IF NOT EXISTS stock_new_a_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    上市时间 VARCHAR,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_cy_a_spot_em
-- 描述: 东方财富网-创业板-实时行情
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#gem_board

CREATE TABLE IF NOT EXISTS stock_cy_a_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_kc_a_spot_em
-- 描述: 东方财富网-科创板-实时行情
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#kcb_board

CREATE TABLE IF NOT EXISTS stock_kc_a_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_zh_ab_comparison_em
-- 描述: 东方财富网-行情中心-沪深京个股-AB股比价-全部AB股比价
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#ab_comparison

CREATE TABLE IF NOT EXISTS stock_zh_ab_comparison_em (
    序号 BIGINT,
    B股代码 VARCHAR,
    B股名称 VARCHAR,
    最新价B DOUBLE,
    涨跌幅B DOUBLE,
    A股代码 VARCHAR,
    A股名称 VARCHAR,
    最新价A DOUBLE,
    涨跌幅A DOUBLE,
    比价 DOUBLE
);


-- 接口: stock_zh_a_spot
-- 描述: 新浪财经-沪深京 A 股数据, 重复运行本函数会被新浪暂时封 IP, 建议增加时间间隔
-- 目标地址: https://vip.stock.finance.sina.com.cn/mkt/#hs_a

CREATE TABLE IF NOT EXISTS stock_zh_a_spot (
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
    成交量 DOUBLE,
    成交额 DOUBLE,
    时间戳 VARCHAR
);


-- 接口: stock_individual_spot_xq
-- 描述: 雪球-行情中心-个股
-- 目标地址: https://xueqiu.com/S/SH513520

CREATE TABLE IF NOT EXISTS stock_individual_spot_xq (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_zh_a_hist
-- 描述: 东方财富-沪深京 A 股日频率数据; 历史数据按日频率更新, 当日收盘价请在收盘后获取
-- 目标地址: https://quote.eastmoney.com/concept/sh603777.html?from=classic(示例)

CREATE TABLE IF NOT EXISTS stock_zh_a_hist (
    日期 VARCHAR,
    股票代码 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    振幅 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_zh_a_daily
-- 描述: 新浪财经-沪深京 A 股的数据, 历史数据按日频率更新; 注意其中的 **sh689009** 为 CDR, 请 通过 **ak.stock_zh_a_cdr_daily** 接口获取
-- 目标地址: https://finance.sina.com.cn/realstock/company/sh600006/nc.shtml(示例)

CREATE TABLE IF NOT EXISTS stock_zh_a_daily (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE,
    amount DOUBLE,
    outstanding_share DOUBLE,
    turnover DOUBLE
);


-- 接口: stock_zh_a_hist_tx
-- 描述: 腾讯证券-日频-股票历史数据; 历史数据按日频率更新, 当日收盘价请在收盘后获取
-- 目标地址: https://gu.qq.com/sh000919/zs

CREATE TABLE IF NOT EXISTS stock_zh_a_hist_tx (
    date VARCHAR,
    open DOUBLE,
    close DOUBLE,
    high DOUBLE,
    low DOUBLE,
    amount BIGINT
);


-- 接口: stock_zh_a_minute
-- 描述: 新浪财经-沪深京 A 股股票或者指数的分时数据，目前可以获取 1, 5, 15, 30, 60 分钟的数据频率, 可以指定是否复权
-- 目标地址: http://finance.sina.com.cn/realstock/company/sh600519/nc.shtml

CREATE TABLE IF NOT EXISTS stock_zh_a_minute (
    day VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: stock_zh_a_hist_min_em
-- 描述: 东方财富网-行情首页-沪深京 A 股-每日分时行情; 该接口只能获取近期的分时数据，注意时间周期的设置
-- 目标地址: https://quote.eastmoney.com/concept/sh603777.html

CREATE TABLE IF NOT EXISTS stock_zh_a_hist_min_em (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    均价 DOUBLE
);


-- 接口: stock_intraday_em
-- 描述: 东方财富-分时数据
-- 目标地址: https://quote.eastmoney.com/f1.html?newcode=0.000001

CREATE TABLE IF NOT EXISTS stock_intraday_em (
    时间 VARCHAR,
    成交价 DOUBLE,
    手数 BIGINT,
    买卖盘性质 VARCHAR
);


-- 接口: stock_intraday_sina
-- 描述: 新浪财经-日内分时数据
-- 目标地址: https://vip.stock.finance.sina.com.cn/quotes_service/view/cn_bill.php?symbol=sz000001

CREATE TABLE IF NOT EXISTS stock_intraday_sina (
    symbol VARCHAR,
    name VARCHAR,
    ticktime VARCHAR,
    price DOUBLE,
    volume BIGINT,
    prev_price DOUBLE,
    kind VARCHAR
);


-- 接口: stock_zh_a_hist_pre_min_em
-- 描述: 东方财富-股票行情-盘前数据
-- 目标地址: https://quote.eastmoney.com/concept/sh603777.html

CREATE TABLE IF NOT EXISTS stock_zh_a_hist_pre_min_em (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_zh_a_tick_tx
-- 描述: 每个交易日 16:00 提供当日数据; 如遇到数据缺失, 请使用 **ak.stock_zh_a_tick_163()** 接口(注意数据会有一定差异)
-- 目标地址: http://gu.qq.com/sz300494/gp/detail(示例)

CREATE TABLE IF NOT EXISTS stock_zh_a_tick_tx (
    成交时间 VARCHAR,
    成交价格 DOUBLE,
    价格变动 DOUBLE,
    成交量 INTEGER,
    成交额 INTEGER,
    性质 VARCHAR
);


-- 接口: stock_zh_growth_comparison_em
-- 描述: 东方财富-行情中心-同行比较-成长性比较
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=000895&color=b#/thbj/czxbj

CREATE TABLE IF NOT EXISTS stock_zh_growth_comparison_em (
    代码 VARCHAR,
    简称 VARCHAR,
    基本每股收益增长率_3年复合 DOUBLE,
    基本每股收益增长率_24A DOUBLE,
    基本每股收益增长率_TTM DOUBLE,
    基本每股收益增长率_25E DOUBLE,
    基本每股收益增长率_26E DOUBLE,
    基本每股收益增长率_27E DOUBLE,
    营业收入增长率_3年复合 DOUBLE,
    营业收入增长率_24A DOUBLE,
    营业收入增长率_TTM DOUBLE,
    营业收入增长率_25E DOUBLE,
    营业收入增长率_26E DOUBLE,
    营业收入增长率_27E DOUBLE,
    净利润增长率_3年复合 DOUBLE,
    净利润增长率_24A DOUBLE,
    净利润增长率_TTM DOUBLE,
    净利润增长率_25E DOUBLE,
    净利润增长率_26E DOUBLE,
    净利润增长率_27E DOUBLE,
    基本每股收益增长率_3年复合排名 DOUBLE
);


-- 接口: stock_zh_valuation_comparison_em
-- 描述: 东方财富-行情中心-同行比较-估值比较
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=000895&color=b#/thbj/gzbj

CREATE TABLE IF NOT EXISTS stock_zh_valuation_comparison_em (
    排名 VARCHAR,
    代码 VARCHAR,
    简称 VARCHAR,
    PEG DOUBLE,
    市盈率_24A DOUBLE,
    市盈率_TTM DOUBLE,
    市盈率_25E DOUBLE,
    市盈率_26E DOUBLE,
    市盈率_27E DOUBLE,
    市销率_24A DOUBLE,
    市销率_TTM DOUBLE,
    市销率_25E DOUBLE,
    市销率_26E DOUBLE,
    市销率_27E DOUBLE,
    市净率_24A DOUBLE,
    市净率_MRQ DOUBLE,
    市现率1_24A DOUBLE,
    市现率1_TTM DOUBLE,
    市现率2_24A DOUBLE,
    市现率2_TTM DOUBLE,
    EV_EBITDA_24A DOUBLE
);


-- 接口: stock_zh_dupont_comparison_em
-- 描述: 东方财富-行情中心-同行比较-杜邦分析比较
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=000895&color=b#/thbj/dbfxbj

CREATE TABLE IF NOT EXISTS stock_zh_dupont_comparison_em (
    代码 VARCHAR,
    简称 VARCHAR,
    ROE_3年平均 DOUBLE,
    ROE_22A DOUBLE,
    ROE_23A DOUBLE,
    ROE_24A DOUBLE,
    净利率_3年平均 DOUBLE,
    净利率_22A DOUBLE,
    净利率_23A DOUBLE,
    净利率_24A DOUBLE,
    总资产周转率_3年平均 DOUBLE,
    总资产周转率_22A DOUBLE,
    总资产周转率_23A DOUBLE,
    总资产周转率_24A DOUBLE,
    权益乘数_3年平均 DOUBLE,
    权益乘数_22A DOUBLE,
    权益乘数_23A DOUBLE,
    权益乘数_24A DOUBLE,
    ROE_3年平均排名 DOUBLE
);


-- 接口: stock_zh_scale_comparison_em
-- 描述: 东方财富-行情中心-同行比较-公司规模
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=000895&color=b#/thbj/gsgm

CREATE TABLE IF NOT EXISTS stock_zh_scale_comparison_em (
    代码 VARCHAR,
    简称 VARCHAR,
    总市值 DOUBLE,
    总市值排名 BIGINT,
    流通市值 DOUBLE,
    流通市值排名 BIGINT,
    营业收入 DOUBLE,
    营业收入排名 BIGINT,
    净利润 DOUBLE,
    净利润排名 BIGINT
);


-- 接口: stock_zh_a_cdr_daily
-- 描述: 上海证券交易所-科创板-CDR
-- 目标地址: https://finance.sina.com.cn/realstock/company/sh689009/nc.shtml

CREATE TABLE IF NOT EXISTS stock_zh_a_cdr_daily (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: stock_zh_b_spot_em
-- 描述: 东方财富网-实时行情数据
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#hs_b_board

CREATE TABLE IF NOT EXISTS stock_zh_b_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    涨速 DOUBLE,
    col_5分钟涨跌 DOUBLE,
    col_60日涨跌幅 DOUBLE,
    年初至今涨跌幅 DOUBLE
);


-- 接口: stock_zh_b_spot
-- 描述: B 股数据是从新浪财经获取的数据, 重复运行本函数会被新浪暂时封 IP, 建议增加时间间隔
-- 目标地址: http://vip.stock.finance.sina.com.cn/mkt/#hs_b

CREATE TABLE IF NOT EXISTS stock_zh_b_spot (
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
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: stock_zh_b_daily
-- 描述: B 股数据是从新浪财经获取的数据, 历史数据按日频率更新
-- 目标地址: https://finance.sina.com.cn/realstock/company/sh900901/nc.shtml

CREATE TABLE IF NOT EXISTS stock_zh_b_daily (
    date VARCHAR,
    close DOUBLE,
    high DOUBLE,
    low DOUBLE,
    open DOUBLE,
    volume DOUBLE,
    outstanding_share DOUBLE,
    turnover DOUBLE
);


-- 接口: stock_zh_b_minute
-- 描述: 新浪财经 B 股股票或者指数的分时数据，目前可以获取 1, 5, 15, 30, 60 分钟的数据频率, 可以指定是否复权
-- 目标地址: http://finance.sina.com.cn/realstock/company/sh900901/nc.shtml

CREATE TABLE IF NOT EXISTS stock_zh_b_minute (
    day VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: stock_zh_a_new
-- 描述: 新浪财经-行情中心-沪深股市-次新股
-- 目标地址: http://vip.stock.finance.sina.com.cn/mkt/#new_stock

CREATE TABLE IF NOT EXISTS stock_zh_a_new (
    symbol VARCHAR,
    code VARCHAR,
    name VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    volume BIGINT,
    amount BIGINT,
    mktcap DOUBLE,
    turnoverratio DOUBLE
);


-- 接口: stock_gsrl_gsdt_em
-- 描述: 东方财富网-数据中心-股市日历-公司动态
-- 目标地址: https://data.eastmoney.com/gsrl/gsdt.html

CREATE TABLE IF NOT EXISTS stock_gsrl_gsdt_em (
    序号 BIGINT,
    代码 VARCHAR,
    简称 VARCHAR,
    事件类型 VARCHAR,
    具体事项 VARCHAR,
    交易日 VARCHAR
);


-- 接口: stock_zh_a_st_em
-- 描述: 东方财富网-行情中心-沪深个股-风险警示板
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#st_board

CREATE TABLE IF NOT EXISTS stock_zh_a_st_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE
);


-- 接口: stock_zh_a_new_em
-- 描述: 东方财富网-行情中心-沪深个股-新股
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#newshares

CREATE TABLE IF NOT EXISTS stock_zh_a_new_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE
);


-- 接口: stock_xgsr_ths
-- 描述: 同花顺-数据中心-新股数据-新股上市首日
-- 目标地址: https://data.10jqka.com.cn/ipo/xgsr/

CREATE TABLE IF NOT EXISTS stock_xgsr_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    上市日期 VARCHAR,
    发行价 DOUBLE,
    最新价 DOUBLE,
    首日开盘价 DOUBLE,
    首日收盘价 DOUBLE,
    首日最高价 DOUBLE,
    首日最低价 DOUBLE,
    首日涨跌幅 DOUBLE,
    是否破发 VARCHAR
);


-- 接口: stock_ipo_benefit_ths
-- 描述: 同花顺-数据中心-新股数据-IPO受益股
-- 目标地址: https://data.10jqka.com.cn/ipo/syg/

CREATE TABLE IF NOT EXISTS stock_ipo_benefit_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    收盘价 DOUBLE,
    涨跌幅 DOUBLE,
    市值 VARCHAR,
    参股家数 BIGINT,
    投资总额 VARCHAR,
    投资占市值比 DOUBLE,
    参股对象 VARCHAR
);


-- 接口: stock_zh_a_stop_em
-- 描述: 东方财富网-行情中心-沪深个股-两网及退市
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#staq_net_board

CREATE TABLE IF NOT EXISTS stock_zh_a_stop_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE
);


-- 接口: stock_zh_kcb_spot
-- 描述: 新浪财经-科创板股票实时行情数据
-- 目标地址: http://vip.stock.finance.sina.com.cn/mkt/#kcb

CREATE TABLE IF NOT EXISTS stock_zh_kcb_spot (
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
    成交量 DOUBLE,
    成交额 DOUBLE,
    时点 VARCHAR,
    市盈率 DOUBLE,
    市净率 DOUBLE,
    流通市值 DOUBLE,
    总市值 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_zh_kcb_daily
-- 描述: 新浪财经-科创板股票历史行情数据
-- 目标地址: https://finance.sina.com.cn/realstock/company/sh688001/nc.shtml(示例)

CREATE TABLE IF NOT EXISTS stock_zh_kcb_daily (
    date VARCHAR,
    close DOUBLE,
    high DOUBLE,
    low DOUBLE,
    open DOUBLE,
    volume DOUBLE,
    after_volume DOUBLE,
    after_amount DOUBLE,
    outstanding_share DOUBLE,
    turnover DOUBLE
);


-- 接口: stock_zh_kcb_report_em
-- 描述: 东方财富-科创板报告数据
-- 目标地址: https://data.eastmoney.com/notices/kcb.html

CREATE TABLE IF NOT EXISTS stock_zh_kcb_report_em (
    代码 VARCHAR,
    名称 VARCHAR,
    公告标题 VARCHAR,
    公告类型 VARCHAR,
    公告日期 VARCHAR,
    公告代码 VARCHAR
);


-- 接口: stock_zh_ah_spot_em
-- 描述: 东方财富网-行情中心-沪深港通-AH股比价-实时行情, 延迟 15 分钟更新
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#ah_comparison

CREATE TABLE IF NOT EXISTS stock_zh_ah_spot_em (
    序号 BIGINT,
    名称 VARCHAR,
    H股代码 VARCHAR,
    最新价_HKD DOUBLE,
    H股_涨跌幅 DOUBLE,
    A股代码 VARCHAR,
    最新价_RMB DOUBLE,
    A股_涨跌幅 DOUBLE,
    比价 DOUBLE,
    溢价 DOUBLE
);


-- 接口: stock_zh_ah_spot
-- 描述: A+H 股数据是从腾讯财经获取的数据, 延迟 15 分钟更新
-- 目标地址: https://stockapp.finance.qq.com/mstats/#mod=list&id=hk_ah&module=HK&type=AH

CREATE TABLE IF NOT EXISTS stock_zh_ah_spot (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    买入 DOUBLE,
    卖出 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE
);


-- 接口: stock_zh_ah_daily
-- 描述: 腾讯财经-A+H 股数据
-- 目标地址: https://gu.qq.com/hk02359/gp

CREATE TABLE IF NOT EXISTS stock_zh_ah_daily (
    日期 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE
);


-- 接口: stock_zh_ah_name
-- 描述: A+H 股数据是从腾讯财经获取的数据, 历史数据按日频率更新
-- 目标地址: https://stockapp.finance.qq.com/mstats/#mod=list&id=hk_ah&module=HK&type=AH

CREATE TABLE IF NOT EXISTS stock_zh_ah_name (
    代码 VARCHAR,
    名称 VARCHAR
);


-- 接口: stock_us_spot_em
-- 描述: 东方财富网-美股-实时行情
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#us_stocks

CREATE TABLE IF NOT EXISTS stock_us_spot_em (
    序号 BIGINT,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨收价 DOUBLE,
    总市值 DOUBLE,
    市盈率 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    换手率 DOUBLE,
    代码 VARCHAR
);


-- 接口: stock_us_spot
-- 描述: 新浪财经-美股; 获取的数据有 15 分钟延迟; 建议使用 ak.stock_us_spot_em() 来获取数据
-- 目标地址: https://finance.sina.com.cn/stock/usstock/sector.shtml

CREATE TABLE IF NOT EXISTS stock_us_spot (
    _ VARCHAR
);


-- 接口: stock_us_hist
-- 描述: 东方财富网-行情-美股-每日行情
-- 目标地址: https://quote.eastmoney.com/us/ENTX.html#fullScreenChart

CREATE TABLE IF NOT EXISTS stock_us_hist (
    日期 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 INTEGER,
    成交额 DOUBLE,
    振幅 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_individual_basic_info_us_xq
-- 描述: 雪球-个股-公司概况-公司简介
-- 目标地址: https://xueqiu.com/snowman/S/NVDA/detail#/GSJJ

CREATE TABLE IF NOT EXISTS stock_individual_basic_info_us_xq (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_us_hist_min_em
-- 描述: 东方财富网-行情首页-美股-每日分时行情
-- 目标地址: https://quote.eastmoney.com/us/ATER.html

CREATE TABLE IF NOT EXISTS stock_us_hist_min_em (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_us_daily
-- 描述: 美股历史行情数据，设定 adjust="qfq" 则返回前复权后的数据，默认 adjust="", 则返回未复权的数据，历史数据按日频率更新
-- 目标地址: http://finance.sina.com.cn/stock/usstock/sector.shtml

CREATE TABLE IF NOT EXISTS stock_us_daily (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: stock_us_pink_spot_em
-- 描述: 美股粉单市场的实时行情数据
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#us_pinksheet

CREATE TABLE IF NOT EXISTS stock_us_pink_spot_em (
    序号 BIGINT,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨收价 DOUBLE,
    总市值 DOUBLE,
    市盈率 DOUBLE,
    代码 VARCHAR
);


-- 接口: stock_us_famous_spot_em
-- 描述: 美股-知名美股的实时行情数据
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#us_wellknown

CREATE TABLE IF NOT EXISTS stock_us_famous_spot_em (
    序号 BIGINT,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨收价 DOUBLE,
    总市值 DOUBLE,
    市盈率 DOUBLE,
    代码 VARCHAR
);


-- 接口: stock_hk_spot_em
-- 描述: 所有港股的实时行情数据; 该数据有 15 分钟延时
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#hk_stocks

CREATE TABLE IF NOT EXISTS stock_hk_spot_em (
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


-- 接口: stock_hk_main_board_spot_em
-- 描述: 港股主板的实时行情数据; 该数据有 15 分钟延时
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#hk_mainboard

CREATE TABLE IF NOT EXISTS stock_hk_main_board_spot_em (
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


-- 接口: stock_hk_spot
-- 描述: 获取所有港股的实时行情数据 15 分钟延时
-- 目标地址: https://vip.stock.finance.sina.com.cn/mkt/#qbgg_hk

CREATE TABLE IF NOT EXISTS stock_hk_spot (
    日期时间 VARCHAR,
    代码 VARCHAR,
    中文名称 VARCHAR,
    英文名称 VARCHAR,
    交易类型 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    昨收 DOUBLE,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    买一 DOUBLE,
    卖一 DOUBLE
);


-- 接口: stock_individual_basic_info_hk_xq
-- 描述: 雪球-个股-公司概况-公司简介
-- 目标地址: https://xueqiu.com/S/00700

CREATE TABLE IF NOT EXISTS stock_individual_basic_info_hk_xq (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_hk_hist_min_em
-- 描述: 东方财富网-行情首页-港股-每日分时行情
-- 目标地址: http://quote.eastmoney.com/hk/00948.html

CREATE TABLE IF NOT EXISTS stock_hk_hist_min_em (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_hk_hist
-- 描述: 港股-历史行情数据, 可以选择返回复权后数据, 更新频率为日频
-- 目标地址: https://quote.eastmoney.com/hk/08367.html

CREATE TABLE IF NOT EXISTS stock_hk_hist (
    日期 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    振幅 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_hk_daily
-- 描述: 港股-历史行情数据, 可以选择返回复权后数据,更新频率为日频
-- 目标地址: http://stock.finance.sina.com.cn/hkstock/quotes/01336.html(个例)

CREATE TABLE IF NOT EXISTS stock_hk_daily (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: stock_hk_famous_spot_em
-- 描述: 东方财富网-行情中心-港股市场-知名港股实时行情数据
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#hk_wellknown

CREATE TABLE IF NOT EXISTS stock_hk_famous_spot_em (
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


-- 接口: stock_hk_security_profile_em
-- 描述: 东方财富-港股-证券资料
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/pages/home/index.html?code=03900&type=web&color=w#/CompanyProfile

CREATE TABLE IF NOT EXISTS stock_hk_security_profile_em (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    上市日期 VARCHAR,
    证券类型 VARCHAR,
    发行价 DOUBLE,
    发行量_股_ BIGINT,
    每手股数 BIGINT,
    每股面值 VARCHAR,
    交易所 VARCHAR,
    板块 VARCHAR,
    年结日 VARCHAR,
    ISIN_国际证券识别编码_ VARCHAR,
    是否沪港通标的 VARCHAR
);


-- 接口: stock_hk_company_profile_em
-- 描述: 东方财富-港股-公司资料
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/pages/home/index.html?code=03900&type=web&color=w#/CompanyProfile

CREATE TABLE IF NOT EXISTS stock_hk_company_profile_em (
    公司名称 VARCHAR,
    英文名称 VARCHAR,
    注册地 VARCHAR,
    公司成立日期 VARCHAR,
    所属行业 VARCHAR,
    董事长 VARCHAR,
    公司秘书 VARCHAR,
    员工人数 BIGINT,
    办公地址 VARCHAR,
    公司网址 VARCHAR,
    E_MAIL VARCHAR,
    年结日 VARCHAR,
    联系电话 VARCHAR,
    核数师 VARCHAR,
    传真 VARCHAR,
    公司介绍 VARCHAR
);


-- 接口: stock_hk_financial_indicator_em
-- 描述: 东方财富-港股-核心必读-最新指标
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/pages/home/index.html?code=03900&type=web&color=w#/CoreReading

CREATE TABLE IF NOT EXISTS stock_hk_financial_indicator_em (
    基本每股收益_元_ VARCHAR,
    每股净资产_元_ VARCHAR,
    法定股本_股_ VARCHAR,
    每手股 VARCHAR,
    每股股息TTM_港元_ VARCHAR,
    派息比率___ VARCHAR,
    已发行股本_股_ VARCHAR,
    已发行股本_H股_股_ BIGINT,
    每股经营现金流_元_ VARCHAR,
    股息率TTM___ VARCHAR,
    总市值_港元_ VARCHAR,
    港股市值_港元_ VARCHAR,
    营业总收入 VARCHAR,
    营业总收入滚动环比增长___ VARCHAR,
    销售净利率___ VARCHAR,
    净利润 VARCHAR,
    净利润滚动环比增长___ VARCHAR,
    股东权益回报率___ VARCHAR,
    市盈率 VARCHAR,
    市净率 VARCHAR,
    总资产回报率___ VARCHAR
);


-- 接口: stock_hk_dividend_payout_em
-- 描述: 东方财富-港股-核心必读-分红派息
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/pages/home/index.html?code=03900&type=web&color=w#/CoreReading

CREATE TABLE IF NOT EXISTS stock_hk_dividend_payout_em (
    最新公告日期 VARCHAR,
    财政年度 VARCHAR,
    分红方案 VARCHAR,
    分配类型 VARCHAR,
    除净日 VARCHAR,
    截至过户日 VARCHAR,
    发放日 VARCHAR
);


-- 接口: stock_hk_growth_comparison_em
-- 描述: 东方财富-港股-行业对比-成长性对比
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/pages/home/index.html?code=03900&type=web&color=w#/IndustryComparison

CREATE TABLE IF NOT EXISTS stock_hk_growth_comparison_em (
    代码 VARCHAR,
    简称 VARCHAR,
    基本每股收益同比增长率 DOUBLE,
    基本每股收益同比增长率排名 BIGINT,
    营业收入同比增长率 DOUBLE,
    营业收入同比增长率排名 BIGINT,
    营业利润率同比增长率 DOUBLE,
    营业利润率同比增长率排名 BIGINT,
    基本每股收总资产同比增长率益同比增长率 DOUBLE,
    总资产同比增长率排名 BIGINT
);


-- 接口: stock_hk_valuation_comparison_em
-- 描述: 东方财富-港股-行业对比-估值对比
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/pages/home/index.html?code=03900&type=web&color=w#/IndustryComparison

CREATE TABLE IF NOT EXISTS stock_hk_valuation_comparison_em (
    代码 VARCHAR,
    简称 VARCHAR,
    市盈率_TTM DOUBLE,
    市盈率_TTM排名 BIGINT,
    市盈率_LYR DOUBLE,
    市盈率_LYR排名 BIGINT,
    市净率_MRQ DOUBLE,
    市净率_MRQ排名 BIGINT,
    市净率_LYR DOUBLE,
    市净率_LYR排名 BIGINT,
    市销率_TTM DOUBLE,
    市销率_TTM排名 BIGINT,
    市销率_LYR DOUBLE,
    市销率_LYR排名 BIGINT,
    市现率_TTM DOUBLE,
    市现率_TTM排名 BIGINT,
    市现率_LYR DOUBLE,
    市现率_LYR排名 BIGINT
);


-- 接口: stock_hk_scale_comparison_em
-- 描述: 东方财富-港股-行业对比-规模对比
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/pages/home/index.html?code=03900&type=web&color=w#/IndustryComparison

CREATE TABLE IF NOT EXISTS stock_hk_scale_comparison_em (
    代码 VARCHAR,
    简称 VARCHAR,
    总市值 DOUBLE,
    总市值排名 BIGINT,
    流通市值 DOUBLE,
    流通市值排名 BIGINT,
    营业总收入 BIGINT,
    营业总收入排名 BIGINT,
    净利润 BIGINT,
    净利润排名 BIGINT
);


-- 接口: stock_jgdy_tj_em
-- 描述: 东方财富网-数据中心-特色数据-机构调研-机构调研统计
-- 目标地址: http://data.eastmoney.com/jgdy/tj.html

CREATE TABLE IF NOT EXISTS stock_jgdy_tj_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    接待机构数量 BIGINT,
    接待方式 VARCHAR,
    接待人员 VARCHAR,
    接待地点 VARCHAR,
    接待日期 VARCHAR,
    公告日期 VARCHAR
);


-- 接口: stock_jgdy_detail_em
-- 描述: 东方财富网-数据中心-特色数据-机构调研-机构调研详细
-- 目标地址: http://data.eastmoney.com/jgdy/xx.html

CREATE TABLE IF NOT EXISTS stock_jgdy_detail_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    调研机构 VARCHAR,
    机构类型 VARCHAR,
    调研人员 VARCHAR,
    接待方式 VARCHAR,
    接待人员 VARCHAR,
    接待地点 VARCHAR,
    调研日期 VARCHAR,
    公告日期 VARCHAR
);


-- 接口: stock_zyjs_ths
-- 描述: 同花顺-主营介绍
-- 目标地址: https://basic.10jqka.com.cn/new/000066/operate.html

CREATE TABLE IF NOT EXISTS stock_zyjs_ths (
    股票代码 VARCHAR,
    主营业务 VARCHAR,
    产品类型 VARCHAR,
    产品名称 VARCHAR,
    经营范围 VARCHAR
);


-- 接口: stock_zygc_em
-- 描述: 东方财富网-个股-主营构成
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/BusinessAnalysis/Index?type=web&code=SH688041#

CREATE TABLE IF NOT EXISTS stock_zygc_em (
    股票代码 VARCHAR,
    报告日期 VARCHAR,
    分类类型 VARCHAR,
    主营构成 BIGINT,
    主营收入 DOUBLE,
    收入比例 DOUBLE,
    主营成本 DOUBLE,
    成本比例 DOUBLE,
    主营利润 DOUBLE,
    利润比例 DOUBLE,
    毛利率 DOUBLE
);


-- 接口: stock_gpzy_profile_em
-- 描述: 东方财富网-数据中心-特色数据-股权质押-股权质押市场概况
-- 目标地址: https://data.eastmoney.com/gpzy/marketProfile.aspx

CREATE TABLE IF NOT EXISTS stock_gpzy_profile_em (
    交易日期 VARCHAR,
    A股质押总比例 DOUBLE,
    质押公司数量 DOUBLE,
    质押笔数 DOUBLE,
    质押总股数 DOUBLE,
    质押总市值 DOUBLE,
    沪深300指数 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: stock_gpzy_pledge_ratio_em
-- 描述: 东方财富网-数据中心-特色数据-股权质押-上市公司质押比例
-- 目标地址: https://data.eastmoney.com/gpzy/pledgeRatio.aspx

CREATE TABLE IF NOT EXISTS stock_gpzy_pledge_ratio_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    交易日期 VARCHAR,
    所属行业 VARCHAR,
    质押比例 DOUBLE,
    质押股数 DOUBLE,
    质押市值 DOUBLE,
    质押笔数 DOUBLE,
    无限售股质押数 DOUBLE,
    限售股质押数 DOUBLE,
    近一年涨跌幅 DOUBLE,
    所属行业代码 VARCHAR
);


-- 接口: stock_gpzy_pledge_ratio_detail_em
-- 描述: 东方财富网-数据中心-特色数据-股权质押-重要股东股权质押明细
-- 目标地址: https://data.eastmoney.com/gpzy/pledgeDetail.aspx

CREATE TABLE IF NOT EXISTS stock_gpzy_pledge_ratio_detail_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    股东名称 VARCHAR,
    质押股份数量 DOUBLE,
    占所持股份比例 DOUBLE,
    占总股本比例 DOUBLE,
    质押机构 VARCHAR,
    最新价 DOUBLE,
    质押日收盘价 DOUBLE,
    预估平仓线 DOUBLE,
    公告日期 VARCHAR,
    质押开始日期 VARCHAR
);


-- 接口: stock_gpzy_distribute_statistics_company_em
-- 描述: 东方财富网-数据中心-特色数据-股权质押-质押机构分布统计-证券公司
-- 目标地址: https://data.eastmoney.com/gpzy/distributeStatistics.aspx

CREATE TABLE IF NOT EXISTS stock_gpzy_distribute_statistics_company_em (
    序号 BIGINT,
    质押机构 VARCHAR,
    质押公司数量 BIGINT,
    质押笔数 BIGINT,
    质押数量 DOUBLE,
    未达预警线比例 DOUBLE,
    达到预警线未达平仓线比例 DOUBLE,
    达到平仓线比例 DOUBLE
);


-- 接口: stock_gpzy_distribute_statistics_bank_em
-- 描述: 东方财富网-数据中心-特色数据-股权质押-质押机构分布统计-银行
-- 目标地址: https://data.eastmoney.com/gpzy/distributeStatistics.aspx

CREATE TABLE IF NOT EXISTS stock_gpzy_distribute_statistics_bank_em (
    序号 BIGINT,
    质押机构 VARCHAR,
    质押公司数量 BIGINT,
    质押笔数 BIGINT,
    质押数量 DOUBLE,
    未达预警线比例 DOUBLE,
    达到预警线未达平仓线比例 DOUBLE,
    达到平仓线比例 DOUBLE
);


-- 接口: stock_gpzy_industry_data_em
-- 描述: 东方财富网-数据中心-特色数据-股权质押-上市公司质押比例-行业数据
-- 目标地址: https://data.eastmoney.com/gpzy/industryData.aspx

CREATE TABLE IF NOT EXISTS stock_gpzy_industry_data_em (
    行业 VARCHAR,
    平均质押比例 DOUBLE,
    公司家数 DOUBLE,
    质押总笔数 DOUBLE,
    质押总股本 DOUBLE,
    最新质押市值 DOUBLE,
    统计时间 VARCHAR
);


-- 接口: stock_sy_profile_em
-- 描述: 东方财富网-数据中心-特色数据-商誉-A股商誉市场概况
-- 目标地址: https://data.eastmoney.com/sy/scgk.html

CREATE TABLE IF NOT EXISTS stock_sy_profile_em (
    报告期 VARCHAR,
    商誉 DOUBLE,
    商誉减值 DOUBLE,
    净资产 DOUBLE,
    商誉占净资产比例 DOUBLE,
    商誉减值占净资产比例 DOUBLE,
    净利润规模 DOUBLE,
    商誉减值占净利润比例 DOUBLE
);


-- 接口: stock_sy_yq_em
-- 描述: 东方财富网-数据中心-特色数据-商誉-商誉减值预期明细
-- 目标地址: https://data.eastmoney.com/sy/yqlist.html

CREATE TABLE IF NOT EXISTS stock_sy_yq_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    业绩变动原因 VARCHAR,
    最新商誉报告期 VARCHAR,
    最新一期商誉 DOUBLE,
    上年商誉 DOUBLE,
    预计净利润_下限 BIGINT,
    预计净利润_上限 BIGINT,
    业绩变动幅度_下限 DOUBLE,
    业绩变动幅度_上限 DOUBLE,
    上年度同期净利润 DOUBLE,
    公告日期 VARCHAR,
    交易市场 VARCHAR
);


-- 接口: stock_sy_jz_em
-- 描述: 东方财富网-数据中心-特色数据-商誉-个股商誉减值明细
-- 目标地址: https://data.eastmoney.com/sy/jzlist.html

CREATE TABLE IF NOT EXISTS stock_sy_jz_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    商誉 DOUBLE,
    商誉减值 DOUBLE,
    商誉减值占净资产比例 DOUBLE,
    净利润 DOUBLE,
    商誉减值占净利润比例 DOUBLE,
    公告日期 VARCHAR,
    交易市场 VARCHAR
);


-- 接口: stock_sy_em
-- 描述: 东方财富网-数据中心-特色数据-商誉-个股商誉明细
-- 目标地址: https://data.eastmoney.com/sy/list.html

CREATE TABLE IF NOT EXISTS stock_sy_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    商誉 DOUBLE,
    商誉占净资产比例 DOUBLE,
    净利润 DOUBLE,
    净利润同比 DOUBLE,
    上年商誉 DOUBLE,
    公告日期 VARCHAR,
    交易市场 VARCHAR
);


-- 接口: stock_sy_hy_em
-- 描述: 东方财富网-数据中心-特色数据-商誉-行业商誉
-- 目标地址: https://data.eastmoney.com/sy/hylist.html

CREATE TABLE IF NOT EXISTS stock_sy_hy_em (
    行业名称 VARCHAR,
    公司家数 BIGINT,
    商誉规模 DOUBLE,
    净资产 DOUBLE,
    商誉规模占净资产规模比例 DOUBLE,
    净利润规模 DOUBLE
);


-- 接口: stock_account_statistics_em
-- 描述: 东方财富网-数据中心-特色数据-股票账户统计
-- 目标地址: https://data.eastmoney.com/cjsj/gpkhsj.html

CREATE TABLE IF NOT EXISTS stock_account_statistics_em (
    数据日期 VARCHAR,
    新增投资者_数量 DOUBLE,
    新增投资者_环比 DOUBLE,
    新增投资者_同比 DOUBLE,
    期末投资者_总量 DOUBLE,
    期末投资者_A股账户 DOUBLE,
    期末投资者_B股账户 DOUBLE,
    沪深总市值 DOUBLE,
    沪深户均市值 DOUBLE,
    上证指数_收盘 DOUBLE,
    上证指数_涨跌幅 DOUBLE
);


-- 接口: stock_analyst_rank_em
-- 描述: 东方财富网-数据中心-研究报告-东方财富分析师指数
-- 目标地址: https://data.eastmoney.com/invest/invest/list.html

CREATE TABLE IF NOT EXISTS stock_analyst_rank_em (
    序号 BIGINT,
    分析师名称 VARCHAR,
    分析师单位 VARCHAR,
    年度指数 DOUBLE,
    xxxx年收益率 DOUBLE,
    col_3个月收益率 DOUBLE,
    col_6个月收益率 DOUBLE,
    col_12个月收益率 DOUBLE,
    成分股个数 BIGINT,
    xxxx最新个股评级_股票名称 VARCHAR,
    xxxx最新个股评级_股票代码 VARCHAR,
    分析师ID VARCHAR,
    行业代码 VARCHAR,
    行业 VARCHAR,
    更新日期 VARCHAR,
    年度 VARCHAR
);


-- 接口: stock_analyst_detail_em
-- 描述: 东方财富网-数据中心-研究报告-东方财富分析师指数-分析师详情
-- 目标地址: https://data.eastmoney.com/invest/invest/11000257131.html

CREATE TABLE IF NOT EXISTS stock_analyst_detail_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    调入日期 VARCHAR,
    最新评级日期 VARCHAR,
    当前评级名称 VARCHAR,
    成交价格_前复权_ DOUBLE,
    最新价格 DOUBLE,
    阶段涨跌幅 DOUBLE
);


-- 接口: stock_comment_em
-- 描述: 东方财富网-数据中心-特色数据-千股千评
-- 目标地址: https://data.eastmoney.com/stockcomment/

CREATE TABLE IF NOT EXISTS stock_comment_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    换手率 DOUBLE,
    市盈率 DOUBLE,
    主力成本 DOUBLE,
    机构参与度 DOUBLE,
    综合得分 DOUBLE,
    上升 BIGINT,
    目前排名 BIGINT,
    关注指数 DOUBLE,
    交易日 DOUBLE
);


-- 接口: stock_comment_detail_zlkp_jgcyd_em
-- 描述: 东方财富网-数据中心-特色数据-千股千评-主力控盘-机构参与度
-- 目标地址: https://data.eastmoney.com/stockcomment/stock/600000.html

CREATE TABLE IF NOT EXISTS stock_comment_detail_zlkp_jgcyd_em (
    交易日 VARCHAR,
    机构参与度 DOUBLE
);


-- 接口: stock_comment_detail_zhpj_lspf_em
-- 描述: 东方财富网-数据中心-特色数据-千股千评-综合评价-历史评分
-- 目标地址: https://data.eastmoney.com/stockcomment/stock/600000.html

CREATE TABLE IF NOT EXISTS stock_comment_detail_zhpj_lspf_em (
    日期 VARCHAR,
    评分 DOUBLE
);


-- 接口: stock_comment_detail_scrd_focus_em
-- 描述: 东方财富网-数据中心-特色数据-千股千评-市场热度-用户关注指数
-- 目标地址: https://data.eastmoney.com/stockcomment/stock/600000.html

CREATE TABLE IF NOT EXISTS stock_comment_detail_scrd_focus_em (
    交易日 VARCHAR,
    用户关注指数 DOUBLE
);


-- 接口: stock_comment_detail_scrd_desire_em
-- 描述: 东方财富网-数据中心-特色数据-千股千评-市场热度-市场参与意愿
-- 目标地址: https://data.eastmoney.com/stockcomment/stock/600000.html

CREATE TABLE IF NOT EXISTS stock_comment_detail_scrd_desire_em (
    交易日期 VARCHAR,
    股票代码 VARCHAR,
    参与意愿 DOUBLE,
    col_5日平均参与意愿 DOUBLE,
    参与意愿变化 DOUBLE,
    col_5日平均变化 DOUBLE
);


-- 接口: stock_hsgt_fund_flow_summary_em
-- 描述: 东方财富网-数据中心-资金流向-沪深港通资金流向
-- 目标地址: https://data.eastmoney.com/hsgt/index.html#lssj

CREATE TABLE IF NOT EXISTS stock_hsgt_fund_flow_summary_em (
    交易日 VARCHAR,
    类型 VARCHAR,
    板块 VARCHAR,
    资金方向 VARCHAR,
    交易状态 BIGINT,
    成交净买额 DOUBLE,
    资金净流入 DOUBLE,
    当日资金余额 DOUBLE,
    上涨数 BIGINT,
    持平数 BIGINT,
    下跌数 BIGINT,
    相关指数 VARCHAR,
    指数涨跌幅 DOUBLE
);


-- 接口: stock_sgt_settlement_exchange_rate_szse
-- 描述: 深港通-港股通业务信息-结算汇率
-- 目标地址: https://www.szse.cn/szhk/hkbussiness/exchangerate/index.html

CREATE TABLE IF NOT EXISTS stock_sgt_settlement_exchange_rate_szse (
    适用日期 VARCHAR,
    买入结算汇兑比率 DOUBLE,
    卖出结算汇兑比率 DOUBLE,
    货币种类 VARCHAR
);


-- 接口: stock_sgt_settlement_exchange_rate_sse
-- 描述: 沪港通-港股通信息披露-结算汇兑
-- 目标地址: http://www.sse.com.cn/services/hkexsc/disclo/ratios

CREATE TABLE IF NOT EXISTS stock_sgt_settlement_exchange_rate_sse (
    适用日期 VARCHAR,
    买入结算汇兑比率 DOUBLE,
    卖出结算汇兑比率 DOUBLE,
    货币种类 VARCHAR
);


-- 接口: stock_sgt_reference_exchange_rate_szse
-- 描述: 深港通-港股通业务信息-参考汇率
-- 目标地址: https://www.szse.cn/szhk/hkbussiness/exchangerate/index.html

CREATE TABLE IF NOT EXISTS stock_sgt_reference_exchange_rate_szse (
    适用日期 VARCHAR,
    参考汇率买入价 DOUBLE,
    参考汇率卖出价 DOUBLE,
    货币种类 VARCHAR
);


-- 接口: stock_sgt_reference_exchange_rate_sse
-- 描述: 沪港通-港股通信息披露-参考汇率
-- 目标地址: http://www.sse.com.cn/services/hkexsc/disclo/ratios/

CREATE TABLE IF NOT EXISTS stock_sgt_reference_exchange_rate_sse (
    适用日期 VARCHAR,
    参考汇率买入价 DOUBLE,
    参考汇率卖出价 DOUBLE,
    货币种类 VARCHAR
);


-- 接口: stock_hk_ggt_components_em
-- 描述: 东方财富网-行情中心-港股市场-港股通成份股
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#hk_components

CREATE TABLE IF NOT EXISTS stock_hk_ggt_components_em (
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


-- 接口: stock_hsgt_fund_min_em
-- 描述: 东方财富-数据中心-沪深港通-市场概括-分时数据
-- 目标地址: https://data.eastmoney.com/hsgt/hsgtDetail/scgk.html

CREATE TABLE IF NOT EXISTS stock_hsgt_fund_min_em (
    日期 VARCHAR,
    时间 VARCHAR,
    沪股通 DOUBLE,
    深股通 DOUBLE,
    北向资金 DOUBLE
);


-- 接口: stock_hsgt_board_rank_em
-- 描述: 东方财富网-数据中心-沪深港通持股-板块排行
-- 目标地址: https://data.eastmoney.com/hsgtcg/bk.html

CREATE TABLE IF NOT EXISTS stock_hsgt_board_rank_em (
    序号 BIGINT,
    名称 VARCHAR,
    最新涨跌幅 DOUBLE,
    北向资金今日持股_股票只数 DOUBLE,
    北向资金今日持股_市值 DOUBLE,
    北向资金今日持股_占板块比 DOUBLE,
    北向资金今日持股_占北向资金比 DOUBLE,
    北向资金今日增持估计_股票只数 DOUBLE,
    北向资金今日增持估计_市值 DOUBLE,
    北向资金今日增持估计_市值增幅 DOUBLE,
    北向资金今日增持估计_占板块比 DOUBLE,
    北向资金今日增持估计_占北向资金比 DOUBLE,
    今日增持最大股_市值 DOUBLE,
    今日增持最大股_占股本比 DOUBLE,
    今日减持最大股_占股本比 DOUBLE,
    今日减持最大股_市值 DOUBLE,
    报告时间 VARCHAR
);


-- 接口: stock_hsgt_hold_stock_em
-- 描述: 东方财富网-数据中心-沪深港通持股-个股排行
-- 目标地址: https://data.eastmoney.com/hsgtcg/list.html

CREATE TABLE IF NOT EXISTS stock_hsgt_hold_stock_em (
    序号 INTEGER,
    代码 VARCHAR,
    名称 VARCHAR,
    今日收盘价 DOUBLE,
    今日涨跌幅 DOUBLE,
    今日持股_股数 DOUBLE,
    今日持股_市值 DOUBLE,
    今日持股_占流通股比 DOUBLE,
    今日持股_占总股本比 DOUBLE,
    增持估计_股数 DOUBLE,
    增持估计_市值 DOUBLE,
    增持估计_市值增幅 VARCHAR,
    增持估计_占流通股比 DOUBLE,
    增持估计_占总股本比 DOUBLE,
    所属板块 VARCHAR,
    日期 VARCHAR
);


-- 接口: stock_hsgt_stock_statistics_em
-- 描述: 东方财富网-数据中心-沪深港通-沪深港通持股-每日个股统计
-- 目标地址: http://data.eastmoney.com/hsgtcg/StockStatistics.aspx

CREATE TABLE IF NOT EXISTS stock_hsgt_stock_statistics_em (
    持股日期 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    当日收盘价 DOUBLE,
    当日涨跌幅 DOUBLE,
    持股数量 DOUBLE,
    持股市值 DOUBLE,
    持股数量占发行股百分比 DOUBLE,
    持股市值变化_1日 DOUBLE,
    持股市值变化_5日 DOUBLE,
    持股市值变化_10日 DOUBLE
);


-- 接口: stock_hsgt_institution_statistics_em
-- 描述: 东方财富网-数据中心-沪深港通-沪深港通持股-机构排行
-- 目标地址: http://data.eastmoney.com/hsgtcg/InstitutionStatistics.aspx

CREATE TABLE IF NOT EXISTS stock_hsgt_institution_statistics_em (
    持股日期 VARCHAR,
    机构名称 VARCHAR,
    持股只数 DOUBLE,
    持股市值 DOUBLE,
    持股市值变化_1日 DOUBLE,
    持股市值变化_5日 DOUBLE,
    持股市值变化_10日 DOUBLE
);


-- 接口: stock_hsgt_sh_hk_spot_em
-- 描述: 东方财富网-行情中心-沪深港通-港股通(沪>港)-股票；按股票代码排序
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#hk_sh_stocks

CREATE TABLE IF NOT EXISTS stock_hsgt_sh_hk_spot_em (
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


-- 接口: stock_hsgt_hist_em
-- 描述: 东方财富网-数据中心-资金流向-沪深港通资金流向-沪深港通历史数据
-- 目标地址: https://data.eastmoney.com/hsgt/index.html

CREATE TABLE IF NOT EXISTS stock_hsgt_hist_em (
    日期 VARCHAR,
    当日成交净买额 DOUBLE,
    买入成交额 DOUBLE,
    卖出成交额 DOUBLE,
    历史累计净买额 DOUBLE,
    当日资金流入 DOUBLE,
    当日余额 DOUBLE,
    持股市值 DOUBLE,
    领涨股 VARCHAR,
    领涨股_涨跌幅 DOUBLE,
    沪深300 DOUBLE,
    沪深300_涨跌幅 DOUBLE,
    领涨股_代码 VARCHAR
);


-- 接口: stock_hsgt_individual_em
-- 描述: 东方财富网-数据中心-沪深港通-沪深港通持股-具体股票
-- 目标地址: https://data.eastmoney.com/hsgt/StockHdDetail/002008.html

CREATE TABLE IF NOT EXISTS stock_hsgt_individual_em (
    持股日期 VARCHAR,
    当日收盘价 DOUBLE,
    当日涨跌幅 DOUBLE,
    持股数量 BIGINT,
    持股市值 DOUBLE,
    持股数量占A股百分比 DOUBLE,
    今日增持股数 DOUBLE,
    今日增持资金 DOUBLE,
    今日持股市值变化 DOUBLE
);


-- 接口: stock_hsgt_individual_detail_em
-- 描述: 东方财富网-数据中心-沪深港通-沪深港通持股-具体股票-个股详情
-- 目标地址: http://data.eastmoney.com/hsgtcg/StockHdStatistics/002008.html(示例)

CREATE TABLE IF NOT EXISTS stock_hsgt_individual_detail_em (
    持股日期 VARCHAR,
    当日收盘价 DOUBLE,
    当日涨跌幅 DOUBLE,
    机构名称 VARCHAR,
    持股数量 BIGINT,
    持股市值 DOUBLE,
    持股数量占A股百分比 DOUBLE,
    持股市值变化_1日 DOUBLE,
    持股市值变化_5日 DOUBLE,
    持股市值变化_10日 DOUBLE
);


-- 接口: stock_tfp_em
-- 描述: 东方财富网-数据中心-特色数据-停复牌信息
-- 目标地址: https://data.eastmoney.com/tfpxx/

CREATE TABLE IF NOT EXISTS stock_tfp_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    停牌时间 VARCHAR,
    停牌截止时间 VARCHAR,
    停牌期限 VARCHAR,
    停牌原因 VARCHAR,
    所属市场 VARCHAR,
    预计复牌时间 VARCHAR
);


-- 接口: news_trade_notify_suspend_baidu
-- 描述: 百度股市通-交易提醒-停复牌
-- 目标地址: https://gushitong.baidu.com/calendar

CREATE TABLE IF NOT EXISTS news_trade_notify_suspend_baidu (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    交易所 VARCHAR,
    停牌时间 VARCHAR,
    复牌时间 VARCHAR,
    停牌事项说明 VARCHAR
);


-- 接口: news_trade_notify_dividend_baidu
-- 描述: 百度股市通-交易提醒-分红派息
-- 目标地址: https://gushitong.baidu.com/calendar

CREATE TABLE IF NOT EXISTS news_trade_notify_dividend_baidu (
    股票代码 VARCHAR,
    除权日 VARCHAR,
    分红 VARCHAR,
    送股 VARCHAR,
    转增 VARCHAR,
    实物 VARCHAR,
    交易所 VARCHAR,
    股票简称 VARCHAR,
    报告期 VARCHAR
);


-- 接口: stock_news_em
-- 描述: 东方财富指定个股的新闻资讯数据
-- 目标地址: https://so.eastmoney.com/news/s?keyword=603777

CREATE TABLE IF NOT EXISTS stock_news_em (
    关键词 VARCHAR,
    新闻标题 VARCHAR,
    新闻内容 VARCHAR,
    发布时间 VARCHAR,
    文章来源 VARCHAR,
    新闻链接 VARCHAR
);


-- 接口: stock_news_main_cx
-- 描述: 财新网-财新数据通-最新
-- 目标地址: https://cxdata.caixin.com/pc/

CREATE TABLE IF NOT EXISTS stock_news_main_cx (
    tag VARCHAR,
    summary VARCHAR,
    url VARCHAR
);


-- 接口: news_report_time_baidu
-- 描述: 百度股市通-财报发行
-- 目标地址: https://gushitong.baidu.com/calendar

CREATE TABLE IF NOT EXISTS news_report_time_baidu (
    股票代码 VARCHAR,
    交易所 VARCHAR,
    股票简称 VARCHAR,
    财报期 VARCHAR
);


-- 接口: stock_dxsyl_em
-- 描述: 东方财富网-数据中心-新股申购-打新收益率
-- 目标地址: https://data.eastmoney.com/xg/xg/dxsyl.html

CREATE TABLE IF NOT EXISTS stock_dxsyl_em (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    发行价 DOUBLE,
    最新价 DOUBLE,
    网上发行中签率 DOUBLE,
    网上有效申购股数 BIGINT,
    网上有效申购户数 BIGINT,
    网上超额认购倍数 DOUBLE,
    网下配售中签率 DOUBLE,
    网下有效申购股数 BIGINT,
    网下有效申购户数 BIGINT,
    网下配售认购倍数 DOUBLE,
    总发行数量 BIGINT,
    开盘溢价 DOUBLE,
    首日涨幅 DOUBLE,
    上市日期 VARCHAR
);


-- 接口: stock_xgsglb_em
-- 描述: 东方财富网-数据中心-新股数据-新股申购-新股申购与中签查询
-- 目标地址: https://data.eastmoney.com/xg/xg/default_2.html

CREATE TABLE IF NOT EXISTS stock_xgsglb_em (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    交易所 VARCHAR,
    板块 VARCHAR,
    申购代码 VARCHAR,
    发行总数 DOUBLE,
    网上发行 BIGINT,
    顶格申购需配市值 DOUBLE,
    申购上限 BIGINT,
    发行价格 DOUBLE,
    最新价 DOUBLE,
    首日收盘价 DOUBLE,
    申购日期 VARCHAR,
    中签号公布日 VARCHAR,
    中签缴款日期 VARCHAR,
    上市日期 VARCHAR,
    发行市盈率 DOUBLE,
    行业市盈率 DOUBLE,
    中签率 DOUBLE,
    询价累计报价倍数 DOUBLE,
    配售对象报价家数 DOUBLE,
    连续一字板数量 VARCHAR,
    涨幅 DOUBLE,
    每中一签获利 DOUBLE
);


-- 接口: stock_yjbb_em
-- 描述: 东方财富-数据中心-年报季报-业绩报表
-- 目标地址: http://data.eastmoney.com/bbsj/202003/yjbb.html

CREATE TABLE IF NOT EXISTS stock_yjbb_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    每股收益 DOUBLE,
    营业总收入_营业总收入 DOUBLE,
    营业总收入_同比增长 DOUBLE,
    营业总收入_季度环比增长 DOUBLE,
    净利润_净利润 DOUBLE,
    净利润_同比增长 DOUBLE,
    净利润_季度环比增长 DOUBLE,
    每股净资产 DOUBLE,
    净资产收益率 DOUBLE,
    每股经营现金流量 DOUBLE,
    销售毛利率 DOUBLE,
    所处行业 VARCHAR,
    最新公告日期 VARCHAR
);


-- 接口: stock_yjkb_em
-- 描述: 东方财富-数据中心-年报季报-业绩快报
-- 目标地址: https://data.eastmoney.com/bbsj/202003/yjkb.html

CREATE TABLE IF NOT EXISTS stock_yjkb_em (
    序号 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    每股收益 VARCHAR,
    营业收入_营业收入 VARCHAR,
    营业收入_去年同期 VARCHAR,
    营业收入_同比增长 VARCHAR,
    营业收入_季度环比增长 VARCHAR,
    净利润_净利润 VARCHAR,
    净利润_去年同期 VARCHAR,
    净利润_同比增长 VARCHAR,
    净利润_季度环比增长 VARCHAR,
    每股净资产 VARCHAR,
    净资产收益率 VARCHAR,
    所处行业 VARCHAR,
    公告日期 VARCHAR,
    市场板块 VARCHAR,
    证券类型 VARCHAR
);


-- 接口: stock_yjyg_em
-- 描述: 东方财富-数据中心-年报季报-业绩预告
-- 目标地址: https://data.eastmoney.com/bbsj/202003/yjyg.html

CREATE TABLE IF NOT EXISTS stock_yjyg_em (
    序号 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    预测指标 DOUBLE,
    业绩变动 DOUBLE,
    预测数值 DOUBLE,
    业绩变动幅度 DOUBLE,
    业绩变动原因 DOUBLE,
    预告类型 DOUBLE,
    上年同期值 DOUBLE,
    公告日期 DOUBLE
);


-- 接口: stock_yysj_em
-- 描述: 东方财富-数据中心-年报季报-预约披露时间
-- 目标地址: https://data.eastmoney.com/bbsj/202003/yysj.html

CREATE TABLE IF NOT EXISTS stock_yysj_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    首次预约时间 VARCHAR,
    一次变更日期 VARCHAR,
    二次变更日期 VARCHAR,
    三次变更日期 VARCHAR,
    实际披露时间 VARCHAR
);


-- 接口: stock_report_disclosure
-- 描述: 巨潮资讯-数据-预约披露的数据
-- 目标地址: http://www.cninfo.com.cn/new/commonUrl?url=data/yypl

CREATE TABLE IF NOT EXISTS stock_report_disclosure (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    首次预约 VARCHAR,
    初次变更 VARCHAR,
    二次变更 VARCHAR,
    三次变更 VARCHAR,
    实际披露 VARCHAR
);


-- 接口: stock_zh_a_disclosure_report_cninfo
-- 描述: 巨潮资讯-首页-公告查询-信息披露公告-沪深京
-- 目标地址: http://www.cninfo.com.cn/new/commonUrl/pageOfSearch?url=disclosure/list/search

CREATE TABLE IF NOT EXISTS stock_zh_a_disclosure_report_cninfo (
    代码 VARCHAR,
    简称 VARCHAR,
    公告标题 VARCHAR,
    公告时间 VARCHAR,
    公告链接 VARCHAR
);


-- 接口: stock_zh_a_disclosure_relation_cninfo
-- 描述: 巨潮资讯-首页-公告查询-信息披露调研-沪深京
-- 目标地址: http://www.cninfo.com.cn/new/commonUrl/pageOfSearch?url=disclosure/list/search

CREATE TABLE IF NOT EXISTS stock_zh_a_disclosure_relation_cninfo (
    代码 VARCHAR,
    简称 VARCHAR,
    公告标题 VARCHAR,
    公告时间 VARCHAR,
    公告链接 VARCHAR
);


-- 接口: stock_industry_category_cninfo
-- 描述: 巨潮资讯-数据-行业分类数据
-- 目标地址: https://webapi.cninfo.com.cn/#/apiDoc

CREATE TABLE IF NOT EXISTS stock_industry_category_cninfo (
    类目编码 VARCHAR,
    类目名称 VARCHAR,
    终止日期 VARCHAR,
    行业类型 VARCHAR,
    行业类型编码 VARCHAR,
    类目名称英文 VARCHAR,
    父类编码 VARCHAR,
    分级 INTEGER
);


-- 接口: stock_industry_change_cninfo
-- 描述: 巨潮资讯-数据-上市公司行业归属的变动情况
-- 目标地址: http://webapi.cninfo.com.cn/#/apiDoc

CREATE TABLE IF NOT EXISTS stock_industry_change_cninfo (
    新证券简称 VARCHAR,
    行业中类 VARCHAR,
    行业大类 VARCHAR,
    行业次类 VARCHAR,
    行业门类 VARCHAR,
    机构名称 VARCHAR,
    行业编码 VARCHAR,
    分类标准 VARCHAR,
    分类标准编码 VARCHAR,
    证券代码 VARCHAR,
    变更日期 VARCHAR
);


-- 接口: stock_share_change_cninfo
-- 描述: 巨潮资讯-数据-公司股本变动
-- 目标地址: https://webapi.cninfo.com.cn/#/apiDoc

CREATE TABLE IF NOT EXISTS stock_share_change_cninfo (
    证券简称 VARCHAR,
    机构名称 VARCHAR,
    境外法人持股 DOUBLE,
    证券投资基金持股 DOUBLE,
    国家持股_受限 DOUBLE,
    国有法人持股 DOUBLE,
    配售法人股 DOUBLE,
    发起人股份 DOUBLE,
    未流通股份 DOUBLE,
    其中_境外自然人持股 DOUBLE,
    其他流通受限股份 DOUBLE,
    其他流通股 DOUBLE,
    外资持股_受限 DOUBLE,
    内部职工股 DOUBLE,
    境外上市外资股_H股 DOUBLE,
    其中_境内法人持股 DOUBLE,
    自然人持股 DOUBLE,
    人民币普通股 DOUBLE,
    国有法人持股_受限 DOUBLE,
    一般法人持股 DOUBLE,
    控股股东_实际控制人 DOUBLE,
    其中_限售H股 DOUBLE,
    变动原因 VARCHAR,
    公告日期 VARCHAR,
    境内法人持股 DOUBLE,
    证券代码 VARCHAR,
    变动日期 VARCHAR,
    战略投资者持股 DOUBLE,
    国家持股 DOUBLE,
    其中_限售B股 DOUBLE,
    其他未流通股 DOUBLE,
    流通受限股份 DOUBLE,
    优先股 DOUBLE,
    高管股 DOUBLE,
    总股本 DOUBLE,
    其中_限售高管股 DOUBLE,
    转配股 DOUBLE,
    境内上市外资股_B股 DOUBLE,
    其中_境外法人持股 DOUBLE,
    募集法人股 DOUBLE,
    已流通股份 DOUBLE,
    其中_境内自然人持股 DOUBLE,
    其他内资持股_受限 DOUBLE,
    变动原因编码 VARCHAR
);


-- 接口: stock_allotment_cninfo
-- 描述: 巨潮资讯-个股-配股实施方案
-- 目标地址: http://webapi.cninfo.com.cn/#/dataBrowse

CREATE TABLE IF NOT EXISTS stock_allotment_cninfo (
    记录标识 BIGINT,
    证券简称 VARCHAR,
    停牌起始日 VARCHAR,
    上市公告日期 VARCHAR,
    配股缴款起始日 VARCHAR,
    可转配股数量 DOUBLE,
    停牌截止日 VARCHAR,
    实际配股数量 DOUBLE,
    配股价格 DOUBLE,
    配股比例 DOUBLE,
    配股前总股本 DOUBLE,
    每股配权转让费_元_ DOUBLE,
    法人股实配数量 DOUBLE,
    实际募资净额 DOUBLE,
    大股东认购方式 VARCHAR,
    其他配售简称 VARCHAR,
    发行方式 VARCHAR,
    配股失败_退还申购款日期 VARCHAR,
    除权基准日 VARCHAR,
    预计发行费用 DOUBLE,
    配股发行结果公告日 VARCHAR,
    证券代码 VARCHAR,
    配股权证交易截止日 VARCHAR,
    其他股份实配数量 DOUBLE,
    国家股实配数量 DOUBLE,
    委托单位 VARCHAR,
    公众获转配数量 DOUBLE,
    其他配售代码 VARCHAR,
    配售对象 VARCHAR,
    配股权证交易起始日 VARCHAR,
    资金到账日 VARCHAR,
    机构名称 VARCHAR,
    股权登记日 VARCHAR,
    实际募资总额 DOUBLE,
    预计募集资金 DOUBLE,
    大股东认购数量 DOUBLE,
    公众股实配数量 DOUBLE,
    转配股实配数量 DOUBLE,
    承销费用 DOUBLE,
    法人获转配数量 DOUBLE,
    配股后流通股本 DOUBLE,
    股票类别 VARCHAR,
    公众配售简称 VARCHAR,
    发行方式编码 VARCHAR,
    承销方式 VARCHAR,
    公告日期 VARCHAR,
    配股上市日 VARCHAR,
    配股缴款截止日 VARCHAR,
    承销余额_股_ DOUBLE,
    预计配股数量 DOUBLE,
    配股后总股本 DOUBLE,
    职工股实配数量 DOUBLE,
    承销方式编码 VARCHAR,
    发行费用总额 DOUBLE,
    配股前流通股本 DOUBLE,
    股票类别编码 VARCHAR,
    公众配售代码 VARCHAR
);


-- 接口: stock_profile_cninfo
-- 描述: 巨潮资讯-个股-公司概况
-- 目标地址: http://webapi.cninfo.com.cn/#/company

CREATE TABLE IF NOT EXISTS stock_profile_cninfo (
    公司名称 VARCHAR,
    英文名称 VARCHAR,
    曾用简称 VARCHAR,
    A股代码 VARCHAR,
    A股简称 VARCHAR,
    B股代码 VARCHAR,
    B股简称 VARCHAR,
    H股代码 VARCHAR,
    H股简称 VARCHAR,
    入选指数 VARCHAR,
    所属市场 VARCHAR,
    所属行业 VARCHAR,
    法人代表 VARCHAR,
    注册资金 VARCHAR,
    成立日期 VARCHAR,
    上市日期 VARCHAR,
    官方网站 VARCHAR,
    电子邮箱 VARCHAR,
    联系电话 VARCHAR,
    传真 VARCHAR,
    注册地址 VARCHAR,
    办公地址 VARCHAR,
    邮政编码 VARCHAR,
    主营业务 VARCHAR,
    经营范围 VARCHAR,
    机构简介 VARCHAR
);


-- 接口: stock_ipo_summary_cninfo
-- 描述: 巨潮资讯-个股-上市相关
-- 目标地址: https://webapi.cninfo.com.cn/#/company

CREATE TABLE IF NOT EXISTS stock_ipo_summary_cninfo (
    股票代码 VARCHAR,
    招股公告日期 VARCHAR,
    中签率公告日 VARCHAR,
    每股面值 DOUBLE,
    总发行数量 DOUBLE,
    发行前每股净资产 DOUBLE,
    摊薄发行市盈率 DOUBLE,
    募集资金净额 DOUBLE,
    上网发行日期 VARCHAR,
    上市日期 VARCHAR,
    发行价格 DOUBLE,
    发行费用总额 DOUBLE,
    发行后每股净资产 DOUBLE,
    上网发行中签率 DOUBLE,
    主承销商 DOUBLE
);


-- 接口: stock_zcfz_em
-- 描述: 东方财富-数据中心-年报季报-业绩快报-资产负债表
-- 目标地址: https://data.eastmoney.com/bbsj/202003/zcfz.html

CREATE TABLE IF NOT EXISTS stock_zcfz_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    资产_货币资金 DOUBLE,
    资产_应收账款 DOUBLE,
    资产_存货 DOUBLE,
    资产_总资产 DOUBLE,
    资产_总资产同比 DOUBLE,
    负债_应付账款 DOUBLE,
    负债_总负债 DOUBLE,
    负债_预收账款 DOUBLE,
    负债_总负债同比 DOUBLE,
    资产负债率 DOUBLE,
    股东权益合计 DOUBLE,
    公告日期 VARCHAR
);


-- 接口: stock_zcfz_bj_em
-- 描述: 东方财富-数据中心-年报季报-业绩快报-资产负债表
-- 目标地址: https://data.eastmoney.com/bbsj/202003/zcfz.html

CREATE TABLE IF NOT EXISTS stock_zcfz_bj_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    资产_货币资金 DOUBLE,
    资产_应收账款 DOUBLE,
    资产_存货 DOUBLE,
    资产_总资产 DOUBLE,
    资产_总资产同比 DOUBLE,
    负债_应付账款 DOUBLE,
    负债_总负债 DOUBLE,
    负债_预收账款 DOUBLE,
    负债_总负债同比 DOUBLE,
    资产负债率 DOUBLE,
    股东权益合计 DOUBLE,
    公告日期 VARCHAR
);


-- 接口: stock_lrb_em
-- 描述: 东方财富-数据中心-年报季报-业绩快报-利润表
-- 目标地址: http://data.eastmoney.com/bbsj/202003/lrb.html

CREATE TABLE IF NOT EXISTS stock_lrb_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    净利润 DOUBLE,
    净利润同比 DOUBLE,
    营业总收入 DOUBLE,
    营业总收入同比 DOUBLE,
    营业总支出_营业支出 DOUBLE,
    营业总支出_销售费用 DOUBLE,
    营业总支出_管理费用 DOUBLE,
    营业总支出_财务费用 DOUBLE,
    营业总支出_营业总支出 DOUBLE,
    营业利润 DOUBLE,
    利润总额 DOUBLE,
    公告日期 VARCHAR
);


-- 接口: stock_xjll_em
-- 描述: 东方财富-数据中心-年报季报-业绩快报-现金流量表
-- 目标地址: http://data.eastmoney.com/bbsj/202003/xjll.html

CREATE TABLE IF NOT EXISTS stock_xjll_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    净现金流_净现金流 DOUBLE,
    净现金流_同比增长 DOUBLE,
    经营性现金流_现金流量净额 DOUBLE,
    经营性现金流_净现金流占比 DOUBLE,
    投资性现金流_现金流量净额 DOUBLE,
    投资性现金流_净现金流占比 DOUBLE,
    融资性现金流_现金流量净额 DOUBLE,
    融资性现金流_净现金流占比 DOUBLE,
    公告日期 VARCHAR
);


-- 接口: stock_ggcg_em
-- 描述: 东方财富网-数据中心-特色数据-高管持股
-- 目标地址: http://data.eastmoney.com/executive/gdzjc.html

CREATE TABLE IF NOT EXISTS stock_ggcg_em (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    股东名称 VARCHAR,
    持股变动信息_增减 DOUBLE,
    持股变动信息_变动数量 DOUBLE,
    持股变动信息_占总股本比例 DOUBLE,
    持股变动信息_占流通股比例 DOUBLE,
    变动后持股情况_持股总数 DOUBLE,
    变动后持股情况_占总股本比例 DOUBLE,
    变动后持股情况_持流通股数 DOUBLE,
    变动后持股情况_占流通股比例 DOUBLE,
    变动开始日 VARCHAR,
    变动截止日 VARCHAR,
    公告日 VARCHAR
);


-- 接口: stock_fhps_em
-- 描述: 东方财富-数据中心-年报季报-分红配送
-- 目标地址: https://data.eastmoney.com/yjfp/

CREATE TABLE IF NOT EXISTS stock_fhps_em (
    代码 VARCHAR,
    名称 VARCHAR,
    送转股份_送转总比例 DOUBLE,
    送转股份_送转比例 DOUBLE,
    送转股份_转股比例 DOUBLE,
    现金分红_现金分红比例 DOUBLE,
    现金分红_股息率 DOUBLE,
    每股收益 DOUBLE,
    每股净资产 DOUBLE,
    每股公积金 DOUBLE,
    每股未分配利润 DOUBLE,
    净利润同比增长 DOUBLE,
    总股本 BIGINT,
    预案公告日 VARCHAR,
    股权登记日 VARCHAR,
    除权除息日 VARCHAR,
    方案进度 VARCHAR,
    最新公告日期 VARCHAR
);


-- 接口: stock_fhps_detail_em
-- 描述: 东方财富网-数据中心-分红送配-分红送配详情
-- 目标地址: https://data.eastmoney.com/yjfp/detail/300073.html

CREATE TABLE IF NOT EXISTS stock_fhps_detail_em (
    报告期 VARCHAR,
    业绩披露日期 VARCHAR,
    送转股份_送转总比例 DOUBLE,
    送转股份_送股比例 DOUBLE,
    送转股份_转股比例 DOUBLE,
    现金分红_现金分红比例 DOUBLE,
    现金分红_现金分红比例描述 VARCHAR,
    现金分红_股息率 DOUBLE,
    每股收益 DOUBLE,
    每股净资产 DOUBLE,
    每股公积金 DOUBLE,
    每股未分配利润 DOUBLE,
    净利润同比增长 DOUBLE,
    总股本 BIGINT,
    预案公告日 VARCHAR,
    股权登记日 VARCHAR,
    除权除息日 VARCHAR,
    方案进度 VARCHAR,
    最新公告日期 VARCHAR
);


-- 接口: stock_fhps_detail_ths
-- 描述: 同花顺-分红情况
-- 目标地址: https://basic.10jqka.com.cn/new/603444/bonus.html

CREATE TABLE IF NOT EXISTS stock_fhps_detail_ths (
    报告期 VARCHAR,
    董事会日期 VARCHAR,
    股东大会预案公告日期 VARCHAR,
    实施公告日 VARCHAR,
    分红方案说明 VARCHAR,
    A股股权登记日 VARCHAR,
    A股除权除息日 VARCHAR,
    分红总额 VARCHAR,
    方案进度 VARCHAR,
    股利支付率 VARCHAR,
    税前分红率 VARCHAR
);


-- 接口: stock_hk_fhpx_detail_ths
-- 描述: 同花顺-港股-分红派息
-- 目标地址: https://stockpage.10jqka.com.cn/HK0700/bonus/

CREATE TABLE IF NOT EXISTS stock_hk_fhpx_detail_ths (
    公告日期 VARCHAR,
    方案 VARCHAR,
    除净日 VARCHAR,
    派息日 VARCHAR,
    过户日期起止日_起始 VARCHAR,
    过户日期起止日_截止 VARCHAR,
    类型 VARCHAR,
    进度 VARCHAR,
    以股代息 VARCHAR
);


-- 接口: stock_fund_flow_individual
-- 描述: 同花顺-数据中心-资金流向-个股资金流
-- 目标地址: https://data.10jqka.com.cn/funds/ggzjl/#refCountId=data_55f13c2c_254

CREATE TABLE IF NOT EXISTS stock_fund_flow_individual (
    序号 INTEGER,
    股票代码 BIGINT,
    股票简称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 VARCHAR,
    换手率 VARCHAR,
    流入资金 VARCHAR,
    流出资金 VARCHAR,
    净额 VARCHAR,
    成交额 VARCHAR
);


-- 接口: stock_fund_flow_concept
-- 描述: 同花顺-数据中心-资金流向-概念资金流
-- 目标地址: https://data.10jqka.com.cn/funds/gnzjl/#refCountId=data_55f13c2c_254

CREATE TABLE IF NOT EXISTS stock_fund_flow_concept (
    序号 INTEGER,
    行业 VARCHAR,
    行业指数 DOUBLE,
    行业_涨跌幅 DOUBLE,
    流入资金 DOUBLE,
    流出资金 DOUBLE,
    净额 DOUBLE,
    公司家数 DOUBLE,
    领涨股 VARCHAR,
    领涨股_涨跌幅 DOUBLE,
    当前价 DOUBLE
);


-- 接口: stock_fund_flow_industry
-- 描述: 同花顺-数据中心-资金流向-行业资金流
-- 目标地址: http://data.10jqka.com.cn/funds/hyzjl/#refCountId=data_55f13c2c_254

CREATE TABLE IF NOT EXISTS stock_fund_flow_industry (
    序号 INTEGER,
    行业 VARCHAR,
    行业指数 DOUBLE,
    行业_涨跌幅 VARCHAR,
    流入资金 DOUBLE,
    流出资金 DOUBLE,
    净额 DOUBLE,
    公司家数 DOUBLE,
    领涨股 VARCHAR,
    领涨股_涨跌幅 VARCHAR,
    当前价 DOUBLE
);


-- 接口: stock_fund_flow_big_deal
-- 描述: 同花顺-数据中心-资金流向-大单追踪
-- 目标地址: https://data.10jqka.com.cn/funds/ddzz

CREATE TABLE IF NOT EXISTS stock_fund_flow_big_deal (
    成交时间 VARCHAR,
    股票代码 BIGINT,
    股票简称 VARCHAR,
    成交价格 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    大单性质 VARCHAR,
    涨跌幅 VARCHAR,
    涨跌额 VARCHAR
);


-- 接口: stock_individual_fund_flow
-- 描述: 东方财富网-数据中心-个股资金流向
-- 目标地址: https://data.eastmoney.com/zjlx/detail.html

CREATE TABLE IF NOT EXISTS stock_individual_fund_flow (
    日期 VARCHAR,
    收盘价 DOUBLE,
    涨跌幅 DOUBLE,
    主力净流入_净额 DOUBLE,
    主力净流入_净占比 DOUBLE,
    超大单净流入_净额 DOUBLE,
    超大单净流入_净占比 DOUBLE,
    大单净流入_净额 DOUBLE,
    大单净流入_净占比 DOUBLE,
    中单净流入_净额 DOUBLE,
    中单净流入_净占比 DOUBLE,
    小单净流入_净额 DOUBLE,
    小单净流入_净占比 DOUBLE
);


-- 接口: stock_individual_fund_flow_rank
-- 描述: 东方财富网-数据中心-资金流向-排名
-- 目标地址: http://data.eastmoney.com/zjlx/detail.html

CREATE TABLE IF NOT EXISTS stock_individual_fund_flow_rank (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    今日涨跌幅 DOUBLE,
    今日主力净流入_净额 DOUBLE,
    今日主力净流入_净占比 DOUBLE,
    今日超大单净流入_净额 DOUBLE,
    今日超大单净流入_净占比 DOUBLE,
    今日大单净流入_净额 DOUBLE,
    今日大单净流入_净占比 DOUBLE,
    今日中单净流入_净额 DOUBLE,
    今日中单净流入_净占比 DOUBLE,
    今日小单净流入_净额 DOUBLE,
    今日小单净流入_净占比 DOUBLE
);


-- 接口: stock_market_fund_flow
-- 描述: 东方财富网-数据中心-资金流向-大盘
-- 目标地址: https://data.eastmoney.com/zjlx/dpzjlx.html

CREATE TABLE IF NOT EXISTS stock_market_fund_flow (
    日期 VARCHAR,
    上证_收盘价 DOUBLE,
    上证_涨跌幅 DOUBLE,
    深证_收盘价 DOUBLE,
    深证_涨跌幅 DOUBLE,
    主力净流入_净额 DOUBLE,
    主力净流入_净占比 DOUBLE,
    超大单净流入_净额 DOUBLE,
    超大单净流入_净占比 DOUBLE,
    大单净流入_净额 DOUBLE,
    大单净流入_净占比 DOUBLE,
    中单净流入_净额 DOUBLE,
    中单净流入_净占比 DOUBLE,
    小单净流入_净额 DOUBLE,
    小单净流入_净占比 DOUBLE
);


-- 接口: stock_sector_fund_flow_rank
-- 描述: 东方财富网-数据中心-资金流向-板块资金流-排名
-- 目标地址: https://data.eastmoney.com/bkzj/hy.html

CREATE TABLE IF NOT EXISTS stock_sector_fund_flow_rank (
    序号 BIGINT,
    名称 VARCHAR,
    今日涨跌幅 DOUBLE,
    主力净流入_净额 DOUBLE,
    主力净流入_净占比 DOUBLE,
    超大单净流入_净额 DOUBLE,
    超大单净流入_净占比 DOUBLE,
    大单净流入_净额 DOUBLE,
    大单净流入_净占比 DOUBLE,
    中单净流入_净额 DOUBLE,
    中单净流入_净占比 DOUBLE,
    小单净流入_净额 DOUBLE,
    小单净流入_净占比 DOUBLE,
    主力净流入最大股 VARCHAR
);


-- 接口: stock_main_fund_flow
-- 描述: 东方财富网-数据中心-资金流向-主力净流入排名
-- 目标地址: https://data.eastmoney.com/zjlx/list.html

CREATE TABLE IF NOT EXISTS stock_main_fund_flow (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    今日排行榜_主力净占比 DOUBLE,
    今日排行榜_今日排名 DOUBLE,
    今日排行榜_今日涨跌 DOUBLE,
    col_5日排行榜_主力净占比 DOUBLE,
    col_5日排行榜_5日排名 BIGINT,
    col_5日排行榜_5日涨跌 DOUBLE,
    col_10日排行榜_主力净占比 DOUBLE,
    col_10日排行榜_10日排名 BIGINT,
    col_10日排行榜_10日涨跌 DOUBLE,
    所属板块 VARCHAR
);


-- 接口: stock_sector_fund_flow_summary
-- 描述: 东方财富网-数据中心-资金流向-行业资金流-xx行业个股资金流
-- 目标地址: https://data.eastmoney.com/bkzj/BK1034.html

CREATE TABLE IF NOT EXISTS stock_sector_fund_flow_summary (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    今日涨跌幅 DOUBLE,
    今日主力净流入_净额 DOUBLE,
    今日主力净流入_净占比 DOUBLE,
    今日超大单净流入_净额 DOUBLE,
    今日超大单净流入_净占比 DOUBLE,
    今日大单净流入_净额 DOUBLE,
    今日大单净流入_净占比 DOUBLE,
    今日中单净流入_净额 DOUBLE,
    今日中单净流入_净占比 DOUBLE,
    今日小单净流入_净额 DOUBLE,
    今日小单净流入_净占比 DOUBLE
);


-- 接口: stock_sector_fund_flow_hist
-- 描述: 东方财富网-数据中心-资金流向-行业资金流-行业历史资金流
-- 目标地址: https://data.eastmoney.com/bkzj/BK1034.html

CREATE TABLE IF NOT EXISTS stock_sector_fund_flow_hist (
    日期 VARCHAR,
    主力净流入_净额 DOUBLE,
    主力净流入_净占比 DOUBLE,
    超大单净流入_净额 DOUBLE,
    超大单净流入_净占比 DOUBLE,
    大单净流入_净额 DOUBLE,
    大单净流入_净占比 DOUBLE,
    中单净流入_净额 DOUBLE,
    中单净流入_净占比 DOUBLE,
    小单净流入_净额 DOUBLE,
    小单净流入_净占比 DOUBLE
);


-- 接口: stock_concept_fund_flow_hist
-- 描述: 东方财富网-数据中心-资金流向-概念资金流-概念历史资金流
-- 目标地址: https://data.eastmoney.com/bkzj/BK0574.html

CREATE TABLE IF NOT EXISTS stock_concept_fund_flow_hist (
    日期 VARCHAR,
    主力净流入_净额 DOUBLE,
    主力净流入_净占比 DOUBLE,
    超大单净流入_净额 DOUBLE,
    超大单净流入_净占比 DOUBLE,
    大单净流入_净额 DOUBLE,
    大单净流入_净占比 DOUBLE,
    中单净流入_净额 DOUBLE,
    中单净流入_净占比 DOUBLE,
    小单净流入_净额 DOUBLE,
    小单净流入_净占比 DOUBLE
);


-- 接口: stock_cyq_em
-- 描述: 东方财富网-概念板-行情中心-日K-筹码分布
-- 目标地址: https://quote.eastmoney.com/concept/sz000001.html

CREATE TABLE IF NOT EXISTS stock_cyq_em (
    日期 VARCHAR,
    获利比例 DOUBLE,
    平均成本 DOUBLE,
    col_90成本_低 DOUBLE,
    col_90成本_高 DOUBLE,
    col_90集中度 DOUBLE,
    col_70成本_低 DOUBLE,
    col_70成本_高 DOUBLE,
    col_70集中度 DOUBLE
);


-- 接口: stock_gddh_em
-- 描述: 东方财富网-数据中心-股东大会
-- 目标地址: https://data.eastmoney.com/gddh/

CREATE TABLE IF NOT EXISTS stock_gddh_em (
    代码 VARCHAR,
    简称 VARCHAR,
    股东大会名称 VARCHAR,
    召开开始日 VARCHAR,
    股权登记日 VARCHAR,
    现场登记日 VARCHAR,
    网络投票时间_开始日 VARCHAR,
    网络投票时间_结束日 VARCHAR,
    决议公告日 VARCHAR,
    公告日 VARCHAR,
    序列号 VARCHAR,
    提案 VARCHAR
);


-- 接口: stock_zdhtmx_em
-- 描述: 东方财富网-数据中心-重大合同-重大合同明细
-- 目标地址: https://data.eastmoney.com/zdht/mx.html

CREATE TABLE IF NOT EXISTS stock_zdhtmx_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    签署主体 VARCHAR,
    签署主体_与上市公司关系 VARCHAR,
    其他签署方 VARCHAR,
    其他签署方_与上市公司关系 VARCHAR,
    合同类型 VARCHAR,
    合同名称 VARCHAR,
    合同金额 DOUBLE,
    上年度营业收入 DOUBLE,
    占上年度营业收入比例 DOUBLE,
    最新财务报表的营业收入 DOUBLE,
    签署日期 VARCHAR,
    公告日期 VARCHAR
);


-- 接口: stock_research_report_em
-- 描述: 东方财富网-数据中心-研究报告-个股研报
-- 目标地址: https://data.eastmoney.com/report/stock.jshtml

CREATE TABLE IF NOT EXISTS stock_research_report_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    报告名称 VARCHAR,
    东财评级 VARCHAR,
    机构 VARCHAR,
    近一月个股研报数 BIGINT,
    col_2024_盈利预测_收益 DOUBLE,
    col_2024_盈利预测_市盈率 DOUBLE,
    col_2025_盈利预测_收益 DOUBLE,
    col_2025_盈利预测_市盈率 DOUBLE,
    col_2026_盈利预测_收益 DOUBLE,
    col_2026_盈利预测_市盈率 DOUBLE,
    行业 VARCHAR,
    日期 VARCHAR,
    报告PDF链接 VARCHAR
);


-- 接口: stock_notice_report
-- 描述: 东方财富网-数据中心-公告大全-沪深京 A 股公告
-- 目标地址: https://data.eastmoney.com/notices/hsa/5.html

CREATE TABLE IF NOT EXISTS stock_notice_report (
    代码 VARCHAR,
    名称 VARCHAR,
    公告标题 VARCHAR,
    公告类型 VARCHAR,
    公告日期 VARCHAR,
    网址 VARCHAR
);


-- 接口: stock_financial_report_sina
-- 描述: 新浪财经-财务报表-三大报表
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vFD_FinanceSummary/stockid/600600/displaytype/4.phtml?source=fzb&qq-pf-to=pcqq.group

CREATE TABLE IF NOT EXISTS stock_financial_report_sina (
    报告日 VARCHAR,
    流动资产 VARCHAR,
    ___ VARCHAR,
    类型 VARCHAR,
    更新日期 VARCHAR
);


-- 接口: stock_balance_sheet_by_report_em
-- 描述: 东方财富-股票-财务分析-资产负债表-按报告期
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_balance_sheet_by_report_em (
    _ VARCHAR
);


-- 接口: stock_balance_sheet_by_yearly_em
-- 描述: 东方财富-股票-财务分析-资产负债表-按年度
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_balance_sheet_by_yearly_em (
    _ VARCHAR
);


-- 接口: stock_profit_sheet_by_report_em
-- 描述: 东方财富-股票-财务分析-利润表-报告期
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_profit_sheet_by_report_em (
    _ VARCHAR
);


-- 接口: stock_profit_sheet_by_yearly_em
-- 描述: 东方财富-股票-财务分析-利润表-按年度
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_profit_sheet_by_yearly_em (
    _ VARCHAR
);


-- 接口: stock_profit_sheet_by_quarterly_em
-- 描述: 东方财富-股票-财务分析-利润表-按单季度
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_profit_sheet_by_quarterly_em (
    _ VARCHAR
);


-- 接口: stock_cash_flow_sheet_by_report_em
-- 描述: 东方财富-股票-财务分析-现金流量表-按报告期
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_cash_flow_sheet_by_report_em (
    _ VARCHAR
);


-- 接口: stock_cash_flow_sheet_by_yearly_em
-- 描述: 东方财富-股票-财务分析-现金流量表-按年度
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_cash_flow_sheet_by_yearly_em (
    _ VARCHAR
);


-- 接口: stock_cash_flow_sheet_by_quarterly_em
-- 描述: 东方财富-股票-财务分析-现金流量表-按单季度
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/NewFinanceAnalysis/Index?type=web&code=sh600519#lrb-0

CREATE TABLE IF NOT EXISTS stock_cash_flow_sheet_by_quarterly_em (
    _ VARCHAR
);


-- 接口: stock_financial_debt_new_ths
-- 描述: 同花顺-财务指标-资产负债表；替换 stock_financial_debt_ths 接口
-- 目标地址: https://basic.10jqka.com.cn/astockpc/astockmain/index.html#/financen?code=000063

CREATE TABLE IF NOT EXISTS stock_financial_debt_new_ths (
    report_date VARCHAR,
    report_name VARCHAR,
    report_period VARCHAR,
    quarter_name VARCHAR,
    metric_name VARCHAR,
    value DOUBLE,
    single VARCHAR,
    yoy DOUBLE,
    mom VARCHAR,
    single_yoy VARCHAR
);


-- 接口: stock_financial_benefit_new_ths
-- 描述: 同花顺-财务指标-利润表；替换 stock_financial_benefit_ths 接口
-- 目标地址: https://basic.10jqka.com.cn/astockpc/astockmain/index.html#/financen?code=000063

CREATE TABLE IF NOT EXISTS stock_financial_benefit_new_ths (
    report_date VARCHAR,
    report_name VARCHAR,
    report_period VARCHAR,
    quarter_name VARCHAR,
    metric_name VARCHAR,
    value DOUBLE,
    single VARCHAR,
    yoy DOUBLE,
    mom VARCHAR,
    single_yoy VARCHAR
);


-- 接口: stock_financial_cash_new_ths
-- 描述: 同花顺-财务指标-现金流量表；替换 stock_financial_cash_ths 接口
-- 目标地址: https://basic.10jqka.com.cn/astockpc/astockmain/index.html#/financen?code=000063

CREATE TABLE IF NOT EXISTS stock_financial_cash_new_ths (
    report_date VARCHAR,
    report_name VARCHAR,
    report_period VARCHAR,
    quarter_name VARCHAR,
    metric_name VARCHAR,
    value DOUBLE,
    single VARCHAR,
    yoy DOUBLE,
    mom VARCHAR,
    single_yoy VARCHAR
);


-- 接口: stock_balance_sheet_by_report_delisted_em
-- 描述: 东方财富-股票-财务分析-资产负债表-已退市股票-按报告期
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=SZ000013#/cwfx/zcfzb

CREATE TABLE IF NOT EXISTS stock_balance_sheet_by_report_delisted_em (
    _ VARCHAR
);


-- 接口: stock_profit_sheet_by_report_delisted_em
-- 描述: 东方财富-股票-财务分析-利润表-已退市股票-按报告期
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=SZ000013#/cwfx/lrb

CREATE TABLE IF NOT EXISTS stock_profit_sheet_by_report_delisted_em (
    _ VARCHAR
);


-- 接口: stock_cash_flow_sheet_by_report_delisted_em
-- 描述: 东方财富-股票-财务分析-现金流量表-已退市股票-按报告期
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=SZ000013#/cwfx/xjllb

CREATE TABLE IF NOT EXISTS stock_cash_flow_sheet_by_report_delisted_em (
    _ VARCHAR
);


-- 接口: stock_financial_hk_report_em
-- 描述: 东方财富-港股-财务报表-三大报表
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/FinancialAnalysis/index?type=web&code=00700

CREATE TABLE IF NOT EXISTS stock_financial_hk_report_em (
    SECUCODE VARCHAR,
    SECURITY_CODE VARCHAR,
    SECURITY_NAME_ABBR VARCHAR,
    ORG_CODE VARCHAR,
    REPORT_DATE VARCHAR,
    DATE_TYPE_CODE VARCHAR,
    FISCAL_YEAR VARCHAR,
    STD_ITEM_CODE VARCHAR,
    STD_ITEM_NAME VARCHAR,
    AMOUNT DOUBLE,
    STD_REPORT_DATE VARCHAR
);


-- 接口: stock_financial_us_report_em
-- 描述: 东方财富-美股-财务分析-三大报表
-- 目标地址: https://emweb.eastmoney.com/PC_USF10/pages/index.html?code=TSLA&type=web&color=w#/cwfx/zyzb

CREATE TABLE IF NOT EXISTS stock_financial_us_report_em (
    SECUCODE VARCHAR,
    SECURITY_CODE VARCHAR,
    SECURITY_NAME_ABBR VARCHAR,
    REPORT_DATE VARCHAR,
    REPORT_TYPE VARCHAR,
    REPORT VARCHAR,
    STD_ITEM_CODE VARCHAR,
    AMOUNT DOUBLE,
    ITEM_NAME VARCHAR
);


-- 接口: stock_financial_abstract
-- 描述: 新浪财经-财务报表-关键指标
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vFD_FinanceSummary/stockid/600004.phtml

CREATE TABLE IF NOT EXISTS stock_financial_abstract (
    选项 VARCHAR,
    指标 VARCHAR,
    _具体的报告期_ VARCHAR
);


-- 接口: stock_financial_abstract_new_ths
-- 描述: 同花顺-财务指标-重要指标；替换 stock_financial_abstract_ths 接口
-- 目标地址: https://basic.10jqka.com.cn/new/000063/finance.html

CREATE TABLE IF NOT EXISTS stock_financial_abstract_new_ths (
    report_date VARCHAR,
    report_name VARCHAR,
    report_period VARCHAR,
    quarter_name VARCHAR,
    metric_name VARCHAR,
    value DOUBLE,
    single VARCHAR,
    yoy DOUBLE,
    mom VARCHAR,
    single_yoy VARCHAR
);


-- 接口: stock_financial_analysis_indicator_em
-- 描述: 东方财富-A股-财务分析-主要指标
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html?type=web&code=SZ301389&color=b#/cwfx

CREATE TABLE IF NOT EXISTS stock_financial_analysis_indicator_em (
    SECUCODE VARCHAR,
    SECURITY_CODE VARCHAR,
    SECURITY_NAME_ABBR VARCHAR,
    REPORT_DATE VARCHAR,
    REPORT_TYPE VARCHAR,
    REPORT_DATE_NAME VARCHAR,
    EPSJB DOUBLE,
    EPSKCJB DOUBLE,
    EPSXS DOUBLE,
    BPS DOUBLE,
    MGZBGJ DOUBLE,
    MGWFPLR DOUBLE,
    MGJYXJJE DOUBLE,
    TOTALOPERATEREVE DOUBLE,
    MLR DOUBLE,
    PARENTNETPROFIT DOUBLE,
    KCFJCXSYJLR DOUBLE,
    TOTALOPERATEREVETZ DOUBLE,
    PARENTNETPROFITTZ DOUBLE,
    KCFJCXSYJLRTZ DOUBLE,
    YYZSRGDHBZC DOUBLE,
    NETPROFITRPHBZC DOUBLE,
    KFJLRGDHBZC DOUBLE,
    ROEJQ DOUBLE,
    ROEKCJQ DOUBLE,
    ZZCJLL DOUBLE,
    XSJLL DOUBLE,
    XSMLL DOUBLE,
    YSZKYYSR DOUBLE,
    XSJXLYYSR DOUBLE,
    JYXJLYYSR DOUBLE,
    TAXRATE DOUBLE,
    LD DOUBLE,
    SD DOUBLE,
    XJLLB DOUBLE,
    ZCFZL DOUBLE,
    QYCS DOUBLE,
    CQBL DOUBLE,
    ZZCZZTS DOUBLE,
    CHZZTS DOUBLE,
    YSZKZZTS DOUBLE,
    TOAZZL DOUBLE,
    CHZZL DOUBLE,
    YSZKZZL DOUBLE,
    ___ VARCHAR
);


-- 接口: stock_financial_analysis_indicator
-- 描述: 新浪财经-财务分析-财务指标
-- 目标地址: https://money.finance.sina.com.cn/corp/go.php/vFD_FinancialGuideLine/stockid/600004/ctrl/2019/displaytype/4.phtml

CREATE TABLE IF NOT EXISTS stock_financial_analysis_indicator (
    日期 VARCHAR,
    摊薄每股收益_元_ DOUBLE,
    加权每股收益_元_ DOUBLE,
    每股收益_调整后_元_ DOUBLE,
    扣除非经常性损益后的每股收益_元_ DOUBLE,
    每股净资产_调整前_元_ DOUBLE,
    每股净资产_调整后_元_ DOUBLE,
    每股经营性现金流_元_ DOUBLE,
    每股资本公积金_元_ DOUBLE,
    每股未分配利润_元_ DOUBLE,
    调整后的每股净资产_元_ DOUBLE,
    总资产利润率___ DOUBLE,
    主营业务利润率___ DOUBLE,
    总资产净利润率___ DOUBLE,
    成本费用利润率___ DOUBLE,
    营业利润率___ DOUBLE,
    主营业务成本率___ DOUBLE,
    销售净利率___ DOUBLE,
    股本报酬率___ DOUBLE,
    净资产报酬率___ DOUBLE,
    资产报酬率___ DOUBLE,
    销售毛利率___ DOUBLE,
    三项费用比重 DOUBLE,
    非主营比重 DOUBLE,
    主营利润比重 DOUBLE,
    股息发放率___ DOUBLE,
    投资收益率___ DOUBLE,
    主营业务利润_元_ DOUBLE,
    净资产收益率___ DOUBLE,
    加权净资产收益率___ DOUBLE,
    扣除非经常性损益后的净利润_元_ DOUBLE,
    主营业务收入增长率___ DOUBLE,
    净利润增长率___ DOUBLE,
    净资产增长率___ DOUBLE,
    总资产增长率___ DOUBLE,
    应收账款周转率_次_ DOUBLE,
    应收账款周转天数_天_ DOUBLE,
    存货周转天数_天_ DOUBLE,
    存货周转率_次_ DOUBLE,
    固定资产周转率_次_ DOUBLE,
    总资产周转率_次_ DOUBLE,
    总资产周转天数_天_ DOUBLE,
    流动资产周转率_次_ DOUBLE,
    流动资产周转天数_天_ DOUBLE,
    股东权益周转率_次_ DOUBLE,
    流动比率 DOUBLE,
    速动比率 DOUBLE,
    现金比率___ DOUBLE,
    利息支付倍数 DOUBLE,
    长期债务与营运资金比率___ DOUBLE,
    股东权益比率___ DOUBLE,
    长期负债比率___ DOUBLE,
    股东权益与固定资产比率___ DOUBLE,
    负债与所有者权益比率___ DOUBLE,
    长期资产与长期资金比率___ DOUBLE,
    资本化比率___ DOUBLE,
    固定资产净值率___ DOUBLE,
    资本固定化比率___ DOUBLE,
    产权比率___ DOUBLE,
    清算价值比率___ DOUBLE,
    固定资产比重___ DOUBLE,
    资产负债率___ DOUBLE,
    总资产_元_ DOUBLE,
    经营现金净流量对销售收入比率___ DOUBLE,
    资产的经营现金流量回报率___ DOUBLE,
    经营现金净流量与净利润的比率___ DOUBLE,
    经营现金净流量对负债比率___ DOUBLE,
    现金流量比率___ DOUBLE,
    短期股票投资_元_ DOUBLE,
    短期债券投资_元_ DOUBLE,
    短期其它经营性投资_元_ DOUBLE,
    长期股票投资_元_ DOUBLE,
    长期债券投资_元_ DOUBLE,
    长期其它经营性投资_元_ DOUBLE,
    col_1年以内应收帐款_元_ DOUBLE,
    col_1_2年以内应收帐款_元_ DOUBLE,
    col_2_3年以内应收帐款_元_ DOUBLE,
    col_3年以内应收帐款_元_ DOUBLE,
    col_1年以内预付货款_元_ DOUBLE,
    col_1_2年以内预付货款_元_ DOUBLE,
    col_2_3年以内预付货款_元_ DOUBLE,
    col_3年以内预付货款_元_ DOUBLE,
    col_1年以内其它应收款_元_ DOUBLE,
    col_1_2年以内其它应收款_元_ DOUBLE,
    col_2_3年以内其它应收款_元_ DOUBLE,
    col_3年以内其它应收款_元_ DOUBLE
);


-- 接口: stock_financial_hk_analysis_indicator_em
-- 描述: 东方财富-港股-财务分析-主要指标
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HKF10/NewFinancialAnalysis/index?type=web&code=00700

CREATE TABLE IF NOT EXISTS stock_financial_hk_analysis_indicator_em (
    SECUCODE VARCHAR,
    SECURITY_CODE VARCHAR,
    SECURITY_NAME_ABBR VARCHAR,
    ORG_CODE VARCHAR,
    REPORT_DATE VARCHAR,
    DATE_TYPE_CODE VARCHAR,
    PER_NETCASH_OPERATE DOUBLE,
    PER_OI DOUBLE,
    BPS DOUBLE,
    BASIC_EPS DOUBLE,
    DILUTED_EPS DOUBLE,
    OPERATE_INCOME BIGINT,
    OPERATE_INCOME_YOY DOUBLE,
    GROSS_PROFIT BIGINT,
    GROSS_PROFIT_YOY DOUBLE,
    HOLDER_PROFIT BIGINT,
    HOLDER_PROFIT_YOY DOUBLE,
    GROSS_PROFIT_RATIO DOUBLE,
    EPS_TTM DOUBLE,
    OPERATE_INCOME_QOQ DOUBLE,
    NET_PROFIT_RATIO DOUBLE,
    ROE_AVG DOUBLE,
    GROSS_PROFIT_QOQ DOUBLE,
    ROA DOUBLE,
    HOLDER_PROFIT_QOQ DOUBLE,
    ROE_YEARLY DOUBLE,
    ROIC_YEARLY DOUBLE,
    TAX_EBT DOUBLE,
    OCF_SALES DOUBLE,
    DEBT_ASSET_RATIO DOUBLE,
    CURRENT_RATIO DOUBLE,
    CURRENTDEBT_DEBT DOUBLE,
    START_DATE VARCHAR,
    FISCAL_YEAR VARCHAR,
    CURRENCY VARCHAR,
    IS_CNY_CODE BIGINT
);


-- 接口: stock_financial_us_analysis_indicator_em
-- 描述: 东方财富-美股-财务分析-主要指标
-- 目标地址: https://emweb.eastmoney.com/PC_USF10/pages/index.html?code=TSLA&type=web&color=w#/cwfx/zyzb

CREATE TABLE IF NOT EXISTS stock_financial_us_analysis_indicator_em (
    SECUCODE VARCHAR,
    SECURITY_CODE VARCHAR,
    SECURITY_NAME_ABBR VARCHAR,
    ORG_CODE VARCHAR,
    SECURITY_INNER_CODE VARCHAR,
    ACCOUNTING_STANDARDS VARCHAR,
    NOTICE_DATE VARCHAR,
    START_DATE VARCHAR,
    REPORT_DATE VARCHAR,
    FINANCIAL_DATE VARCHAR,
    STD_REPORT_DATE VARCHAR,
    CURRENCY VARCHAR,
    DATE_TYPE VARCHAR,
    DATE_TYPE_CODE VARCHAR,
    REPORT_TYPE VARCHAR,
    REPORT_DATA_TYPE VARCHAR,
    ORGTYPE VARCHAR,
    OPERATE_INCOME DOUBLE,
    OPERATE_INCOME_YOY DOUBLE,
    GROSS_PROFIT DOUBLE,
    GROSS_PROFIT_YOY DOUBLE,
    PARENT_HOLDER_NETPROFIT BIGINT,
    PARENT_HOLDER_NETPROFIT_YOY DOUBLE,
    BASIC_EPS DOUBLE,
    DILUTED_EPS DOUBLE,
    GROSS_PROFIT_RATIO DOUBLE,
    NET_PROFIT_RATIO DOUBLE,
    ACCOUNTS_RECE_TR DOUBLE,
    INVENTORY_TR DOUBLE,
    TOTAL_ASSETS_TR DOUBLE,
    ACCOUNTS_RECE_TDAYS DOUBLE,
    INVENTORY_TDAYS DOUBLE,
    TOTAL_ASSETS_TDAYS DOUBLE,
    ROE_AVG DOUBLE,
    ROA DOUBLE,
    CURRENT_RATIO DOUBLE,
    SPEED_RATIO DOUBLE,
    OCF_LIQDEBT DOUBLE,
    DEBT_ASSET_RATIO DOUBLE,
    EQUITY_RATIO DOUBLE,
    BASIC_EPS_YOY DOUBLE,
    GROSS_PROFIT_RATIO_YOY DOUBLE,
    NET_PROFIT_RATIO_YOY DOUBLE,
    ROE_AVG_YOY DOUBLE,
    ROA_YOY DOUBLE,
    DEBT_ASSET_RATIO_YOY DOUBLE,
    CURRENT_RATIO_YOY DOUBLE,
    SPEED_RATIO_YOY DOUBLE
);


-- 接口: stock_history_dividend
-- 描述: 新浪财经-发行与分配-历史分红
-- 目标地址: http://vip.stock.finance.sina.com.cn/q/go.php/vInvestConsult/kind/lsfh/index.phtml

CREATE TABLE IF NOT EXISTS stock_history_dividend (
    代码 VARCHAR,
    名称 VARCHAR,
    上市日期 VARCHAR,
    累计股息 DOUBLE,
    年均股息 DOUBLE,
    分红次数 DOUBLE,
    融资总额 DOUBLE,
    融资次数 DOUBLE
);


-- 接口: stock_gdfx_free_top_10_em
-- 描述: 东方财富网-个股-十大流通股东
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/ShareholderResearch/Index?type=web&code=SH688686#sdltgd-0

CREATE TABLE IF NOT EXISTS stock_gdfx_free_top_10_em (
    名次 BIGINT,
    股东名称 VARCHAR,
    股东性质 VARCHAR,
    股份类型 VARCHAR,
    持股数 BIGINT,
    占总流通股本持股比例 DOUBLE,
    增减 VARCHAR,
    变动比率 DOUBLE
);


-- 接口: stock_gdfx_top_10_em
-- 描述: 东方财富网-个股-十大股东
-- 目标地址: https://emweb.securities.eastmoney.com/PC_HSF10/ShareholderResearch/Index?type=web&code=SH688686#sdltgd-0

CREATE TABLE IF NOT EXISTS stock_gdfx_top_10_em (
    名次 BIGINT,
    股东名称 VARCHAR,
    股份类型 VARCHAR,
    持股数 BIGINT,
    占总股本持股比例 DOUBLE,
    增减 VARCHAR,
    变动比率 DOUBLE
);


-- 接口: stock_gdfx_free_holding_change_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股变动统计-十大流通股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_free_holding_change_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    期末持股只数统计_总持有 DOUBLE,
    期末持股只数统计_新进 DOUBLE,
    期末持股只数统计_增加 DOUBLE,
    期末持股只数统计_不变 DOUBLE,
    期末持股只数统计_减少 DOUBLE,
    流通市值统计 DOUBLE,
    持有个股 VARCHAR
);


-- 接口: stock_gdfx_holding_change_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股变动统计-十大股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_holding_change_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    期末持股只数统计_总持有 DOUBLE,
    期末持股只数统计_新进 DOUBLE,
    期末持股只数统计_增加 DOUBLE,
    期末持股只数统计_不变 DOUBLE,
    期末持股只数统计_减少 DOUBLE,
    流通市值统计 DOUBLE,
    持有个股 VARCHAR
);


-- 接口: stock_management_change_ths
-- 描述: 同花顺-公司大事-高管持股变动
-- 目标地址: https://basic.10jqka.com.cn/new/688981/event.html

CREATE TABLE IF NOT EXISTS stock_management_change_ths (
    公告日期 VARCHAR,
    变动人 VARCHAR,
    与公司高管关系 VARCHAR,
    变动数量 VARCHAR,
    交易均价 VARCHAR,
    剩余股数 VARCHAR,
    变动途径 VARCHAR
);


-- 接口: stock_shareholder_change_ths
-- 描述: 同花顺-公司大事-股东持股变动
-- 目标地址: https://basic.10jqka.com.cn/new/688981/event.html

CREATE TABLE IF NOT EXISTS stock_shareholder_change_ths (
    公告日期 VARCHAR,
    变动股东 VARCHAR,
    变动数量 VARCHAR,
    交易均价 VARCHAR,
    剩余股份总数 VARCHAR,
    变动期间 VARCHAR,
    变动途径 VARCHAR
);


-- 接口: stock_gdfx_free_holding_analyse_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股分析-十大流通股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_free_holding_analyse_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    报告期 VARCHAR,
    期末持股_数量 DOUBLE,
    期末持股_数量变化 DOUBLE,
    期末持股_数量变化比例 DOUBLE,
    期末持股_持股变动 DOUBLE,
    期末持股_流通市值 DOUBLE,
    公告日 VARCHAR,
    公告日后涨跌幅_10个交易日 DOUBLE,
    公告日后涨跌幅_30个交易日 DOUBLE,
    公告日后涨跌幅_60个交易日 DOUBLE
);


-- 接口: stock_gdfx_holding_analyse_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股分析-十大股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_holding_analyse_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    报告期 VARCHAR,
    期末持股_数量 DOUBLE,
    期末持股_数量变化 DOUBLE,
    期末持股_数量变化比例 DOUBLE,
    期末持股_持股变动 DOUBLE,
    期末持股_流通市值 DOUBLE,
    公告日 VARCHAR,
    公告日后涨跌幅_10个交易日 DOUBLE,
    公告日后涨跌幅_30个交易日 DOUBLE,
    公告日后涨跌幅_60个交易日 DOUBLE
);


-- 接口: stock_gdfx_free_holding_detail_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股明细-十大流通股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_free_holding_detail_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    报告期 VARCHAR,
    期末持股_数量 DOUBLE,
    期末持股_数量变化 DOUBLE,
    期末持股_数量变化比例 DOUBLE,
    期末持股_持股变动 DOUBLE,
    期末持股_流通市值 DOUBLE,
    公告日 VARCHAR
);


-- 接口: stock_gdfx_holding_detail_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股明细-十大股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_holding_detail_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东排名 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    报告期 VARCHAR,
    期末持股_数量 DOUBLE,
    期末持股_数量变化 DOUBLE,
    期末持股_数量变化比例 DOUBLE,
    期末持股_持股变动 DOUBLE,
    期末持股_流通市值 DOUBLE,
    公告日 VARCHAR,
    股东类型 VARCHAR
);


-- 接口: stock_gdfx_free_holding_statistics_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股统计-十大股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_free_holding_statistics_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    统计次数 BIGINT,
    公告日后涨幅统计_10个交易日_平均涨幅 DOUBLE,
    公告日后涨幅统计_10个交易日_最大涨幅 DOUBLE,
    公告日后涨幅统计_10个交易日_最小涨幅 DOUBLE,
    公告日后涨幅统计_30个交易日_平均涨幅 DOUBLE,
    公告日后涨幅统计_30个交易日_最大涨幅 DOUBLE,
    公告日后涨幅统计_30个交易日_最小涨幅 DOUBLE,
    公告日后涨幅统计_60个交易日_平均涨幅 DOUBLE,
    公告日后涨幅统计_60个交易日_最大涨幅 DOUBLE,
    公告日后涨幅统计_60个交易日_最小涨幅 DOUBLE,
    持有个股 VARCHAR
);


-- 接口: stock_gdfx_holding_statistics_em
-- 描述: 东方财富网-数据中心-股东分析-股东持股统计-十大股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_holding_statistics_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    统计次数 BIGINT,
    公告日后涨幅统计_10个交易日_平均涨幅 DOUBLE,
    公告日后涨幅统计_10个交易日_最大涨幅 DOUBLE,
    公告日后涨幅统计_10个交易日_最小涨幅 DOUBLE,
    公告日后涨幅统计_30个交易日_平均涨幅 DOUBLE,
    公告日后涨幅统计_30个交易日_最大涨幅 DOUBLE,
    公告日后涨幅统计_30个交易日_最小涨幅 DOUBLE,
    公告日后涨幅统计_60个交易日_平均涨幅 DOUBLE,
    公告日后涨幅统计_60个交易日_最大涨幅 DOUBLE,
    公告日后涨幅统计_60个交易日_最小涨幅 DOUBLE,
    持有个股 VARCHAR
);


-- 接口: stock_gdfx_free_holding_teamwork_em
-- 描述: 东方财富网-数据中心-股东分析-股东协同-十大流通股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_free_holding_teamwork_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    协同股东名称 VARCHAR,
    协同股东类型 VARCHAR,
    协同次数 BIGINT,
    个股详情 VARCHAR
);


-- 接口: stock_gdfx_holding_teamwork_em
-- 描述: 东方财富网-数据中心-股东分析-股东协同-十大股东
-- 目标地址: https://data.eastmoney.com/gdfx/HoldingAnalyse.html

CREATE TABLE IF NOT EXISTS stock_gdfx_holding_teamwork_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    股东类型 VARCHAR,
    协同股东名称 VARCHAR,
    协同股东类型 VARCHAR,
    协同次数 BIGINT,
    个股详情 VARCHAR
);


-- 接口: stock_zh_a_gdhs
-- 描述: 东方财富网-数据中心-特色数据-股东户数数据
-- 目标地址: http://data.eastmoney.com/gdhs/

CREATE TABLE IF NOT EXISTS stock_zh_a_gdhs (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    股东户数_本次 BIGINT,
    股东户数_上次 BIGINT,
    股东户数_增减 BIGINT,
    股东户数_增减比例 DOUBLE,
    区间涨跌幅 DOUBLE,
    股东户数统计截止日_本次 VARCHAR,
    股东户数统计截止日_上次 VARCHAR,
    户均持股市值 DOUBLE,
    户均持股数量 DOUBLE,
    总市值 DOUBLE,
    总股本 DOUBLE,
    公告日期 VARCHAR
);


-- 接口: stock_zh_a_gdhs_detail_em
-- 描述: 东方财富网-数据中心-特色数据-股东户数详情
-- 目标地址: https://data.eastmoney.com/gdhs/detail/000002.html

CREATE TABLE IF NOT EXISTS stock_zh_a_gdhs_detail_em (
    股东户数统计截止日 VARCHAR,
    区间涨跌幅 DOUBLE,
    股东户数_本次 BIGINT,
    股东户数_上次 BIGINT,
    股东户数_增减 BIGINT,
    股东户数_增减比例 DOUBLE,
    户均持股市值 DOUBLE,
    户均持股数量 DOUBLE,
    总市值 DOUBLE,
    总股本 BIGINT,
    股本变动 BIGINT,
    股本变动原因 VARCHAR,
    股东户数公告日期 VARCHAR,
    代码 VARCHAR,
    名称 VARCHAR
);


-- 接口: stock_history_dividend_detail
-- 描述: 新浪财经-发行与分配-分红配股
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vISSUE_ShareBonus/stockid/300670.phtml

CREATE TABLE IF NOT EXISTS stock_history_dividend_detail (
    公告日期 VARCHAR,
    送股 BIGINT,
    转增 BIGINT,
    派息 DOUBLE,
    进度 VARCHAR,
    除权除息日 VARCHAR,
    股权登记日 VARCHAR,
    红股上市日 VARCHAR
);


-- 接口: stock_dividend_cninfo
-- 描述: 巨潮资讯-个股-历史分红
-- 目标地址: http://webapi.cninfo.com.cn/#/company?companyid=600009

CREATE TABLE IF NOT EXISTS stock_dividend_cninfo (
    实施方案公告日期 VARCHAR,
    送股比例 DOUBLE,
    转增比例 DOUBLE,
    派息比例 DOUBLE,
    股权登记日 VARCHAR,
    除权日 VARCHAR,
    派息日 VARCHAR,
    股份到账日 VARCHAR,
    实施方案分红说明 VARCHAR,
    分红类型 VARCHAR,
    报告时间 VARCHAR
);


-- 接口: stock_ipo_info
-- 描述: 新浪财经-发行与分配-新股发行
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vISSUE_NewStock/stockid/600004.phtml

CREATE TABLE IF NOT EXISTS stock_ipo_info (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_ipo_review_em
-- 描述: 东方财富网-数据中心-新股申购-新股上会信息
-- 目标地址: https://data.eastmoney.com/xg/gh/default.html

CREATE TABLE IF NOT EXISTS stock_ipo_review_em (
    序号 BIGINT,
    企业名称 VARCHAR,
    股票简称 VARCHAR,
    股票代码 VARCHAR,
    上市板块 VARCHAR,
    上会日期 VARCHAR,
    审核状态 VARCHAR,
    发审委委员 VARCHAR,
    主承销商 VARCHAR,
    发行数量_股_ VARCHAR,
    拟融资额_元_ VARCHAR,
    公告日期 VARCHAR,
    上市日期 VARCHAR
);


-- 接口: stock_ipo_tutor_em
-- 描述: 东方财富网-数据中心-新股申购-IPO辅导信息
-- 目标地址: https://data.eastmoney.com/xg/gh/default.html

CREATE TABLE IF NOT EXISTS stock_ipo_tutor_em (
    序号 BIGINT,
    企业名称 VARCHAR,
    辅导机构 VARCHAR,
    辅导状态 VARCHAR,
    报告类型 VARCHAR,
    派出机构 VARCHAR,
    备案日期 VARCHAR
);


-- 接口: stock_add_stock
-- 描述: 新浪财经-发行与分配-增发
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vISSUE_AddStock/stockid/600004.phtml

CREATE TABLE IF NOT EXISTS stock_add_stock (
    公告日期 VARCHAR,
    发行方式 VARCHAR,
    发行价格 VARCHAR,
    实际公司募集资金总额 VARCHAR,
    发行费用总额 VARCHAR,
    实际发行数量 VARCHAR
);


-- 接口: stock_restricted_release_queue_sina
-- 描述: 新浪财经-发行分配-限售解禁
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/go.php/vInvestConsult/kind/xsjj/index.phtml?symbol=sh600000

CREATE TABLE IF NOT EXISTS stock_restricted_release_queue_sina (
    代码 VARCHAR,
    名称 VARCHAR,
    解禁日期 VARCHAR,
    解禁数量 DOUBLE,
    解禁股流通市值 DOUBLE,
    上市批次 BIGINT,
    公告日期 VARCHAR
);


-- 接口: stock_restricted_release_summary_em
-- 描述: 东方财富网-数据中心-特色数据-限售股解禁
-- 目标地址: https://data.eastmoney.com/dxf/marketStatistics.html?type=day&startdate=2022-11-08&enddate=2022-12-19

CREATE TABLE IF NOT EXISTS stock_restricted_release_summary_em (
    序号 BIGINT,
    解禁时间 VARCHAR,
    当日解禁股票家数 BIGINT,
    解禁数量 DOUBLE,
    实际解禁数量 DOUBLE,
    实际解禁市值 BIGINT,
    沪深300指数 DOUBLE,
    沪深300指数涨跌幅 DOUBLE
);


-- 接口: stock_restricted_release_detail_em
-- 描述: 东方财富网-数据中心-限售股解禁-解禁详情一览
-- 目标地址: https://data.eastmoney.com/dxf/detail.html

CREATE TABLE IF NOT EXISTS stock_restricted_release_detail_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    解禁时间 VARCHAR,
    限售股类型 VARCHAR,
    解禁数量 DOUBLE,
    实际解禁数量 DOUBLE,
    实际解禁市值 DOUBLE,
    占解禁前流通市值比例 DOUBLE,
    解禁前一交易日收盘价 DOUBLE,
    解禁前20日涨跌幅 DOUBLE,
    解禁后20日涨跌幅 DOUBLE
);


-- 接口: stock_restricted_release_queue_em
-- 描述: 东方财富网-数据中心-个股限售解禁-解禁批次
-- 目标地址: https://data.eastmoney.com/dxf/q/600000.html

CREATE TABLE IF NOT EXISTS stock_restricted_release_queue_em (
    序号 BIGINT,
    解禁时间 VARCHAR,
    解禁股东数 BIGINT,
    解禁数量 DOUBLE,
    实际解禁数量 DOUBLE,
    未解禁数量 BIGINT,
    实际解禁数量市值 DOUBLE,
    占总市值比例 DOUBLE,
    占流通市值比例 DOUBLE,
    解禁前一交易日收盘价 DOUBLE,
    限售股类型 VARCHAR,
    解禁前20日涨跌幅 DOUBLE,
    解禁后20日涨跌幅 DOUBLE
);


-- 接口: stock_restricted_release_stockholder_em
-- 描述: 东方财富网-数据中心-个股限售解禁-解禁股东
-- 目标地址: https://data.eastmoney.com/dxf/q/600000.html

CREATE TABLE IF NOT EXISTS stock_restricted_release_stockholder_em (
    序号 BIGINT,
    股东名称 VARCHAR,
    解禁数量 BIGINT,
    实际解禁数量 BIGINT,
    解禁市值 DOUBLE,
    锁定期 BIGINT,
    剩余未解禁数量 BIGINT,
    限售股类型 VARCHAR,
    进度 VARCHAR
);


-- 接口: stock_circulate_stock_holder
-- 描述: 新浪财经-股东股本-流通股东
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vCI_CirculateStockHolder/stockid/600000.phtml

CREATE TABLE IF NOT EXISTS stock_circulate_stock_holder (
    截止日期 VARCHAR,
    公告日期 VARCHAR,
    编号 BIGINT,
    股东名称 VARCHAR,
    持股数量 BIGINT,
    占流通股比例 DOUBLE,
    股本性质 VARCHAR
);


-- 接口: stock_sector_spot
-- 描述: 新浪行业-板块行情
-- 目标地址: http://finance.sina.com.cn/stock/sl/

CREATE TABLE IF NOT EXISTS stock_sector_spot (
    label VARCHAR,
    板块 VARCHAR,
    公司家数 BIGINT,
    平均价格 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    总成交量 BIGINT,
    总成交额 BIGINT,
    股票代码 VARCHAR,
    个股_涨跌幅 DOUBLE,
    个股_当前价 DOUBLE,
    个股_涨跌额 DOUBLE,
    股票名称 VARCHAR
);


-- 接口: stock_sector_detail
-- 描述: 新浪行业-板块行情-成份详情, 由于新浪网页提供的统计数据有误, 部分行业数量大于统计数
-- 目标地址: http://finance.sina.com.cn/stock/sl/#area_1

CREATE TABLE IF NOT EXISTS stock_sector_detail (
    symbol VARCHAR,
    code VARCHAR,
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
    amount BIGINT,
    ticktime VARCHAR,
    per DOUBLE,
    pb DOUBLE,
    mktcap DOUBLE,
    nmc DOUBLE,
    turnoverratio DOUBLE
);


-- 接口: stock_info_a_code_name
-- 描述: 沪深京 A 股股票代码和股票简称数据
-- 目标地址: 沪深京三个交易所

CREATE TABLE IF NOT EXISTS stock_info_a_code_name (
    code VARCHAR,
    name VARCHAR
);


-- 接口: stock_info_sh_name_code
-- 描述: 上海证券交易所股票代码和简称数据
-- 目标地址: https://www.sse.com.cn/assortment/stock/list/share/

CREATE TABLE IF NOT EXISTS stock_info_sh_name_code (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    公司全称 VARCHAR,
    上市日期 VARCHAR
);


-- 接口: stock_info_sz_name_code
-- 描述: 深证证券交易所股票代码和股票简称数据
-- 目标地址: https://www.szse.cn/market/product/stock/list/index.html

CREATE TABLE IF NOT EXISTS stock_info_sz_name_code (
    板块 VARCHAR,
    A股代码 VARCHAR,
    A股简称 VARCHAR,
    A股上市日期 VARCHAR,
    A股总股本 VARCHAR,
    A股流通股本 VARCHAR,
    所属行业 VARCHAR
);


-- 接口: stock_info_bj_name_code
-- 描述: 北京证券交易所股票代码和简称数据
-- 目标地址: https://www.bse.cn/nq/listedcompany.html

CREATE TABLE IF NOT EXISTS stock_info_bj_name_code (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    总股本 BIGINT,
    流通股本 BIGINT,
    上市日期 VARCHAR,
    所属行业 VARCHAR,
    地区 VARCHAR,
    报告日期 VARCHAR
);


-- 接口: stock_info_sz_delist
-- 描述: 深证证券交易所终止/暂停上市股票
-- 目标地址: https://www.szse.cn/market/stock/suspend/index.html

CREATE TABLE IF NOT EXISTS stock_info_sz_delist (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    上市日期 VARCHAR,
    终止上市日期 VARCHAR
);


-- 接口: stock_staq_net_stop
-- 描述: 东方财富网-行情中心-沪深个股-两网及退市
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#staq_net_board

CREATE TABLE IF NOT EXISTS stock_staq_net_stop (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR
);


-- 接口: stock_info_sh_delist
-- 描述: 上海证券交易所暂停/终止上市股票
-- 目标地址: https://www.sse.com.cn/assortment/stock/list/delisting/

CREATE TABLE IF NOT EXISTS stock_info_sh_delist (
    公司代码 VARCHAR,
    公司简称 VARCHAR,
    上市日期 VARCHAR,
    暂停上市日期 VARCHAR
);


-- 接口: stock_info_change_name
-- 描述: 新浪财经-股票曾用名
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vCI_CorpInfo/stockid/300378.phtml

CREATE TABLE IF NOT EXISTS stock_info_change_name (
    index BIGINT,
    name VARCHAR
);


-- 接口: stock_info_sz_change_name
-- 描述: 深证证券交易所-市场数据-股票数据-名称变更
-- 目标地址: https://www.szse.cn/www/market/stock/changename/index.html

CREATE TABLE IF NOT EXISTS stock_info_sz_change_name (
    变更日期 VARCHAR,
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    变更前全称 VARCHAR,
    变更后全称 VARCHAR
);


-- 接口: stock_fund_stock_holder
-- 描述: 新浪财经-股本股东-基金持股
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vCI_FundStockHolder/stockid/600004.phtml

CREATE TABLE IF NOT EXISTS stock_fund_stock_holder (
    基金名称 VARCHAR,
    基金代码 VARCHAR,
    持仓数量 BIGINT,
    占流通股比例 DOUBLE,
    持股市值 BIGINT,
    占净值比例 DOUBLE,
    截止日期 VARCHAR
);


-- 接口: stock_main_stock_holder
-- 描述: 新浪财经-股本股东-主要股东
-- 目标地址: https://vip.stock.finance.sina.com.cn/corp/go.php/vCI_StockHolder/stockid/600004.phtml

CREATE TABLE IF NOT EXISTS stock_main_stock_holder (
    编号 VARCHAR,
    股东名称 VARCHAR,
    持股数量 DOUBLE,
    持股比例 DOUBLE,
    股本性质 VARCHAR,
    截至日期 VARCHAR,
    公告日期 VARCHAR,
    股东说明 VARCHAR,
    股东总数 DOUBLE,
    平均持股数 DOUBLE
);


-- 接口: stock_institute_hold
-- 描述: 新浪财经-机构持股-机构持股一览表
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/go.php/vComStockHold/kind/jgcg/index.phtml

CREATE TABLE IF NOT EXISTS stock_institute_hold (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    机构数 BIGINT,
    机构数变化 BIGINT,
    持股比例 DOUBLE,
    持股比例增幅 DOUBLE,
    占流通股比例 DOUBLE,
    占流通股比例增幅 DOUBLE
);


-- 接口: stock_institute_hold_detail
-- 描述: 新浪财经-机构持股-机构持股详情
-- 目标地址: http://vip.stock.finance.sina.com.cn/q/go.php/vComStockHold/kind/jgcg/index.phtml

CREATE TABLE IF NOT EXISTS stock_institute_hold_detail (
    持股机构类型 VARCHAR,
    持股机构代码 VARCHAR,
    持股机构简称 VARCHAR,
    持股机构全称 VARCHAR,
    持股数 DOUBLE,
    最新持股数 DOUBLE,
    持股比例 DOUBLE,
    最新持股比例 DOUBLE,
    占流通股比例 DOUBLE,
    最新占流通股比例 DOUBLE,
    持股比例增幅 DOUBLE,
    占流通股比例增幅 DOUBLE
);


-- 接口: stock_institute_recommend
-- 描述: 新浪财经-机构推荐池-具体指标的数据
-- 目标地址: http://stock.finance.sina.com.cn/stock/go.php/vIR_RatingNewest/index.phtml

CREATE TABLE IF NOT EXISTS stock_institute_recommend (
    _ VARCHAR
);


-- 接口: stock_institute_recommend_detail
-- 描述: 新浪财经-机构推荐池-股票评级记录
-- 目标地址: http://stock.finance.sina.com.cn/stock/go.php/vIR_StockSearch/key/sz000001.phtml

CREATE TABLE IF NOT EXISTS stock_institute_recommend_detail (
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    目标价 VARCHAR,
    最新评级 VARCHAR,
    评级机构 VARCHAR,
    分析师 VARCHAR,
    行业 VARCHAR,
    评级日期 VARCHAR
);


-- 接口: stock_rank_forecast_cninfo
-- 描述: 巨潮资讯-数据中心-评级预测-投资评级
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_rank_forecast_cninfo (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    发布日期 VARCHAR,
    研究机构简称 VARCHAR,
    研究员名称 VARCHAR,
    投资评级 VARCHAR,
    是否首次评级 VARCHAR,
    评级变化 VARCHAR,
    前一次投资评级 VARCHAR,
    目标价格_下限 DOUBLE,
    目标价格_上限 DOUBLE
);


-- 接口: stock_industry_clf_hist_sw
-- 描述: 申万宏源研究-行业分类-全部行业分类
-- 目标地址: http://www.swhyresearch.com/institute_sw/allIndex/downloadCenter/industryType

CREATE TABLE IF NOT EXISTS stock_industry_clf_hist_sw (
    symbol VARCHAR,
    start_date VARCHAR,
    industry_code VARCHAR,
    update_time VARCHAR
);


-- 接口: stock_industry_pe_ratio_cninfo
-- 描述: 巨潮资讯-数据中心-行业分析-行业市盈率
-- 目标地址: http://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_industry_pe_ratio_cninfo (
    变动日期 VARCHAR,
    行业分类 VARCHAR,
    行业层级 BIGINT,
    行业编码 VARCHAR,
    行业名称 VARCHAR,
    公司数量 DOUBLE,
    纳入计算公司数量 DOUBLE,
    总市值_静态 DOUBLE,
    净利润_静态 DOUBLE,
    静态市盈率_加权平均 DOUBLE,
    静态市盈率_中位数 DOUBLE,
    静态市盈率_算术平均 DOUBLE
);


-- 接口: stock_new_gh_cninfo
-- 描述: 巨潮资讯-数据中心-新股数据-新股过会
-- 目标地址: https://webapi.cninfo.com.cn/#/xinguList

CREATE TABLE IF NOT EXISTS stock_new_gh_cninfo (
    公司名称 VARCHAR,
    上会日期 VARCHAR,
    审核类型 VARCHAR,
    审议内容 VARCHAR,
    审核结果 VARCHAR,
    审核公告日 VARCHAR
);


-- 接口: stock_new_ipo_cninfo
-- 描述: 巨潮资讯-数据中心-新股数据-新股发行
-- 目标地址: https://webapi.cninfo.com.cn/#/xinguList

CREATE TABLE IF NOT EXISTS stock_new_ipo_cninfo (
    证劵代码 VARCHAR,
    证券简称 VARCHAR,
    上市日期 VARCHAR,
    申购日期 VARCHAR,
    发行价 DOUBLE,
    总发行数量 DOUBLE,
    发行市盈率 DOUBLE,
    上网发行中签率 DOUBLE,
    摇号结果公告日 VARCHAR,
    中签公告日 VARCHAR,
    中签缴款日 VARCHAR,
    网上申购上限 DOUBLE,
    上网发行数量 DOUBLE
);


-- 接口: stock_share_hold_change_sse
-- 描述: 上海证券交易所-披露-监管信息公开-公司监管-董董监高人员股份变动
-- 目标地址: http://www.sse.com.cn/disclosure/credibility/supervision/change/

CREATE TABLE IF NOT EXISTS stock_share_hold_change_sse (
    公司代码 VARCHAR,
    公司名称 VARCHAR,
    姓名 VARCHAR,
    职务 VARCHAR,
    股票种类 VARCHAR,
    货币种类 VARCHAR,
    本次变动前持股数 BIGINT,
    变动数 BIGINT,
    本次变动平均价格 DOUBLE,
    变动后持股数 BIGINT,
    变动原因 VARCHAR,
    变动日期 VARCHAR,
    填报日期 VARCHAR
);


-- 接口: stock_share_hold_change_szse
-- 描述: 深圳证券交易所-信息披露-监管信息公开-董监高人员股份变动
-- 目标地址: http://www.szse.cn/disclosure/supervision/change/index.html

CREATE TABLE IF NOT EXISTS stock_share_hold_change_szse (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    董监高姓名 VARCHAR,
    变动日期 VARCHAR,
    变动股份数量 DOUBLE,
    成交均价 DOUBLE,
    变动原因 VARCHAR,
    变动比例 DOUBLE,
    当日结存股数 DOUBLE,
    股份变动人姓名 VARCHAR,
    职务 VARCHAR,
    变动人与董监高的关系 VARCHAR
);


-- 接口: stock_share_hold_change_bse
-- 描述: 北京证券交易所-信息披露-监管信息-董监高及相关人员持股变动
-- 目标地址: https://www.bse.cn/disclosure/djg_sharehold_change.html

CREATE TABLE IF NOT EXISTS stock_share_hold_change_bse (
    代码 VARCHAR,
    简称 VARCHAR,
    姓名 VARCHAR,
    职务 VARCHAR,
    变动日期 VARCHAR,
    变动股数 DOUBLE,
    变动前持股数 DOUBLE,
    变动后持股数 DOUBLE,
    变动均价 DOUBLE,
    变动原因 VARCHAR
);


-- 接口: stock_hold_num_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-股东股本-股东人数及持股集中度
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_hold_num_cninfo (
    证劵代码 VARCHAR,
    证券简称 VARCHAR,
    变动日期 VARCHAR,
    本期股东人数 BIGINT,
    上期股东人数 DOUBLE,
    股东人数增幅 DOUBLE,
    本期人均持股数量 BIGINT,
    上期人均持股数量 DOUBLE,
    人均持股数量增幅 DOUBLE
);


-- 接口: stock_hold_change_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-股东股本-股本变动
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_hold_change_cninfo (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    交易市场 VARCHAR,
    公告日期 VARCHAR,
    变动日期 VARCHAR,
    变动原因 VARCHAR,
    总股本 DOUBLE,
    已流通股份 DOUBLE,
    已流通比例 DOUBLE,
    流通受限股份 DOUBLE
);


-- 接口: stock_hold_control_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-股东股本-实际控制人持股变动
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_hold_control_cninfo (
    证劵代码 VARCHAR,
    证券简称 VARCHAR,
    变动日期 VARCHAR,
    实际控制人名称 VARCHAR,
    控股数量 DOUBLE,
    控股比例 DOUBLE,
    直接控制人名称 VARCHAR,
    控制类型 VARCHAR
);


-- 接口: stock_hold_management_detail_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-股东股本-高管持股变动明细
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_hold_management_detail_cninfo (
    证劵代码 VARCHAR,
    证券简称 VARCHAR,
    截止日期 VARCHAR,
    公告日期 VARCHAR,
    高管姓名 VARCHAR,
    董监高姓名 VARCHAR,
    董监高职务 VARCHAR,
    变动人与董监高关系 VARCHAR,
    期初持股数量 DOUBLE,
    期末持股数量 DOUBLE,
    变动数量 DOUBLE,
    变动比例 BIGINT,
    成交均价 DOUBLE,
    期末市值 DOUBLE,
    持股变动原因 VARCHAR,
    数据来源 VARCHAR
);


-- 接口: stock_hold_management_detail_em
-- 描述: 东方财富网-数据中心-特色数据-高管持股-董监高及相关人员持股变动明细
-- 目标地址: https://data.eastmoney.com/executive/list.html

CREATE TABLE IF NOT EXISTS stock_hold_management_detail_em (
    日期 VARCHAR,
    代码 VARCHAR,
    名称 VARCHAR,
    变动人 VARCHAR,
    变动股数 BIGINT,
    成交均价 BIGINT,
    变动金额 DOUBLE,
    变动原因 VARCHAR,
    变动比例 DOUBLE,
    变动后持股数 DOUBLE,
    持股种类 VARCHAR,
    董监高人员姓名 VARCHAR,
    职务 VARCHAR,
    变动人与董监高的关系 VARCHAR,
    开始时持有 DOUBLE,
    结束后持有 DOUBLE
);


-- 接口: stock_hold_management_person_em
-- 描述: 东方财富网-数据中心-特色数据-高管持股-人员增减持股变动明细
-- 目标地址: https://data.eastmoney.com/executive/personinfo.html?name=%E5%90%B4%E8%BF%9C&code=001308

CREATE TABLE IF NOT EXISTS stock_hold_management_person_em (
    日期 VARCHAR,
    代码 VARCHAR,
    名称 VARCHAR,
    变动人 VARCHAR,
    变动股数 BIGINT,
    成交均价 BIGINT,
    变动金额 DOUBLE,
    变动原因 VARCHAR,
    变动比例 DOUBLE,
    变动后持股数 DOUBLE,
    持股种类 VARCHAR,
    董监高人员姓名 VARCHAR,
    职务 VARCHAR,
    变动人与董监高的关系 VARCHAR,
    开始时持有 DOUBLE,
    结束后持有 DOUBLE
);


-- 接口: stock_cg_guarantee_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-公司治理-对外担保
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_cg_guarantee_cninfo (
    证劵代码 VARCHAR,
    证券简称 VARCHAR,
    公告统计区间 VARCHAR,
    担保笔数 BIGINT,
    担保金额 DOUBLE,
    归属于母公司所有者权益 DOUBLE,
    担保金融占净资产比例 DOUBLE
);


-- 接口: stock_cg_lawsuit_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-公司治理-公司诉讼
-- 目标地址: http://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_cg_lawsuit_cninfo (
    证劵代码 VARCHAR,
    证券简称 VARCHAR,
    公告统计区间 VARCHAR,
    诉讼次数 BIGINT,
    诉讼金额 DOUBLE
);


-- 接口: stock_cg_equity_mortgage_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-公司治理-股权质押
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS stock_cg_equity_mortgage_cninfo (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    公告日期 VARCHAR,
    出质人 VARCHAR,
    质权人 VARCHAR,
    质押数量 DOUBLE,
    占总股本比例 DOUBLE,
    质押解除数量 DOUBLE,
    质押事项 VARCHAR,
    累计质押占总股本比例 DOUBLE
);


-- 接口: stock_price_js
-- 描述: 美港电讯-美港目标价数据
-- 目标地址: https://www.ushknews.com/report.html

CREATE TABLE IF NOT EXISTS stock_price_js (
    日期 VARCHAR,
    个股名称 VARCHAR,
    评级 VARCHAR,
    先前目标价 DOUBLE,
    最新目标价 DOUBLE,
    机构名称 VARCHAR
);


-- 接口: stock_qsjy_em
-- 描述: 东方财富网-数据中心-特色数据-券商业绩月报
-- 目标地址: http://data.eastmoney.com/other/qsjy.html

CREATE TABLE IF NOT EXISTS stock_qsjy_em (
    简称 VARCHAR,
    代码 VARCHAR,
    当月净利润_净利润 DOUBLE,
    当月净利润_同比增长 DOUBLE,
    当月净利润_环比增长 DOUBLE,
    当年累计净利润_累计净利润 DOUBLE,
    当年累计净利润_同比增长 DOUBLE,
    当月营业收入_营业收入 DOUBLE,
    当月营业收入_环比增长 DOUBLE,
    当月营业收入_同比增长 DOUBLE,
    当年累计营业收入_累计营业收入 DOUBLE,
    当年累计营业收入_同比增长 DOUBLE,
    净资产_净资产 DOUBLE,
    净资产_同比增长 DOUBLE
);


-- 接口: stock_a_gxl_lg
-- 描述: 乐咕乐股-股息率-A 股股息率
-- 目标地址: https://legulegu.com/stockdata/guxilv

CREATE TABLE IF NOT EXISTS stock_a_gxl_lg (
    日期 VARCHAR,
    股息率 DOUBLE
);


-- 接口: stock_hk_gxl_lg
-- 描述: 乐咕乐股-股息率-恒生指数股息率
-- 目标地址: https://legulegu.com/stockdata/market/hk/dv/hsi

CREATE TABLE IF NOT EXISTS stock_hk_gxl_lg (
    日期 VARCHAR,
    股息率 DOUBLE
);


-- 接口: stock_a_congestion_lg
-- 描述: 乐咕乐股-大盘拥挤度
-- 目标地址: https://legulegu.com/stockdata/ashares-congestion

CREATE TABLE IF NOT EXISTS stock_a_congestion_lg (
    date VARCHAR,
    close DOUBLE,
    congestion DOUBLE
);


-- 接口: stock_ebs_lg
-- 描述: 乐咕乐股-股债利差
-- 目标地址: https://legulegu.com/stockdata/equity-bond-spread

CREATE TABLE IF NOT EXISTS stock_ebs_lg (
    日期 VARCHAR,
    沪深300指数 DOUBLE,
    股债利差 DOUBLE,
    股债利差均线 DOUBLE
);


-- 接口: stock_buffett_index_lg
-- 描述: 乐估乐股-底部研究-巴菲特指标
-- 目标地址: https://legulegu.com/stockdata/marketcap-gdp

CREATE TABLE IF NOT EXISTS stock_buffett_index_lg (
    日期 VARCHAR,
    收盘价 DOUBLE,
    总市值 DOUBLE,
    GDP DOUBLE,
    近十年分位数 DOUBLE,
    总历史分位数 DOUBLE
);


-- 接口: stock_a_ttm_lyr
-- 描述: 乐咕乐股-A 股等权重市盈率与中位数市盈率
-- 目标地址: https://www.legulegu.com/stockdata/a-ttm-lyr

CREATE TABLE IF NOT EXISTS stock_a_ttm_lyr (
    date VARCHAR,
    middlePETTM DOUBLE,
    averagePETTM DOUBLE,
    middlePELYR DOUBLE,
    averagePELYR DOUBLE,
    quantileInAllHistoryMiddlePeTtm DOUBLE,
    quantileInRecent10YearsMiddlePeTtm DOUBLE,
    quantileInAllHistoryAveragePeTtm DOUBLE,
    quantileInRecent10YearsAveragePeTtm DOUBLE,
    quantileInAllHistoryMiddlePeLyr DOUBLE,
    quantileInRecent10YearsMiddlePeLyr DOUBLE,
    quantileInAllHistoryAveragePeLyr DOUBLE,
    quantileInRecent10YearsAveragePeLyr DOUBLE,
    close DOUBLE
);


-- 接口: stock_a_all_pb
-- 描述: 乐咕乐股-A 股等权重与中位数市净率
-- 目标地址: https://www.legulegu.com/stockdata/all-pb

CREATE TABLE IF NOT EXISTS stock_a_all_pb (
    date VARCHAR,
    middlePB DOUBLE,
    equalWeightAveragePB DOUBLE,
    close DOUBLE,
    quantileInAllHistoryMiddlePB DOUBLE,
    quantileInRecent10YearsMiddlePB DOUBLE,
    quantileInAllHistoryEqualWeightAveragePB DOUBLE,
    quantileInRecent10YearsEqualWeightAveragePB DOUBLE
);


-- 接口: stock_market_pe_lg
-- 描述: 乐咕乐股-主板市盈率
-- 目标地址: https://legulegu.com/stockdata/shanghaiPE

CREATE TABLE IF NOT EXISTS stock_market_pe_lg (
    日期 VARCHAR,
    指数 DOUBLE,
    平均市盈率 DOUBLE
);


-- 接口: stock_index_pe_lg
-- 描述: 乐咕乐股-指数市盈率
-- 目标地址: https://legulegu.com/stockdata/sz50-ttm-lyr

CREATE TABLE IF NOT EXISTS stock_index_pe_lg (
    日期 VARCHAR,
    指数 DOUBLE,
    等权静态市盈率 DOUBLE,
    静态市盈率 DOUBLE,
    静态市盈率中位数 DOUBLE,
    等权滚动市盈率 DOUBLE,
    滚动市盈率 DOUBLE,
    滚动市盈率中位数 DOUBLE
);


-- 接口: stock_market_pb_lg
-- 描述: 乐咕乐股-主板市净率
-- 目标地址: https://legulegu.com/stockdata/shanghaiPB

CREATE TABLE IF NOT EXISTS stock_market_pb_lg (
    日期 VARCHAR,
    指数 DOUBLE,
    市净率 DOUBLE,
    等权市净率 DOUBLE,
    市净率中位数 DOUBLE
);


-- 接口: stock_index_pb_lg
-- 描述: 乐咕乐股-指数市净率
-- 目标地址: https://legulegu.com/stockdata/sz50-pb

CREATE TABLE IF NOT EXISTS stock_index_pb_lg (
    日期 VARCHAR,
    指数 DOUBLE,
    市净率 DOUBLE,
    等权市净率 DOUBLE,
    市净率中位数 DOUBLE
);


-- 接口: stock_zh_valuation_baidu
-- 描述: 百度股市通-A 股-财务报表-估值数据
-- 目标地址: https://gushitong.baidu.com/stock/ab-002044

CREATE TABLE IF NOT EXISTS stock_zh_valuation_baidu (
    date VARCHAR,
    value DOUBLE
);


-- 接口: stock_value_em
-- 描述: 东方财富网-数据中心-估值分析-每日互动-每日互动-估值分析
-- 目标地址: https://data.eastmoney.com/gzfx/detail/300766.html

CREATE TABLE IF NOT EXISTS stock_value_em (
    数据日期 VARCHAR,
    当日收盘价 DOUBLE,
    当日涨跌幅 DOUBLE,
    总市值 DOUBLE,
    流通市值 DOUBLE,
    总股本 DOUBLE,
    流通股本 DOUBLE,
    PE_TTM_ DOUBLE,
    PE_静_ DOUBLE,
    市净率 DOUBLE,
    PEG值 DOUBLE,
    市现率 DOUBLE,
    市销率 DOUBLE
);


-- 接口: stock_zh_vote_baidu
-- 描述: 百度股市通- A 股或指数-股评-投票
-- 目标地址: https://gushitong.baidu.com/index/ab-000001

CREATE TABLE IF NOT EXISTS stock_zh_vote_baidu (
    周期 VARCHAR,
    看涨 VARCHAR,
    看跌 VARCHAR,
    看涨比例 VARCHAR,
    看跌比例 VARCHAR
);


-- 接口: stock_hk_indicator_eniu
-- 描述: 亿牛网-港股个股指标: 市盈率, 市净率, 股息率, ROE, 市值
-- 目标地址: https://eniu.com/gu/hk01093/roe

CREATE TABLE IF NOT EXISTS stock_hk_indicator_eniu (
    _ VARCHAR
);


-- 接口: stock_hk_valuation_baidu
-- 描述: 百度股市通-港股-财务报表-估值数据
-- 目标地址: https://gushitong.baidu.com/stock/hk-06969

CREATE TABLE IF NOT EXISTS stock_hk_valuation_baidu (
    date VARCHAR,
    value DOUBLE
);


-- 接口: stock_us_valuation_baidu
-- 描述: 百度股市通-美股-财务报表-估值数据
-- 目标地址: https://gushitong.baidu.com/stock/us-NVDA

CREATE TABLE IF NOT EXISTS stock_us_valuation_baidu (
    date VARCHAR,
    value DOUBLE
);


-- 接口: stock_a_high_low_statistics
-- 描述: 不同市场的创新高和新低的股票数量
-- 目标地址: https://www.legulegu.com/stockdata/high-low-statistics

CREATE TABLE IF NOT EXISTS stock_a_high_low_statistics (
    date VARCHAR,
    close DOUBLE,
    high20 BIGINT,
    low20 BIGINT,
    high60 BIGINT,
    low60 BIGINT,
    high120 BIGINT,
    low120 BIGINT
);


-- 接口: stock_a_below_net_asset_statistics
-- 描述: 乐咕乐股-A 股破净股统计数据
-- 目标地址: https://www.legulegu.com/stockdata/below-net-asset-statistics

CREATE TABLE IF NOT EXISTS stock_a_below_net_asset_statistics (
    date VARCHAR,
    below_net_asset DOUBLE,
    total_company DOUBLE,
    below_net_asset_ratio DOUBLE
);


-- 接口: stock_report_fund_hold
-- 描述: 东方财富网-数据中心-主力数据-基金持仓
-- 目标地址: http://data.eastmoney.com/zlsj/2020-06-30-1-2.html

CREATE TABLE IF NOT EXISTS stock_report_fund_hold (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    持有基金家数 BIGINT,
    持股总数 BIGINT,
    持股市值 DOUBLE,
    持股变化 VARCHAR,
    持股变动数值 BIGINT,
    持股变动比例 DOUBLE
);


-- 接口: stock_report_fund_hold_detail
-- 描述: 东方财富网-数据中心-主力数据-基金持仓-基金持仓明细表
-- 目标地址: http://data.eastmoney.com/zlsj/ccjj/2020-12-31-008286.html

CREATE TABLE IF NOT EXISTS stock_report_fund_hold_detail (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    持股数 BIGINT,
    持股市值 DOUBLE,
    占总股本比例 DOUBLE,
    占流通股本比例 DOUBLE
);


-- 接口: stock_lhb_detail_em
-- 描述: 东方财富网-数据中心-龙虎榜单-龙虎榜详情
-- 目标地址: https://data.eastmoney.com/stock/tradedetail.html

CREATE TABLE IF NOT EXISTS stock_lhb_detail_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    上榜日 VARCHAR,
    解读 VARCHAR,
    收盘价 DOUBLE,
    涨跌幅 DOUBLE,
    龙虎榜净买额 DOUBLE,
    龙虎榜买入额 DOUBLE,
    龙虎榜卖出额 DOUBLE,
    龙虎榜成交额 DOUBLE,
    市场总成交额 BIGINT,
    净买额占总成交比 DOUBLE,
    成交额占总成交比 DOUBLE,
    换手率 DOUBLE,
    流通市值 DOUBLE,
    上榜原因 VARCHAR,
    上榜后1日 DOUBLE,
    上榜后2日 DOUBLE,
    上榜后5日 DOUBLE,
    上榜后10日 DOUBLE
);


-- 接口: stock_lhb_stock_statistic_em
-- 描述: 东方财富网-数据中心-龙虎榜单-个股上榜统计
-- 目标地址: https://data.eastmoney.com/stock/tradedetail.html

CREATE TABLE IF NOT EXISTS stock_lhb_stock_statistic_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最近上榜日 VARCHAR,
    收盘价 DOUBLE,
    涨跌幅 DOUBLE,
    上榜次数 BIGINT,
    龙虎榜净买额 DOUBLE,
    龙虎榜买入额 DOUBLE,
    龙虎榜卖出额 DOUBLE,
    龙虎榜总成交额 DOUBLE,
    买方机构次数 BIGINT,
    卖方机构次数 BIGINT,
    机构买入净额 DOUBLE,
    机构买入总额 DOUBLE,
    机构卖出总额 DOUBLE,
    近1个月涨跌幅 DOUBLE,
    近3个月涨跌幅 DOUBLE,
    近6个月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE
);


-- 接口: stock_lhb_jgmmtj_em
-- 描述: 东方财富网-数据中心-龙虎榜单-机构买卖每日统计
-- 目标地址: https://data.eastmoney.com/stock/jgmmtj.html

CREATE TABLE IF NOT EXISTS stock_lhb_jgmmtj_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    收盘价 DOUBLE,
    涨跌幅 DOUBLE,
    买方机构数 DOUBLE,
    卖方机构数 DOUBLE,
    机构买入总额 DOUBLE,
    机构卖出总额 DOUBLE,
    机构买入净额 DOUBLE,
    市场总成交额 DOUBLE,
    机构净买额占总成交额比 DOUBLE,
    换手率 DOUBLE,
    流通市值 DOUBLE,
    上榜原因 VARCHAR,
    上榜日期 VARCHAR
);


-- 接口: stock_lhb_jgstatistic_em
-- 描述: 东方财富网-数据中心-龙虎榜单-机构席位追踪
-- 目标地址: https://data.eastmoney.com/stock/jgstatistic.html

CREATE TABLE IF NOT EXISTS stock_lhb_jgstatistic_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    收盘价 DOUBLE,
    涨跌幅 DOUBLE,
    龙虎榜成交金额 DOUBLE,
    上榜次数 BIGINT,
    机构买入额 DOUBLE,
    机构买入次数 BIGINT,
    机构卖出额 DOUBLE,
    机构卖出次数 BIGINT,
    机构净买额 DOUBLE,
    近1个月涨跌幅 DOUBLE,
    近3个月涨跌幅 DOUBLE,
    近6个月涨跌幅 DOUBLE,
    近1年涨跌幅 DOUBLE
);


-- 接口: stock_lhb_hyyyb_em
-- 描述: 东方财富网-数据中心-龙虎榜单-每日活跃营业部
-- 目标地址: https://data.eastmoney.com/stock/hyyyb.html

CREATE TABLE IF NOT EXISTS stock_lhb_hyyyb_em (
    序号 BIGINT,
    营业部名称 VARCHAR,
    上榜日 VARCHAR,
    买入个股数 DOUBLE,
    卖出个股数 DOUBLE,
    买入总金额 DOUBLE,
    卖出总金额 DOUBLE,
    总买卖净额 DOUBLE,
    买入股票 VARCHAR
);


-- 接口: stock_lhb_yyb_detail_em
-- 描述: 东方财富网-数据中心-龙虎榜单-营业部历史交易明细-营业部交易明细
-- 目标地址: https://data.eastmoney.com/stock/lhb/yyb/10188715.html

CREATE TABLE IF NOT EXISTS stock_lhb_yyb_detail_em (
    序号 BIGINT,
    营业部代码 VARCHAR,
    营业部名称 VARCHAR,
    营业部简称 VARCHAR,
    交易日期 VARCHAR,
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    涨跌幅 DOUBLE,
    买入金额 DOUBLE,
    卖出金额 DOUBLE,
    净额 DOUBLE,
    上榜原因 VARCHAR,
    col_1日后涨跌幅 DOUBLE,
    col_2日后涨跌幅 DOUBLE,
    col_3日后涨跌幅 DOUBLE,
    col_5日后涨跌幅 DOUBLE,
    col_10日后涨跌幅 DOUBLE,
    col_20日后涨跌幅 DOUBLE,
    col_30日后涨跌幅 DOUBLE
);


-- 接口: stock_lhb_yybph_em
-- 描述: 东方财富网-数据中心-龙虎榜单-营业部排行
-- 目标地址: https://data.eastmoney.com/stock/yybph.html

CREATE TABLE IF NOT EXISTS stock_lhb_yybph_em (
    序号 BIGINT,
    营业部名称 VARCHAR,
    上榜后1天_买入次数 BIGINT,
    上榜后1天_平均涨幅 DOUBLE,
    上榜后1天_上涨概率 DOUBLE,
    上榜后2天_买入次数 BIGINT,
    上榜后2天_平均涨幅 DOUBLE,
    上榜后2天_上涨概率 DOUBLE,
    上榜后3天_买入次数 BIGINT,
    上榜后3天_平均涨幅 DOUBLE,
    上榜后3天_上涨概率 DOUBLE,
    上榜后4天_买入次数 BIGINT,
    上榜后4天_平均涨幅 DOUBLE,
    上榜后4天_上涨概率 DOUBLE,
    上榜后10天_买入次数 BIGINT,
    上榜后10天_平均涨幅 DOUBLE,
    上榜后10天_上涨概率 DOUBLE
);


-- 接口: stock_lhb_traderstatistic_em
-- 描述: 东方财富网-数据中心-龙虎榜单-营业部统计
-- 目标地址: https://data.eastmoney.com/stock/traderstatistic.html

CREATE TABLE IF NOT EXISTS stock_lhb_traderstatistic_em (
    序号 BIGINT,
    营业部名称 VARCHAR,
    龙虎榜成交金额 DOUBLE,
    上榜次数 BIGINT,
    买入额 DOUBLE,
    买入次数 BIGINT,
    卖出额 DOUBLE,
    卖出次数 BIGINT
);


-- 接口: stock_lhb_stock_detail_em
-- 描述: 东方财富网-数据中心-龙虎榜单-个股龙虎榜详情
-- 目标地址: https://data.eastmoney.com/stock/lhb/600077.html

CREATE TABLE IF NOT EXISTS stock_lhb_stock_detail_em (
    序号 BIGINT,
    交易营业部名称 VARCHAR,
    买入金额 DOUBLE,
    买入金额_占总成交比例 DOUBLE,
    卖出金额_占总成交比例 DOUBLE,
    净额 DOUBLE,
    类型 VARCHAR
);


-- 接口: stock_lh_yyb_most
-- 描述: 龙虎榜-营业部排行-上榜次数最多
-- 目标地址: https://data.10jqka.com.cn/market/longhu/

CREATE TABLE IF NOT EXISTS stock_lh_yyb_most (
    序号 BIGINT,
    营业部名称 VARCHAR,
    上榜次数 BIGINT,
    合计动用资金 VARCHAR,
    年内上榜次数 BIGINT,
    年内买入股票只数 BIGINT,
    年内3日跟买成功率 VARCHAR
);


-- 接口: stock_lh_yyb_capital
-- 描述: 龙虎榜-营业部排行-资金实力最强
-- 目标地址: https://data.10jqka.com.cn/market/longhu/

CREATE TABLE IF NOT EXISTS stock_lh_yyb_capital (
    序号 BIGINT,
    营业部名称 VARCHAR,
    今日最高操作 BIGINT,
    今日最高金额 VARCHAR,
    今日最高买入金额 VARCHAR,
    累计参与金额 VARCHAR,
    累计买入金额 VARCHAR
);


-- 接口: stock_lh_yyb_control
-- 描述: 龙虎榜-营业部排行-抱团操作实力
-- 目标地址: https://data.10jqka.com.cn/market/longhu/

CREATE TABLE IF NOT EXISTS stock_lh_yyb_control (
    序号 BIGINT,
    营业部名称 VARCHAR,
    携手营业部家数 BIGINT,
    年内最佳携手对象 VARCHAR,
    年内最佳携手股票数 BIGINT,
    年内最佳携手成功率 VARCHAR
);


-- 接口: stock_lhb_detail_daily_sina
-- 描述: 新浪财经-龙虎榜-每日详情
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/go.php/vInvestConsult/kind/lhb/index.phtml

CREATE TABLE IF NOT EXISTS stock_lhb_detail_daily_sina (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    收盘价 DOUBLE,
    对应值 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    指标 VARCHAR
);


-- 接口: stock_lhb_ggtj_sina
-- 描述: 新浪财经-龙虎榜-个股上榜统计
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/go.php/vLHBData/kind/ggtj/index.phtml

CREATE TABLE IF NOT EXISTS stock_lhb_ggtj_sina (
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    上榜次数 BIGINT,
    累积购买额 DOUBLE,
    累积卖出额 DOUBLE,
    净额 DOUBLE,
    买入席位数 BIGINT,
    卖出席位数 BIGINT
);


-- 接口: stock_lhb_yytj_sina
-- 描述: 新浪财经-龙虎榜-营业上榜统计
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/go.php/vLHBData/kind/yytj/index.phtml

CREATE TABLE IF NOT EXISTS stock_lhb_yytj_sina (
    营业部名称 VARCHAR,
    上榜次数 BIGINT,
    累积购买额 DOUBLE,
    买入席位数 BIGINT,
    累积卖出额 DOUBLE,
    卖出席位数 BIGINT,
    买入前三股票 VARCHAR
);


-- 接口: stock_lhb_jgzz_sina
-- 描述: 新浪财经-龙虎榜-机构席位追踪
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/go.php/vLHBData/kind/jgzz/index.phtml

CREATE TABLE IF NOT EXISTS stock_lhb_jgzz_sina (
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    累积买入额 DOUBLE,
    买入次数 DOUBLE,
    累积卖出额 DOUBLE,
    卖出次数 DOUBLE,
    净额 DOUBLE
);


-- 接口: stock_lhb_jgmx_sina
-- 描述: 新浪财经-龙虎榜-机构席位成交明细
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/go.php/vLHBData/kind/jgzz/index.phtml

CREATE TABLE IF NOT EXISTS stock_lhb_jgmx_sina (
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    交易日期 VARCHAR,
    机构席位买入额 DOUBLE,
    机构席位卖出额 DOUBLE,
    类型 VARCHAR
);


-- 接口: stock_ipo_declare_em
-- 描述: 东方财富网-数据中心-新股申购-首发申报信息-首发申报企业信息
-- 目标地址: https://data.eastmoney.com/xg/xg/sbqy.html

CREATE TABLE IF NOT EXISTS stock_ipo_declare_em (
    序号 BIGINT,
    企业名称 VARCHAR,
    最新状态 VARCHAR,
    注册地 VARCHAR,
    保荐机构 VARCHAR,
    律师事务所 VARCHAR,
    会计师事务所 VARCHAR,
    拟上市地点 VARCHAR,
    更新日期 VARCHAR,
    招股说明书 VARCHAR
);


-- 接口: stock_register_all_em
-- 描述: 东方财富网-数据中心-新股数据-IPO审核信息-全部
-- 目标地址: https://data.eastmoney.com/xg/ipo/

CREATE TABLE IF NOT EXISTS stock_register_all_em (
    序号 BIGINT,
    企业名称 VARCHAR,
    最新状态 VARCHAR,
    注册地 VARCHAR,
    行业 VARCHAR,
    保荐机构 VARCHAR,
    律师事务所 VARCHAR,
    会计师事务所 VARCHAR,
    更新日期 VARCHAR,
    受理日期 VARCHAR,
    拟上市地点 VARCHAR,
    招股说明书 VARCHAR
);


-- 接口: stock_register_kcb
-- 描述: 东方财富网-数据中心-新股数据-IPO审核信息-科创板
-- 目标地址: https://data.eastmoney.com/xg/ipo/

CREATE TABLE IF NOT EXISTS stock_register_kcb (
    序号 BIGINT,
    发行人全称 VARCHAR,
    审核状态 VARCHAR,
    注册地 VARCHAR,
    证监会行业 VARCHAR,
    保荐机构 VARCHAR,
    律师事务所 VARCHAR,
    会计师事务所 VARCHAR,
    更新日期 VARCHAR,
    受理日期 VARCHAR,
    拟上市地点 VARCHAR,
    招股说明书 VARCHAR
);


-- 接口: stock_register_cyb
-- 描述: 东方财富网-数据中心-新股数据-IPO审核信息-创业板
-- 目标地址: https://data.eastmoney.com/xg/ipo/

CREATE TABLE IF NOT EXISTS stock_register_cyb (
    序号 INTEGER,
    发行人全称 VARCHAR,
    审核状态 VARCHAR,
    注册地 VARCHAR,
    证监会行业 VARCHAR,
    保荐机构 VARCHAR,
    律师事务所 VARCHAR,
    会计师事务所 VARCHAR,
    更新日期 VARCHAR,
    受理日期 VARCHAR,
    拟上市地点 VARCHAR,
    招股说明书 VARCHAR
);


-- 接口: stock_register_sh
-- 描述: 东方财富网-数据中心-新股数据-IPO审核信息-上海主板
-- 目标地址: https://data.eastmoney.com/xg/ipo/

CREATE TABLE IF NOT EXISTS stock_register_sh (
    序号 INTEGER,
    发行人全称 VARCHAR,
    审核状态 VARCHAR,
    注册地 VARCHAR,
    证监会行业 VARCHAR,
    保荐机构 VARCHAR,
    律师事务所 VARCHAR,
    会计师事务所 VARCHAR,
    更新日期 VARCHAR,
    受理日期 VARCHAR,
    拟上市地点 VARCHAR,
    招股说明书 VARCHAR
);


-- 接口: stock_register_sz
-- 描述: 东方财富网-数据中心-新股数据-IPO审核信息-深圳主板
-- 目标地址: https://data.eastmoney.com/xg/ipo/

CREATE TABLE IF NOT EXISTS stock_register_sz (
    序号 INTEGER,
    发行人全称 VARCHAR,
    审核状态 VARCHAR,
    注册地 VARCHAR,
    证监会行业 VARCHAR,
    保荐机构 VARCHAR,
    律师事务所 VARCHAR,
    会计师事务所 VARCHAR,
    更新日期 VARCHAR,
    受理日期 VARCHAR,
    拟上市地点 VARCHAR,
    招股说明书 VARCHAR
);


-- 接口: stock_register_bj
-- 描述: 东方财富网-数据中心-新股数据-IPO审核信息-北交所
-- 目标地址: https://data.eastmoney.com/xg/ipo/

CREATE TABLE IF NOT EXISTS stock_register_bj (
    序号 INTEGER,
    发行人全称 VARCHAR,
    审核状态 VARCHAR,
    注册地 VARCHAR,
    证监会行业 VARCHAR,
    保荐机构 VARCHAR,
    律师事务所 VARCHAR,
    会计师事务所 VARCHAR,
    更新日期 VARCHAR,
    受理日期 VARCHAR,
    拟上市地点 VARCHAR,
    招股说明书 VARCHAR
);


-- 接口: stock_register_db
-- 描述: 东方财富网-数据中心-新股数据-注册制审核-达标企业
-- 目标地址: https://data.eastmoney.com/xg/cyb/

CREATE TABLE IF NOT EXISTS stock_register_db (
    序号 INTEGER,
    企业名称 VARCHAR,
    经营范围 VARCHAR,
    近三年营业收入_2019 DOUBLE,
    近三年净利润_2019 DOUBLE,
    近三年研发费用_2019 VARCHAR,
    近三年营业收入_2018 DOUBLE,
    近三年净利润_2018 DOUBLE,
    近三年研发费用_2018 VARCHAR,
    近三年营业收入_2017 VARCHAR,
    近三年净利润_2017 VARCHAR,
    近三年研发费用_2017 VARCHAR,
    近两年累计净利润 DOUBLE
);


-- 接口: stock_qbzf_em
-- 描述: 东方财富网-数据中心-新股数据-增发-全部增发
-- 目标地址: https://data.eastmoney.com/other/gkzf.html

CREATE TABLE IF NOT EXISTS stock_qbzf_em (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    增发代码 VARCHAR,
    发行方式 VARCHAR,
    发行总数 BIGINT,
    网上发行 VARCHAR,
    发行价格 DOUBLE,
    最新价 DOUBLE,
    发行日期 VARCHAR,
    增发上市日期 VARCHAR,
    锁定期 VARCHAR
);


-- 接口: stock_pg_em
-- 描述: 东方财富网-数据中心-新股数据-配股
-- 目标地址: https://data.eastmoney.com/xg/pg/

CREATE TABLE IF NOT EXISTS stock_pg_em (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    配售代码 VARCHAR,
    配股数量 BIGINT,
    配股比例 VARCHAR,
    配股价 DOUBLE,
    最新价 DOUBLE,
    配股前总股本 BIGINT,
    配股后总股本 BIGINT,
    股权登记日 VARCHAR,
    缴款起始日期 VARCHAR,
    缴款截止日期 VARCHAR,
    上市日 VARCHAR
);


-- 接口: stock_repurchase_em
-- 描述: 东方财富网-数据中心-股票回购-股票回购数据
-- 目标地址: https://data.eastmoney.com/gphg/hglist.html

CREATE TABLE IF NOT EXISTS stock_repurchase_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    最新价 DOUBLE,
    计划回购价格区间 DOUBLE,
    计划回购数量区间_下限 DOUBLE,
    计划回购数量区间_上限 DOUBLE,
    占公告前一日总股本比例_下限 DOUBLE,
    占公告前一日总股本比例_上限 DOUBLE,
    计划回购金额区间_下限 DOUBLE,
    计划回购金额区间_上限 DOUBLE,
    回购起始时间 VARCHAR,
    实施进度 VARCHAR,
    已回购股份价格区间_下限 DOUBLE,
    已回购股份价格区间_上限 DOUBLE,
    已回购股份数量 DOUBLE,
    已回购金额 DOUBLE,
    最新公告日期 VARCHAR
);


-- 接口: stock_zh_a_gbjg_em
-- 描述: 东方财富-A股数据-股本结构
-- 目标地址: https://emweb.securities.eastmoney.com/pc_hsf10/pages/index.html#/gbjg

CREATE TABLE IF NOT EXISTS stock_zh_a_gbjg_em (
    变更日期 VARCHAR,
    总股本 BIGINT,
    流通受限股份 DOUBLE,
    其他内资持股_受限_ DOUBLE,
    境内法人持股_受限_ DOUBLE,
    境内自然人持股_受限_ DOUBLE,
    已流通股份 DOUBLE,
    已上市流通A股 BIGINT,
    变动原因 VARCHAR
);


-- 接口: stock_dzjy_sctj
-- 描述: 东方财富网-数据中心-大宗交易-市场统计
-- 目标地址: https://data.eastmoney.com/dzjy/dzjy_sctj.html

CREATE TABLE IF NOT EXISTS stock_dzjy_sctj (
    序号 BIGINT,
    交易日期 VARCHAR,
    上证指数 DOUBLE,
    上证指数涨跌幅 DOUBLE,
    大宗交易成交总额 DOUBLE,
    溢价成交总额 DOUBLE,
    溢价成交总额占比 DOUBLE,
    折价成交总额 DOUBLE,
    折价成交总额占比 DOUBLE
);


-- 接口: stock_dzjy_mrmx
-- 描述: 东方财富网-数据中心-大宗交易-每日明细
-- 目标地址: https://data.eastmoney.com/dzjy/dzjy_mrmx.html

CREATE TABLE IF NOT EXISTS stock_dzjy_mrmx (
    序号 BIGINT,
    交易日期 VARCHAR,
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    涨跌幅 DOUBLE,
    收盘价 DOUBLE,
    成交价 DOUBLE,
    折溢率 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    成交额_流通市值 DOUBLE,
    买方营业部 VARCHAR,
    卖方营业部 VARCHAR
);


-- 接口: stock_dzjy_mrtj
-- 描述: 东方财富网-数据中心-大宗交易-每日统计
-- 目标地址: https://data.eastmoney.com/dzjy/dzjy_mrtj.html

CREATE TABLE IF NOT EXISTS stock_dzjy_mrtj (
    序号 BIGINT,
    交易日期 VARCHAR,
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    涨跌幅 DOUBLE,
    收盘价 DOUBLE,
    成交均价 DOUBLE,
    折溢率 DOUBLE,
    成交笔数 BIGINT,
    成交总量 DOUBLE,
    成交总额 DOUBLE,
    成交总额_流通市值 DOUBLE
);


-- 接口: stock_dzjy_hygtj
-- 描述: 东方财富网-数据中心-大宗交易-活跃 A 股统计
-- 目标地址: https://data.eastmoney.com/dzjy/dzjy_hygtj.html

CREATE TABLE IF NOT EXISTS stock_dzjy_hygtj (
    序号 BIGINT,
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    最近上榜日 VARCHAR,
    上榜次数_总计 BIGINT,
    上榜次数_溢价 BIGINT,
    上榜次数_折价 BIGINT,
    总成交额 DOUBLE,
    折溢率 DOUBLE,
    成交总额_流通市值 DOUBLE,
    上榜日后平均涨跌幅_1日 DOUBLE,
    上榜日后平均涨跌幅_5日 DOUBLE,
    上榜日后平均涨跌幅_10日 DOUBLE,
    上榜日后平均涨跌幅_20日 DOUBLE
);


-- 接口: stock_dzjy_hyyybtj
-- 描述: 东方财富网-数据中心-大宗交易-活跃营业部统计
-- 目标地址: https://data.eastmoney.com/dzjy/dzjy_hyyybtj.html

CREATE TABLE IF NOT EXISTS stock_dzjy_hyyybtj (
    序号 BIGINT,
    营业部名称 VARCHAR,
    最近上榜日 VARCHAR,
    次数总计_买入 DOUBLE,
    次数总计_卖出 DOUBLE,
    成交金额统计_买入 DOUBLE,
    成交金额统计_卖出 DOUBLE,
    成交金额统计_净买入额 DOUBLE,
    买入的股票 VARCHAR
);


-- 接口: stock_dzjy_yybph
-- 描述: 东方财富网-数据中心-大宗交易-营业部排行
-- 目标地址: https://data.eastmoney.com/dzjy/dzjy_yybph.html

CREATE TABLE IF NOT EXISTS stock_dzjy_yybph (
    序号 BIGINT,
    营业部名称 VARCHAR,
    上榜后1天_买入次数 DOUBLE,
    上榜后1天_平均涨幅 DOUBLE,
    上榜后1天_上涨概率 DOUBLE,
    上榜后5天_买入次数 DOUBLE,
    上榜后5天_平均涨幅 DOUBLE,
    上榜后5天_上涨概率 DOUBLE,
    上榜后10天_买入次数 DOUBLE,
    上榜后10天_平均涨幅 DOUBLE,
    上榜后10天_上涨概率 DOUBLE,
    上榜后20天_买入次数 DOUBLE,
    上榜后20天_平均涨幅 DOUBLE,
    上榜后20天_上涨概率 DOUBLE
);


-- 接口: stock_yzxdr_em
-- 描述: 东方财富网-数据中心-特色数据-一致行动人
-- 目标地址: http://data.eastmoney.com/yzxdr/

CREATE TABLE IF NOT EXISTS stock_yzxdr_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    一致行动人 VARCHAR,
    股东排名 VARCHAR,
    持股数量 BIGINT,
    持股比例 DOUBLE,
    持股数量变动 VARCHAR,
    行业 VARCHAR,
    公告日期 VARCHAR
);


-- 接口: stock_margin_ratio_pa
-- 描述: 融资融券-标的证券名单及保证金比例查询
-- 目标地址: https://stock.pingan.com/static/webinfo/margin/business.html?businessType=0

CREATE TABLE IF NOT EXISTS stock_margin_ratio_pa (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    融资比例 DOUBLE,
    融券比例 DOUBLE
);


-- 接口: stock_margin_account_info
-- 描述: 东方财富网-数据中心-融资融券-融资融券账户统计-两融账户信息
-- 目标地址: https://data.eastmoney.com/rzrq/zhtjday.html

CREATE TABLE IF NOT EXISTS stock_margin_account_info (
    日期 VARCHAR,
    融资余额 DOUBLE,
    融券余额 DOUBLE,
    融资买入额 DOUBLE,
    融券卖出额 DOUBLE,
    证券公司数量 DOUBLE,
    营业部数量 DOUBLE,
    个人投资者数量 DOUBLE,
    机构投资者数量 DOUBLE,
    参与交易的投资者数量 DOUBLE,
    有融资融券负债的投资者数量 DOUBLE,
    担保物总价值 DOUBLE,
    平均维持担保比例 DOUBLE
);


-- 接口: stock_margin_sse
-- 描述: 上海证券交易所-融资融券数据-融资融券汇总数据
-- 目标地址: http://www.sse.com.cn/market/othersdata/margin/sum/

CREATE TABLE IF NOT EXISTS stock_margin_sse (
    信用交易日期 VARCHAR,
    融资余额 BIGINT,
    融资买入额 BIGINT,
    融券余量 BIGINT,
    融券余量金额 BIGINT,
    融券卖出量 BIGINT,
    融资融券余额 BIGINT
);


-- 接口: stock_margin_detail_sse
-- 描述: 上海证券交易所-融资融券数据-融资融券明细数据
-- 目标地址: http://www.sse.com.cn/market/othersdata/margin/detail/

CREATE TABLE IF NOT EXISTS stock_margin_detail_sse (
    信用交易日期 VARCHAR,
    标的证券代码 VARCHAR,
    标的证券简称 VARCHAR,
    融资余额 BIGINT,
    融资买入额 BIGINT,
    融资偿还额 BIGINT,
    融券余量 BIGINT,
    融券卖出量 BIGINT,
    融券偿还量 BIGINT
);


-- 接口: stock_margin_szse
-- 描述: 深圳证券交易所-融资融券数据-融资融券汇总数据
-- 目标地址: https://www.szse.cn/disclosure/margin/margin/index.html

CREATE TABLE IF NOT EXISTS stock_margin_szse (
    融资买入额 DOUBLE,
    融资余额 DOUBLE,
    融券卖出量 DOUBLE,
    融券余量 DOUBLE,
    融券余额 DOUBLE,
    融资融券余额 DOUBLE
);


-- 接口: stock_margin_detail_szse
-- 描述: 深证证券交易所-融资融券数据-融资融券交易明细数据
-- 目标地址: https://www.szse.cn/disclosure/margin/margin/index.html

CREATE TABLE IF NOT EXISTS stock_margin_detail_szse (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    融资买入额 BIGINT,
    融资余额 BIGINT,
    融券卖出量 BIGINT,
    融券余量 BIGINT,
    融券余额 BIGINT,
    融资融券余额 BIGINT
);


-- 接口: stock_margin_underlying_info_szse
-- 描述: 深圳证券交易所-融资融券数据-标的证券信息
-- 目标地址: https://www.szse.cn/disclosure/margin/object/index.html

CREATE TABLE IF NOT EXISTS stock_margin_underlying_info_szse (
    证券代码 VARCHAR,
    证券简称 VARCHAR,
    融资标的 VARCHAR,
    融券标的 VARCHAR,
    当日可融资 VARCHAR,
    当日可融券 VARCHAR,
    融券卖出价格限制 VARCHAR,
    涨跌幅限制 VARCHAR
);


-- 接口: stock_profit_forecast_em
-- 描述: 东方财富网-数据中心-研究报告-盈利预测; 该数据源网页端返回数据有异常, 本接口已修复该异常
-- 目标地址: http://data.eastmoney.com/report/profitforecast.jshtml

CREATE TABLE IF NOT EXISTS stock_profit_forecast_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    研报数 BIGINT,
    机构投资评级_近六个月__买入 DOUBLE,
    机构投资评级_近六个月__增持 DOUBLE,
    机构投资评级_近六个月__中性 DOUBLE,
    机构投资评级_近六个月__减持 BIGINT,
    机构投资评级_近六个月__卖出 BIGINT,
    xxxx预测每股收益 DOUBLE,
    xxxx预测每股收益 DOUBLE,
    xxxx预测每股收益 DOUBLE,
    xxxx预测每股收益 DOUBLE
);


-- 接口: stock_hk_profit_forecast_et
-- 描述: 经济通-公司资料-盈利预测
-- 目标地址: https://www.etnet.com.hk/www/sc/stocks/realtime/quote_profit.php?code=9999

CREATE TABLE IF NOT EXISTS stock_hk_profit_forecast_et (
    财政年度 VARCHAR,
    纯利_亏损 DOUBLE,
    每股盈利 DOUBLE,
    每股派息 DOUBLE,
    证券商 VARCHAR,
    评级 VARCHAR,
    目标价 DOUBLE,
    更新日期 VARCHAR
);


-- 接口: stock_profit_forecast_ths
-- 描述: 同花顺-盈利预测
-- 目标地址: http://basic.10jqka.com.cn/new/600519/worth.html

CREATE TABLE IF NOT EXISTS stock_profit_forecast_ths (
    年度 VARCHAR,
    预测机构数 BIGINT,
    最小值 DOUBLE,
    均值 DOUBLE,
    最大值 DOUBLE,
    行业平均数 DOUBLE
);


-- 接口: stock_board_concept_index_ths
-- 描述: 同花顺-板块-概念板块-指数日频率数据
-- 目标地址: https://q.10jqka.com.cn/gn/detail/code/301558

CREATE TABLE IF NOT EXISTS stock_board_concept_index_ths (
    日期 VARCHAR,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    收盘价 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE
);


-- 接口: stock_board_concept_info_ths
-- 描述: 同花顺-板块-概念板块-板块简介
-- 目标地址: http://q.10jqka.com.cn/gn/detail/code/301558/

CREATE TABLE IF NOT EXISTS stock_board_concept_info_ths (
    项目 VARCHAR,
    值 DOUBLE
);


-- 接口: stock_board_concept_name_em
-- 描述: 东方财富网-行情中心-沪深京板块-概念板块
-- 目标地址: https://quote.eastmoney.com/center/boardlist.html#concept_board

CREATE TABLE IF NOT EXISTS stock_board_concept_name_em (
    排名 BIGINT,
    板块名称 VARCHAR,
    板块代码 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    总市值 BIGINT,
    换手率 DOUBLE,
    上涨家数 BIGINT,
    下跌家数 BIGINT,
    领涨股票 VARCHAR,
    领涨股票_涨跌幅 DOUBLE
);


-- 接口: stock_board_concept_spot_em
-- 描述: 东方财富网-行情中心-沪深京板块-概念板块-实时行情
-- 目标地址: https://quote.eastmoney.com/bk/90.BK0818.html

CREATE TABLE IF NOT EXISTS stock_board_concept_spot_em (
    item VARCHAR,
    value DOUBLE
);


-- 接口: stock_board_concept_cons_em
-- 描述: 东方财富-沪深板块-概念板块-板块成份
-- 目标地址: http://quote.eastmoney.com/center/boardlist.html#boards-BK06551

CREATE TABLE IF NOT EXISTS stock_board_concept_cons_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE
);


-- 接口: stock_board_concept_hist_em
-- 描述: 东方财富-沪深板块-概念板块-历史行情数据
-- 目标地址: http://quote.eastmoney.com/bk/90.BK0715.html

CREATE TABLE IF NOT EXISTS stock_board_concept_hist_em (
    日期 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    振幅 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_board_concept_hist_min_em
-- 描述: 东方财富-沪深板块-概念板块-分时历史行情数据
-- 目标地址: http://quote.eastmoney.com/bk/90.BK0715.html

CREATE TABLE IF NOT EXISTS stock_board_concept_hist_min_em (
    日期时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_concept_cons_futu
-- 描述: 富途牛牛-主题投资-概念板块-成分股
-- 目标地址: https://www.futunn.com/quote/sparks-us

CREATE TABLE IF NOT EXISTS stock_concept_cons_futu (
    代码 VARCHAR,
    股票名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 VARCHAR,
    成交量 VARCHAR,
    成交额 VARCHAR
);


-- 接口: stock_board_industry_summary_ths
-- 描述: 同花顺-同花顺行业一览表
-- 目标地址: https://q.10jqka.com.cn/thshy/

CREATE TABLE IF NOT EXISTS stock_board_industry_summary_ths (
    序号 BIGINT,
    板块 VARCHAR,
    涨跌幅 VARCHAR,
    总成交量 DOUBLE,
    总成交额 DOUBLE,
    净流入 DOUBLE,
    上涨家数 DOUBLE,
    下跌家数 DOUBLE,
    均价 DOUBLE,
    领涨股 DOUBLE,
    领涨股_最新价 VARCHAR,
    领涨股_涨跌幅 VARCHAR
);


-- 接口: stock_board_industry_index_ths
-- 描述: 同花顺-板块-行业板块-指数日频率数据
-- 目标地址: https://q.10jqka.com.cn/thshy/detail/code/881270/

CREATE TABLE IF NOT EXISTS stock_board_industry_index_ths (
    日期 VARCHAR,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    收盘价 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE
);


-- 接口: stock_board_industry_name_em
-- 描述: 东方财富-沪深京板块-行业板块
-- 目标地址: https://quote.eastmoney.com/center/boardlist.html#industry_board

CREATE TABLE IF NOT EXISTS stock_board_industry_name_em (
    排名 BIGINT,
    板块名称 VARCHAR,
    板块代码 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    总市值 BIGINT,
    换手率 DOUBLE,
    上涨家数 BIGINT,
    下跌家数 BIGINT,
    领涨股票 VARCHAR,
    领涨股票_涨跌幅 DOUBLE
);


-- 接口: stock_board_industry_spot_em
-- 描述: 东方财富网-沪深板块-行业板块-实时行情
-- 目标地址: https://quote.eastmoney.com/bk/90.BK1027.html

CREATE TABLE IF NOT EXISTS stock_board_industry_spot_em (
    item VARCHAR,
    value DOUBLE
);


-- 接口: stock_board_industry_cons_em
-- 描述: 东方财富-沪深板块-行业板块-板块成份
-- 目标地址: https://data.eastmoney.com/bkzj/BK1027.html

CREATE TABLE IF NOT EXISTS stock_board_industry_cons_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    换手率 DOUBLE,
    市盈率_动态 DOUBLE,
    市净率 DOUBLE
);


-- 接口: stock_board_industry_hist_em
-- 描述: 东方财富-沪深板块-行业板块-历史行情数据
-- 目标地址: https://quote.eastmoney.com/bk/90.BK1027.html

CREATE TABLE IF NOT EXISTS stock_board_industry_hist_em (
    日期 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    涨跌幅 DOUBLE,
    涨跌额 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    振幅 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_board_industry_hist_min_em
-- 描述: 东方财富-沪深板块-行业板块-分时历史行情数据
-- 目标地址: http://quote.eastmoney.com/bk/90.BK1027.html

CREATE TABLE IF NOT EXISTS stock_board_industry_hist_min_em (
    日期时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_hot_follow_xq
-- 描述: 雪球-沪深股市-热度排行榜-关注排行榜
-- 目标地址: https://xueqiu.com/hq

CREATE TABLE IF NOT EXISTS stock_hot_follow_xq (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    关注 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_hot_tweet_xq
-- 描述: 雪球-沪深股市-热度排行榜-讨论排行榜
-- 目标地址: https://xueqiu.com/hq

CREATE TABLE IF NOT EXISTS stock_hot_tweet_xq (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    关注 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_hot_deal_xq
-- 描述: 雪球-沪深股市-热度排行榜-交易排行榜
-- 目标地址: https://xueqiu.com/hq

CREATE TABLE IF NOT EXISTS stock_hot_deal_xq (
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    关注 DOUBLE,
    最新价 DOUBLE
);


-- 接口: stock_hot_rank_em
-- 描述: 东方财富网站-股票热度
-- 目标地址: http://guba.eastmoney.com/rank/

CREATE TABLE IF NOT EXISTS stock_hot_rank_em (
    当前排名 BIGINT,
    代码 VARCHAR,
    股票名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: stock_hot_up_em
-- 描述: 东方财富-个股人气榜-飙升榜
-- 目标地址: http://guba.eastmoney.com/rank/

CREATE TABLE IF NOT EXISTS stock_hot_up_em (
    排名较昨日变动 BIGINT,
    当前排名 BIGINT,
    代码 VARCHAR,
    股票名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: stock_hk_hot_rank_em
-- 描述: 东方财富-个股人气榜-人气榜-港股市场
-- 目标地址: https://guba.eastmoney.com/rank/

CREATE TABLE IF NOT EXISTS stock_hk_hot_rank_em (
    当前排名 BIGINT,
    代码 VARCHAR,
    股票名称 VARCHAR,
    最新价 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: stock_hot_rank_detail_em
-- 描述: 东方财富网-股票热度-历史趋势及粉丝特征
-- 目标地址: http://guba.eastmoney.com/rank/stock?code=000665

CREATE TABLE IF NOT EXISTS stock_hot_rank_detail_em (
    时间 VARCHAR,
    排名 BIGINT,
    证券代码 VARCHAR,
    新晋粉丝 DOUBLE,
    铁杆粉丝 DOUBLE
);


-- 接口: stock_hk_hot_rank_detail_em
-- 描述: 东方财富网-股票热度-历史趋势
-- 目标地址: https://guba.eastmoney.com/rank/stock?code=HK_00700

CREATE TABLE IF NOT EXISTS stock_hk_hot_rank_detail_em (
    时间 VARCHAR,
    排名 BIGINT,
    证券代码 VARCHAR
);


-- 接口: stock_irm_cninfo
-- 描述: 互动易-提问
-- 目标地址: https://irm.cninfo.com.cn/

CREATE TABLE IF NOT EXISTS stock_irm_cninfo (
    股票代码 VARCHAR,
    公司简称 VARCHAR,
    行业 VARCHAR,
    行业代码 VARCHAR,
    问题 VARCHAR,
    提问者 VARCHAR,
    来源 VARCHAR,
    提问时间 VARCHAR,
    更新时间 VARCHAR,
    提问者编号 VARCHAR,
    问题编号 VARCHAR,
    回答ID VARCHAR,
    回答内容 VARCHAR,
    回答者 VARCHAR
);


-- 接口: stock_irm_ans_cninfo
-- 描述: 互动易-回答
-- 目标地址: https://irm.cninfo.com.cn/

CREATE TABLE IF NOT EXISTS stock_irm_ans_cninfo (
    股票代码 VARCHAR,
    公司简称 VARCHAR,
    问题 VARCHAR,
    回答内容 VARCHAR,
    提问者 VARCHAR,
    提问时间 VARCHAR,
    回答时间 VARCHAR
);


-- 接口: stock_sns_sseinfo
-- 描述: 上证e互动-提问与回答
-- 目标地址: https://sns.sseinfo.com/company.do?uid=65

CREATE TABLE IF NOT EXISTS stock_sns_sseinfo (
    股票代码 VARCHAR,
    公司简称 VARCHAR,
    问题 VARCHAR,
    回答 VARCHAR,
    问题时间 VARCHAR,
    回答时间 VARCHAR,
    问题来源 VARCHAR,
    回答来源 VARCHAR,
    用户名 VARCHAR
);


-- 接口: stock_hot_rank_detail_realtime_em
-- 描述: 东方财富网-个股人气榜-实时变动
-- 目标地址: http://guba.eastmoney.com/rank/stock?code=000665

CREATE TABLE IF NOT EXISTS stock_hot_rank_detail_realtime_em (
    时间 VARCHAR,
    排名 BIGINT
);


-- 接口: stock_hk_hot_rank_detail_realtime_em
-- 描述: 东方财富网-个股人气榜-实时变动
-- 目标地址: https://guba.eastmoney.com/rank/stock?code=HK_00700

CREATE TABLE IF NOT EXISTS stock_hk_hot_rank_detail_realtime_em (
    时间 VARCHAR,
    排名 BIGINT
);


-- 接口: stock_hot_keyword_em
-- 描述: 东方财富-个股人气榜-热门关键词
-- 目标地址: http://guba.eastmoney.com/rank/stock?code=000665

CREATE TABLE IF NOT EXISTS stock_hot_keyword_em (
    时间 VARCHAR,
    股票代码 VARCHAR,
    概念名称 VARCHAR,
    概念代码 VARCHAR,
    热度 BIGINT
);


-- 接口: stock_inner_trade_xq
-- 描述: 雪球-行情中心-沪深股市-内部交易
-- 目标地址: https://xueqiu.com/hq/insider

CREATE TABLE IF NOT EXISTS stock_inner_trade_xq (
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    变动日期 VARCHAR,
    变动人 VARCHAR,
    变动股数 BIGINT,
    成交均价 DOUBLE,
    变动后持股数 DOUBLE,
    与董监高关系 VARCHAR,
    董监高职务 VARCHAR
);


-- 接口: stock_hot_rank_latest_em
-- 描述: 东方财富-个股人气榜-最新排名
-- 目标地址: http://guba.eastmoney.com/rank/stock?code=000665

CREATE TABLE IF NOT EXISTS stock_hot_rank_latest_em (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_hk_hot_rank_latest_em
-- 描述: 东方财富-个股人气榜-最新排名
-- 目标地址: https://guba.eastmoney.com/rank/stock?code=HK_00700

CREATE TABLE IF NOT EXISTS stock_hk_hot_rank_latest_em (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_hot_search_baidu
-- 描述: 百度股市通-热搜股票
-- 目标地址: https://gushitong.baidu.com/expressnews

CREATE TABLE IF NOT EXISTS stock_hot_search_baidu (
    名称_代码 VARCHAR,
    涨跌幅 VARCHAR,
    综合热度 BIGINT
);


-- 接口: stock_hot_rank_relate_em
-- 描述: 东方财富-个股人气榜-相关股票
-- 目标地址: http://guba.eastmoney.com/rank/stock?code=000665

CREATE TABLE IF NOT EXISTS stock_hot_rank_relate_em (
    时间 VARCHAR,
    股票代码 VARCHAR,
    相关股票代码 VARCHAR,
    涨跌幅 DOUBLE
);


-- 接口: stock_changes_em
-- 描述: 东方财富-行情中心-盘口异动数据
-- 目标地址: http://quote.eastmoney.com/changes/

CREATE TABLE IF NOT EXISTS stock_changes_em (
    时间 VARCHAR,
    代码 VARCHAR,
    名称 VARCHAR,
    板块 VARCHAR,
    相关信息 VARCHAR
);


-- 接口: stock_board_change_em
-- 描述: 东方财富-行情中心-当日板块异动详情
-- 目标地址: https://quote.eastmoney.com/changes/

CREATE TABLE IF NOT EXISTS stock_board_change_em (
    板块名称 VARCHAR,
    涨跌幅 DOUBLE,
    主力净流入 DOUBLE,
    板块异动总次数 DOUBLE,
    板块异动最频繁个股及所属类型_股票代码 VARCHAR,
    板块异动最频繁个股及所属类型_股票名称 VARCHAR,
    板块异动最频繁个股及所属类型_买卖方向 VARCHAR,
    板块具体异动类型列表及出现次数 VARCHAR
);


-- 接口: stock_zt_pool_em
-- 描述: 东方财富网-行情中心-涨停板行情-涨停股池
-- 目标地址: https://quote.eastmoney.com/ztb/detail#type=ztgc

CREATE TABLE IF NOT EXISTS stock_zt_pool_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 DOUBLE,
    成交额 BIGINT,
    流通市值 DOUBLE,
    总市值 DOUBLE,
    换手率 DOUBLE,
    封板资金 BIGINT,
    首次封板时间 VARCHAR,
    最后封板时间 VARCHAR,
    炸板次数 BIGINT,
    涨停统计 VARCHAR,
    连板数 BIGINT,
    所属行业 VARCHAR
);


-- 接口: stock_zt_pool_previous_em
-- 描述: 东方财富网-行情中心-涨停板行情-昨日涨停股池
-- 目标地址: https://quote.eastmoney.com/ztb/detail#type=zrzt

CREATE TABLE IF NOT EXISTS stock_zt_pool_previous_em (
    序号 INTEGER,
    代码 VARCHAR,
    名称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 BIGINT,
    涨停价 BIGINT,
    成交额 BIGINT,
    流通市值 DOUBLE,
    总市值 DOUBLE,
    换手率 DOUBLE,
    涨速 DOUBLE,
    振幅 DOUBLE,
    昨日封板时间 BIGINT,
    昨日连板数 BIGINT,
    涨停统计 VARCHAR,
    所属行业 VARCHAR
);


-- 接口: stock_zt_pool_strong_em
-- 描述: 东方财富网-行情中心-涨停板行情-强势股池
-- 目标地址: https://quote.eastmoney.com/ztb/detail#type=qsgc

CREATE TABLE IF NOT EXISTS stock_zt_pool_strong_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 DOUBLE,
    涨停价 DOUBLE,
    成交额 BIGINT,
    流通市值 DOUBLE,
    总市值 DOUBLE,
    换手率 DOUBLE,
    涨速 DOUBLE,
    是否新高 VARCHAR,
    量比 DOUBLE,
    涨停统计 VARCHAR,
    入选理由 VARCHAR,
    所属行业 VARCHAR
);


-- 接口: stock_zt_pool_sub_new_em
-- 描述: 东方财富网-行情中心-涨停板行情-次新股池
-- 目标地址: https://quote.eastmoney.com/ztb/detail#type=cxgc

CREATE TABLE IF NOT EXISTS stock_zt_pool_sub_new_em (
    序号 INTEGER,
    代码 VARCHAR,
    名称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 DOUBLE,
    涨停价 DOUBLE,
    成交额 BIGINT,
    流通市值 DOUBLE,
    总市值 DOUBLE,
    转手率 DOUBLE,
    开板几日 BIGINT,
    开板日期 BIGINT,
    上市日期 BIGINT,
    是否新高 BIGINT,
    涨停统计 VARCHAR,
    所属行业 VARCHAR
);


-- 接口: stock_zt_pool_zbgc_em
-- 描述: 东方财富网-行情中心-涨停板行情-炸板股池
-- 目标地址: https://quote.eastmoney.com/ztb/detail#type=zbgc

CREATE TABLE IF NOT EXISTS stock_zt_pool_zbgc_em (
    序号 INTEGER,
    代码 VARCHAR,
    名称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 DOUBLE,
    涨停价 DOUBLE,
    成交额 BIGINT,
    流通市值 DOUBLE,
    总市值 DOUBLE,
    换手率 DOUBLE,
    涨速 BIGINT,
    首次封板时间 VARCHAR,
    炸板次数 BIGINT,
    涨停统计 BIGINT,
    振幅 VARCHAR,
    所属行业 VARCHAR
);


-- 接口: stock_zt_pool_dtgc_em
-- 描述: 东方财富网-行情中心-涨停板行情-跌停股池
-- 目标地址: https://quote.eastmoney.com/ztb/detail#type=zbgc

CREATE TABLE IF NOT EXISTS stock_zt_pool_dtgc_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 DOUBLE,
    成交额 BIGINT,
    流通市值 DOUBLE,
    总市值 DOUBLE,
    动态市盈率 DOUBLE,
    换手率 DOUBLE,
    封单资金 BIGINT,
    最后封板时间 VARCHAR,
    板上成交额 BIGINT,
    连续跌停 BIGINT,
    开板次数 BIGINT,
    所属行业 VARCHAR
);


-- 接口: stock_market_activity_legu
-- 描述: 乐咕乐股网-赚钱效应分析数据
-- 目标地址: https://www.legulegu.com/stockdata/market-activity

CREATE TABLE IF NOT EXISTS stock_market_activity_legu (
    item VARCHAR,
    value VARCHAR
);


-- 接口: stock_rank_cxfl_ths
-- 描述: 同花顺-数据中心-技术选股-持续放量
-- 目标地址: https://data.10jqka.com.cn/rank/cxfl/

CREATE TABLE IF NOT EXISTS stock_rank_cxfl_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 DOUBLE,
    成交量 VARCHAR,
    基准日成交量 VARCHAR,
    放量天数 BIGINT,
    阶段涨跌幅 DOUBLE,
    所属行业 VARCHAR
);


-- 接口: stock_rank_cxsl_ths
-- 描述: 同花顺-数据中心-技术选股-持续缩量
-- 目标地址: https://data.10jqka.com.cn/rank/cxsl/

CREATE TABLE IF NOT EXISTS stock_rank_cxsl_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    涨跌幅 DOUBLE,
    最新价 DOUBLE,
    成交量 VARCHAR,
    基准日成交量 VARCHAR,
    缩量天数 BIGINT,
    阶段涨跌幅 DOUBLE,
    所属行业 VARCHAR
);


-- 接口: stock_rank_xstp_ths
-- 描述: 同花顺-数据中心-技术选股-向上突破
-- 目标地址: https://data.10jqka.com.cn/rank/xstp/

CREATE TABLE IF NOT EXISTS stock_rank_xstp_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    最新价 DOUBLE,
    成交额 VARCHAR,
    成交量 VARCHAR,
    涨跌幅 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_rank_xxtp_ths
-- 描述: 同花顺-数据中心-技术选股-向下突破
-- 目标地址: https://data.10jqka.com.cn/rank/xxtp/

CREATE TABLE IF NOT EXISTS stock_rank_xxtp_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    最新价 DOUBLE,
    成交额 VARCHAR,
    成交量 VARCHAR,
    涨跌幅 DOUBLE,
    换手率 DOUBLE
);


-- 接口: stock_rank_ljqs_ths
-- 描述: 同花顺-数据中心-技术选股-量价齐升
-- 目标地址: https://data.10jqka.com.cn/rank/ljqs/

CREATE TABLE IF NOT EXISTS stock_rank_ljqs_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    最新价 DOUBLE,
    量价齐升天数 BIGINT,
    阶段涨幅 DOUBLE,
    累计换手率 DOUBLE,
    所属行业 VARCHAR
);


-- 接口: stock_rank_ljqd_ths
-- 描述: 同花顺-数据中心-技术选股-量价齐跌
-- 目标地址: https://data.10jqka.com.cn/rank/ljqd/

CREATE TABLE IF NOT EXISTS stock_rank_ljqd_ths (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    最新价 DOUBLE,
    量价齐跌天数 BIGINT,
    阶段涨幅 DOUBLE,
    累计换手率 DOUBLE,
    所属行业 VARCHAR
);


-- 接口: stock_rank_xzjp_ths
-- 描述: 同花顺-数据中心-技术选股-险资举牌
-- 目标地址: https://data.10jqka.com.cn/financial/xzjp/

CREATE TABLE IF NOT EXISTS stock_rank_xzjp_ths (
    序号 BIGINT,
    举牌公告日 VARCHAR,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    现价 DOUBLE,
    涨跌幅 DOUBLE,
    举牌方 VARCHAR,
    增持数量 VARCHAR,
    交易均价 DOUBLE,
    增持数量占总股本比例 DOUBLE,
    变动后持股总数 VARCHAR,
    变动后持股比例 DOUBLE
);


-- 接口: stock_esg_rate_sina
-- 描述: 新浪财经-ESG评级中心-ESG评级-ESG评级数据
-- 目标地址: https://finance.sina.com.cn/esg/grade.shtml

CREATE TABLE IF NOT EXISTS stock_esg_rate_sina (
    成分股代码 VARCHAR,
    评级机构 VARCHAR,
    评级 VARCHAR,
    评级季度 VARCHAR,
    标识 VARCHAR,
    交易市场 VARCHAR
);


-- 接口: stock_esg_msci_sina
-- 描述: 新浪财经-ESG评级中心-ESG评级-MSCI
-- 目标地址: https://finance.sina.com.cn/esg/grade.shtml

CREATE TABLE IF NOT EXISTS stock_esg_msci_sina (
    股票代码 VARCHAR,
    ESG评分 VARCHAR,
    环境总评 DOUBLE,
    社会责任总评 DOUBLE,
    治理总评 DOUBLE,
    评级日期 VARCHAR,
    交易市场 VARCHAR
);


-- 接口: stock_esg_rft_sina
-- 描述: 新浪财经-ESG评级中心-ESG评级-路孚特
-- 目标地址: https://finance.sina.com.cn/esg/grade.shtml

CREATE TABLE IF NOT EXISTS stock_esg_rft_sina (
    股票代码 VARCHAR,
    ESG评分 VARCHAR,
    ESG评分日期 VARCHAR,
    环境总评 DOUBLE,
    环境总评日期 DOUBLE,
    社会责任总评 DOUBLE,
    社会责任总评日期 VARCHAR,
    治理总评 VARCHAR,
    治理总评日期 VARCHAR,
    争议总评 VARCHAR,
    争议总评日期 VARCHAR,
    行业 VARCHAR,
    交易所 VARCHAR
);


-- 接口: stock_esg_zd_sina
-- 描述: 新浪财经-ESG评级中心-ESG评级-秩鼎
-- 目标地址: https://finance.sina.com.cn/esg/grade.shtml

CREATE TABLE IF NOT EXISTS stock_esg_zd_sina (
    股票代码 VARCHAR,
    ESG评分 VARCHAR,
    环境总评 VARCHAR,
    社会责任总评 VARCHAR,
    治理总评 VARCHAR,
    评分日期 VARCHAR
);


-- 接口: stock_esg_hz_sina
-- 描述: 新浪财经-ESG评级中心-ESG评级-华证指数
-- 目标地址: https://finance.sina.com.cn/esg/grade.shtml

CREATE TABLE IF NOT EXISTS stock_esg_hz_sina (
    日期 VARCHAR,
    股票代码 VARCHAR,
    交易市场 VARCHAR,
    股票名称 VARCHAR,
    ESG评分 DOUBLE,
    ESG等级 VARCHAR,
    环境 DOUBLE,
    环境等级 VARCHAR,
    社会 DOUBLE,
    社会等级 VARCHAR,
    公司治理 DOUBLE,
    公司治理等级 VARCHAR
);

