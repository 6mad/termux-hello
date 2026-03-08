#!/bin/bash
# Theme Manager - 主题管理脚本

# 获取脚本所在目录（支持符号链接）
SCRIPT_PATH="${BASH_SOURCE[0]}"
while [ -h "$SCRIPT_PATH" ]; do
    SCRIPT_DIR="$(cd -P "$(dirname "$SCRIPT_PATH")" && pwd)"
    SCRIPT_PATH="$(readlink "$SCRIPT_PATH")"
    [[ $SCRIPT_PATH != /* ]] && SCRIPT_PATH="$SCRIPT_DIR/$SCRIPT_PATH"
done
SCRIPT_DIR="$(cd -P "$(dirname "$SCRIPT_PATH")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
THEMES_DIR="$PROJECT_ROOT/themes"
CONFIG_FILE="$PROJECT_ROOT/.theme-config"

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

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

# 显示帮助
show_help() {
    echo -e "${CYAN}Termux Theme Manager${NC}"
    echo
    echo "用法: $0 [选项]"
    echo
    echo "选项:"
    echo "  list, ls          列出所有可用主题"
    echo "  set <theme>       设置指定主题"
    echo "  random, rand      随机选择一个主题"
    echo "  current           显示当前主题"
    echo "  install           安装主题到系统"
    echo "  help, -h, --help  显示此帮助信息"
    echo
}

# 列出所有主题
list_themes() {
    echo -e "${CYAN}可用主题:${NC}"
    echo
    local themes=($(get_themes))
    
    if [ ${#themes[@]} -eq 0 ]; then
        echo -e "${RED}未找到任何主题${NC}"
        return 1
    fi
    
    for i in "${!themes[@]}"; do
        echo -e "${GREEN}$((i+1)).${NC} ${BLUE}${themes[$i]}${NC}"
    done
    echo
}

# 获取当前主题
get_current_theme() {
    if [ -f "$CONFIG_FILE" ]; then
        cat "$CONFIG_FILE"
    else
        echo ""
    fi
}

# 设置主题
set_theme() {
    local theme_name="$1"
    local themes=($(get_themes))
    
    if [ -z "$theme_name" ]; then
        echo -e "${RED}错误: 请指定主题名称${NC}"
        echo -e "使用 '$0 list' 查看可用主题"
        return 1
    fi
    
    # 检查主题是否存在
    local found=0
    for theme in "${themes[@]}"; do
        if [ "$theme" = "$theme_name" ]; then
            found=1
            break
        fi
    done
    
    if [ $found -eq 0 ]; then
        echo -e "${RED}错误: 主题 '$theme_name' 不存在${NC}"
        return 1
    fi
    
    # 保存主题配置
    echo "$theme_name" > "$CONFIG_FILE"
    
    # 创建主题链接
    local theme_file="$THEMES_DIR/$theme_name.sh"
    local target_file="$PROJECT_ROOT/current-theme.sh"
    
    if [ -f "$target_file" ]; then
        rm "$target_file"
    fi
    
    cp "$theme_file" "$target_file"
    
    echo -e "${GREEN}✓ 主题已设置为: ${BLUE}$theme_name${NC}"
    echo -e "${YELLOW}提示: 运行 'source ~/.bashrc' 或重新打开终端以应用更改${NC}"
    
    return 0
}

# 随机选择主题
random_theme() {
    local themes=($(get_themes))
    
    if [ ${#themes[@]} -eq 0 ]; then
        echo -e "${RED}错误: 未找到任何主题${NC}"
        return 1
    fi
    
    local random_index=$((RANDOM % ${#themes[@]}))
    local selected_theme="${themes[$random_index]}"
    
    echo -e "${CYAN}随机选择主题: ${YELLOW}$selected_theme${NC}"
    set_theme "$selected_theme"
}

# 显示当前主题
show_current() {
    local current=$(get_current_theme)
    
    if [ -z "$current" ]; then
        echo -e "${YELLOW}当前未设置任何主题${NC}"
        echo -e "使用 '$0 set <theme>' 来设置主题"
    else
        echo -e "${GREEN}当前主题: ${BLUE}$current${NC}"
    fi
}

# 安装主题到系统
install_theme() {
    local current=$(get_current_theme)
    
    if [ -z "$current" ]; then
        echo -e "${RED}错误: 请先设置一个主题${NC}"
        echo -e "使用 '$0 set <theme>' 来设置主题"
        return 1
    fi
    
    local bashrc="$HOME/.bashrc"
    local theme_script="$PROJECT_ROOT/current-theme.sh"
    
    # 检查主题文件是否存在
    if [ ! -f "$theme_script" ]; then
        echo -e "${RED}错误: 主题文件不存在${NC}"
        return 1
    fi
    
    # 备份现有的 .bashrc
    if [ -f "$bashrc" ]; then
        cp "$bashrc" "$bashrc.backup.$(date +%Y%m%d_%H%M%S)"
        echo -e "${YELLOW}已备份现有 .bashrc 文件${NC}"
    fi
    
    # 创建新的 .bashrc
    cat > "$bashrc" << 'EOF'
#!/bin/bash
# Termux 主题配置

# 获取项目根目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEME_SCRIPT="$SCRIPT_DIR/../termux-themes/current-theme.sh"

# 加载主题函数
if [ -f "$THEME_SCRIPT" ]; then
    source "$THEME_SCRIPT"
    
    # 获取主题名称并调用主题函数
    THEME_NAME=$(basename "$THEME_SCRIPT" .sh)_theme
    
    # 检查主题函数是否存在
    if declare -f "$THEME_NAME" > /dev/null; then
        $THEME_NAME
    fi
fi

# 自定义提示符
export PS1="\[\033[0;32m\]┌─\[\033[0m\]\[\033[0;36m\]\u\[\033[0m\]@\[\033[0;33m\]\h\[\033[0m\] \[\033[0;35m\]\w\[\033[0m\]
\[\033[0;32m\]└─╼\[\033[0m\] "
EOF
    
    echo -e "${GREEN}✓ 主题已安装到系统${NC}"
    echo -e "${YELLOW}提示: 运行 'source ~/.bashrc' 或重新打开终端以应用更改${NC}"
    
    return 0
}

# 主函数
main() {
    case "$1" in
        list|ls)
            list_themes
            ;;
        set)
            set_theme "$2"
            ;;
        random|rand)
            random_theme
            ;;
        current)
            show_current
            ;;
        install)
            install_theme
            ;;
        help|-h|--help)
            show_help
            ;;
        *)
            echo -e "${RED}错误: 未知选项 '$1'${NC}"
            echo
            show_help
            exit 1
            ;;
    esac
}

# 执行主函数
main "$@"