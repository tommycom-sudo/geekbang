#!/bin/bash

# 极客时间课程下载脚本 (Linux/macOS版本)

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_info() {
    echo -e "${BLUE}[信息]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[成功]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[警告]${NC} $1"
}

print_error() {
    echo -e "${RED}[错误]${NC} $1"
}

# 课程信息
COURSE_ID="132864"
COURSE_NAME="网络层与链路层的功能"

echo "========================================"
echo "极客时间课程下载脚本"
echo "========================================"
echo
print_info "课程ID: $COURSE_ID"
print_info "课程名称: $COURSE_NAME"
echo

# 检查是否安装了 geektime-downloader
if ! command -v geektime-downloader &> /dev/null; then
    print_error "未找到 geektime-downloader 工具"
    echo "请先安装 geektime-downloader:"
    echo "方法1 - 使用Go安装:"
    echo "  go install github.com/nicoxiang/geektime-downloader@latest"
    echo
    echo "方法2 - 下载预编译版本:"
    echo "  访问 https://github.com/nicoxiang/geektime-downloader/releases"
    echo "  下载适合您系统的版本并添加到PATH"
    echo
    exit 1
fi

print_success "找到 geektime-downloader 工具"
echo

# 获取Cookie信息
echo "请输入您的极客时间登录信息:"
echo "获取方法:"
echo "1. 在浏览器中登录极客时间"
echo "2. 按F12打开开发者工具"
echo "3. 在Application/Storage -> Cookies中找到gcid和gcess的值"
echo

read -p "请输入 gcid 值: " GCID
if [ -z "$GCID" ]; then
    print_error "gcid 不能为空"
    exit 1
fi

read -p "请输入 gcess 值: " GCESS
if [ -z "$GCESS" ]; then
    print_error "gcess 不能为空"
    exit 1
fi

echo
echo "请选择视频质量:"
echo "1. ld (标清)"
echo "2. sd (高清) - 推荐"
echo "3. hd (超清)"
read -p "请输入选择 (1-3): " QUALITY_CHOICE

case $QUALITY_CHOICE in
    1) VIDEO_QUALITY="ld" ;;
    2) VIDEO_QUALITY="sd" ;;
    3) VIDEO_QUALITY="hd" ;;
    *) VIDEO_QUALITY="sd" ;;
esac

echo
echo "请选择下载内容类型:"
echo "1. 仅PDF (默认)"
echo "2. PDF + Markdown"
echo "3. PDF + 音频"
echo "4. Markdown + 音频"
echo "5. 全部 (PDF + Markdown + 音频)"
read -p "请输入选择 (1-5): " OUTPUT_CHOICE

case $OUTPUT_CHOICE in
    1) OUTPUT_TYPE=1 ;;
    2) OUTPUT_TYPE=3 ;;
    3) OUTPUT_TYPE=5 ;;
    4) OUTPUT_TYPE=6 ;;
    5) OUTPUT_TYPE=7 ;;
    *) OUTPUT_TYPE=1 ;;
esac

# 设置下载目录
DOWNLOAD_DIR="$HOME/极客时间下载/$COURSE_NAME"
echo
print_info "下载目录: $DOWNLOAD_DIR"
echo

# 创建下载目录
mkdir -p "$DOWNLOAD_DIR"

echo "========================================"
echo "开始下载课程..."
echo "========================================"
print_info "课程ID: $COURSE_ID"
print_info "视频质量: $VIDEO_QUALITY"
print_info "输出类型: $OUTPUT_TYPE"
print_info "下载目录: $DOWNLOAD_DIR"
echo "========================================"
echo

# 执行下载命令
geektime-downloader --gcid "$GCID" --gcess "$GCESS" -q "$VIDEO_QUALITY" --output $OUTPUT_TYPE -f "$DOWNLOAD_DIR" --interval 2

# 检查下载结果
if [ $? -eq 0 ]; then
    echo
    echo "========================================"
    print_success "下载完成！"
    echo "========================================"
    print_info "文件保存在: $DOWNLOAD_DIR"
    echo
    read -p "是否打开下载目录？(y/N): " OPEN_DIR
    if [[ $OPEN_DIR =~ ^[Yy]$ ]]; then
        if command -v open &> /dev/null; then
            # macOS
            open "$DOWNLOAD_DIR"
        elif command -v xdg-open &> /dev/null; then
            # Linux
            xdg-open "$DOWNLOAD_DIR"
        else
            print_info "请手动打开目录: $DOWNLOAD_DIR"
        fi
    fi
else
    echo
    echo "========================================"
    print_error "下载失败！"
    echo "========================================"
    echo "可能的原因:"
    echo "1. Cookie信息已过期，请重新获取"
    echo "2. 网络连接问题"
    echo "3. 课程ID不正确"
    echo "4. VPN干扰，请关闭VPN后重试"
    echo
fi

echo
read -p "按回车键退出..."
