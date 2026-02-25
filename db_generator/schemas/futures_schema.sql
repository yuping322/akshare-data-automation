-- ============================================
-- 数据库: futures
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 50
-- ============================================


-- 接口: futures_fees_info
-- 描述: openctp 期货交易费用参照表
-- 目标地址: http://openctp.cn/fees.html

CREATE TABLE IF NOT EXISTS futures_fees_info (
    交易所 VARCHAR,
    合约代码 VARCHAR,
    合约名称 VARCHAR,
    品种代码 VARCHAR,
    品种名称 VARCHAR,
    合约乘数 BIGINT,
    最小跳动 DOUBLE,
    开仓费率_按金额_ DOUBLE,
    开仓费用_按手_ DOUBLE,
    平仓费率_按金额_ DOUBLE,
    平仓费用_按手_ DOUBLE,
    平今费率_按金额_ DOUBLE,
    平今费用_按手_ DOUBLE,
    做多保证金率_按金额_ DOUBLE,
    做多保证金_按手_ BIGINT,
    做空保证金率_按金额_ DOUBLE,
    做空保证金_按手_ BIGINT,
    上日结算价 DOUBLE,
    上日收盘价 DOUBLE,
    最新价 DOUBLE,
    成交量 BIGINT,
    持仓量 BIGINT,
    col_1手开仓费用 DOUBLE,
    col_1手平仓费用 DOUBLE,
    col_1手平今费用 DOUBLE,
    做多1手保证金 DOUBLE,
    做空1手保证金 DOUBLE,
    col_1Tick平仓盈亏 DOUBLE,
    col_2Tick平仓盈亏 DOUBLE,
    col_1Tick平仓收益率 VARCHAR,
    col_2Tick平仓收益率 VARCHAR,
    col_1Tick平今盈亏 DOUBLE,
    col_2Tick平今盈亏 DOUBLE,
    col_1Tick平今收益率 VARCHAR,
    col_2Tick平今收益率 VARCHAR,
    更新时间 VARCHAR
);


-- 接口: futures_comm_info
-- 描述: 九期网-期货手续费数据
-- 目标地址: https://www.9qihuo.com/qihuoshouxufei

CREATE TABLE IF NOT EXISTS futures_comm_info (
    交易所名称 VARCHAR,
    合约名称 VARCHAR,
    合约代码 VARCHAR,
    现价 DOUBLE,
    涨停板 DOUBLE,
    跌停板 DOUBLE,
    保证金_买开 DOUBLE,
    保证金_卖开 DOUBLE,
    保证金_每手 DOUBLE,
    手续费标准_开仓_万分之 DOUBLE,
    手续费标准_开仓_元 VARCHAR,
    手续费标准_平昨_万分之 DOUBLE,
    手续费标准_平昨_元 VARCHAR,
    手续费标准_平今_万分之 DOUBLE,
    手续费标准_平今_元 VARCHAR,
    每跳毛利 BIGINT,
    手续费 DOUBLE,
    每跳净利 DOUBLE,
    备注 VARCHAR,
    手续费更新时间 VARCHAR,
    价格更新时间 VARCHAR
);


-- 接口: futures_rule
-- 描述: 国泰君安期货-交易日历数据表
-- 目标地址: https://www.gtjaqh.com/pc/calendar.html

CREATE TABLE IF NOT EXISTS futures_rule (
    交易所 VARCHAR,
    品种 VARCHAR,
    代码 VARCHAR,
    交易保证金比例 DOUBLE,
    涨跌停板幅度 DOUBLE,
    合约乘数 BIGINT,
    最小变动价位 DOUBLE,
    限价单每笔最大下单手数 BIGINT,
    特殊合约参数调整 VARCHAR,
    调整备注 VARCHAR
);


-- 接口: futures_inventory_99
-- 描述: 99 期货网-大宗商品库存数据
-- 目标地址: https://www.99qh.com/data/stockIn?productId=61

