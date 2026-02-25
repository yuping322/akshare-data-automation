-- ============================================
-- 数据库: fund_public
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 73
-- ============================================


-- 接口: fund_name_em
-- 描述: 东方财富网-天天基金网-基金数据-所有基金的基本信息数据
-- 目标地址: http://fund.eastmoney.com/fund.html

CREATE TABLE IF NOT EXISTS fund_name_em (
    基金代码 VARCHAR,
    拼音缩写 VARCHAR,
    基金简称 VARCHAR,
    基金类型 VARCHAR,
    拼音全称 VARCHAR
);


-- 接口: fund_individual_basic_info_xq
-- 描述: 雪球基金-基金详情
-- 目标地址: https://danjuanfunds.com/funding/000001

CREATE TABLE IF NOT EXISTS fund_individual_basic_info_xq (
    item VARCHAR,
    value VARCHAR
);


-- 接口: fund_info_index_em
-- 描述: 东方财富网-天天基金网-基金数据-基金基本信息-指数型
-- 目标地址: http://fund.eastmoney.com/trade/zs.html

CREATE TABLE IF NOT EXISTS fund_info_index_em (
    基金代码 VARCHAR,
    基金名称 VARCHAR,
    单位净值 DOUBLE,
    日期 VARCHAR,
    日增长率 DOUBLE,
    近1周 DOUBLE,
    近1月 DOUBLE,
    近3月 DOUBLE,
    近6月 DOUBLE,
    近1年 DOUBLE,
    近2年 DOUBLE,
    近3年 DOUBLE,
    今年来 DOUBLE,
    成立来 DOUBLE,
    手续费 DOUBLE,
    起购金额 VARCHAR,
    跟踪标的 VARCHAR,
    跟踪方式 VARCHAR
);


-- 接口: fund_purchase_em
-- 描述: 东方财富网站-天天基金网-基金数据-基金申购状态
-- 目标地址: http://fund.eastmoney.com/Fund_sgzt_bzdm.html#fcode,asc_1

CREATE TABLE IF NOT EXISTS fund_purchase_em (
    序号 VARCHAR,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    基金类型 VARCHAR,
    最新净值_万份收益 DOUBLE,
    最新净值_万份收益_报告时间 VARCHAR,
    申购状态 VARCHAR,
    赎回状态 VARCHAR,
    下一开放日 VARCHAR,
    购买起点 DOUBLE,
    日累计限定金额 DOUBLE,
    手续费 DOUBLE
);


-- 接口: fund_etf_spot_em
-- 描述: 东方财富-ETF 实时行情
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#fund_etf

CREATE TABLE IF NOT EXISTS fund_etf_spot_em (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    IOPV实时估值 DOUBLE,
    基金折价率 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨收 DOUBLE,
    换手率 DOUBLE,
    量比 DOUBLE,
    委比 DOUBLE,
    外盘 DOUBLE,
    内盘 DOUBLE,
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
    现手 DOUBLE,
    买一 DOUBLE,
    卖一 DOUBLE,
    最新份额 DOUBLE,
    流通市值 BIGINT,
    总市值 BIGINT,
    数据日期 VARCHAR,
    更新时间 VARCHAR
);


-- 接口: fund_etf_category_ths
-- 描述: 同花顺理财-基金数据-每日净值-实时行情
-- 目标地址: https://fund.10jqka.com.cn/datacenter/jz/kfs/etf/

CREATE TABLE IF NOT EXISTS fund_etf_category_ths (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金名称 VARCHAR,
    当前_单位净值 DOUBLE,
    当前_累计净值 DOUBLE,
    前一日_单位净值 DOUBLE,
    前一日_累计净值 DOUBLE,
    增长值 DOUBLE,
    增长率 DOUBLE,
    赎回状态 VARCHAR,
    申购状态 VARCHAR,
    最新_交易日 VARCHAR,
    最新_单位净值 DOUBLE,
    最新_累计净值 DOUBLE,
    基金类型 VARCHAR,
    查询日期 VARCHAR
);


-- 接口: fund_etf_spot_ths
-- 描述: 同花顺理财-基金数据-每日净值-ETF-实时行情
-- 目标地址: https://fund.10jqka.com.cn/datacenter/jz/kfs/etf/

CREATE TABLE IF NOT EXISTS fund_etf_spot_ths (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金名称 VARCHAR,
    当前_单位净值 DOUBLE,
    当前_累计净值 DOUBLE,
    前一日_单位净值 DOUBLE,
    前一日_累计净值 DOUBLE,
    增长值 DOUBLE,
    增长率 DOUBLE,
    赎回状态 VARCHAR,
    申购状态 VARCHAR,
    最新_交易日 VARCHAR,
    最新_单位净值 DOUBLE,
    最新_累计净值 DOUBLE,
    基金类型 VARCHAR,
    查询日期 VARCHAR
);


