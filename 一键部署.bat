@echo off
echo ====================================
echo   重庆科技大学科技处网站 一键部署
echo ====================================
echo.

cd /d "%~dp0"

echo [1/3] 检查文件...
if not exist "index.html" (
    echo 错误：找不到 index.html 文件！
    pause
    exit /b 1
)

echo [2/3] 正在启动 Netlify Drop...
echo.
echo 请在打开的网页中：
echo 1. 将所有 .html 文件拖入
echo 2. 等待生成网址
echo.
start https://app.netlify.com/drop

echo [3/3] 提示：请上传以下文件：
dir /b *.html

echo.
echo ====================================
echo 部署完成后，网址格式：
echo https://xxxxx.netlify.app
echo ====================================
pause