CREATE TABLE IF NOT EXISTS futures_inventory_99 (
    日期 VARCHAR,
    收盘价 DOUBLE,
    库存 BIGINT
);


-- 接口: futures_inventory_em
-- 描述: 东方财富网-期货数据-库存数据; 近 60 个交易日的期货库存日频率数据
-- 目标地址: http://data.eastmoney.com/ifdata/kcsj.html

CREATE TABLE IF NOT EXISTS futures_inventory_em (
    日期 VARCHAR,
    库存 BIGINT,
    增减 DOUBLE
);


-- 接口: futures_warehouse_receipt_czce
-- 描述: 郑州商品交易所-交易数据-仓单日报
-- 目标地址: http://www.czce.com.cn/cn/jysj/cdrb/H770310index_1.htm

CREATE TABLE IF NOT EXISTS futures_warehouse_receipt_czce (
    键值对字典 VARCHAR
);


-- 接口: futures_warehouse_receipt_dce
-- 描述: 大连商品交易所-行情数据-统计数据-日统计-仓单日报
-- 目标地址: http://www.dce.com.cn/dce/channel/list/187.html

CREATE TABLE IF NOT EXISTS futures_warehouse_receipt_dce (
    品种代码 VARCHAR,
    品种名称 VARCHAR,
    仓库_分库 VARCHAR,
    可选提货地点_分库_数量 VARCHAR,
    昨日仓单量_手_ BIGINT,
    今日仓单量_手_ BIGINT,
    增减_手_ BIGINT
);


-- 接口: futures_shfe_warehouse_receipt
-- 描述: 提供上海期货交易所指定交割仓库期货仓单日报
-- 目标地址: https://tsite.shfe.com.cn/statements/dataview.html?paramid=dailystock&paramdate=20200703

CREATE TABLE IF NOT EXISTS futures_shfe_warehouse_receipt (
    键值对字典 VARCHAR
);


-- 接口: futures_gfex_warehouse_receipt
-- 描述: 广州期货交易所-行情数据-仓单日报
-- 目标地址: http://www.gfex.com.cn/gfex/cdrb/hqsj_tjsj.shtml

CREATE TABLE IF NOT EXISTS futures_gfex_warehouse_receipt (
    键值对字典 VARCHAR
);


-- 接口: futures_to_spot_dce
-- 描述: 大连商品交易所-期转现统计数据
-- 目标地址: http://www.dce.com.cn/dalianshangpin/xqsj/tjsj26/jgtj/qzxcx/index.html

CREATE TABLE IF NOT EXISTS futures_to_spot_dce (
    合约代码 VARCHAR,
    期转现发生日期 VARCHAR,
    期转现数量 BIGINT
);


-- 接口: futures_to_spot_czce
-- 描述: 郑州商品交易所-期转现统计数据
-- 目标地址: http://www.czce.com.cn/cn/jysj/qzxtj/H770311index_1.htm

CREATE TABLE IF NOT EXISTS futures_to_spot_czce (
    合约代码 VARCHAR,
    合约数量 BIGINT
);


-- 接口: futures_to_spot_shfe
-- 描述: 上海期货交易所-期转现数据
-- 目标地址: https://tsite.shfe.com.cn/statements/dataview.html?paramid=kx

CREATE TABLE IF NOT EXISTS futures_to_spot_shfe (
    日期 VARCHAR,
    合约 VARCHAR,
    交割量 DOUBLE,
    期转现量 DOUBLE
);


-- 接口: futures_delivery_dce
-- 描述: 大连商品交易所-交割统计
-- 目标地址: http://www.dce.com.cn/dalianshangpin/xqsj/tjsj26/jgtj/jgsj/index.html

CREATE TABLE IF NOT EXISTS futures_delivery_dce (
    品种 VARCHAR,
    合约 VARCHAR,
    交割日期 VARCHAR,
    交割量 BIGINT,
    交割金额 BIGINT
);


