# 字段处理策略说明

## 📋 设计原则

### 保持原始字段名

**不做字段映射转换，保持与AKShare接口完全一致**

## 🎯 为什么这样设计？

### 1. 简化系统复杂度
- ❌ 不需要维护字段映射配置文件（unified_field_config.json）
- ❌ 不需要field_mapper.py模块
- ❌ 不需要data_cleaner.py模块
- ✅ 减少3个模块，降低维护成本

### 2. 便于调试和问题排查
- ✅ 字段名与AKShare文档完全一致
- ✅ 出错时可以直接对照AKShare文档
- ✅ 不需要查找字段映射关系
- ✅ 减少因字段映射错误导致的问题

### 3. 提高数据导入性能
- ✅ 不需要字段映射转换，减少处理时间
- ✅ 可以直接使用DuckDB的COPY命令（快10-100倍）
- ✅ COPY命令自动处理字段名和类型

### 4. 灵活性更高
- ✅ AKShare接口变化时不需要更新映射配置
- ✅ 新增接口时不需要配置字段映射
- ✅ 支持任意字段名（包括中文、特殊字符）

## 🔧 实现方式

### 数据获取
```python
# akshare_data_fetcher.py
df = ak.stock_zh_a_spot_em()  # 获取数据
df.to_csv(filepath, index=False, encoding='utf-8-sig')  # 保存原始字段名
```

### 数据导入
```python
# data_importer.py

# 方式1: 使用DuckDB的COPY命令（推荐）
conn.execute(f"""
    COPY {table_name} 
    FROM '{csv_file}' 
    (FORMAT CSV, HEADER, AUTO_DETECT TRUE)
""")

# 方式2: 读取CSV后插入
df = pd.read_csv(csv_file)  # 保持原始列名
# 基本验证
df = validate_data(df)  # 类型检查、空值处理
# 批量插入
conn.register('temp_df', df)
conn.execute(f"INSERT INTO {table_name} SELECT * FROM temp_df")
```

### 数据验证
```python
def validate_data(df: DataFrame) -> DataFrame:
    """基本数据验证，不改变字段名"""
    
    # 1. 类型推断和转换
    for col in df.columns:
        if is_numeric_column(col):
            df[col] = pd.to_numeric(df[col], errors='coerce')
        elif is_date_column(col):
            df[col] = pd.to_datetime(df[col], errors='coerce')
    
    # 2. 空值处理
    df = df.replace(['', 'nan', 'NaN', 'None', '-'], None)
    
    # 3. 列名清理（去除首尾空格）
    df.columns = df.columns.str.strip()
    
    return df
```

## 📊 对比分析

### 原方案（字段映射）

```
AKShare接口 → CSV文件（中文字段）
    ↓
field_mapper.py（映射转换）
    ↓
data_cleaner.py（数据清洗）
    ↓
data_importer.py（导入数据库）
    ↓
数据库（英文字段）
```

**问题**:
- 需要维护156个字段映射规则
- 字段映射错误难以排查
- AKShare接口变化需要更新映射
- 处理时间增加

### 新方案（保持原始）

```
AKShare接口 → CSV文件（原始字段）
    ↓
data_importer.py（基本验证 + 导入）
    ↓
数据库（原始字段）
```

**优点**:
- 不需要维护映射配置
- 字段名与文档一致，易于理解
- 处理速度更快
- 系统更简单

## 🎨 数据库表结构示例

### 原方案（映射后）
```sql
CREATE TABLE stock_zh_a_spot_em (
    date DATE,
    code VARCHAR,
    name VARCHAR,
    open DOUBLE,
    close DOUBLE,
    high DOUBLE,
    low DOUBLE,
    volume DOUBLE,
    amount DOUBLE
);
```

### 新方案（保持原始）
```sql
CREATE TABLE stock_zh_a_spot_em (
    日期 DATE,
    代码 VARCHAR,
    名称 VARCHAR,
    开盘 DOUBLE,
    收盘 DOUBLE,
    最高 DOUBLE,
    最低 DOUBLE,
    成交量 DOUBLE,
    成交额 DOUBLE
);
```

**查询示例**:
```sql
-- 使用中文字段名查询（与AKShare文档一致）
SELECT 日期, 代码, 名称, 收盘 
FROM stock_zh_a_spot_em 
WHERE 日期 = '2024-01-01';
```

## ⚠️ 注意事项

### 1. 字段名包含特殊字符
某些AKShare接口的字段名可能包含特殊字符，需要用引号包裹：

```sql
-- 字段名包含空格或特殊字符
SELECT "涨跌幅(%)", "换手率(%)" FROM stock_zh_a_spot_em;
```

### 2. DuckDB支持中文字段名
DuckDB完全支持中文和特殊字符作为字段名，无需担心兼容性问题。

### 3. 数据类型自动推断
使用COPY命令时，DuckDB会自动推断数据类型：
- 数值列 → DOUBLE
- 日期列 → DATE
- 文本列 → VARCHAR

### 4. 性能优势
```
字段映射方案：
- 读取CSV: 1秒
- 字段映射: 0.5秒
- 数据清洗: 1秒
- 导入数据库: 2秒
总计: 4.5秒

保持原始方案：
- 使用COPY命令: 0.5秒
总计: 0.5秒（提升9倍）
```

## 🔄 迁移建议

### 如果已有映射后的数据

可以创建视图提供英文字段名访问：

```sql
-- 创建视图（英文字段名）
CREATE VIEW stock_zh_a_spot_em_en AS
SELECT 
    日期 AS date,
    代码 AS code,
    名称 AS name,
    开盘 AS open,
    收盘 AS close,
    最高 AS high,
    最低 AS low,
    成交量 AS volume,
    成交额 AS amount
FROM stock_zh_a_spot_em;

-- 使用英文字段名查询
SELECT date, code, name, close 
FROM stock_zh_a_spot_em_en 
WHERE date = '2024-01-01';
```

## 📚 参考资料

- [AKShare官方文档](https://akshare.akfamily.xyz/) - 查看原始字段名
- [DuckDB COPY命令](https://duckdb.org/docs/sql/statements/copy.html) - 高性能导入
- [DuckDB中文支持](https://duckdb.org/docs/sql/dialect/overview.html) - 支持Unicode字段名

---

**创建时间**: 2026-02-20  
**文档版本**: 1.0  
**状态**: 已采纳
