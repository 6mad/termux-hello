#!/bin/bash
# Matrix Theme - 矩阵风格启动页面

# 颜色定义
MATRIX_GREEN='\033[0;32m'
MATRIX_DARK_GREEN='\033[0;22m'
MATRIX_BRIGHT_GREEN='\033[1;32m'
NC='\033[0m'

# 矩阵雨效果
matrix_rain() {
    local width=60
    local height=8
    local matrix_chars=('0' '1' '█' '▓' '▒' '░' '╱' '╲' '×' '+' '▚' '▞')
    
    for ((line=0; line<height; line++)); do
        local rain_line=""
        for ((col=0; col<width; col++)); do
            if [ $((RANDOM % 10)) -eq 0 ]; then
                local char="${matrix_chars[$((RANDOM % ${#matrix_chars[@]}))]}"
                if [ $((RANDOM % 3)) -eq 0 ]; then
                    rain_line+="${MATRIX_BRIGHT_GREEN}${char}${NC}"
                else
                    rain_line+="${MATRIX_GREEN}${char}${NC}"
                fi
            else
                rain_line+=" "
            fi
        done
        echo -e "$rain_line"
    done
}

# 显示 Logo
show_logo() {
    echo
    echo -e "${MATRIX_BRIGHT_GREEN}  ██████╗ ██████╗ ███████╗██████╗ ███████╗██████╗ ███████╗${NC}"
    echo -e "${MATRIX_GREEN}  ██╔══██╗██╔══██╗██╔════╝██╔══██╗██╔════╝██╔══██╗██╔════╝${NC}"
    echo -e "${MATRIX_BRIGHT_GREEN}  ██████╔╝██████╔╝█████╗  ██████╔╝█████╗  ██████╔╝███████╗${NC}"
    echo -e "${MATRIX_GREEN}  ██╔══██╗██╔══██╗██╔══╝  ██╔══██╗██╔══╝  ██╔══██╗╚════██║${NC}"
    echo -e "${MATRIX_BRIGHT_GREEN}  ██████╔╝██║  ██║███████╗██║  ██║███████╗██║  ██║███████║${NC}"
    echo -e "${MATRIX_GREEN}  ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚══════╝${NC}"
    echo
}

# 显示系统信息
show_info() {
    echo -e "${MATRIX_GREEN}┌─────────────────────────────────────────────────────────┐${NC}"
    echo -e "${MATRIX_GREEN}│${NC} ${MATRIX_BRIGHT_GREEN}SYSTEM:${NC} $(whoami)@$(hostname)                                  ${MATRIX_GREEN}│${NC}"
    echo -e "${MATRIX_GREEN}│${NC} ${MATRIX_BRIGHT_GREEN}OS:${NC}     Android $(getprop ro.build.version.release)                                 ${MATRIX_GREEN}│${NC}"
    echo -e "${MATRIX_GREEN}│${NC} ${MATRIX_BRIGHT_GREEN}KERNEL:${NC} $(uname -r)                                               ${MATRIX_GREEN}│${NC}"
    echo -e "${MATRIX_GREEN}│${NC} ${MATRIX_BRIGHT_GREEN}UPTIME:${NC} $(uptime | awk '{print $3,$4}' | sed 's/,//')                         ${MATRIX_GREEN}│${NC}"
    echo -e "${MATRIX_GREEN}│${NC} ${MATRIX_BRIGHT_GREEN}TIME:${NC}   $(date '+%Y-%m-%d %H:%M:%S')                         ${MATRIX_GREEN}│${NC}"
    echo -e "${MATRIX_GREEN}└─────────────────────────────────────────────────────────┘${NC}"
    echo
}

# 主函数
matrix_theme() {
    clear
    matrix_rain
    show_logo
    show_info
    echo -e "${MATRIX_DARK_GREEN}[${MATRIX_BRIGHT_GREEN}System Online${MATRIX_DARK_GREEN}]${NC}"
    echo
}

# 导出主题函数供主脚本调用
export -f matrix_theme