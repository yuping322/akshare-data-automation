# DuckDB字段一致性验证报告

## 验证时间
2026-02-20 13:04:11

## 验证目的
验证新导入的DuckDB数据库中的字段是否与CSV源文件完全一致，确保保持了AKShare接口的原始字段名。

## 验证方法
1. 读取每个接口的CSV源文件，获取列名
2. 连接对应的DuckDB数据库表，获取列名
3. 逐一比对CSV和数据库的字段名是否完全一致

## 验证结果

### 总体统计
- **总接口数**: 759
- **字段一致**: 759 (100%)
- **字段不一致**: 0 (0%)
- **跳过**: 0
- **错误**: 0

### 各数据库详情

| 数据库 | 接口数 | 一致 | 不一致 | 跳过 | 错误 |
|--------|--------|------|--------|------|------|
| stock | 328 | 328 | 0 | 0 | 0 |
| macro | 206 | 206 | 0 | 0 | 0 |
| fund_public | 68 | 68 | 0 | 0 | 0 |
| fund_private | 6 | 6 | 0 | 0 | 0 |
| index | 82 | 82 | 0 | 0 | 0 |
| bond | 34 | 34 | 0 | 0 | 0 |
| futures | 33 | 33 | 0 | 0 | 0 |
| qdii | 2 | 2 | 0 | 0 | 0 |

## 字段名称示例

### stock_financial_report_sina (147个字段)
保持原始中文字段名：
- 报告日
- 流动资产
- 货币资金
- 结算备付金
- 拆出资金
- 交易性金融资产
- 买入返售金融资产
- 衍生金融资产
- 应收票据及应收账款
- 应收票据

### macro_china_hk_market_info (17个字段)
保持原始中文字段名：
- 日期
- 1W-定价
- 1W-涨跌幅
- 2W-定价
- 2W-涨跌幅
- 1M-定价
- 1M-涨跌幅
- 3M-定价
- 3M-涨跌幅
- 6M-定价

### fund_etf_fund_info_em (6个字段)
保持原始中文字段名：
- 净值日期
- 单位净值
- 累计净值
- 日增长率
- 申购状态
- 赎回状态

### index_stock_cons_weight_csindex (10个字段)
保持原始中文字段名：
- 日期
- 指数代码
- 指数名称
- 指数英文名称
- 成分券代码
- 成分券名称
- 成分券英文名称
- 交易所
- 交易所英文名称
- 权重

### stock_a_all_pb (8个字段)
保持原始英文字段名（AKShare接口本身就是英文）：
- date
- middlePB
- equalWeightAveragePB
- close
- quantileInAllHistoryMiddlePB
- quantileInRecent10YearsMiddlePB
- quantileInAllHistoryEqualWeightAveragePB
- quantileInRecent10YearsEqualWeightAveragePB

## 结论

✅ **验证通过**

所有759个接口的字段名称都与CSV源文件完全一致，成功保持了AKShare接口的原始字段名。

- 中文字段名保持中文（如"报告日"、"流动资产"、"日期"等）
- 英文字段名保持英文（如"date"、"middlePB"、"close"等）
- 没有进行任何字段映射或标准化转换
- 字段顺序与CSV文件一致

## 优势

1. **易于调试**: 字段名与AKShare文档完全一致，出错时容易定位
2. **无歧义**: 不需要查询字段映射表，直接使用原始字段名
3. **灵活性高**: 用户可以根据需要自行进行字段映射
4. **维护简单**: 不需要维护复杂的字段映射配置

## 验证脚本
`db_generator/verify_field_consistency.py`

## 详细报告
`db_generator/reports/field_consistency_20260220_130411.json`