-- 接口: futures_delivery_czce
-- 描述: 郑州商品交易所-交割统计
-- 目标地址: http://www.czce.com.cn/cn/jysj/ydjgcx/H770316index_1.htm

CREATE TABLE IF NOT EXISTS futures_delivery_czce (
    品种 VARCHAR,
    交割数量 BIGINT,
    交割额 BIGINT
);


-- 接口: futures_delivery_shfe
-- 描述: 上海期货交易所-交割统计
-- 目标地址: https://tsite.shfe.com.cn/statements/dataview.html?paramid=kx

CREATE TABLE IF NOT EXISTS futures_delivery_shfe (
    品种 VARCHAR,
    交割量_本月 BIGINT,
    交割量_比重 DOUBLE,
    交割量_本年累计 BIGINT,
    交割量_累计同比 DOUBLE
);


-- 接口: futures_delivery_match_dce
-- 描述: 大连商品交易所-交割配对
-- 目标地址: http://www.dce.com.cn/dalianshangpin/xqsj/tjsj26/jgtj/jgsj/index.html

CREATE TABLE IF NOT EXISTS futures_delivery_match_dce (
    合约号 VARCHAR,
    配对日期 VARCHAR,
    买会员号 VARCHAR,
    配对手数 BIGINT,
    卖会员号 VARCHAR,
    交割结算价 DOUBLE
);


-- 接口: futures_delivery_match_czce
-- 描述: 郑州商品交易所-交割配对
-- 目标地址: http://www.czce.com.cn/cn/jysj/jgpd/H770308index_1.htm

CREATE TABLE IF NOT EXISTS futures_delivery_match_czce (
    卖方会员 VARCHAR,
    卖方会员_会员简称 VARCHAR,
    买方会员 VARCHAR,
    买方会员_会员简称 VARCHAR,
    交割量 DOUBLE,
    配对日期 VARCHAR,
    合约代码 VARCHAR
);


-- 接口: futures_stock_shfe_js
-- 描述: 金十财经-上海期货交易所指定交割仓库库存周报
-- 目标地址: https://datacenter.jin10.com/reportType/dc_shfe_weekly_stock

CREATE TABLE IF NOT EXISTS futures_stock_shfe_js (
    商品 VARCHAR,
    期货总量_随日期变动_ BIGINT,
    期货总量_随日期变动__ BIGINT,
    增减 BIGINT,
    增减幅度 DOUBLE
);


-- 接口: futures_hold_pos_sina
-- 描述: 新浪财经-期货-成交持仓
-- 目标地址: https://vip.stock.finance.sina.com.cn/q/view/vFutures_Positions_cjcc.php

CREATE TABLE IF NOT EXISTS futures_hold_pos_sina (
    名次 BIGINT,
    会员简称 VARCHAR,
    成交量 BIGINT,
    比上交易增减 BIGINT
);


-- 接口: futures_spot_sys
-- 描述: 生意社-商品与期货-现期图
-- 目标地址: https://www.100ppi.com/sf/792.html

CREATE TABLE IF NOT EXISTS futures_spot_sys (
    日期 VARCHAR,
    现货价格 DOUBLE,
    主力合约 DOUBLE,
    最近合约 DOUBLE
);


-- 接口: futures_contract_info_shfe
-- 描述: 上海期货交易所-交易所服务-业务数据-交易参数汇总查询
-- 目标地址: https://tsite.shfe.com.cn/bourseService/businessdata/summaryinquiry/

CREATE TABLE IF NOT EXISTS futures_contract_info_shfe (
    合约代码 VARCHAR,
    上市日 VARCHAR,
    到期日 VARCHAR,
    开始交割日 VARCHAR,
    最后交割日 VARCHAR,
    挂牌基准价 DOUBLE,
    交易日 VARCHAR,
    更新时间 VARCHAR
);