-- 接口: fund_lof_spot_em
-- 描述: 东方财富-LOF 实时行情
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#fund_lof

CREATE TABLE IF NOT EXISTS fund_lof_spot_em (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨收 DOUBLE,
    换手率 DOUBLE,
    流通市值 BIGINT,
    总市值 BIGINT
);


-- 接口: fund_etf_category_sina
-- 描述: 新浪财经-基金列表及行情数据
-- 目标地址: http://vip.stock.finance.sina.com.cn/fund_center/index.html#jjhqetf

CREATE TABLE IF NOT EXISTS fund_etf_category_sina (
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


-- 接口: fund_etf_hist_min_em
-- 描述: 东方财富-ETF 分时行情; 该接口只能获取近期的分时数据，注意时间周期的设置
-- 目标地址: https://quote.eastmoney.com/sz159707.html

CREATE TABLE IF NOT EXISTS fund_etf_hist_min_em (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    均价 DOUBLE
);


-- 接口: fund_lof_hist_min_em
-- 描述: 东方财富-LOF 分时行情; 该接口只能获取近期的分时数据，注意时间周期的设置
-- 目标地址: https://quote.eastmoney.com/sz166009.html

CREATE TABLE IF NOT EXISTS fund_lof_hist_min_em (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    均价 DOUBLE
);


-- 接口: fund_etf_hist_em
-- 描述: 东方财富-ETF 行情; 历史数据按日频率更新, 当日收盘价请在收盘后获取
-- 目标地址: http://quote.eastmoney.com/sz159707.html

CREATE TABLE IF NOT EXISTS fund_etf_hist_em (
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


-- 接口: fund_lof_hist_em
-- 描述: 东方财富-LOF 行情; 历史数据按日频率更新, 当日收盘价请在收盘后获取
-- 目标地址: https://quote.eastmoney.com/sz166009.html

CREATE TABLE IF NOT EXISTS fund_lof_hist_em (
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


-- 接口: fund_etf_hist_sina
-- 描述: 新浪财经-基金行情的日频率行情数据
-- 目标地址: http://vip.stock.finance.sina.com.cn/fund_center/index.html#jjhqetf

CREATE TABLE IF NOT EXISTS fund_etf_hist_sina (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT
);


-- 接口: fund_open_fund_daily_em
-- 描述: 东方财富网-天天基金网-基金数据, 此接口在每个交易日 **16:00-23:00** 更新当日的最新开放式基金净值数据
-- 目标地址: http://fund.eastmoney.com/fund.html#os_0;isall_0;ft_;pt_1

CREATE TABLE IF NOT EXISTS fund_open_fund_daily_em (
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    单位净值 DOUBLE,
    累计净值 DOUBLE,
    前交易日_单位净值 DOUBLE,
    前交易日_累计净值 DOUBLE,
    日增长值 DOUBLE,
    日增长率 DOUBLE,
    申购状态 VARCHAR,
    赎回状态 VARCHAR,
    手续费 VARCHAR
);


-- 接口: fund_open_fund_info_em
-- 描述: 东方财富网-天天基金网-基金数据-具体基金信息
-- 目标地址: http://fund.eastmoney.com/pingzhongdata/710001.js

CREATE TABLE IF NOT EXISTS fund_open_fund_info_em (
    净值日期 VARCHAR,
    单位净值 DOUBLE,
    日增长率 DOUBLE
);


-- 接口: fund_money_fund_daily_em
-- 描述: 东方财富网-天天基金网-基金数据-货币型基金收益, 此接口数据每个交易日 **16:00～23:00**
-- 目标地址: http://fund.eastmoney.com/HBJJ_pjsyl.html

CREATE TABLE IF NOT EXISTS fund_money_fund_daily_em (
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    当前交易日_万份收益 DOUBLE,
    当前交易日_7日年化_ DOUBLE,
    当前交易日_单位净值 DOUBLE,
    前一交易日_万份收益 DOUBLE,
    前一交易日_7日年化_ DOUBLE,
    前一交易日_单位净值 DOUBLE,
    日涨幅 VARCHAR,
    成立日期 VARCHAR,
    基金经理 VARCHAR,
    手续费 VARCHAR,
    可购全部 VARCHAR
);


-- 接口: fund_money_fund_info_em
-- 描述: 东方财富网-天天基金网-基金数据-货币型基金-历史净值
-- 目标地址: https://fundf10.eastmoney.com/jjjz_000009.html

CREATE TABLE IF NOT EXISTS fund_money_fund_info_em (
    净值日期 VARCHAR,
    每万份收益 DOUBLE,
    col_7日年化收益率 DOUBLE,
    申购状态 VARCHAR,
    赎回状态 VARCHAR
);


-- 接口: fund_financial_fund_daily_em
-- 描述: 东方财富网-天天基金网-基金数据-理财型基金-实时数据, 此接口数据每个交易日 **16:00～23:00** 更新
-- 目标地址: http://fund.eastmoney.com/lcjj.html#1_1__0__ljjz,desc_1_os1

CREATE TABLE IF NOT EXISTS fund_financial_fund_daily_em (
    序号 INTEGER,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    上一期年化收益率 DOUBLE,
    当前交易日_万份收益 DOUBLE,
    当前交易日_7日年华 DOUBLE,
    前一个交易日_万份收益 DOUBLE,
    前一个交易日_7日年华 DOUBLE,
    封闭期 DOUBLE,
    申购状态 VARCHAR
);


-- 接口: fund_financial_fund_info_em
-- 描述: 东方财富网站-天天基金网-基金数据-理财型基金收益-历史净值明细
-- 目标地址: http://fundf10.eastmoney.com/jjjz_000791.html

CREATE TABLE IF NOT EXISTS fund_financial_fund_info_em (
    净值日期 VARCHAR,
    单位净值 DOUBLE,
    累计净值 DOUBLE,
    日增长率 DOUBLE,
    申购状态 VARCHAR,
    赎回状态 VARCHAR,
    分红送配 VARCHAR
);


-- 接口: fund_graded_fund_daily_em
-- 描述: 东方财富网-天天基金网-基金数据-分级基金-实时数据, 此接口数据每个交易日 **16:00～23:00**
-- 目标地址: http://fund.eastmoney.com/fjjj.html#1_1__0__zdf,desc_1

CREATE TABLE IF NOT EXISTS fund_graded_fund_daily_em (
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    单位净值 DOUBLE,
    累计净值 DOUBLE,
    前交易日_单位净值 DOUBLE,
    前交易日_累计净值 DOUBLE,
    日增长值 DOUBLE,
    日增长率 DOUBLE,
    市价 VARCHAR,
    折价率 VARCHAR,
    手续费 VARCHAR
);


-- 接口: fund_graded_fund_info_em
-- 描述: 东方财富网站-天天基金网-基金数据-分级基金-历史数据
-- 目标地址: http://fundf10.eastmoney.com/jjjz_004186.html

CREATE TABLE IF NOT EXISTS fund_graded_fund_info_em (
    净值日期 VARCHAR,
    单位净值 DOUBLE,
    累计净值 DOUBLE,
    日增长率 DOUBLE,
    申购状态 VARCHAR,
    赎回状态 VARCHAR
);


-- 接口: fund_etf_fund_daily_em
-- 描述: 东方财富网站-天天基金网-基金数据-场内交易基金-实时数据, 此接口数据每个交易日 **16:00～23:00**
-- 目标地址: http://fund.eastmoney.com/cnjy_dwjz.html

CREATE TABLE IF NOT EXISTS fund_etf_fund_daily_em (
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    类型 DOUBLE,
    当前交易日_单位净值 DOUBLE,
    当前交易日_累计净值 DOUBLE,
    前一个交易日_单位净值 DOUBLE,
    前一个交易日_累计净值 DOUBLE,
    增长值 DOUBLE,
    增长率 VARCHAR,
    市价 VARCHAR,
    折价率 VARCHAR
);


-- 接口: fund_etf_fund_info_em
-- 描述: 东方财富网站-天天基金网-基金数据-场内交易基金-历史净值数据
-- 目标地址: http://fundf10.eastmoney.com/jjjz_004186.html

CREATE TABLE IF NOT EXISTS fund_etf_fund_info_em (
    净值日期 VARCHAR,
    单位净值 DOUBLE,
    累计净值 DOUBLE,
    日增长率 DOUBLE,
    申购状态 VARCHAR,
    赎回状态 VARCHAR
);


-- 接口: fund_hk_fund_hist_em
-- 描述: 东方财富网站-天天基金网-基金数据-香港基金-历史净值明细
-- 目标地址: http://overseas.1234567.com.cn/f10/FundJz/968092#FHPS

CREATE TABLE IF NOT EXISTS fund_hk_fund_hist_em (
    净值日期 VARCHAR,
    单位净值 DOUBLE,
    日增长值 DOUBLE,
    日增长率 DOUBLE,
    单位 VARCHAR
);


-- 接口: fund_etf_dividend_sina
-- 描述: 新浪财经-基金-ETF 基金-累计分红
-- 目标地址: https://finance.sina.com.cn/fund/quotes/510050/bc.shtml

CREATE TABLE IF NOT EXISTS fund_etf_dividend_sina (
    日期 VARCHAR,
    累计分红 DOUBLE
);


-- 接口: fund_fh_em
-- 描述: 天天基金网-基金数据-分红送配-基金分红
-- 目标地址: http://fund.eastmoney.com/data/fundfenhong.html

CREATE TABLE IF NOT EXISTS fund_fh_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    权益登记日 VARCHAR,
    除息日期 VARCHAR,
    分红 DOUBLE,
    分红发放日 VARCHAR
);


-- 接口: fund_cf_em
-- 描述: 天天基金网-基金数据-分红送配-基金拆分
-- 目标地址: http://fund.eastmoney.com/data/fundchaifen.html

CREATE TABLE IF NOT EXISTS fund_cf_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    拆分折算日 VARCHAR,
    拆分类型 VARCHAR,
    拆分折算 DOUBLE
);


-- 接口: fund_fh_rank_em
-- 描述: 天天基金网-基金数据-分红送配-基金分红排行
-- 目标地址: http://fund.eastmoney.com/data/fundleijifenhong.html

CREATE TABLE IF NOT EXISTS fund_fh_rank_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    累计分红 DOUBLE,
    累计次数 BIGINT,
    成立日期 VARCHAR
);


