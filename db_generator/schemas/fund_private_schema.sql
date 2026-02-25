-- ============================================
-- 数据库: fund_private
-- 生成时间: 2026-02-19 20:41:21
-- 接口数量: 14
-- ============================================


-- 接口: amac_member_info
-- 描述: 中国证券投资基金业协会-信息公示-会员信息-会员机构综合查询
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/member/index.html

CREATE TABLE IF NOT EXISTS amac_member_info (
    机构_会员_名称 VARCHAR,
    会员代表 VARCHAR,
    会员类型 VARCHAR,
    会员编号 VARCHAR,
    入会时间 VARCHAR,
    机构类型 VARCHAR,
    是否星标 VARCHAR
);


-- 接口: amac_person_fund_org_list
-- 描述: 中国证券投资基金业协会-信息公示-从业人员信息-基金从业人员资格注册信息
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/person/personOrgList.html

CREATE TABLE IF NOT EXISTS amac_person_fund_org_list (
    序号 BIGINT,
    机构名称 VARCHAR,
    员工人数 VARCHAR,
    基金从业资格 BIGINT,
    基金销售业务资格 BIGINT,
    基金经理 BIGINT,
    投资经理 BIGINT
);


-- 接口: amac_person_bond_org_list
-- 描述: 中国证券投资基金业协会-信息公示-从业人员信息-债券投资交易相关人员公示
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/person/personOrgList.html

CREATE TABLE IF NOT EXISTS amac_person_bond_org_list (
    序号 BIGINT,
    机构类型 VARCHAR,
    机构名称 VARCHAR,
    公示网址 VARCHAR
);


-- 接口: amac_manager_info
-- 描述: 中国证券投资基金业协会-信息公示-私募基金管理人公示-私募基金管理人综合查询
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/manager/index.html

CREATE TABLE IF NOT EXISTS amac_manager_info (
    私募基金管理人名称 VARCHAR,
    法定代表人_执行事务合伙人_委派代表_姓名 VARCHAR,
    机构类型 VARCHAR,
    注册地 VARCHAR,
    登记编号 VARCHAR,
    成立时间 VARCHAR,
    登记时间 VARCHAR
);


-- 接口: amac_manager_classify_info
-- 描述: 中国证券投资基金业协会-信息公示-私募基金管理人公示-私募基金管理人分类公示
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/manager/managerList.html

CREATE TABLE IF NOT EXISTS amac_manager_classify_info (
    私募基金管理人名称 VARCHAR,
    法定代表人_执行事务合伙人_委派代表_姓名 VARCHAR,
    机构类型 VARCHAR,
    登记编号 VARCHAR,
    注册地 VARCHAR,
    办公地 VARCHAR,
    成立时间 VARCHAR,
    登记时间 VARCHAR,
    在管基金数量 BIGINT,
    会员类型 VARCHAR,
    是否有提示信息 VARCHAR,
    是否有诚信信息 VARCHAR
);


-- 接口: amac_member_sub_info
-- 描述: 中国证券投资基金业协会-信息公示-私募基金管理人公示-证券公司私募基金子公司管理人信息公示
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/member/index.html?primaryInvestType=private

CREATE TABLE IF NOT EXISTS amac_member_sub_info (
    机构_会员_名称 VARCHAR,
    会员代表 VARCHAR,
    会员类型 VARCHAR,
    会员编号 VARCHAR,
    入会时间 VARCHAR,
    公司类型 VARCHAR
);


-- 接口: amac_fund_info
-- 描述: 中国证券投资基金业协会-信息公示-基金产品公示-私募基金管理人基金产品
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/fund/index.html

CREATE TABLE IF NOT EXISTS amac_fund_info (
    基金名称 VARCHAR,
    私募基金管理人名称 VARCHAR,
    私募基金管理人类型 VARCHAR,
    运行状态 VARCHAR,
    备案时间 VARCHAR,
    建立时间 VARCHAR,
    托管人名称 VARCHAR
);


-- 接口: amac_securities_info
-- 描述: 中国证券投资基金业协会-信息公示-基金产品公示-证券公司集合资管产品公示
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/securities/index.html

CREATE TABLE IF NOT EXISTS amac_securities_info (
    产品名称 VARCHAR,
    产品编码 VARCHAR,
    管理人名称 VARCHAR,
    成立日期 VARCHAR,
    到期时间 VARCHAR,
    投资类型 VARCHAR,
    是否分级 VARCHAR,
    托管人名称 VARCHAR,
    备案日期 VARCHAR,
    运作状态 VARCHAR
);


-- 接口: amac_aoin_info
-- 描述: 中国证券投资基金业协会-信息公示-基金产品公示-证券公司直投基金
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/aoin/product/index.html

CREATE TABLE IF NOT EXISTS amac_aoin_info (
    产品编码 VARCHAR,
    产品名称 VARCHAR,
    直投子公司 VARCHAR,
    管理机构 VARCHAR,
    设立日期 VARCHAR
);


-- 接口: amac_fund_sub_info
-- 描述: 中国证券投资基金业协会-信息公示-基金产品公示-证券公司私募投资基金
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/subfund/index.html

CREATE TABLE IF NOT EXISTS amac_fund_sub_info (
    产品编码 VARCHAR,
    产品名称 VARCHAR,
    私募基金管理人名称 VARCHAR,
    托管人名称 VARCHAR,
    成立日期 VARCHAR,
    备案日期 VARCHAR
);


-- 接口: amac_fund_account_info
-- 描述: 中国证券投资基金业协会-信息公示-基金产品公示-基金公司及子公司集合资管产品公示
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/fund/account/index.html

CREATE TABLE IF NOT EXISTS amac_fund_account_info (
    成立日期 VARCHAR,
    产品编码 VARCHAR,
    产品名称 VARCHAR,
    管理人名称 VARCHAR
);


-- 接口: amac_fund_abs
-- 描述: 中国证券投资基金业协会-信息公示-产品公示-资产支持专项计划
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/fund/abs/index.html

CREATE TABLE IF NOT EXISTS amac_fund_abs (
    编号 BIGINT,
    备案编号 VARCHAR,
    专项计划全称 VARCHAR,
    管理人 VARCHAR,
    托管人 VARCHAR,
    成立日期 VARCHAR,
    预期到期时间 VARCHAR,
    备案通过时间 VARCHAR
);


-- 接口: amac_futures_info
-- 描述: 中国证券投资基金业协会-信息公示-基金产品公示-期货公司集合资管产品公示
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/pof/futures/index.html

CREATE TABLE IF NOT EXISTS amac_futures_info (
    产品名称 VARCHAR,
    产品编码 VARCHAR,
    管理人名称 VARCHAR,
    托管人名称 VARCHAR,
    成立日期 VARCHAR,
    投资类型 VARCHAR,
    是否分级 VARCHAR,
    备案日期 VARCHAR,
    到期日 VARCHAR,
    运作状态 VARCHAR
);


-- 接口: amac_manager_cancelled_info
-- 描述: 中国证券投资基金业协会-信息公示-诚信信息-已注销私募基金管理人名单
-- 目标地址: https://gs.amac.org.cn/amac-infodisc/res/cancelled/manager/index.html

CREATE TABLE IF NOT EXISTS amac_manager_cancelled_info (
    管理人名称 VARCHAR,
    统一社会信用代码 VARCHAR,
    登记时间 VARCHAR,
    注销时间 VARCHAR,
    注销类型 VARCHAR
);

