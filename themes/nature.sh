#!/bin/bash
# Nature Theme - 自然风格启动页面

# 颜色定义
NATURE_GREEN='\033[0;32m'
NATURE_DARK_GREEN='\033[0;22m'
NATURE_BROWN='\033[0;33m'
NATURE_BLUE='\033[0;34m'
NATURE_WHITE='\033[1;37m'
NC='\033[0m'

# 树木装饰
tree_art() {
    echo -e "${NATURE_GREEN}          🌲🌲🌲🌲🌲🌲${NC}"
    echo -e "${NATURE_GREEN}         🌲🌲🌲🌲🌲🌲🌲🌲${NC}"
    echo -e "${NATURE_GREEN}        🌲🌲🌲🌲🌲🌲🌲🌲🌲🌲${NC}"
    echo -e "${NATURE_GREEN}       🌲🌲🌲🌲🌲🌲🌲🌲🌲🌲🌲🌲${NC}"
    echo -e "${NATURE_BROWN}      ━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo
}

# 显示 Logo
show_logo() {
    echo -e "${NATURE_WHITE}    ╔═══════════════════════════════════╗${NC}"
    echo -e "${NATURE_WHITE}    ║                                   ║${NC}"
    echo -e "${NATURE_WHITE}    ║    ${NATURE_GREEN}🌿 T E R M U X 🌿${NC}           ║${NC}"
    echo -e "${NATURE_WHITE}    ║                                   ║${NC}"
    echo -e "${NATURE_WHITE}    ╚═══════════════════════════════════╝${NC}"
    echo
}

# 显示系统信息
show_info() {
    echo -e "${NATURE_GREEN}┌─────────────────────────────────────────────────────────┐${NC}"
    echo -e "${NATURE_GREEN}│${NC} ${NATURE_BROWN}👤 User:${NC}     $(whoami)@$(hostname)                              ${NATURE_GREEN}│${NC}"
    echo -e "${NATURE_GREEN}│${NC} ${NATURE_BROWN}📱 OS:${NC}       Android $(getprop ro.build.version.release)                                 ${NATURE_GREEN}│${NC}"
    echo -e "${NATURE_GREEN}│${NC} ${NATURE_BROWN}🐧 Kernel:${NC}   $(uname -r)                                               ${NATURE_GREEN}│${NC}"
    echo -e "${NATURE_GREEN}│${NC} ${NATURE_BROWN}⏱️  Uptime:${NC}   $(uptime | awk '{print $3,$4}' | sed 's/,//')                         ${NATURE_GREEN}│${NC}"
    echo -e "${NATURE_GREEN}│${NC} ${NATURE_BROWN}🌊 Shell:${NC}    ${SHELL##*/}                                                ${NATURE_GREEN}│${NC}"
    echo -e "${NATURE_GREEN}│${NC} ${NATURE_BROWN}🕐 Time:${NC}     $(date '+%Y-%m-%d %H:%M:%S')                         ${NATURE_GREEN}│${NC}"
    echo -e "${NATURE_GREEN}└─────────────────────────────────────────────────────────┘${NC}"
    echo
}

# 主函数
nature_theme() {
    clear
    echo
    tree_art
    show_logo
    show_info
    echo -e "${NATURE_DARK_GREEN}🍃 ${NATURE_WHITE}Terminal ready, enjoy your session! ${NATURE_DARK_GREEN}🍃${NC}"
    echo
}

# 导出主题函数供主脚本调用
export -f nature_theme