-- 接口: fund_open_fund_rank_em
-- 描述: 东方财富网-数据中心-开放式基金排行
-- 目标地址: https://fund.eastmoney.com/data/fundranking.html

CREATE TABLE IF NOT EXISTS fund_open_fund_rank_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    日期 VARCHAR,
    单位净值 DOUBLE,
    累计净值 DOUBLE,
    日增长率 DOUBLE,
    近1周 DOUBLE,
    近1月 DOUBLE,
    近3月 DOUBLE,
    近6月 DOUBLE,
    近1年 DOUBLE,
    近2年 DOUBLE,
    近3年 DOUBLE,
    今年来 DOUBLE,
    成立来 DOUBLE,
    自定义 DOUBLE,
    手续费 VARCHAR
);


-- 接口: fund_exchange_rank_em
-- 描述: 东方财富网-数据中心-场内交易基金排行榜
-- 目标地址: https://fund.eastmoney.com/data/fbsfundranking.html

CREATE TABLE IF NOT EXISTS fund_exchange_rank_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    类型 VARCHAR,
    日期 VARCHAR,
    单位净值 DOUBLE,
    累计净值 DOUBLE,
    近1周 DOUBLE,
    近1月 DOUBLE,
    近3月 DOUBLE,
    近6月 DOUBLE,
    近1年 DOUBLE,
    近2年 DOUBLE,
    近3年 DOUBLE,
    今年来 DOUBLE,
    成立来 DOUBLE,
    成立日期 VARCHAR
);


