-- ============================================
-- 数据库: index
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 87
-- ============================================


-- 接口: stock_zh_index_spot_em
-- 描述: 东方财富网-行情中心-沪深京指数
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#index_sz

CREATE TABLE IF NOT EXISTS stock_zh_index_spot_em (
    序号 BIGINT,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    振幅 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    今开 DOUBLE,
    昨收 DOUBLE,
    量比 DOUBLE
);


-- 接口: stock_zh_index_spot_sina
-- 描述: 新浪财经-中国股票指数数据
-- 目标地址: https://vip.stock.finance.sina.com.cn/mkt/#hs_s

CREATE TABLE IF NOT EXISTS stock_zh_index_spot_sina (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    昨收 DOUBLE,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: stock_zh_index_daily
-- 描述: 股票指数的历史数据按日频率更新
-- 目标地址: https://finance.sina.com.cn/realstock/company/sz399552/nc.shtml(示例)

CREATE TABLE IF NOT EXISTS stock_zh_index_daily (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT
);


-- 接口: stock_zh_index_daily_tx
-- 描述: 股票指数(或者股票)历史行情数据
-- 目标地址: https://gu.qq.com/sh000919/zs

CREATE TABLE IF NOT EXISTS stock_zh_index_daily_tx (
    date VARCHAR,
    open DOUBLE,
    close DOUBLE,
    high DOUBLE,
    low DOUBLE,
    amount DOUBLE
);


-- 接口: stock_zh_index_daily_em
-- 描述: 东方财富股票指数数据, 历史数据按日频率更新
-- 目标地址: http://quote.eastmoney.com/center/hszs.html

CREATE TABLE IF NOT EXISTS stock_zh_index_daily_em (
    date VARCHAR,
    open DOUBLE,
    close DOUBLE,
    high DOUBLE,
    low DOUBLE,
    volume BIGINT,
    amount DOUBLE
);


-- 接口: index_zh_a_hist
-- 描述: 东方财富网-中国股票指数-行情数据
-- 目标地址: http://quote.eastmoney.com/center/hszs.html

CREATE TABLE IF NOT EXISTS index_zh_a_hist (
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


-- 接口: index_zh_a_hist_min_em
-- 描述: 东方财富网-指数数据-分时行情
-- 目标地址: https://quote.eastmoney.com/center/hszs.html

CREATE TABLE IF NOT EXISTS index_zh_a_hist_min_em (
    时间 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 BIGINT,
    成交额 DOUBLE,
    均价 DOUBLE
);


-- 接口: stock_hk_index_spot_sina
-- 描述: 新浪财经-行情中心-港股指数
-- 目标地址: https://vip.stock.finance.sina.com.cn/mkt/#zs_hk

CREATE TABLE IF NOT EXISTS stock_hk_index_spot_sina (
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    昨收 DOUBLE,
    今开 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE
);


-- 接口: stock_hk_index_daily_sina
-- 描述: 新浪财经-港股指数-历史行情数据
-- 目标地址: https://stock.finance.sina.com.cn/hkstock/quotes/CES100.html

CREATE TABLE IF NOT EXISTS stock_hk_index_daily_sina (
    date VARCHAR,
    open VARCHAR,
    close DOUBLE,
    high DOUBLE,
    low DOUBLE,
    volume DOUBLE
);


-- 接口: stock_hk_index_spot_em
-- 描述: 东方财富网-行情中心-港股-指数实时行情
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#hk_index

CREATE TABLE IF NOT EXISTS stock_hk_index_spot_em (
    序号 BIGINT,
    内部编号 BIGINT,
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


-- 接口: stock_hk_index_daily_em
-- 描述: 东方财富网-港股-股票指数数据
-- 目标地址: https://quote.eastmoney.com/gb/zsHSTECF2L.html

CREATE TABLE IF NOT EXISTS stock_hk_index_daily_em (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    latest DOUBLE
);


-- 接口: index_us_stock_sina
-- 描述: 新浪财经-美股指数行情
-- 目标地址: https://stock.finance.sina.com.cn/usstock/quotes/.IXIC.html

CREATE TABLE IF NOT EXISTS index_us_stock_sina (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE,
    volume BIGINT,
    amount BIGINT
);


-- 接口: index_global_spot_em
-- 描述: 东方财富网-行情中心-全球指数-实时行情数据
-- 目标地址: https://quote.eastmoney.com/center/gridlist.html#global_qtzs

CREATE TABLE IF NOT EXISTS index_global_spot_em (
    序号 VARCHAR,
    代码 VARCHAR,
    名称 VARCHAR,
    最新价 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    昨收价 DOUBLE,
    振幅 DOUBLE,
    最新行情时间 VARCHAR
);


-- 接口: index_global_hist_em
-- 描述: 东方财富网-行情中心-全球指数-历史行情数据
-- 目标地址: https://quote.eastmoney.com/gb/zsUDI.html

CREATE TABLE IF NOT EXISTS index_global_hist_em (
    日期 VARCHAR,
    代码 VARCHAR,
    名称 VARCHAR,
    今开 DOUBLE,
    最新价 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    振幅 DOUBLE
);


-- 接口: index_global_hist_sina
-- 描述: 新浪财经-行情中心-环球市场-历史行情
-- 目标地址: https://finance.sina.com.cn/stock/globalindex/quotes/UKX

CREATE TABLE IF NOT EXISTS index_global_hist_sina (
    date VARCHAR,
    open VARCHAR,
    high VARCHAR,
    low DOUBLE,
    close DOUBLE,
    volume DOUBLE
);


-- 接口: index_stock_cons
-- 描述: 指定指数的最新成份股票信息, 注意该接口返回的数据有部分是重复会导致数据缺失, 可以调用 **ak.index_stock_cons_sina()** 获取主流指数数据, 或调用**ak.index_stock_cons_csindex()**获取中证指数网提供的成分数据
-- 目标地址: http://vip.stock.finance.sina.com.cn/corp/view/vII_NewestComponent.php?page=1&indexid=399639

CREATE TABLE IF NOT EXISTS index_stock_cons (
    品种代码 VARCHAR,
    品种名称 VARCHAR,
    纳入日期 VARCHAR
);


-- 接口: index_stock_cons_csindex
-- 描述: 中证指数网站-成份股目录，可以通过 ak.index_csindex_all() 获取所有指数
-- 目标地址: http://www.csindex.com.cn/zh-CN/indices/index-detail/000300

CREATE TABLE IF NOT EXISTS index_stock_cons_csindex (
    日期 VARCHAR,
    指数代码 VARCHAR,
    指数名称 VARCHAR,
    指数英文名称 VARCHAR,
    成分券代码 VARCHAR,
    成分券名称 VARCHAR,
    成分券英文名称 VARCHAR,
    交易所 VARCHAR,
    交易所英文名称 VARCHAR
);


-- 接口: index_stock_cons_weight_csindex
-- 描述: 中证指数网站-成份股权重
-- 目标地址: http://www.csindex.com.cn/zh-CN/indices/index-detail/000300

CREATE TABLE IF NOT EXISTS index_stock_cons_weight_csindex (
    日期 VARCHAR,
    指数代码 VARCHAR,
    指数名称 VARCHAR,
    指数英文名称 VARCHAR,
    成分券代码 VARCHAR,
    成分券名称 VARCHAR,
    成分券英文名称 VARCHAR,
    交易所 VARCHAR,
    交易所英文名称 VARCHAR,
    权重 DOUBLE
);


-- 接口: index_all_cni
-- 描述: 国证指数-最近交易日的所有指数的代码和基本信息
-- 目标地址: http://www.cnindex.com.cn/zh_indices/sese/index.html?act_menu=1&index_type=-1

CREATE TABLE IF NOT EXISTS index_all_cni (
    指数代码 VARCHAR,
    指数简称 VARCHAR,
    样本数 BIGINT,
    收盘点位 DOUBLE,
    涨跌幅 DOUBLE,
    PE滚动 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE,
    总市值 DOUBLE,
    自由流通市值 DOUBLE
);


-- 接口: index_hist_cni
-- 描述: 国证指数-具体指数的日频率行情数据
-- 目标地址: http://www.cnindex.com.cn/module/index-detail.html?act_menu=1&indexCode=399001

CREATE TABLE IF NOT EXISTS index_hist_cni (
    日期 VARCHAR,
    开盘价 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE,
    收盘价 DOUBLE,
    涨跌幅 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: index_detail_cni
-- 描述: 国证指数-指数样本详情数据；20251125 开始只能获取近期的数据
-- 目标地址: http://www.cnindex.com.cn/module/index-detail.html?act_menu=1&indexCode=399001

CREATE TABLE IF NOT EXISTS index_detail_cni (
    日期 VARCHAR,
    样本代码 VARCHAR,
    样本简称 VARCHAR,
    所属行业 VARCHAR,
    自由流通市值 DOUBLE,
    总市值 DOUBLE,
    权重 DOUBLE
);


-- 接口: index_detail_hist_cni
-- 描述: 国证指数-历史样本数据，返回所有历史数据
-- 目标地址: http://www.cnindex.com.cn/module/index-detail.html?act_menu=1&indexCode=399001

CREATE TABLE IF NOT EXISTS index_detail_hist_cni (
    日期 VARCHAR,
    样本代码 VARCHAR,
    样本简称 VARCHAR,
    所属行业 VARCHAR,
    自由流通市值 DOUBLE,
    总市值 DOUBLE,
    权重 DOUBLE
);


-- 接口: index_detail_hist_adjust_cni
-- 描述: 国证指数-样本详情-历史调样
-- 目标地址: http://www.cnindex.com.cn/module/index-detail.html?act_menu=1&indexCode=399001

CREATE TABLE IF NOT EXISTS index_detail_hist_adjust_cni (
    开始日期 VARCHAR,
    结束日期 VARCHAR,
    样本代码 VARCHAR,
    样本简称 VARCHAR,
    所属行业 VARCHAR,
    调整类型 VARCHAR
);


-- 接口: index_option_50etf_qvix
-- 描述: 50ETF 期权波动率指数 QVIX; 又称中国版的恐慌指数
-- 目标地址: http://1.optbbs.com/s/vix.shtml?50ETF

CREATE TABLE IF NOT EXISTS index_option_50etf_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_50etf_min_qvix
-- 描述: 50ETF 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?50ETF

CREATE TABLE IF NOT EXISTS index_option_50etf_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_300etf_qvix
-- 描述: 300ETF 期权波动率指数 QVIX
-- 目标地址: https://1.optbbs.com/s/vix.shtml?300ETF

CREATE TABLE IF NOT EXISTS index_option_300etf_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_300etf_min_qvix
-- 描述: 300ETF 期权波动率指数-分时
-- 目标地址: https://1.optbbs.com/s/vix.shtml?300ETF

CREATE TABLE IF NOT EXISTS index_option_300etf_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_500etf_qvix
-- 描述: 500ETF 期权波动率指数 QVIX
-- 目标地址: http://1.optbbs.com/s/vix.shtml?500ETF

CREATE TABLE IF NOT EXISTS index_option_500etf_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_500etf_min_qvix
-- 描述: 500ETF 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?500ETF

CREATE TABLE IF NOT EXISTS index_option_500etf_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_cyb_qvix
-- 描述: 创业板 期权波动率指数 QVIX
-- 目标地址: http://1.optbbs.com/s/vix.shtml?CYB

CREATE TABLE IF NOT EXISTS index_option_cyb_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_cyb_min_qvix
-- 描述: 创业板 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?CYB

CREATE TABLE IF NOT EXISTS index_option_cyb_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_kcb_qvix
-- 描述: 科创板 期权波动率指数 QVIX
-- 目标地址: http://1.optbbs.com/s/vix.shtml?KCB

CREATE TABLE IF NOT EXISTS index_option_kcb_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_kcb_min_qvix
-- 描述: 科创板 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?KCB

CREATE TABLE IF NOT EXISTS index_option_kcb_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_100etf_qvix
-- 描述: 深证100ETF 期权波动率指数 QVIX
-- 目标地址: http://1.optbbs.com/s/vix.shtml?100ETF

CREATE TABLE IF NOT EXISTS index_option_100etf_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_100etf_min_qvix
-- 描述: 深证100ETF 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?100ETF

CREATE TABLE IF NOT EXISTS index_option_100etf_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_300index_qvix
-- 描述: 中证300股指 期权波动率指数 QVIX
-- 目标地址: http://1.optbbs.com/s/vix.shtml?Index

CREATE TABLE IF NOT EXISTS index_option_300index_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_300index_min_qvix
-- 描述: 中证300股指 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?Index

CREATE TABLE IF NOT EXISTS index_option_300index_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_1000index_qvix
-- 描述: 中证1000股指 期权波动率指数 QVIX
-- 目标地址: http://1.optbbs.com/s/vix.shtml?Index1000

CREATE TABLE IF NOT EXISTS index_option_1000index_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_1000index_min_qvix
-- 描述: 中证1000股指 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?Index1000

CREATE TABLE IF NOT EXISTS index_option_1000index_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: index_option_50index_qvix
-- 描述: 上证50股指 期权波动率指数 QVIX
-- 目标地址: http://1.optbbs.com/s/vix.shtml?50index

CREATE TABLE IF NOT EXISTS index_option_50index_qvix (
    date VARCHAR,
    open DOUBLE,
    high DOUBLE,
    low DOUBLE,
    close DOUBLE
);


-- 接口: index_option_50index_min_qvix
-- 描述: 上证50股指 期权波动率指数-分时
-- 目标地址: http://1.optbbs.com/s/vix.shtml?50index

CREATE TABLE IF NOT EXISTS index_option_50index_min_qvix (
    time VARCHAR,
    qvix DOUBLE
);


-- 接口: sw_index_first_info
-- 描述: 申万一级行业信息
-- 目标地址: https://legulegu.com/stockdata/sw-industry-overview#level1

CREATE TABLE IF NOT EXISTS sw_index_first_info (
    行业代码 VARCHAR,
    行业名称 VARCHAR,
    成份个数 BIGINT,
    静态市盈率 DOUBLE,
    TTM_滚动_市盈率 DOUBLE,
    市净率 DOUBLE,
    静态股息率 DOUBLE
);


-- 接口: sw_index_second_info
-- 描述: 申万二级行业信息
-- 目标地址: https://legulegu.com/stockdata/sw-industry-overview#level1

CREATE TABLE IF NOT EXISTS sw_index_second_info (
    行业代码 VARCHAR,
    行业名称 VARCHAR,
    上级行业 VARCHAR,
    成份个数 BIGINT,
    静态市盈率 DOUBLE,
    TTM_滚动_市盈率 DOUBLE,
    市净率 DOUBLE,
    静态股息率 DOUBLE
);


-- 接口: sw_index_third_info
-- 描述: 申万三级行业信息
-- 目标地址: https://legulegu.com/stockdata/sw-industry-overview#level1

CREATE TABLE IF NOT EXISTS sw_index_third_info (
    行业代码 VARCHAR,
    行业名称 VARCHAR,
    成份个数 BIGINT,
    静态市盈率 DOUBLE,
    TTM_滚动_市盈率 DOUBLE,
    市净率 DOUBLE,
    静态股息率 DOUBLE
);


-- 接口: sw_index_third_cons
-- 描述: 申万三级行业成份
-- 目标地址: https://legulegu.com/stockdata/index-composition?industryCode=851921.SI

CREATE TABLE IF NOT EXISTS sw_index_third_cons (
    序号 BIGINT,
    股票代码 VARCHAR,
    股票简称 VARCHAR,
    纳入时间 VARCHAR,
    申万1级 VARCHAR,
    申万2级 VARCHAR,
    申万3级 VARCHAR,
    价格 DOUBLE,
    市盈率 DOUBLE,
    市盈率ttm DOUBLE,
    市净率 DOUBLE,
    股息率 DOUBLE,
    市值 DOUBLE,
    归母净利润同比增长_09_30_ DOUBLE,
    归母净利润同比增长_06_30_ DOUBLE,
    营业收入同比增长_09_30_ DOUBLE,
    营业收入同比增长_06_30_ DOUBLE
);


-- 接口: spot_goods
-- 描述: 新浪财经-商品现货价格指数
-- 目标地址: http://finance.sina.com.cn/futuremarket/spotprice.shtml#titlePos_0

CREATE TABLE IF NOT EXISTS spot_goods (
    日期 VARCHAR,
    指数 DOUBLE,
    涨跌额 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: index_yw
-- 描述: 指定 symbol 的义乌小商品指数的近期历史数据
-- 目标地址: https://www.ywindex.com/Home/Product/index/

CREATE TABLE IF NOT EXISTS index_yw (
    期数 VARCHAR,
    价格指数 DOUBLE,
    场内价格指数 DOUBLE,
    网上价格指数 DOUBLE,
    订单价格指数 DOUBLE,
    出口价格指数 DOUBLE
);


-- 接口: index_kq_fz
-- 描述: 指定 symbol 的柯桥纺织品指数的所有历史数据
-- 目标地址: http://www.kqindex.cn/flzs/jiage

CREATE TABLE IF NOT EXISTS index_kq_fz (
    期次 VARCHAR,
    指数 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: index_kq_fashion
-- 描述: 指定 symbol 的柯桥时尚指数的所有数据
-- 目标地址: http://ss.kqindex.cn:9559/rinder_web_kqsszs/index/index_page.do

CREATE TABLE IF NOT EXISTS index_kq_fashion (
    日期 VARCHAR,
    指数 DOUBLE,
    涨跌值 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: index_sugar_msweet
-- 描述: 沐甜科技数据中心-中国食糖指数
-- 目标地址: http://www.msweet.com.cn/mtkj/sjzx13/index.html

CREATE TABLE IF NOT EXISTS index_sugar_msweet (
    日期 VARCHAR,
    综合价格 DOUBLE,
    原糖价格 DOUBLE,
    现货价格 DOUBLE
);


-- 接口: index_inner_quote_sugar_msweet
-- 描述: 沐甜科技数据中心-配额内进口糖估算指数
-- 目标地址: http://www.msweet.com.cn/mtkj/sjzx13/index.html

CREATE TABLE IF NOT EXISTS index_inner_quote_sugar_msweet (
    日期 VARCHAR,
    利润空间 DOUBLE,
    泰国糖 DOUBLE,
    泰国MA5 DOUBLE,
    巴西MA5 DOUBLE,
    利润MA5 DOUBLE,
    巴西MA10 DOUBLE,
    巴西糖 DOUBLE,
    柳州现货价 DOUBLE,
    广州现货价 DOUBLE,
    泰国MA10 DOUBLE,
    利润MA30 DOUBLE,
    利润MA10 DOUBLE
);


-- 接口: index_outer_quote_sugar_msweet
-- 描述: 沐甜科技数据中心-配额外进口糖估算指数
-- 目标地址: http://www.msweet.com.cn/mtkj/sjzx13/index.html

CREATE TABLE IF NOT EXISTS index_outer_quote_sugar_msweet (
    日期 VARCHAR,
    巴西糖进口成本 DOUBLE,
    泰国糖进口利润空间 DOUBLE,
    巴西糖进口利润空间 DOUBLE,
    泰国糖进口成本 DOUBLE,
    日照现货价 DOUBLE
);


-- 接口: index_eri
-- 描述: 浙江省排污权交易指数的数据
-- 目标地址: https://zs.zjpwq.net/

CREATE TABLE IF NOT EXISTS index_eri (
    日期 VARCHAR,
    交易指数 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: drewry_wci_index
-- 描述: Drewry 集装箱指数的数据
-- 目标地址: https://infogram.com/world-container-index-1h17493095xl4zj

CREATE TABLE IF NOT EXISTS drewry_wci_index (
    date VARCHAR,
    wci DOUBLE
);


-- 接口: index_price_cflp
-- 描述: 获取指定 symbol 的中国公路物流运价指数的数据
-- 目标地址: http://index.0256.cn/expx.htm

CREATE TABLE IF NOT EXISTS index_price_cflp (
    日期 VARCHAR,
    定基指数 DOUBLE,
    环比指数 DOUBLE,
    同比指数 DOUBLE
);


-- 接口: index_volume_cflp
-- 描述: 指定 symbol 的中国公路物流运量指数的数据
-- 目标地址: http://index.0256.cn/expx.htm

CREATE TABLE IF NOT EXISTS index_volume_cflp (
    日期 VARCHAR,
    定基指数 DOUBLE,
    环比指数 DOUBLE,
    同比指数 DOUBLE
);


-- 接口: stock_zh_index_hist_csindex
-- 描述: 中证指数日频率的数据
-- 目标地址: https://www.csindex.com.cn/zh-CN/indices/index-detail/H30374#/indices/family/detail?indexCode=H30374

CREATE TABLE IF NOT EXISTS stock_zh_index_hist_csindex (
    日期 VARCHAR,
    指数代码 VARCHAR,
    指数中文全称 VARCHAR,
    指数中文简称 VARCHAR,
    指数英文全称 VARCHAR,
    指数英文简称 VARCHAR,
    开盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    收盘 DOUBLE,
    涨跌 DOUBLE,
    涨跌幅 DOUBLE,
    成交量 DOUBLE,
    成交金额 DOUBLE,
    样本数量 DOUBLE,
    滚动市盈率 DOUBLE
);


-- 接口: index_pmi_com_cx
-- 描述: 财新数据-指数报告-财新中国 PMI-综合 PMI
-- 目标地址: https://yun.ccxe.com.cn/indices/pmi

CREATE TABLE IF NOT EXISTS index_pmi_com_cx (
    日期 VARCHAR,
    综合PMI DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_pmi_man_cx
-- 描述: 财新数据-指数报告-财新中国 PMI-制造业 PMI
-- 目标地址: https://yun.ccxe.com.cn/indices/pmi

CREATE TABLE IF NOT EXISTS index_pmi_man_cx (
    日期 VARCHAR,
    制造业PMI DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_pmi_ser_cx
-- 描述: 财新数据-指数报告-财新中国 PMI-服务业 PMI
-- 目标地址: https://yun.ccxe.com.cn/indices/pmi

CREATE TABLE IF NOT EXISTS index_pmi_ser_cx (
    日期 VARCHAR,
    服务业PMI DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_dei_cx
-- 描述: 财新指数-数字经济指数
-- 目标地址: https://yun.ccxe.com.cn/indices/dei

CREATE TABLE IF NOT EXISTS index_dei_cx (
    日期 VARCHAR,
    数字经济指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_ii_cx
-- 描述: 财新指数-产业指数
-- 目标地址: https://yun.ccxe.com.cn/indices/dei

CREATE TABLE IF NOT EXISTS index_ii_cx (
    日期 VARCHAR,
    产业指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_si_cx
-- 描述: 财新指数-溢出指数
-- 目标地址: https://yun.ccxe.com.cn/indices/dei

CREATE TABLE IF NOT EXISTS index_si_cx (
    日期 VARCHAR,
    溢出指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_fi_cx
-- 描述: 财新指数-融合指数
-- 目标地址: https://yun.ccxe.com.cn/indices/dei

CREATE TABLE IF NOT EXISTS index_fi_cx (
    日期 VARCHAR,
    融合指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_bi_cx
-- 描述: 财新指数-基础指数
-- 目标地址: https://yun.ccxe.com.cn/indices/dei

CREATE TABLE IF NOT EXISTS index_bi_cx (
    日期 VARCHAR,
    基础指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_nei_cx
-- 描述: 财新指数-中国新经济指数
-- 目标地址: https://yun.ccxe.com.cn/indices/nei

CREATE TABLE IF NOT EXISTS index_nei_cx (
    日期 VARCHAR,
    中国新经济指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_li_cx
-- 描述: 财新指数-劳动力投入指数
-- 目标地址: https://yun.ccxe.com.cn/indices/nei

CREATE TABLE IF NOT EXISTS index_li_cx (
    日期 VARCHAR,
    劳动力投入指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_ci_cx
-- 描述: 财新指数-资本投入指数
-- 目标地址: https://yun.ccxe.com.cn/indices/nei

CREATE TABLE IF NOT EXISTS index_ci_cx (
    日期 VARCHAR,
    资本投入指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_ti_cx
-- 描述: 财新指数-科技投入指数
-- 目标地址: https://yun.ccxe.com.cn/indices/nei

CREATE TABLE IF NOT EXISTS index_ti_cx (
    日期 VARCHAR,
    科技投入指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_neaw_cx
-- 描述: 财新指数-新经济行业入职平均工资水平
-- 目标地址: https://yun.ccxe.com.cn/indices/nei

CREATE TABLE IF NOT EXISTS index_neaw_cx (
    日期 VARCHAR,
    新经济行业入职平均工资水平 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_awpr_cx
-- 描述: 财新指数-新经济入职工资溢价水平
-- 目标地址: https://yun.ccxe.com.cn/indices/nei

CREATE TABLE IF NOT EXISTS index_awpr_cx (
    日期 VARCHAR,
    新经济入职工资溢价水平 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_cci_cx
-- 描述: 财新指数-大宗商品指数
-- 目标地址: https://yun.ccxe.com.cn/indices/nei

CREATE TABLE IF NOT EXISTS index_cci_cx (
    日期 VARCHAR,
    大宗商品指数 DOUBLE,
    变化值 DOUBLE
);


-- 接口: index_qli_cx
-- 描述: 财新指数-高质量因子
-- 目标地址: https://yun.ccxe.com.cn/indices/qli

CREATE TABLE IF NOT EXISTS index_qli_cx (
    日期 VARCHAR,
    高质量因子指数 DOUBLE,
    变化幅度 DOUBLE
);


-- 接口: index_ai_cx
-- 描述: 财新指数-AI策略指数
-- 目标地址: https://yun.ccxe.com.cn/indices/ai

CREATE TABLE IF NOT EXISTS index_ai_cx (
    日期 VARCHAR,
    AI策略指数 DOUBLE,
    变化幅度 DOUBLE
);


-- 接口: index_bei_cx
-- 描述: 财新指数-基石经济指数
-- 目标地址: https://yun.ccxe.com.cn/indices/bei

CREATE TABLE IF NOT EXISTS index_bei_cx (
    日期 VARCHAR,
    基石经济指数 DOUBLE,
    变化幅度 DOUBLE
);


-- 接口: index_neei_cx
-- 描述: 财新指数-新动能指数
-- 目标地址: https://yun.ccxe.com.cn/indices/neei

CREATE TABLE IF NOT EXISTS index_neei_cx (
    日期 VARCHAR,
    新动能指数 DOUBLE,
    变化幅度 DOUBLE
);


-- 接口: stock_zh_index_value_csindex
-- 描述: 中证指数-指数估值数据
-- 目标地址: https://www.csindex.com.cn/zh-CN/indices/index-detail/H30374#/indices/family/detail?indexCode=H30374

CREATE TABLE IF NOT EXISTS stock_zh_index_value_csindex (
    日期 VARCHAR,
    指数代码 VARCHAR,
    指数中文全称 VARCHAR,
    指数中文简称 VARCHAR,
    指数英文全称 VARCHAR,
    指数英文简称 VARCHAR,
    市盈率1 DOUBLE,
    市盈率2 DOUBLE,
    股息率1 DOUBLE,
    股息率2 DOUBLE
);


-- 接口: index_realtime_fund_sw
-- 描述: 申万宏源研究-申万指数-指数发布-基金指数-实时行情
-- 目标地址: https://www.swsresearch.com/institute_sw/allIndex/releasedIndex

CREATE TABLE IF NOT EXISTS index_realtime_fund_sw (
    指数代码 VARCHAR,
    指数名称 VARCHAR,
    昨收盘 DOUBLE,
    日涨跌幅 DOUBLE,
    年涨跌幅 DOUBLE
);


-- 接口: index_hist_fund_sw
-- 描述: 申万宏源研究-申万指数-指数发布-基金指数-历史行情
-- 目标地址: https://www.swsresearch.com/institute_sw/allIndex/releasedIndex/fundDetail?code=807100

CREATE TABLE IF NOT EXISTS index_hist_fund_sw (
    日期 VARCHAR,
    收盘指数 DOUBLE,
    开盘指数 DOUBLE,
    最高指数 DOUBLE,
    最低指数 DOUBLE,
    涨跌幅 DOUBLE
);


-- 接口: index_realtime_sw
-- 描述: 申万宏源研究-指数系列; 注意其中大类风格指数和金创指数的字段
-- 目标地址: https://www.swsresearch.com/institute_sw/allIndex/releasedIndex

CREATE TABLE IF NOT EXISTS index_realtime_sw (
    指数代码 VARCHAR,
    指数名称 VARCHAR,
    昨收盘 DOUBLE,
    今开盘 DOUBLE,
    最新价 DOUBLE,
    成交额 DOUBLE,
    成交量 DOUBLE,
    最高价 DOUBLE,
    最低价 DOUBLE
);


-- 接口: index_hist_sw
-- 描述: 申万宏源研究-指数发布-指数详情-指数历史数据
-- 目标地址: https://www.swsresearch.com//institute_sw/allIndex/releasedIndex/releasedetail?code=801002&name=申万中小

CREATE TABLE IF NOT EXISTS index_hist_sw (
    代码 VARCHAR,
    日期 VARCHAR,
    收盘 DOUBLE,
    开盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);


-- 接口: index_min_sw
-- 描述: 申万宏源研究-指数发布-指数详情-指数分时数据
-- 目标地址: https://www.swsresearch.com//institute_sw/allIndex/releasedIndex/releasedetail?code=801001&name=申万中小

CREATE TABLE IF NOT EXISTS index_min_sw (
    代码 VARCHAR,
    名称 VARCHAR,
    价格 DOUBLE,
    日期 VARCHAR,
    时间 VARCHAR
);


-- 接口: index_component_sw
-- 描述: 申万宏源研究-指数发布-指数详情-成分股
-- 目标地址: https://www.swsresearch.com//institute_sw/allIndex/releasedIndex/releasedetail?code=801001&name=申万中小

CREATE TABLE IF NOT EXISTS index_component_sw (
    序号 BIGINT,
    证券代码 VARCHAR,
    证券名称 VARCHAR,
    最新权重 DOUBLE,
    计入日期 VARCHAR
);


-- 接口: index_analysis_daily_sw
-- 描述: 申万宏源研究-指数分析-日报表
-- 目标地址: https://www.swsresearch.com//institute_sw/allIndex/analysisIndex

CREATE TABLE IF NOT EXISTS index_analysis_daily_sw (
    指数代码 VARCHAR,
    指数名称 VARCHAR,
    发布日期 VARCHAR,
    收盘指数 DOUBLE,
    成交量 DOUBLE,
    涨跌幅 DOUBLE,
    换手率 DOUBLE,
    市盈率 DOUBLE,
    市净率 DOUBLE,
    均价 DOUBLE,
    成交额占比 DOUBLE,
    流通市值 DOUBLE,
    平均流通市值 DOUBLE,
    股息率 DOUBLE
);


-- 接口: index_analysis_weekly_sw
-- 描述: 申万宏源研究-指数分析-周报表
-- 目标地址: https://www.swsresearch.com//institute_sw/allIndex/analysisIndex

CREATE TABLE IF NOT EXISTS index_analysis_weekly_sw (
    指数代码 VARCHAR,
    指数名称 VARCHAR,
    发布日期 VARCHAR,
    收盘指数 DOUBLE,
    成交量 DOUBLE,
    涨跌幅 DOUBLE,
    换手率 DOUBLE,
    市盈率 DOUBLE,
    市净率 DOUBLE,
    均价 DOUBLE,
    成交额占比 DOUBLE,
    流通市值 DOUBLE,
    平均流通市值 DOUBLE,
    股息率 DOUBLE
);


-- 接口: index_analysis_monthly_sw
-- 描述: 申万宏源研究-指数分析-月报表
-- 目标地址: https://www.swsresearch.com/institute_sw/allIndex/analysisIndex

CREATE TABLE IF NOT EXISTS index_analysis_monthly_sw (
    指数代码 VARCHAR,
    指数名称 VARCHAR,
    发布日期 VARCHAR,
    收盘指数 DOUBLE,
    成交量 DOUBLE,
    涨跌幅 DOUBLE,
    换手率 DOUBLE,
    市盈率 DOUBLE,
    市净率 DOUBLE,
    均价 DOUBLE,
    成交额占比 DOUBLE,
    流通市值 DOUBLE,
    平均流通市值 DOUBLE,
    股息率 DOUBLE
);


-- 接口: index_news_sentiment_scope
-- 描述: 数库-A股新闻情绪指数
-- 目标地址: https://www.chinascope.com/reasearch.html

CREATE TABLE IF NOT EXISTS index_news_sentiment_scope (
    日期 VARCHAR,
    市场情绪指数 DOUBLE,
    沪深300指数 DOUBLE
);

