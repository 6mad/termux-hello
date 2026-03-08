# Termux Themes

一个为 Termux 设计的动态主题管理系统，提供多种风格的启动页面和自动切换功能。

## 功能特性

- **多主题支持**: 包含 5 种不同风格的启动页面主题
- **主题管理**: 轻松切换、预览和管理主题
- **自动切换**: 支持每日自动轮换主题
- **易于安装**: 一键安装和配置
- **高度可定制**: 可以轻松添加自定义主题

## 主题列表

| 主题名称 | 风格描述 |
|---------|---------|
| cyberpunk | 赛博朋克风格，霓虹色彩和故障效果 |
| minimal | 极简风格，干净清爽的设计 |
| matrix | 矩阵风格，经典的绿色代码雨效果 |
| nature | 自然风格，柔和的绿色和树木装饰 |
| retro | 复古风格，像素艺术和橙色色调 |

## 安装

### 快速安装

```bash
cd termux-themes
bash install.sh
```

### 手动安装

1. 克隆或下载此项目到 `~/termux-themes`
2. 运行安装脚本:
   ```bash
   bash ~/termux-themes/install.sh install
   ```
3. 重新加载 `.bashrc`:
   ```bash
   source ~/.bashrc
   ```

## 使用方法

### 主题管理

```bash
# 列出所有可用主题
tt-theme list

# 设置指定主题
tt-theme set cyberpunk

# 随机选择主题
tt-theme random

# 查看当前主题
tt-theme current
```

### 自动切换

```bash
# 根据日期轮换主题（每年循环）
tt-switch daily

# 顺序轮换主题
tt-switch sequential

# 随机选择主题
tt-switch random
```

### 设置每日自动切换

在 `.bashrc` 中添加:
```bash
tt-switch daily
```

或者使用 cron（如果可用）:
```bash
0 0 * * * ~/termux-themes/scripts/auto-switch.sh daily
```

## 项目结构

```
termux-themes/
├── themes/              # 主题文件目录
│   ├── cyberpunk.sh     # 赛博朋克主题
│   ├── minimal.sh       # 极简主题
│   ├── matrix.sh        # 矩阵主题
│   ├── nature.sh        # 自然主题
│   └── retro.sh         # 复古主题
├── scripts/             # 脚本目录
│   ├── theme-manager.sh # 主题管理脚本
│   └── auto-switch.sh   # 自动切换脚本
├── assets/              # 资源目录
├── install.sh           # 安装脚本
├── README.md            # 项目说明
└── .gitignore           # Git 忽略文件
```

## 创建自定义主题

1. 在 `themes/` 目录下创建新的 `.sh` 文件
2. 定义主题函数，函数名格式为 `主题名_theme()`
3. 使用 ANSI 颜色代码实现视觉效果
4. 在函数中显示启动页面和系统信息

示例:

```bash
#!/bin/bash
# mytheme.sh - 我的自定义主题

# 颜色定义
GREEN='\033[0;32m'
NC='\033[0m'

# 主题函数
mytheme_theme() {
    clear
    echo -e "${GREEN}我的自定义主题${NC}"
    # 添加你的主题代码
}

# 导出函数
export -f mytheme_theme
```

## 卸载

```bash
bash ~/termux-themes/install.sh uninstall
```

## 系统要求

- Termux（Android 终端模拟器）
- Bash shell
- 基本 Unix 工具（date, uname 等）

## 贡献

欢迎提交问题和拉取请求！如果你想添加新的主题或改进现有功能，请随时贡献。

## 许可证

本项目采用 MIT 许可证。详见 LICENSE 文件。

## 致谢

感谢所有为 Termux 生态系统做出贡献的开发者。

## 更新日志

### v1.0.0 (2026-03-08)
- 初始版本发布
- 包含 5 种主题风格
- 实现主题管理功能
- 支持自动切换
- 提供安装和卸载脚本

### v1.0.1 (2026-03-08)
- 重命名命令避免与 termux-api 冲突
- termux-theme → tt-theme
- termux-theme-switch → tt-switch

## 联系方式

如有问题或建议，请通过以下方式联系：
- 提交 Issue
- 发送 Pull Request

---

**享受你的 Termux 主题体验！** 🎉