-- 接口: fund_money_rank_em
-- 描述: 东方财富网-数据中心-货币型基金排行
-- 目标地址: https://fund.eastmoney.com/data/hbxfundranking.html

CREATE TABLE IF NOT EXISTS fund_money_rank_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    日期 VARCHAR,
    万份收益 DOUBLE,
    年化收益率7日 DOUBLE,
    年化收益率14日 DOUBLE,
    年化收益率28日 DOUBLE,
    近1月 DOUBLE,
    近3月 DOUBLE,
    近6月 DOUBLE,
    近1年 DOUBLE,
    近2年 DOUBLE,
    近3年 DOUBLE,
    近5年 DOUBLE,
    今年来 DOUBLE,
    成立来 DOUBLE,
    手续费 VARCHAR
);


-- 接口: fund_lcx_rank_em
-- 描述: 东方财富网-数据中心-理财基金排行, 每个交易日17点后更新, 货币基金的单位净值均为 1.0000 元，最新一年期定存利率: 1.50%
-- 目标地址: https://fund.eastmoney.com/data/lcxfundranking.html#t;c0;r;sSYL_Z;ddesc;pn50;f;os1;

CREATE TABLE IF NOT EXISTS fund_lcx_rank_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    日期 VARCHAR,
    万份收益 DOUBLE,
    年化收益率7日 DOUBLE,
    年化收益率14日 DOUBLE,
    年化收益率28日 DOUBLE,
    近1周 DOUBLE,
    近1月 DOUBLE,
    近3月 DOUBLE,
    近6月 DOUBLE,
    今年来 DOUBLE,
    成立来 DOUBLE,
    可购买 DOUBLE,
    手续费 VARCHAR
);


-- 接口: fund_hk_rank_em
-- 描述: 东方财富网-数据中心-基金排行-香港基金排行
-- 目标地址: https://overseas.1234567.com.cn/FundList

CREATE TABLE IF NOT EXISTS fund_hk_rank_em (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    币种 VARCHAR,
    日期 VARCHAR,
    单位净值 DOUBLE,
    日增长率 DOUBLE,
    近1周 DOUBLE,
    近1月 DOUBLE,
    近3月 DOUBLE,
    近6月 DOUBLE,
    近1年 DOUBLE,
    近2年 DOUBLE,
    近3年 DOUBLE,
    今年来 DOUBLE,
    成立来 DOUBLE,
    可购买 VARCHAR,
    香港基金代码 VARCHAR
);


-- 接口: fund_individual_achievement_xq
-- 描述: 雪球基金-基金详情-基金业绩-详情
-- 目标地址: https://danjuanfunds.com/rn/funding/:code/RankInfo?symbol=000001&fd_type=2&btn_pos=1

