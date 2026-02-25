#!/bin/bash

# AKShare数据更新日志查看脚本
# 快速查看各数据库更新日志

LOG_DIR="/Users/yuping/Downloads/ossdata/logs"

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 显示帮助信息
show_help() {
    echo "用法: $0 [选项] [数据库名]"
    echo ""
    echo "选项:"
    echo "  -h, --help          显示帮助信息"
    echo "  -l, --list          列出所有日志文件"
    echo "  -a, --all           查看所有数据库日志（最后50行）"
    echo "  -f, --follow        实时跟踪日志（tail -f）"
    echo "  -e, --errors        只显示错误信息"
    echo "  -s, --summary       显示日志摘要"
    echo "  -n LINES            显示最后N行（默认50）"
    echo ""
    echo "数据库名:"
    echo "  stock, macro, fund_public, fund_private, index, bond, futures, qdii"
    echo ""
    echo "示例:"
    echo "  $0 stock                    # 查看stock数据库日志（最后50行）"
    echo "  $0 -f stock                 # 实时跟踪stock数据库日志"
    echo "  $0 -e stock                 # 只显示stock数据库的错误"
    echo "  $0 -a                       # 查看所有数据库日志"
    echo "  $0 -s                       # 显示所有日志摘要"
    echo "  $0 -n 100 stock             # 查看stock数据库最后100行"
}

# 列出所有日志文件
list_logs() {
    echo -e "${BLUE}=========================================="
    echo "日志文件列表"
    echo -e "==========================================${NC}"
    echo ""
    
    if [ -d "${LOG_DIR}" ]; then
        ls -lh "${LOG_DIR}"/*.log 2>/dev/null | awk '{
            size = $5
            file = $9
            gsub(/.*\//, "", file)
            printf "%-30s %10s\n", file, size
        }'
        
        echo ""
        echo -e "${BLUE}归档文件:${NC}"
        archive_count=$(find "${LOG_DIR}/archive" -name "*.log.gz" 2>/dev/null | wc -l | tr -d ' ')
        archive_size=$(du -sh "${LOG_DIR}/archive" 2>/dev/null | cut -f1)
        echo "数量: ${archive_count} 个"
        echo "大小: ${archive_size}"
    else
        echo -e "${RED}日志目录不存在: ${LOG_DIR}${NC}"
    fi
}

# 显示日志摘要
show_summary() {
    echo -e "${BLUE}=========================================="
    echo "日志摘要"
    echo -e "==========================================${NC}"
    echo ""
    
    databases=("stock" "macro" "fund_public" "fund_private" "index" "bond" "futures" "qdii")
    
    for db in "${databases[@]}"; do
        log_file="${LOG_DIR}/cron_${db}.log"
        
        if [ -f "${log_file}" ] && [ -s "${log_file}" ]; then
            echo -e "${GREEN}${db}:${NC}"
            
            # 统计行数
            lines=$(wc -l < "${log_file}" | tr -d ' ')
            echo "  总行数: ${lines}"
            
            # 统计错误数
            errors=$(grep -c "ERROR\|失败\|错误" "${log_file}" 2>/dev/null || echo "0")
            if [ "${errors}" -gt 0 ]; then
                echo -e "  ${RED}错误数: ${errors}${NC}"
            else
                echo "  错误数: 0"
            fi
            
            # 最后更新时间
            last_line=$(tail -1 "${log_file}" 2>/dev/null)
            if [ -n "${last_line}" ]; then
                echo "  最后更新: ${last_line:0:50}..."
            fi
            
            echo ""
        else
            echo -e "${YELLOW}${db}: 日志文件不存在或为空${NC}"
            echo ""
        fi
    done
}

# 查看指定数据库日志
view_log() {
    local db=$1
    local lines=${2:-50}
    local follow=${3:-false}
    local errors_only=${4:-false}
    
    log_file="${LOG_DIR}/cron_${db}.log"
    
    if [ ! -f "${log_file}" ]; then
        echo -e "${RED}日志文件不存在: ${log_file}${NC}"
        return 1
    fi
    
    echo -e "${BLUE}=========================================="
    echo "${db} 数据库日志"
    echo -e "==========================================${NC}"
    echo ""
    
    if [ "${follow}" = true ]; then
        echo "实时跟踪日志（按Ctrl+C退出）..."
        echo ""
        tail -f "${log_file}"
    elif [ "${errors_only}" = true ]; then
        echo "错误信息:"
        echo ""
        grep --color=always "ERROR\|失败\|错误" "${log_file}" | tail -${lines}
    else
        tail -${lines} "${log_file}"
    fi
}

# 查看所有数据库日志
view_all_logs() {
    local lines=${1:-50}
    
    databases=("stock" "macro" "fund_public" "fund_private" "index" "bond" "futures" "qdii")
    
    for db in "${databases[@]}"; do
        log_file="${LOG_DIR}/cron_${db}.log"
        
        if [ -f "${log_file}" ] && [ -s "${log_file}" ]; then
            echo -e "${BLUE}=========================================="
            echo "${db} 数据库日志（最后${lines}行）"
            echo -e "==========================================${NC}"
            tail -${lines} "${log_file}"
            echo ""
            echo ""
        fi
    done
}

# 主程序
main() {
    # 默认参数
    lines=50
    follow=false
    errors_only=false
    
    # 解析参数
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help)
                show_help
                exit 0
                ;;
            -l|--list)
                list_logs
                exit 0
                ;;
            -a|--all)
                shift
                if [[ $1 =~ ^[0-9]+$ ]]; then
                    lines=$1
                    shift
                fi
                view_all_logs ${lines}
                exit 0
                ;;
            -f|--follow)
                follow=true
                shift
                ;;
            -e|--errors)
                errors_only=true
                shift
                ;;
            -s|--summary)
                show_summary
                exit 0
                ;;
            -n)
                shift
                if [[ $1 =~ ^[0-9]+$ ]]; then
                    lines=$1
                    shift
                else
                    echo -e "${RED}错误: -n 参数需要一个数字${NC}"
                    exit 1
                fi
                ;;
            *)
                # 数据库名
                db=$1
                shift
                view_log "${db}" ${lines} ${follow} ${errors_only}
                exit 0
                ;;
        esac
    done
    
    # 如果没有参数，显示帮助
    show_help
}

# 执行主程序
main "$@"