-- 接口: futures_contract_info_ine
-- 描述: 上海国际能源交易中心-业务指南-交易参数汇总(期货)
-- 目标地址: https://www.ine.cn/bourseService/summary/?name=currinstrumentprop

CREATE TABLE IF NOT EXISTS futures_contract_info_ine (
    合约代码 VARCHAR,
    上市日 VARCHAR,
    到期日 VARCHAR,
    开始交割日 VARCHAR,
    最后交割日 VARCHAR,
    挂牌基准价 DOUBLE,
    交易日 VARCHAR
);


-- 接口: futures_contract_info_dce
-- 描述: 大连商品交易所-数据中心-业务数据-交易参数-合约信息
-- 目标地址: http://www.dce.com.cn/dce/channel/list/180.html

CREATE TABLE IF NOT EXISTS futures_contract_info_dce (
    品种 VARCHAR,
    合约代码 VARCHAR,
    交易单位 BIGINT,
    最小变动价位 DOUBLE,
    开始交易日 VARCHAR,
    最后交易日 VARCHAR,
    最后交割日 VARCHAR
);


-- 接口: futures_contract_info_czce
-- 描述: 郑州商品交易所-交易数据-参考数据
-- 目标地址: http://www.czce.com.cn/cn/jysj/cksj/H770322index_1.htm

CREATE TABLE IF NOT EXISTS futures_contract_info_czce (
    产品名称 VARCHAR,
    合约代码 VARCHAR,
    产品代码 VARCHAR,
    产品类型 VARCHAR,
    交易所MIC编码 VARCHAR,
    交易场所 VARCHAR,
    交易时间节假日除外 VARCHAR,
    交易国家ISO编码 VARCHAR,
    交易币种ISO编码 VARCHAR,
    结算币种ISO编码 VARCHAR,
    到期时间待国家公布2025年节假日安排后进行调整 VARCHAR,
    结算方式 VARCHAR,
    挂牌频率 VARCHAR,
    最小变动价位 VARCHAR,
    最小变动价值 VARCHAR,
    交易单位 VARCHAR,
    计量单位 VARCHAR,
    最大下单量 VARCHAR,
    日持仓限额期货公司会员不限仓 VARCHAR,
    大宗交易最小规模 VARCHAR,
    是否受CESR监管 VARCHAR,
    是否为灵活合约 VARCHAR,
    上市周期该产品的所有合约月份 VARCHAR,
    交割通知日 VARCHAR,
    第一交易日 VARCHAR,
    最后交易日待国家公布2025年节假日安排后进行调整 VARCHAR,
    交割结算日 VARCHAR,
    月份代码 VARCHAR,
    年份代码 VARCHAR,
    最后交割日 VARCHAR,
    车_船_板最后交割日 VARCHAR,
    合约交割月份本合约交割月份 VARCHAR,
    交易保证金率 VARCHAR,
    涨跌停板 VARCHAR,
    费用币种ISO编码 VARCHAR,
    交易手续费 DOUBLE,
    手续费收取方式 VARCHAR,
    交割手续费 DOUBLE,
    平今仓手续费 DOUBLE,
    交易限额 DOUBLE
);


-- 接口: futures_contract_info_gfex
-- 描述: 广州期货交易所-业务/服务-合约信息
-- 目标地址: http://www.gfex.com.cn/gfex/hyxx/ywcs.shtml

CREATE TABLE IF NOT EXISTS futures_contract_info_gfex (
    品种 VARCHAR,
    合约代码 VARCHAR,
    交易单位 BIGINT,
    最小变动单位 BIGINT,
    开始交易日 VARCHAR,
    最后交易日 VARCHAR,
    最后交割日 VARCHAR
);


-- 接口: futures_contract_info_cffex
-- 描述: 中国金融期货交易所-数据-交易参数
-- 目标地址: http://www.gfex.com.cn/gfex/hyxx/ywcs.shtml