CREATE TABLE IF NOT EXISTS fund_individual_achievement_xq (
    业绩类型 VARCHAR,
    周期 VARCHAR,
    本产品区间收益 DOUBLE,
    本产品最大回撒 DOUBLE,
    周期收益同类排名 VARCHAR
);


-- 接口: fund_value_estimation_em
-- 描述: 东方财富网-数据中心-净值估算
-- 目标地址: http://fund.eastmoney.com/fundguzhi.html

CREATE TABLE IF NOT EXISTS fund_value_estimation_em (
    序号 VARCHAR,
    基金代码 VARCHAR,
    基金名称 VARCHAR,
    交易日_估算数据_估算值 DOUBLE,
    交易日_估算数据_估算增长率 VARCHAR,
    交易日_公布数据_单位净值 DOUBLE,
    交易日_公布数据_日增长率 VARCHAR,
    估算偏差 VARCHAR,
    交易日_单位净值 VARCHAR
);


-- 接口: fund_individual_analysis_xq
-- 描述: 雪球基金-基金详情-数据分析
-- 目标地址: https://danjuanfunds.com/funding/000001

CREATE TABLE IF NOT EXISTS fund_individual_analysis_xq (
    周期 VARCHAR,
    较同类风险收益比 BIGINT,
    较同类抗风险波动 BIGINT,
    年化波动率 DOUBLE,
    年化夏普比率 DOUBLE,
    最大回撤 DOUBLE
);


-- 接口: fund_individual_profit_probability_xq
-- 描述: 雪球基金-基金详情-盈利概率；历史任意时点买入，持有满X时间，盈利概率，以及平均收益
-- 目标地址: https://danjuanfunds.com/funding/000001

CREATE TABLE IF NOT EXISTS fund_individual_profit_probability_xq (
    持有时长 VARCHAR,
    盈利概率 VARCHAR,
    平均收益 VARCHAR
);


-- 接口: fund_individual_detail_hold_xq
-- 描述: 雪球基金-基金详情-基金持仓-详情
-- 目标地址: https://danjuanfunds.com/rn/fund-detail/archive?id=103&code=000001

CREATE TABLE IF NOT EXISTS fund_individual_detail_hold_xq (
    资产类型 VARCHAR,
    仓位占比 DOUBLE
);


-- 接口: fund_overview_em
-- 描述: 天天基金-基金档案-基本概况
-- 目标地址: https://fundf10.eastmoney.com/jbgk_015641.html

CREATE TABLE IF NOT EXISTS fund_overview_em (
    基金全称 VARCHAR,
    基金简称 VARCHAR,
    基金代码 VARCHAR,
    基金类型 VARCHAR,
    发行日期 VARCHAR,
    成立日期_规模 VARCHAR,
    资产规模 VARCHAR,
    份额规模 VARCHAR,
    基金管理人 VARCHAR,
    基金托管人 VARCHAR,
    基金经理人 VARCHAR,
    成立来分红 VARCHAR,
    管理费率 VARCHAR,
    托管费率 VARCHAR,
    销售服务费率 VARCHAR,
    最高认购费率 VARCHAR,
    业绩比较基准 VARCHAR,
    跟踪标的 VARCHAR
);


-- 接口: fund_fee_em
-- 描述: 天天基金-基金档案-购买信息
-- 目标地址: https://fundf10.eastmoney.com/jjfl_015641.html

CREATE TABLE IF NOT EXISTS fund_fee_em (
    费用类型 VARCHAR,
    条件或名称 VARCHAR,
    费用 DOUBLE
);


-- 接口: fund_individual_detail_info_xq
-- 描述: 雪球基金-基金详情-基金交易规则
-- 目标地址: https://danjuanfunds.com/djapi/fund/detail/675091

CREATE TABLE IF NOT EXISTS fund_individual_detail_info_xq (
    费用类型 VARCHAR,
    条件或名称 VARCHAR,
    费用 DOUBLE
);


-- 接口: fund_portfolio_hold_em
-- 描述: 天天基金网-基金档案-投资组合-基金持仓
-- 目标地址: https://fundf10.eastmoney.com/ccmx_000001.html

CREATE TABLE IF NOT EXISTS fund_portfolio_hold_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    占净值比例 DOUBLE,
    持股数 DOUBLE,
    持仓市值 DOUBLE,
    季度 VARCHAR
);


-- 接口: fund_portfolio_bond_hold_em
-- 描述: 天天基金网-基金档案-投资组合-债券持仓
-- 目标地址: https://fundf10.eastmoney.com/ccmx_000001.html

CREATE TABLE IF NOT EXISTS fund_portfolio_bond_hold_em (
    序号 BIGINT,
    债券代码 VARCHAR,
    债券名称 VARCHAR,
    占净值比例 DOUBLE,
    持仓市值 DOUBLE,
    季度 VARCHAR
);


