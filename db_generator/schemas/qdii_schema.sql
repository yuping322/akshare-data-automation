-- ============================================
-- 数据库: qdii
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 3
-- ============================================


-- 接口: qdii_e_index_jsl
-- 描述: 集思录-T+0 QDII-欧美市场-欧美指数
-- 目标地址: https://www.jisilu.cn/data/qdii/#qdiia

CREATE TABLE IF NOT EXISTS qdii_e_index_jsl (
    代码 VARCHAR,
    名称 VARCHAR,
    现价 DOUBLE,
    涨幅 VARCHAR,
    成交 DOUBLE,
    场内份额 BIGINT,
    场内新增 BIGINT,
    T_2净值 DOUBLE,
    净值日期 VARCHAR,
    T_1估值 DOUBLE,
    估值日期 VARCHAR,
    T_1溢价率 VARCHAR,
    相关标的 VARCHAR,
    T_1指数涨幅 VARCHAR,
    申购费 VARCHAR,
    赎回费 VARCHAR,
    托管费 DOUBLE,
    基金公司 VARCHAR
);


-- 接口: qdii_e_comm_jsl
-- 描述: 集思录-T+0 QDII-欧美市场-欧美商品
-- 目标地址: https://www.jisilu.cn/data/qdii/#qdiia

CREATE TABLE IF NOT EXISTS qdii_e_comm_jsl (
    代码 VARCHAR,
    名称 VARCHAR,
    现价 DOUBLE,
    涨幅 VARCHAR,
    成交 DOUBLE,
    场内份额 BIGINT,
    场内新增 BIGINT,
    T_2净值 DOUBLE,
    净值日期 VARCHAR,
    T_1估值 DOUBLE,
    估值日期 VARCHAR,
    T_1溢价率 VARCHAR,
    相关标的 VARCHAR,
    T_1指数涨幅 VARCHAR,
    申购费 VARCHAR,
    赎回费 VARCHAR,
    托管费 DOUBLE,
    基金公司 VARCHAR
);


-- 接口: qdii_a_index_jsl
-- 描述: 集思录-T+0 QDII-亚洲市场-亚洲指数
-- 目标地址: https://www.jisilu.cn/data/qdii/#qdiia

CREATE TABLE IF NOT EXISTS qdii_a_index_jsl (
    代码 VARCHAR,
    名称 VARCHAR,
    现价 DOUBLE,
    涨幅 VARCHAR,
    成交 DOUBLE,
    场内份额 BIGINT,
    场内新增 BIGINT,
    净值 DOUBLE,
    净值日期 VARCHAR,
    估值 DOUBLE,
    溢价率 VARCHAR,
    相关标的 VARCHAR,
    指数涨幅 VARCHAR,
    申购费 VARCHAR,
    赎回费 VARCHAR,
    托管费 DOUBLE,
    基金公司 VARCHAR
);