CREATE TABLE IF NOT EXISTS futures_contract_info_cffex (
    合约代码 VARCHAR,
    合约月份 VARCHAR,
    挂盘基准价 DOUBLE,
    上市日 VARCHAR,
    最后交易日 VARCHAR,
    涨停板幅度 VARCHAR,
    跌停板幅度 VARCHAR,
    涨停板价位 DOUBLE,
    跌停板价位 DOUBLE,
    持仓限额 BIGINT,
    品种 VARCHAR,
    查询交易日 VARCHAR
);


-- 接口: futures_zh_spot
-- 描述: 新浪财经-期货页面的实时行情数据
-- 目标地址: https://finance.sina.com.cn/futuremarket/

CREATE TABLE IF NOT EXISTS futures_zh_spot (
    symbol VARCHAR,
    time VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    current_price DOUBLE,
    bid_price DOUBLE,
    ask_price DOUBLE,
    buy_vol BIGINT,
    sell_vol BIGINT,
    hold DOUBLE,
    volume BIGINT,
    avg_price DOUBLE,
    last_close DOUBLE,
    last_settle_price DOUBLE
);


-- 接口: futures_zh_realtime
-- 描述: 新浪财经-期货实时行情数据
-- 目标地址: https://vip.stock.finance.sina.com.cn/quotes_service/view/qihuohangqing.html#titlePos_1

CREATE TABLE IF NOT EXISTS futures_zh_realtime (
    symbol VARCHAR,
    exchange VARCHAR,
    name VARCHAR,
    trade DOUBLE,
    settlement DOUBLE,
    presettlement DOUBLE,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    bidprice1 DOUBLE,
    askprice1 DOUBLE,
    bidvol1 BIGINT,
    askvol1 BIGINT,
    volume BIGINT,
    position BIGINT,
    ticktime VARCHAR,
    tradedate VARCHAR,
    preclose DOUBLE,
    changepercent DOUBLE,
    bid DOUBLE,
    ask DOUBLE,
    prevsettlement DOUBLE
);


-- 接口: futures_zh_minute_sina
-- 描述: 新浪财经-期货-分时数据
-- 目标地址: http://vip.stock.finance.sina.com.cn/quotes_service/view/qihuohangqing.html#titlePos_3

CREATE TABLE IF NOT EXISTS futures_zh_minute_sina (
    datetime VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT,
    hold BIGINT
);


-- 接口: futures_hist_em
-- 描述: 东方财富网-期货行情-行情数据；其中 weekly, monthly 获取的成交额和持仓量未经验证
-- 目标地址: https://qhweb.eastmoney.com/quote

CREATE TABLE IF NOT EXISTS futures_hist_em (
    时间 VARCHAR,
    开盘 BIGINT,
    最高 BIGINT,
    最低 BIGINT,
    收盘 BIGINT,
    涨跌 BIGINT,
    涨跌幅 DOUBLE,
    成交量 BIGINT,
    成交额 BIGINT,
    持仓量 BIGINT
);


-- 接口: futures_zh_daily_sina
-- 描述: 新浪财经-期货-日频数据
-- 目标地址: https://finance.sina.com.cn/futures/quotes/V2105.shtml

CREATE TABLE IF NOT EXISTS futures_zh_daily_sina (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT,
    hold BIGINT,
    settle DOUBLE
);


-- 接口: get_futures_daily
-- 描述: 提供各交易所各品种的网站的历史行情数据, 其中 20040625, 20070604, 20081226, 20090119 原网页数据缺失
-- 目标地址: 各交易所网站

CREATE TABLE IF NOT EXISTS get_futures_daily (
    symbol VARCHAR,
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close VARCHAR,
    volume VARCHAR,
    open_interest VARCHAR,
    turnover DOUBLE,
    settle DOUBLE,
    pre_settle DOUBLE,
    variety VARCHAR
);


