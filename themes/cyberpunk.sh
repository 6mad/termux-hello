#!/bin/bash
# Cyberpunk Theme - 赛博朋克风格启动页面

# 颜色定义
CYBER_PINK='\033[0;35m'
CYBER_CYAN='\033[0;36m'
CYBER_GREEN='\033[0;32m'
CYBER_YELLOW='\033[1;33m'
CYBER_RED='\033[0;31m'
CYBER_PURPLE='\033[0;34m'
NC='\033[0m'

# 扫描线效果
scanline() {
    local width=60
    for ((i=0; i<5; i++)); do
        local line=""
        for ((j=0; j<width; j++)); do
            if [ $((j % 2)) -eq 0 ]; then
                line+="${CYBER_GREEN}▄${NC}"
            else
                line+=" "
            fi
        done
        echo -e "$line"
    done
}

# 霓虹边框
neon_border() {
    echo -e "${CYBER_PINK}▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓${NC}"
}

# 打字机效果
glitch_text() {
    local text="$1"
    local chars=('█' '▓' '▒' '░' '▌' '▀' '▄')
    for ((i=0; i<${#text}; i++)); do
        local char="${text:$i:1}"
        for ((j=0; j<3; j++)); do
            local glitch="${chars[$((RANDOM % ${#chars[@]}))]}"
            echo -ne "${CYBER_CYAN}\r${text:0:i}${glitch}${NC}"
            sleep 0.01
        done
        echo -ne "${CYBER_CYAN}\r${text:0:$((i+1))}${NC}"
    done
    echo -e "${CYBER_CYAN}${text}${NC}"
}

# 显示 Logo
show_logo() {
    echo
    echo -e "${CYBER_CYAN}    ████████╗██╗   ██╗██████╗ ███████╗██████╗ ███████╗${NC}"
    echo -e "${CYBER_CYAN}    ╚══██╔══╝██║   ██║██╔══██╗██╔════╝██╔══██╗██╔════╝${NC}"
    echo -e "${CYBER_PINK}       ██║   ██║   ██║██████╔╝█████╗  ██████╔╝█████╗  ${NC}"
    echo -e "${CYBER_PINK}       ██║   ██║   ██║██╔══██╗██╔══╝  ██╔══██╗██╔══╝  ${NC}"
    echo -e "${CYBER_GREEN}       ██║   ╚██████╔╝██║  ██║███████╗██║  ██║███████╗${NC}"
    echo -e "${CYBER_GREEN}       ╚═╝    ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚══════╝${NC}"
    echo
}

# 显示系统信息
show_info() {
    echo -e "${CYBER_PINK}┌─────────────────────────────────────────────────────────┐${NC}"
    echo -e "${CYBER_PINK}│${NC} ${CYBER_YELLOW}SYSTEM STATUS${NC}                                           ${CYBER_PINK}│${NC}"
    echo -e "${CYBER_PINK}├─────────────────────────────────────────────────────────┤${NC}"
    echo -e "${CYBER_PINK}│${NC} ${CYBER_CYAN}USER:${NC}       $(whoami)@$(hostname)                              ${CYBER_PINK}│${NC}"
    echo -e "${CYBER_PINK}│${NC} ${CYBER_CYAN}OS:${NC}         Android $(getprop ro.build.version.release)                         ${CYBER_PINK}│${NC}"
    echo -e "${CYBER_PINK}│${NC} ${CYBER_CYAN}KERNEL:${NC}     $(uname -r)                                         ${CYBER_PINK}│${NC}"
    echo -e "${CYBER_PINK}│${NC} ${CYBER_CYAN}UPTIME:${NC}     $(uptime | awk '{print $3,$4}' | sed 's/,//')              ${CYBER_PINK}│${NC}"
    echo -e "${CYBER_PINK}│${NC} ${CYBER_CYAN}SHELL:${NC}      ${SHELL##*/}                                         ${CYBER_PINK}│${NC}"
    echo -e "${CYBER_PINK}│${NC} ${CYBER_CYAN}TIME:${NC}       $(date '+%Y-%m-%d %H:%M:%S')                        ${CYBER_PINK}│${NC}"
    echo -e "${CYBER_PINK}└─────────────────────────────────────────────────────────┘${NC}"
    echo
}

# 主函数
cyberpunk_theme() {
    clear
    scanline
    neon_border
    show_logo
    glitch_text ">> CONNECTING TO NEURAL NETWORK..."
    echo
    show_info
    glitch_text ">> SYSTEM READY"
    echo
    neon_border
    scanline
    echo
}

# 导出主题函数供主脚本调用
export -f cyberpunk_theme