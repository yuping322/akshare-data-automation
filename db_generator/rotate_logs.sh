#!/bin/bash

# AKShare数据更新日志轮转脚本
# 适用于macOS系统
# 功能：压缩和归档旧日志，保留最近30天的日志

# 配置
LOG_DIR="/Users/yuping/Downloads/ossdata/logs"
ARCHIVE_DIR="${LOG_DIR}/archive"
RETENTION_DAYS=30
DATE_SUFFIX=$(date +%Y%m%d_%H%M%S)

# 创建归档目录
mkdir -p "${ARCHIVE_DIR}"

# 日志文件列表
LOG_FILES=(
    "cron_stock.log"
    "cron_macro.log"
    "cron_fund_public.log"
    "cron_fund_private.log"
    "cron_index.log"
    "cron_bond.log"
    "cron_futures.log"
    "cron_qdii.log"
    "freshness_check.log"
    "integrity_check.log"
    "update_report.log"
)

echo "=========================================="
echo "日志轮转开始: $(date)"
echo "=========================================="

# 轮转每个日志文件
for log_file in "${LOG_FILES[@]}"; do
    log_path="${LOG_DIR}/${log_file}"
    
    # 检查日志文件是否存在且大小大于0
    if [ -f "${log_path}" ] && [ -s "${log_path}" ]; then
        file_size=$(du -h "${log_path}" | cut -f1)
        echo "处理日志: ${log_file} (大小: ${file_size})"
        
        # 归档并压缩日志文件
        archive_name="${log_file%.log}_${DATE_SUFFIX}.log.gz"
        archive_path="${ARCHIVE_DIR}/${archive_name}"
        
        # 压缩日志文件
        gzip -c "${log_path}" > "${archive_path}"
        
        if [ $? -eq 0 ]; then
            echo "  ✓ 已归档到: ${archive_name}"
            
            # 清空原日志文件（保留文件，避免cron写入失败）
            > "${log_path}"
            echo "  ✓ 已清空原日志文件"
        else
            echo "  ✗ 归档失败"
        fi
    else
        echo "跳过: ${log_file} (文件不存在或为空)"
    fi
done

echo ""
echo "=========================================="
echo "清理旧归档文件（保留${RETENTION_DAYS}天）"
echo "=========================================="

# 删除超过保留期的归档文件
deleted_count=0
while IFS= read -r -d '' file; do
    echo "删除: $(basename "$file")"
    rm -f "$file"
    ((deleted_count++))
done < <(find "${ARCHIVE_DIR}" -name "*.log.gz" -mtime +${RETENTION_DAYS} -print0)

if [ ${deleted_count} -eq 0 ]; then
    echo "没有需要删除的旧归档文件"
else
    echo "已删除 ${deleted_count} 个旧归档文件"
fi

echo ""
echo "=========================================="
echo "归档目录统计"
echo "=========================================="

# 统计归档文件数量和大小
archive_count=$(find "${ARCHIVE_DIR}" -name "*.log.gz" | wc -l | tr -d ' ')
archive_size=$(du -sh "${ARCHIVE_DIR}" 2>/dev/null | cut -f1)

echo "归档文件数量: ${archive_count}"
echo "归档目录大小: ${archive_size}"

echo ""
echo "=========================================="
echo "日志轮转完成: $(date)"
echo "=========================================="