-- 接口: futures_hq_subscribe_exchange_symbol
-- 描述: 新浪财经-外盘商品期货品种代码表数据
-- 目标地址: https://finance.sina.com.cn/money/future/hf.html

CREATE TABLE IF NOT EXISTS futures_hq_subscribe_exchange_symbol (
    symbol VARCHAR,
    code VARCHAR
);


-- 接口: futures_foreign_commodity_realtime
-- 描述: 新浪财经-外盘商品期货数据
-- 目标地址: https://finance.sina.com.cn/money/future/hf.html

CREATE TABLE IF NOT EXISTS futures_foreign_commodity_realtime (
    名称 VARCHAR,
    最新价 DOUBLE,
    人民币报价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨日结算价 DOUBLE,
    持仓量 DOUBLE,
    买价 DOUBLE,
    卖价 DOUBLE,
    行情时间 VARCHAR,
    日期 VARCHAR
);


-- 接口: futures_global_spot_em
-- 描述: 东方财富网-行情中心-期货市场-国际期货-实时行情数据
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#futures_global

CREATE TABLE IF NOT EXISTS futures_global_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    昨结 DOUBLE,
    成交量 BIGINT,
    买盘 BIGINT,
    卖盘 BIGINT,
    持仓量 BIGINT
);


-- 接口: futures_global_hist_em
-- 描述: 东方财富网-行情中心-期货市场-国际期货-历史行情数据
-- 目标地址: https://quote.eastmoney.com/globalfuture/HG25J.html

CREATE TABLE IF NOT EXISTS futures_global_hist_em (
    日期 VARCHAR,
    代码 VARCHAR,
    名称 VARCHAR,
    开盘 DOUBLE,
    最新价 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    总量 BIGINT,
    涨幅 DOUBLE,
    持仓 VARCHAR,
    日增 BIGINT
);


-- 接口: futures_foreign_hist
-- 描述: 新浪财经-期货外盘历史行情数据
-- 目标地址: https://finance.sina.com.cn/futuremarket/

CREATE TABLE IF NOT EXISTS futures_foreign_hist (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT
);


-- 接口: futures_foreign_detail
-- 描述: 新浪财经-期货外盘期货合约详情
-- 目标地址: https://finance.sina.com.cn/futuremarket/

CREATE TABLE IF NOT EXISTS futures_foreign_detail (
    交易品种 VARCHAR,
    最小变动价位 VARCHAR,
    交易时间 VARCHAR,
    交易代码 VARCHAR,
    交易单位 VARCHAR,
    涨跌停板幅度 VARCHAR,
    交割品级 VARCHAR,
    上市交易所 VARCHAR,
    报价单位 VARCHAR,
    合约交割月份 VARCHAR,
    交割地点 VARCHAR,
    附加信息 VARCHAR
);


-- 接口: futures_settlement_price_sgx
-- 描述: 新加坡交易所-衍生品-历史数据-历史结算价格; 数据于下个工作日新加坡时间下午 2 点起提供
-- 目标地址: https://www.sgx.com/zh-hans/research-education/derivatives

CREATE TABLE IF NOT EXISTS futures_settlement_price_sgx (
    DATE BIGINT,
    COM VARCHAR,
    COM_MM BIGINT,
    COM_YY BIGINT,
    OPEN DOUBLE,
    HIGH DOUBLE,
    LOW DOUBLE,
    CLOSE DOUBLE,
    SETTLE DOUBLE,
    VOLUME BIGINT,
    OINT BIGINT,
    SERIES VARCHAR
);


-- 接口: futures_main_sina
-- 描述: 新浪财经-期货-主力连续合约历史数据
-- 目标地址: https://vip.stock.finance.sina.com.cn/quotes_service/view/qihuohangqing.html#titlePos_0

