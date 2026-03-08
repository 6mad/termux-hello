#!/bin/bash
# Install Script - Termux 主题项目安装脚本

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# 获取项目根目录
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$SCRIPT_DIR"

# 显示欢迎信息
show_welcome() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}                                                            ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}         ${GREEN}Termux Theme Project${NC} - 安装向导                  ${CYAN}║${NC}"
    echo -e "${CYAN}║${NC}                                                            ${CYAN}║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════════╝${NC}"
    echo
}

# 显示帮助
show_help() {
    echo -e "${CYAN}用法: $0 [选项]${NC}"
    echo
    echo "选项:"
    echo "  install           安装项目"
    echo "  uninstall         卸载项目"
    echo "  check             检查安装状态"
    echo "  help, -h, --help  显示此帮助信息"
    echo
}

# 检查安装状态
check_install() {
    echo -e "${CYAN}检查安装状态...${NC}"
    echo
    
    local installed=0
    
    # 检查主题目录
    if [ -d "$PROJECT_ROOT/themes" ]; then
        echo -e "${GREEN}✓${NC} 主题目录存在"
        installed=$((installed + 1))
    else
        echo -e "${RED}✗${NC} 主题目录不存在"
    fi
    
    # 检查脚本目录
    if [ -d "$PROJECT_ROOT/scripts" ]; then
        echo -e "${GREEN}✓${NC} 脚本目录存在"
        installed=$((installed + 1))
    else
        echo -e "${RED}✗${NC} 脚本目录不存在"
    fi
    
    # 检查主题管理器
    if [ -x "$PROJECT_ROOT/scripts/theme-manager.sh" ]; then
        echo -e "${GREEN}✓${NC} 主题管理器已安装"
        installed=$((installed + 1))
    else
        echo -e "${YELLOW}!${NC} 主题管理器未设置执行权限"
    fi
    
    # 检查自动切换脚本
    if [ -x "$PROJECT_ROOT/scripts/auto-switch.sh" ]; then
        echo -e "${GREEN}✓${NC} 自动切换脚本已安装"
        installed=$((installed + 1))
    else
        echo -e "${YELLOW}!${NC} 自动切换脚本未设置执行权限"
    fi
    
    # 检查 .bashrc 集成
    if grep -q "termux-themes" "$HOME/.bashrc" 2>/dev/null; then
        echo -e "${GREEN}✓${NC} 已集成到 .bashrc"
        installed=$((installed + 1))
    else
        echo -e "${YELLOW}!${NC} 未集成到 .bashrc"
    fi
    
    echo
    if [ $installed -ge 4 ]; then
        echo -e "${GREEN}安装状态: 完整${NC}"
        return 0
    else
        echo -e "${YELLOW}安装状态: 不完整${NC}"
        return 1
    fi
}

# 设置执行权限
set_permissions() {
    echo -e "${CYAN}设置脚本执行权限...${NC}"
    
    chmod +x "$PROJECT_ROOT/scripts/"*.sh
    chmod +x "$PROJECT_ROOT/themes/"*.sh
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✓ 权限设置完成${NC}"
        return 0
    else
        echo -e "${RED}✗ 权限设置失败${NC}"
        return 1
    fi
}

# 创建符号链接
create_symlinks() {
    echo -e "${CYAN}创建便捷命令...${NC}"
    
    local bin_dir="$HOME/.local/bin"
    mkdir -p "$bin_dir"
    
    # 创建主题管理器链接
    if [ ! -L "$bin_dir/termux-theme" ]; then
        ln -s "$PROJECT_ROOT/scripts/theme-manager.sh" "$bin_dir/termux-theme"
        echo -e "${GREEN}✓${NC} 创建 'termux-theme' 命令"
    fi
    
    # 创建自动切换链接
    if [ ! -L "$bin_dir/termux-theme-switch" ]; then
        ln -s "$PROJECT_ROOT/scripts/auto-switch.sh" "$bin_dir/termux-theme-switch"
        echo -e "${GREEN}✓${NC} 创建 'termux-theme-switch' 命令"
    fi
    
    return 0
}