-- 接口: fund_portfolio_industry_allocation_em
-- 描述: 天天基金网-基金档案-投资组合-行业配置
-- 目标地址: https://fundf10.eastmoney.com/hytz_000001.html

CREATE TABLE IF NOT EXISTS fund_portfolio_industry_allocation_em (
    序号 BIGINT,
    行业类别 VARCHAR,
    占净值比例 DOUBLE,
    市值 DOUBLE,
    截止时间 VARCHAR
);


-- 接口: fund_portfolio_change_em
-- 描述: 天天基金网-基金档案-投资组合-重大变动
-- 目标地址: https://fundf10.eastmoney.com/ccbd_000001.html

CREATE TABLE IF NOT EXISTS fund_portfolio_change_em (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票名称 VARCHAR,
    本期累计买入金额 DOUBLE,
    占期初基金资产净值比例 DOUBLE,
    季度 VARCHAR
);


-- 接口: fund_rating_all
-- 描述: 天天基金网-基金评级-基金评级总汇
-- 目标地址: https://fund.eastmoney.com/data/fundrating.html

CREATE TABLE IF NOT EXISTS fund_rating_all (
    代码 VARCHAR,
    简称 VARCHAR,
    基金经理 VARCHAR,
    基金公司 VARCHAR,
    col_5星评级家数 BIGINT,
    上海证券 DOUBLE,
    招商证券 DOUBLE,
    济安金信 DOUBLE,
    手续费 DOUBLE,
    类型 VARCHAR
);


-- 接口: fund_rating_sh
-- 描述: 天天基金网-基金评级-上海证券评级
-- 目标地址: https://fund.eastmoney.com/data/fundrating_3.html

CREATE TABLE IF NOT EXISTS fund_rating_sh (
    代码 VARCHAR,
    简称 VARCHAR,
    基金经理 VARCHAR,
    基金公司 VARCHAR,
    col_3年期评级_3年评级 BIGINT,
    col_3年期评级_较上期 DOUBLE,
    col_5年期评级_5年评级 DOUBLE,
    col_5年期评级_较上期 DOUBLE,
    单位净值 DOUBLE,
    日期 VARCHAR,
    日增长率 DOUBLE,
    近1年涨幅 DOUBLE,
    近3年涨幅 DOUBLE,
    近5年涨幅 DOUBLE,
    手续费 VARCHAR,
    类型 VARCHAR
);


-- 接口: fund_rating_zs
-- 描述: 天天基金网-基金评级-招商证券评级
-- 目标地址: http://fund.eastmoney.com/data/fundrating_2.html

CREATE TABLE IF NOT EXISTS fund_rating_zs (
    代码 VARCHAR,
    简称 VARCHAR,
    基金经理 VARCHAR,
    基金公司 VARCHAR,
    col_3年期评级_3年评级 BIGINT,
    col_3年期评级_较上期 DOUBLE,
    单位净值 DOUBLE,
    日期 VARCHAR,
    日增长率 DOUBLE,
    近1年涨幅 DOUBLE,
    近3年涨幅 DOUBLE,
    近5年涨幅 DOUBLE,
    手续费 VARCHAR
);


-- 接口: fund_rating_ja
-- 描述: 天天基金网-基金评级-济安金信评级
-- 目标地址: https://fund.eastmoney.com/data/fundrating_4.html

CREATE TABLE IF NOT EXISTS fund_rating_ja (
    代码 VARCHAR,
    简称 VARCHAR,
    基金经理 VARCHAR,
    基金公司 VARCHAR,
    col_3年期评级_3年评级 BIGINT,
    col_3年期评级_较上期 DOUBLE,
    单位净值 DOUBLE,
    日期 VARCHAR,
    日增长率 DOUBLE,
    近1年涨幅 DOUBLE,
    近3年涨幅 DOUBLE,
    近5年涨幅 DOUBLE,
    手续费 VARCHAR,
    类型 VARCHAR
);


-- 接口: fund_manager_em
-- 描述: 天天基金网-基金数据-基金经理大全
-- 目标地址: https://fund.eastmoney.com/manager/default.html

CREATE TABLE IF NOT EXISTS fund_manager_em (
    序号 BIGINT,
    姓名 VARCHAR,
    所属公司 VARCHAR,
    现任基金代码 VARCHAR,
    现任基金 VARCHAR,
    累计从业时间 BIGINT,
    现任基金资产总规模 DOUBLE,
    现任基金最佳回报 DOUBLE
);


-- 接口: fund_new_found_em
-- 描述: 天天基金网-基金数据-新发基金-新成立基金
-- 目标地址: https://fund.eastmoney.com/data/xinfound.html

