#!/bin/bash
# 参数化接口数据更新脚本
# 用于crontab定时任务

# 设置工作目录
cd /Users/yuping/Downloads/ossdata

# 设置Python路径
PYTHON=/usr/bin/python3

# 设置日志目录
LOG_DIR=db_generator/logs
mkdir -p $LOG_DIR

# 设置日志文件
LOG_FILE=$LOG_DIR/parameterized_update_$(date +%Y%m%d).log

# 记录开始时间
echo "========================================" >> $LOG_FILE
echo "开始时间: $(date '+%Y-%m-%d %H:%M:%S')" >> $LOG_FILE
echo "========================================" >> $LOG_FILE

# 运行参数化接口更新器
# 使用--resume参数支持断点续传
$PYTHON db_generator/parameterized_updater.py --resume >> $LOG_FILE 2>&1

# 记录退出码
EXIT_CODE=$?
echo "退出码: $EXIT_CODE" >> $LOG_FILE
echo "结束时间: $(date '+%Y-%m-%d %H:%M:%S')" >> $LOG_FILE
echo "========================================" >> $LOG_FILE

# 如果失败，发送通知（可选）
if [ $EXIT_CODE -ne 0 ]; then
    echo "参数化接口更新失败，退出码: $EXIT_CODE" >> $LOG_FILE
fi

exit $EXIT_CODE
