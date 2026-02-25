#!/bin/bash
# 并行更新所有8个数据库
# 用法: bash db_generator/update_all_databases.sh

DB_DIR="/Users/yuping/Downloads/ossdata/duckdb_new"
LOG_DIR="/Users/yuping/Downloads/ossdata/logs"

echo "=================================="
echo "开始并行更新所有数据库"
echo "数据库目录: $DB_DIR"
echo "日志目录: $LOG_DIR"
echo "开始时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "=================================="

# 创建日志目录
mkdir -p "$LOG_DIR"

# 并行启动8个更新任务
python3 db_generator/update_by_database.py --database qdii --db-dir "$DB_DIR" > "$LOG_DIR/update_qdii.log" 2>&1 &
PID_QDII=$!

python3 db_generator/update_by_database.py --database fund_private --db-dir "$DB_DIR" > "$LOG_DIR/update_fund_private.log" 2>&1 &
PID_FUND_PRIVATE=$!

python3 db_generator/update_by_database.py --database futures --db-dir "$DB_DIR" > "$LOG_DIR/update_futures.log" 2>&1 &
PID_FUTURES=$!

python3 db_generator/update_by_database.py --database bond --db-dir "$DB_DIR" > "$LOG_DIR/update_bond.log" 2>&1 &
PID_BOND=$!

python3 db_generator/update_by_database.py --database fund_public --db-dir "$DB_DIR" > "$LOG_DIR/update_fund_public.log" 2>&1 &
PID_FUND_PUBLIC=$!

python3 db_generator/update_by_database.py --database index --db-dir "$DB_DIR" > "$LOG_DIR/update_index.log" 2>&1 &
PID_INDEX=$!

python3 db_generator/update_by_database.py --database macro --db-dir "$DB_DIR" > "$LOG_DIR/update_macro.log" 2>&1 &
PID_MACRO=$!

python3 db_generator/update_by_database.py --database stock --db-dir "$DB_DIR" > "$LOG_DIR/update_stock.log" 2>&1 &
PID_STOCK=$!

echo ""
echo "所有更新任务已启动:"
echo "  - qdii (PID: $PID_QDII)"
echo "  - fund_private (PID: $PID_FUND_PRIVATE)"
echo "  - futures (PID: $PID_FUTURES)"
echo "  - bond (PID: $PID_BOND)"
echo "  - fund_public (PID: $PID_FUND_PUBLIC)"
echo "  - index (PID: $PID_INDEX)"
echo "  - macro (PID: $PID_MACRO)"
echo "  - stock (PID: $PID_STOCK)"
echo ""
echo "等待所有任务完成..."

# 等待所有任务完成
wait $PID_QDII
wait $PID_FUND_PRIVATE
wait $PID_FUTURES
wait $PID_BOND
wait $PID_FUND_PUBLIC
wait $PID_INDEX
wait $PID_MACRO
wait $PID_STOCK

echo ""
echo "=================================="
echo "所有数据库更新完成"
echo "结束时间: $(date '+%Y-%m-%d %H:%M:%S')"
echo "=================================="
echo ""
echo "查看日志:"
echo "  tail -f $LOG_DIR/update_*.log"