CREATE TABLE IF NOT EXISTS fund_new_found_em (
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    发行公司 VARCHAR,
    基金类型 VARCHAR,
    集中认购期 VARCHAR,
    募集份额 DOUBLE,
    成立日期 VARCHAR,
    成立来涨幅 DOUBLE,
    基金经理 VARCHAR,
    申购状态 VARCHAR,
    优惠费率 DOUBLE
);


-- 接口: fund_scale_open_sina
-- 描述: 基金数据中心-基金规模-开放式基金
-- 目标地址: https://vip.stock.finance.sina.com.cn/fund_center/index.html#jjhqetf

CREATE TABLE IF NOT EXISTS fund_scale_open_sina (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    单位净值 DOUBLE,
    总募集规模 DOUBLE,
    最近总份额 DOUBLE,
    成立日期 VARCHAR,
    基金经理 VARCHAR,
    更新日期 VARCHAR
);


-- 接口: fund_scale_close_sina
-- 描述: 基金数据中心-基金规模-封闭式基金
-- 目标地址: https://vip.stock.finance.sina.com.cn/fund_center/index.html#jjhqetf

CREATE TABLE IF NOT EXISTS fund_scale_close_sina (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    单位净值 DOUBLE,
    总募集规模 DOUBLE,
    最近总份额 DOUBLE,
    成立日期 VARCHAR,
    基金经理 VARCHAR,
    更新日期 VARCHAR
);


-- 接口: fund_scale_structured_sina
-- 描述: 基金数据中心-基金规模-分级子基金
-- 目标地址: https://vip.stock.finance.sina.com.cn/fund_center/index.html#jjgmfjall

CREATE TABLE IF NOT EXISTS fund_scale_structured_sina (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    单位净值 DOUBLE,
    总募集规模 DOUBLE,
    最近总份额 DOUBLE,
    成立日期 VARCHAR,
    基金经理 VARCHAR,
    更新日期 VARCHAR
);


-- 接口: fund_etf_scale_sse
-- 描述: 上海证券交易所-产品-基金产品-ETF产品-ETF产品列表-基金规模
-- 目标地址: https://www.sse.com.cn/assortment/fund/etf/list/scale/

CREATE TABLE IF NOT EXISTS fund_etf_scale_sse (
    序号 BIGINT,
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    ETF类型 VARCHAR,
    统计日期 VARCHAR,
    基金份额 DOUBLE
);


-- 接口: fund_etf_scale_szse
-- 描述: 深圳证券交易所-基金产品-基金列表-ETF基金份额
-- 目标地址: https://fund.szse.cn/marketdata/fundslist/index.html

CREATE TABLE IF NOT EXISTS fund_etf_scale_szse (
    基金代码 VARCHAR,
    基金简称 VARCHAR,
    基金类别 VARCHAR,
    投资类别 VARCHAR,
    上市日期 VARCHAR,
    基金份额 DOUBLE,
    基金管理人 VARCHAR,
    基金发起人 DOUBLE,
    基金托管人 DOUBLE,
    净值 DOUBLE
);


-- 接口: fund_aum_em
-- 描述: 天天基金网-基金数据-基金规模
-- 目标地址: https://fund.eastmoney.com/Company/lsgm.html

CREATE TABLE IF NOT EXISTS fund_aum_em (
    序号 BIGINT,
    基金公司 VARCHAR,
    成立时间 VARCHAR,
    全部管理规模 DOUBLE,
    全部基金数 BIGINT,
    全部经理数 BIGINT,
    更新日期 VARCHAR
);


-- 接口: fund_aum_trend_em
-- 描述: 天天基金网-基金数据-市场全部基金规模走势
-- 目标地址: http://fund.eastmoney.com/Company/default.html

CREATE TABLE IF NOT EXISTS fund_aum_trend_em (
    date VARCHAR,
    value DOUBLE
);


-- 接口: fund_aum_hist_em
-- 描述: 天天基金网-基金数据-基金公司历年管理规模排行列表
-- 目标地址: http://fund.eastmoney.com/Company/lsgm.html

CREATE TABLE IF NOT EXISTS fund_aum_hist_em (
    序号 BIGINT,
    基金公司 VARCHAR,
    总规模 DOUBLE,
    股票型 DOUBLE,
    混合型 DOUBLE,
    债券型 DOUBLE,
    指数型 DOUBLE,
    QDII DOUBLE,
    货币型 DOUBLE
);


-- 接口: reits_realtime_em
-- 描述: 东方财富网-行情中心-REITs-沪深 REITs-实时行情
-- 目标地址: http://quote.eastmoney.com/center/gridlist.html#fund_reits_all

CREATE TABLE IF NOT EXISTS reits_realtime_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨收 DOUBLE
);


-- 接口: reits_hist_em
-- 描述: 东方财富网-行情中心-REITs-沪深 REITs-历史行情
-- 目标地址: https://quote.eastmoney.com/sh508097.html

CREATE TABLE IF NOT EXISTS reits_hist_em (
    日期 VARCHAR,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    最新价 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    振幅 DOUBLE,
    换手 DOUBLE
);