# 集成到 .bashrc
integrate_bashrc() {
    echo -e "${CYAN}集成到 .bashrc...${NC}"
    
    local bashrc="$HOME/.bashrc"
    local integration_marker="# Termux Theme Integration"
    
    # 检查是否已经集成
    if grep -q "$integration_marker" "$bashrc" 2>/dev/null; then
        echo -e "${YELLOW}! 已经集成到 .bashrc${NC}"
        return 0
    fi
    
    # 备份现有 .bashrc
    if [ -f "$bashrc" ]; then
        cp "$bashrc" "$bashrc.backup.$(date +%Y%m%d_%H%M%S)"
        echo -e "${YELLOW}已备份现有 .bashrc${NC}"
    fi
    
    # 添加集成代码
    cat >> "$bashrc" << 'EOF'

# Termux Theme Integration
if [ -f "$HOME/termux-themes/current-theme.sh" ]; then
    source "$HOME/termux-themes/current-theme.sh"

    # 从配置文件读取主题名称
    if [ -f "$HOME/termux-themes/.theme-config" ]; then
        THEME_NAME=$(cat "$HOME/termux-themes/.theme-config")_theme
    else
        # 如果没有配置文件，使用默认主题
        THEME_NAME="cyberpunk_theme"
    fi

    # 检查主题函数是否存在
    if declare -f "$THEME_NAME" > /dev/null 2>&1; then
        $THEME_NAME
    fi
fi

# 自定义提示符
export PS1="\[\033[0;32m\]┌─\[\033[0m\]\[\033[0;36m\]\u\[\033[0m\]@\[\033[0;33m\]\h\[\033[0m\] \[\033[0;35m\]\w\[\033[0m\]
\[\033[0;32m\]└─╼\[\033[0m\] "
EOF
    
    echo -e "${GREEN}✓ 已集成到 .bashrc${NC}"
    
    return 0
}

# 安装项目
install_project() {
    echo -e "${CYAN}开始安装...${NC}"
    echo
    
    # 设置权限
    if ! set_permissions; then
        echo -e "${RED}安装失败: 权限设置错误${NC}"
        return 1
    fi
    
    echo
    
    # 创建符号链接
    if ! create_symlinks; then
        echo -e "${YELLOW}警告: 符号链接创建失败${NC}"
    fi
    
    echo
    
    # 集成到 .bashrc
    if ! integrate_bashrc; then
        echo -e "${YELLOW}警告: .bashrc 集成失败${NC}"
    fi
    
    echo
    
    # 设置默认主题
    echo -e "${CYAN}设置默认主题...${NC}"
    "$PROJECT_ROOT/scripts/theme-manager.sh" set cyberpunk
    
    echo
    echo -e "${GREEN}═════════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}安装完成！${NC}"
    echo -e "${GREEN}═════════════════════════════════════════════════════════════${NC}"
    echo
    echo -e "${YELLOW}使用方法:${NC}"
    echo -e "  ${BLUE}termux-theme list${NC}         - 列出所有主题"
    echo -e "  ${BLUE}termux-theme set <theme>${NC}   - 设置主题"
    echo -e "  ${BLUE}termux-theme random${NC}       - 随机选择主题"
    echo -e "  ${BLUE}termux-theme-switch daily${NC} - 每日自动切换"
    echo
    echo -e "${YELLOW}提示:${NC}"
    echo -e "  运行 ${BLUE}source ~/.bashrc${NC} 或重新打开终端以应用更改"
    echo
    
    return 0
}

# 卸载项目
uninstall_project() {
    echo -e "${CYAN}开始卸载...${NC}"
    echo
    
    # 移除符号链接
    local bin_dir="$HOME/.local/bin"
    if [ -L "$bin_dir/termux-theme" ]; then
        rm "$bin_dir/termux-theme"
        echo -e "${GREEN}✓${NC} 移除 'termux-theme' 命令"
    fi
    
    if [ -L "$bin_dir/termux-theme-switch" ]; then
        rm "$bin_dir/termux-theme-switch"
        echo -e "${GREEN}✓${NC} 移除 'termux-theme-switch' 命令"
    fi
    
    # 从 .bashrc 移除集成
    local bashrc="$HOME/.bashrc"
    if [ -f "$bashrc" ]; then
        # 创建临时文件
        local temp_file=$(mktemp)
        
        # 移除主题集成部分
        awk '/# Termux Theme Integration/{flag=1} flag && /^$/{flag=0} !flag' "$bashrc" > "$temp_file"
        
        # 替换原文件
        mv "$temp_file" "$bashrc"
        echo -e "${GREEN}✓${NC} 从 .bashrc 移除集成"
    fi
    
    echo
    echo -e "${GREEN}卸载完成！${NC}"
    echo
    echo -e "${YELLOW}提示:${NC}"
    echo -e "  项目文件仍保留在 ${BLUE}$PROJECT_ROOT${NC}"
    echo -e "  如需完全删除，请手动删除该目录"
    echo
    
    return 0
}

# 主函数
main() {
    case "$1" in
        install)
            show_welcome
            install_project
            ;;
        uninstall)
            uninstall_project
            ;;
        check)
            check_install
            ;;
        help|-h|--help)
            show_help
            ;;
        *)
            show_welcome
            install_project
            ;;
    esac
}

# 执行主函数
main "$@"