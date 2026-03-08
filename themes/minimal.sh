#!/bin/bash
# Minimal Theme - 极简风格启动页面

# 颜色定义
MINIMAL_BLACK='\033[0;30m'
MINIMAL_WHITE='\033[1;37m'
MINIMAL_GRAY='\033[0;37m'
MINIMAL_DARK_GRAY='\033[0;90m'
NC='\033[0m'

# 简洁分割线
divider() {
    echo -e "${MINIMAL_DARK_GRAY}─────────────────────────────────────────────────────────────${NC}"
}

# 显示 Logo
show_logo() {
    echo
    echo -e "${MINIMAL_WHITE}      ╔═══════════════════════════╗${NC}"
    echo -e "${MINIMAL_WHITE}      ║                           ║${NC}"
    echo -e "${MINIMAL_WHITE}      ║     ${MINIMAL_DARK_GRAY}T E R M U X${NC}           ║${NC}"
    echo -e "${MINIMAL_WHITE}      ║                           ║${NC}"
    echo -e "${MINIMAL_WHITE}      ╚═══════════════════════════╝${NC}"
    echo
}

# 显示信息
show_info() {
    echo -e "${MINIMAL_GRAY}  user      ${MINIMAL_DARK_GRAY}$(whoami)@$(hostname)${NC}"
    echo -e "${MINIMAL_GRAY}  os        ${MINIMAL_DARK_GRAY}Android $(getprop ro.build.version.release)${NC}"
    echo -e "${MINIMAL_GRAY}  kernel    ${MINIMAL_DARK_GRAY}$(uname -r)${NC}"
    echo -e "${MINIMAL_GRAY}  shell     ${MINIMAL_DARK_GRAY}${SHELL##*/}${NC}"
    echo -e "${MINIMAL_GRAY}  time      ${MINIMAL_DARK_GRAY}$(date '+%H:%M')${NC}"
    echo
}

# 主函数
minimal_theme() {
    clear
    divider
    show_logo
    divider
    show_info
    divider
    echo
}

# 导出主题函数供主脚本调用
export -f minimal_theme