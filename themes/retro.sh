#!/bin/bash
# Retro Theme - 复古风格启动页面

# 颜色定义
RETRO_ORANGE='\033[0;33m'
RETRO_YELLOW='\033[1;33m'
RETRO_RED='\033[0;31m'
RETRO_GREEN='\033[0;32m'
RETRO_BLUE='\033[0;34m'
RETRO_WHITE='\033[1;37m'
NC='\033[0m'

# 复古像素边框
pixel_border() {
    echo -e "${RETRO_ORANGE}███████████████████████████████████████████████████████████${NC}"
}

# 显示 Logo
show_logo() {
    echo
    echo -e "${RETRO_YELLOW}  ███╗   ██╗███████╗ ██████╗ ██████╗ ███████╗ ██████╗██████╗ ███████╗██████╗${NC}"
    echo -e "${RETRO_YELLOW}  ████╗  ██║██╔════╝██╔════╝██╔═══██╗██╔════╝██╔════╝██╔══██╗██╔════╝██╔══██╗${NC}"
    echo -e "${RETRO_YELLOW}  ██╔██╗ ██║███████╗██║     ██║   ██║███████╗█████╗  ██████╔╝█████╗  ██████╔╝${NC}"
    echo -e "${RETRO_YELLOW}  ██║╚██╗██║╚════██║██║     ██║   ██║╚════██║██╔══╝  ██╔══██╗██╔══╝  ██╔══██╗${NC}"
    echo -e "${RETRO_YELLOW}  ██║ ╚████║███████║╚██████╗╚██████╔╝███████║███████╗██║  ██║███████╗██║  ██║${NC}"
    echo -e "${RETRO_YELLOW}  ╚═╝  ╚═══╝╚══════╝ ╚═════╝ ╚═════╝ ╚══════╝╚══════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝${NC}"
    echo
}

# 显示系统信息
show_info() {
    echo -e "${RETRO_ORANGE}┌─────────────────────────────────────────────────────────┐${NC}"
    echo -e "${RETRO_ORANGE}│${NC} ${RETRO_WHITE}USER:${NC}      $(whoami)@$(hostname)                                  ${RETRO_ORANGE}│${NC}"
    echo -e "${RETRO_ORANGE}│${NC} ${RETRO_WHITE}OS:${NC}        Android $(getprop ro.build.version.release)                                 ${RETRO_ORANGE}│${NC}"
    echo -e "${RETRO_ORANGE}│${NC} ${RETRO_WHITE}KERNEL:${NC}    $(uname -r)                                               ${RETRO_ORANGE}│${NC}"
    echo -e "${RETRO_ORANGE}│${NC} ${RETRO_WHITE}UPTIME:${NC}    $(uptime | awk '{print $3,$4}' | sed 's/,//')                         ${RETRO_ORANGE}│${NC}"
    echo -e "${RETRO_ORANGE}│${NC} ${RETRO_WHITE}SHELL:${NC}     ${SHELL##*/}                                                ${RETRO_ORANGE}│${NC}"
    echo -e "${RETRO_ORANGE}│${NC} ${RETRO_WHITE}TIME:${NC}      $(date '+%Y-%m-%d %H:%M:%S')                         ${RETRO_ORANGE}│${NC}"
    echo -e "${RETRO_ORANGE}└─────────────────────────────────────────────────────────┘${NC}"
    echo
}

# 主函数
retro_theme() {
    clear
    pixel_border
    show_logo
    pixel_border
    show_info
    echo -e "${RETRO_RED}[${RETRO_WHITE}SYSTEM ONLINE${RETRO_RED}]${NC} ${RETRO_GREEN}PRESS ANY KEY TO CONTINUE...${NC}"
    echo
}

# 导出主题函数供主脚本调用
export -f retro_theme