-- 接口: fund_report_stock_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-基金报表-基金重仓股
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS fund_report_stock_cninfo (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    报告期 VARCHAR,
    基金覆盖家数 BIGINT,
    持股总数 VARCHAR,
    持股总市值 VARCHAR
);


-- 接口: fund_report_industry_allocation_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-基金报表-基金行业配置
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS fund_report_industry_allocation_cninfo (
    行业编码 VARCHAR,
    证监会行业名称 VARCHAR,
    报告期 VARCHAR,
    基金覆盖家数 BIGINT,
    行业规模 DOUBLE,
    占净资产比例 DOUBLE
);


-- 接口: fund_report_asset_allocation_cninfo
-- 描述: 巨潮资讯-数据中心-专题统计-基金报表-基金资产配置
-- 目标地址: https://webapi.cninfo.com.cn/#/thematicStatistics

CREATE TABLE IF NOT EXISTS fund_report_asset_allocation_cninfo (
    报告期 VARCHAR,
    基金覆盖家数 VARCHAR,
    股票权益类占净资产比例 VARCHAR,
    债券固定收益类占净资产比例 VARCHAR,
    现金货币类占净资产比例 VARCHAR,
    基金市场净资产规模 VARCHAR
);


-- 接口: fund_scale_change_em
-- 描述: 天天基金网-基金数据-规模份额-规模变动
-- 目标地址: https://fund.eastmoney.com/data/gmbdlist.html

CREATE TABLE IF NOT EXISTS fund_scale_change_em (
    序号 BIGINT,
    截止日期 VARCHAR,
    基金家数 BIGINT,
    期间申购 DOUBLE,
    期间赎回 DOUBLE,
    期末总份额 DOUBLE,
    期末净资产 DOUBLE
);


-- 接口: fund_hold_structure_em
-- 描述: 天天基金网-基金数据-规模份额-持有人结构
-- 目标地址: https://fund.eastmoney.com/data/cyrjglist.html

CREATE TABLE IF NOT EXISTS fund_hold_structure_em (
    序号 BIGINT,
    截止日期 VARCHAR,
    基金家数 BIGINT,
    机构持有比列 DOUBLE,
    个人持有比列 DOUBLE,
    内部持有比列 DOUBLE,
    总份额 DOUBLE
);


-- 接口: fund_stock_position_lg
-- 描述: 乐咕乐股-基金仓位-股票型基金仓位
-- 目标地址: https://legulegu.com/stockdata/fund-position/pos-stock

CREATE TABLE IF NOT EXISTS fund_stock_position_lg (
    date VARCHAR,
    close DOUBLE,
    position DOUBLE
);


-- 接口: fund_balance_position_lg
-- 描述: 乐咕乐股-基金仓位-平衡混合型基金仓位
-- 目标地址: https://legulegu.com/stockdata/fund-position/pos-pingheng

CREATE TABLE IF NOT EXISTS fund_balance_position_lg (
    date VARCHAR,
    close DOUBLE,
    position DOUBLE
);


-- 接口: fund_linghuo_position_lg
-- 描述: 乐咕乐股-基金仓位-灵活配置型基金仓位
-- 目标地址: https://legulegu.com/stockdata/fund-position/pos-linghuo

CREATE TABLE IF NOT EXISTS fund_linghuo_position_lg (
    date VARCHAR,
    close DOUBLE,
    position DOUBLE
);


-- 接口: fund_announcement_dividend_em
-- 描述: 东方财富网站-天天基金网-基金档案-基金公告-分红配送
-- 目标地址: https://fundf10.eastmoney.com/jjgg_000001_2.html

CREATE TABLE IF NOT EXISTS fund_announcement_dividend_em (
    基金代码 VARCHAR,
    公告标题 VARCHAR,
    基金名称 VARCHAR,
    公告日期 VARCHAR,
    报告ID VARCHAR
);


-- 接口: fund_announcement_report_em
-- 描述: 东方财富网站-天天基金网-基金档案-基金公告-定期报告
-- 目标地址: https://fundf10.eastmoney.com/jjgg_000001_3.html

CREATE TABLE IF NOT EXISTS fund_announcement_report_em (
    基金代码 VARCHAR,
    公告标题 VARCHAR,
    基金名称 VARCHAR,
    公告日期 VARCHAR,
    报告ID VARCHAR
);


-- 接口: fund_announcement_personnel_em
-- 描述: 东方财富网站-天天基金网-基金档案-基金公告-人事调整
-- 目标地址: http://fundf10.eastmoney.com/jjgg_000001_4.html

CREATE TABLE IF NOT EXISTS fund_announcement_personnel_em (
    基金代码 VARCHAR,
    公告标题 VARCHAR,
    基金名称 VARCHAR,
    公告日期 VARCHAR,
    报告ID VARCHAR
);