CREATE TABLE IF NOT EXISTS futures_main_sina (
    日期 VARCHAR,
    开盘价 BIGINT,
    最高价 BIGINT,
    最低价 BIGINT,
    收盘价 BIGINT,
    成交量 BIGINT,
    持仓量 BIGINT,
    动态结算价 BIGINT
);


-- 接口: futures_contract_detail
-- 描述: 新浪财经-期货-期货合约详情数据
-- 目标地址: https://finance.sina.com.cn/futures/quotes/V2101.shtml

CREATE TABLE IF NOT EXISTS futures_contract_detail (
    item VARCHAR,
    value VARCHAR
);


-- 接口: futures_contract_detail_em
-- 描述: 东方财富-期货-期货合约详情数据
-- 目标地址: https://quote.eastmoney.com/qihuo/v2602F.html

CREATE TABLE IF NOT EXISTS futures_contract_detail_em (
    item VARCHAR,
    value VARCHAR
);


-- 接口: futures_index_ccidx
-- 描述: 中证商品指数
-- 目标地址: http://www.ccidx.com/index.html

CREATE TABLE IF NOT EXISTS futures_index_ccidx (
    日期 VARCHAR,
    指数代码 VARCHAR,
    收盘点位 DOUBLE,
    结算点位 DOUBLE,
    涨跌 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: futures_spot_stock
-- 描述: 东方财富网-数据中心-现货与股票
-- 目标地址: https://data.eastmoney.com/ifdata/xhgp.html

CREATE TABLE IF NOT EXISTS futures_spot_stock (
    商品名称 VARCHAR,
    近5月 DOUBLE,
    近4月 DOUBLE,
    近3月 DOUBLE,
    近2月 DOUBLE,
    近1月 DOUBLE,
    最新价 DOUBLE,
    近半年涨跌幅 DOUBLE,
    生产商 VARCHAR,
    下游用户 VARCHAR
);


-- 接口: futures_comex_inventory
-- 描述: 东方财富网-数据中心-期货期权-COMEX 库存数据
-- 目标地址: https://data.eastmoney.com/pmetal/comex/by.html

CREATE TABLE IF NOT EXISTS futures_comex_inventory (
    序号 BIGINT,
    日期 VARCHAR,
    COMEX_symbol_库存量_吨 DOUBLE,
    COMEX_symbol_库存量_盎司 DOUBLE
);


-- 接口: futures_hog_core
-- 描述: 玄田数据-核心数据
-- 目标地址: https://zhujia.zhuwang.com.cn

CREATE TABLE IF NOT EXISTS futures_hog_core (
    date VARCHAR,
    value DOUBLE
);


-- 接口: futures_hog_cost
-- 描述: 玄田数据-成本维度
-- 目标地址: https://zhujia.zhuwang.com.cn

CREATE TABLE IF NOT EXISTS futures_hog_cost (
    date VARCHAR,
    value DOUBLE
);


-- 接口: futures_hog_supply
-- 描述: 玄田数据-供应维度
-- 目标地址: https://zhujia.zhuwang.com.cn

CREATE TABLE IF NOT EXISTS futures_hog_supply (
    date VARCHAR,
    value DOUBLE
);


-- 接口: index_hog_spot_price
-- 描述: 行情宝-生猪市场价格指数
-- 目标地址: https://hqb.nxin.com/pigindex/index.shtml

CREATE TABLE IF NOT EXISTS index_hog_spot_price (
    日期 VARCHAR,
    指数 DOUBLE,
    col_4个月均线 DOUBLE,
    col_6个月均线 DOUBLE,
    col_12个月均线 DOUBLE,
    预售均价 DOUBLE,
    成交均价 DOUBLE,
    成交均重 BIGINT
);


-- 接口: futures_news_shmet
-- 描述: 上海金属网-快讯
-- 目标地址: https://www.shmet.com/newsFlash/newsFlash.html?searchKeyword=

CREATE TABLE IF NOT EXISTS futures_news_shmet (
    发布时间 VARCHAR,
    内容 VARCHAR
);

