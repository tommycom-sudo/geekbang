@echo off
chcp 65001 >nul
echo ========================================
echo 极客时间课程下载脚本
echo ========================================
echo.

REM 设置课程信息
set COURSE_ID=132864
set COURSE_NAME=网络层与链路层的功能

echo 课程ID: %COURSE_ID%
echo 课程名称: %COURSE_NAME%
echo.

REM 检查是否已安装 geektime-downloader
where geektime-downloader >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未找到 geektime-downloader 工具
    echo 请先安装 geektime-downloader:
    echo 1. 访问 https://github.com/nicoxiang/geektime-downloader/releases
    echo 2. 下载适合您系统的版本
    echo 3. 将可执行文件放到 PATH 环境变量中
    echo.
    pause
    exit /b 1
)

echo [信息] 找到 geektime-downloader 工具
echo.

REM 获取用户输入的Cookie信息
echo 请输入您的极客时间登录信息:
echo 获取方法:
echo 1. 在浏览器中登录极客时间
echo 2. 按F12打开开发者工具
echo 3. 在Application/Storage -> Cookies中找到gcid和gcess的值
echo.

set /p GCID="请输入 gcid 值: "
if "%GCID%"=="" (
    echo [错误] gcid 不能为空
    pause
    exit /b 1
)

set /p GCESS="请输入 gcess 值: "
if "%GCESS%"=="" (
    echo [错误] gcess 不能为空
    pause
    exit /b 1
)

echo.
echo 请选择视频质量:
echo 1. ld (标清)
echo 2. sd (高清) - 推荐
echo 3. hd (超清)
set /p QUALITY_CHOICE="请输入选择 (1-3): "

if "%QUALITY_CHOICE%"=="1" set VIDEO_QUALITY=ld
if "%QUALITY_CHOICE%"=="2" set VIDEO_QUALITY=sd
if "%QUALITY_CHOICE%"=="3" set VIDEO_QUALITY=hd
if "%VIDEO_QUALITY%"=="" set VIDEO_QUALITY=sd

echo.
echo 请选择下载内容类型:
echo 1. 仅PDF (默认)
echo 2. PDF + Markdown
echo 3. PDF + 音频
echo 4. Markdown + 音频
echo 5. 全部 (PDF + Markdown + 音频)
set /p OUTPUT_CHOICE="请输入选择 (1-5): "

if "%OUTPUT_CHOICE%"=="1" set OUTPUT_TYPE=1
if "%OUTPUT_CHOICE%"=="2" set OUTPUT_TYPE=3
if "%OUTPUT_CHOICE%"=="3" set OUTPUT_TYPE=5
if "%OUTPUT_CHOICE%"=="4" set OUTPUT_TYPE=6
if "%OUTPUT_CHOICE%"=="5" set OUTPUT_TYPE=7
if "%OUTPUT_TYPE%"=="" set OUTPUT_TYPE=1

REM 设置下载目录
set DOWNLOAD_DIR=%USERPROFILE%\极客时间下载\%COURSE_NAME%
echo.
echo 下载目录: %DOWNLOAD_DIR%
echo.

REM 创建下载目录
if not exist "%DOWNLOAD_DIR%" mkdir "%DOWNLOAD_DIR%"

echo ========================================
echo 开始下载课程...
echo ========================================
echo 课程ID: %COURSE_ID%
echo 视频质量: %VIDEO_QUALITY%
echo 输出类型: %OUTPUT_TYPE%
echo 下载目录: %DOWNLOAD_DIR%
echo ========================================
echo.

REM 执行下载命令
geektime-downloader --gcid "%GCID%" --gcess "%GCESS%" -q "%VIDEO_QUALITY%" --output %OUTPUT_TYPE% -f "%DOWNLOAD_DIR%" --interval 2

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo 下载完成！
    echo ========================================
    echo 文件保存在: %DOWNLOAD_DIR%
    echo.
    echo 是否打开下载目录？
    set /p OPEN_DIR="输入 y 打开目录，其他键退出: "
    if /i "%OPEN_DIR%"=="y" explorer "%DOWNLOAD_DIR%"
) else (
    echo.
    echo ========================================
    echo 下载失败！
    echo ========================================
    echo 可能的原因:
    echo 1. Cookie信息已过期，请重新获取
    echo 2. 网络连接问题
    echo 3. 课程ID不正确
    echo 4. VPN干扰，请关闭VPN后重试
    echo.
)

echo.
pause
