#!/bin/bash
# Auto Theme Switcher - 自动主题切换脚本

# 获取脚本所在目录（支持符号链接）
SCRIPT_PATH="${BASH_SOURCE[0]}"
while [ -h "$SCRIPT_PATH" ]; do
    SCRIPT_DIR_TEMP="$(cd -P "$(dirname "$SCRIPT_PATH")" && pwd)"
    SCRIPT_PATH="$(readlink "$SCRIPT_PATH")"
    [[ $SCRIPT_PATH != /* ]] && SCRIPT_PATH="$SCRIPT_DIR_TEMP/$SCRIPT_PATH"
done
SCRIPT_DIR="$(cd -P "$(dirname "$SCRIPT_PATH")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
THEMES_DIR="$PROJECT_ROOT/themes"
CONFIG_FILE="$PROJECT_ROOT/.theme-config"
LOG_FILE="$PROJECT_ROOT/.theme-switch.log"
STATE_FILE="$PROJECT_ROOT/.theme-state"

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# 日志函数
log() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message" >> "$LOG_FILE"
}

# 获取所有主题
get_themes() {
    local themes=()
    for theme_file in "$THEMES_DIR"/*.sh; do
        if [ -f "$theme_file" ]; then
            local theme_name=$(basename "$theme_file" .sh)
            themes+=("$theme_name")
        fi
    done
    echo "${themes[@]}"
}

# 根据日期轮换主题
rotate_by_day() {
    local themes=($(get_themes))
    local theme_count=${#themes[@]}
    
    if [ $theme_count -eq 0 ]; then
        echo -e "${RED}错误: 未找到任何主题${NC}"
        log "错误: 未找到任何主题"
        return 1
    fi
    
    # 获取今天是今年的第几天
    local day_of_year=$(date +%j)
    local theme_index=$((day_of_year % theme_count))
    local selected_theme="${themes[$theme_index]}"
    
    echo -e "${CYAN}📅 日期轮换模式: 选择主题${NC}"
    echo -e "${GREEN}今天是第 ${BLUE}$day_of_year${NC} 天，选择主题: ${BLUE}$selected_theme${NC}"
    log "日期轮换: 选择主题 '$selected_theme' (第 $day_of_year 天)"
    
    # 设置主题
    "$SCRIPT_DIR/theme-manager.sh" set "$selected_theme"
    
    return $?
}

# 顺序轮换主题
rotate_sequential() {
    local themes=($(get_themes))
    local theme_count=${#themes[@]}
    
    if [ $theme_count -eq 0 ]; then
        echo -e "${RED}错误: 未找到任何主题${NC}"
        log "错误: 未找到任何主题"
        return 1
    fi
    
    # 读取当前索引
    local current_index=0
    if [ -f "$STATE_FILE" ]; then
        current_index=$(cat "$STATE_FILE")
    fi
    
    # 计算下一个索引
    local next_index=$((current_index + 1))
    if [ $next_index -ge $theme_count ]; then
        next_index=0
    fi
    
    local selected_theme="${themes[$next_index]}"
    
    # 保存新索引
    echo "$next_index" > "$STATE_FILE"
    
    echo -e "${CYAN}🔄 顺序轮换模式: 选择主题${NC}"
    echo -e "${GREEN}当前索引: ${BLUE}$current_index${NC} -> ${GREEN}下一个索引: ${BLUE}$next_index${NC}"
    echo -e "${GREEN}选择主题: ${BLUE}$selected_theme${NC}"
    log "顺序轮换: 选择主题 '$selected_theme' (索引: $next_index)"
    
    # 设置主题
    "$SCRIPT_DIR/theme-manager.sh" set "$selected_theme"
    
    return $?
}

# 随机选择主题
rotate_random() {
    local themes=($(get_themes))
    local theme_count=${#themes[@]}
    
    if [ $theme_count -eq 0 ]; then
        echo -e "${RED}错误: 未找到任何主题${NC}"
        log "错误: 未找到任何主题"
        return 1
    fi
    
    local random_index=$((RANDOM % theme_count))
    local selected_theme="${themes[$random_index]}"
    
    echo -e "${CYAN}🎲 随机选择模式: 选择主题${NC}"
    echo -e "${GREEN}随机索引: ${BLUE}$random_index${NC}"
    echo -e "${GREEN}选择主题: ${BLUE}$selected_theme${NC}"
    log "随机选择: 选择主题 '$selected_theme' (随机索引: $random_index)"
    
    # 设置主题
    "$SCRIPT_DIR/theme-manager.sh" set "$selected_theme"
    
    return $?
}

# 显示帮助
show_help() {
    echo -e "${CYAN}Termux Auto Theme Switcher${NC}"
    echo
    echo "用法: $0 [模式]"
    echo
    echo "模式:"
    echo "  day, daily        根据日期轮换主题（每年循环）"
    echo "  seq, sequential   顺序轮换主题"
    echo "  random, rand      随机选择主题"
    echo "  help, -h, --help  显示此帮助信息"
    echo
    echo "示例:"
    echo "  $0 day            # 根据日期轮换"
    echo "  $0 seq            # 顺序轮换"
    echo "  $0 random         # 随机选择"
    echo
    echo "设置自动切换:"
    echo "  添加到 crontab: 0 0 * * * $0 daily"
    echo "  或在 .bashrc 中添加: $0 daily"
    echo
}

# 主函数
main() {
    local mode="$1"
    
    log "启动自动主题切换 (模式: $mode)"
    
    case "$mode" in
        day|daily)
            rotate_by_day
            ;;
        seq|sequential)
            rotate_sequential
            ;;
        random|rand)
            rotate_random
            ;;
        help|-h|--help)
            show_help
            ;;
        *)
            echo -e "${RED}错误: 未知模式 '$mode'${NC}"
            echo
            show_help
            exit 1
            ;;
    esac
    
    local exit_code=$?
    log "自动主题切换完成 (退出码: $exit_code)"
    
    return $exit_code
}

# 执行主函数
main "$@"