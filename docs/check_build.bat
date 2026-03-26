@echo off
chcp 65001 >nul
cd /d c:\Users\Lenovo\CodeBuddy\Claw

echo ========================================
echo 检查构建状态
echo ========================================
echo.

if exist dist (
    echo [SUCCESS] dist 目录存在
    echo.
    echo dist 目录内容:
    dir /b dist
    echo.
    echo index.html 前10行:
    type dist\index.html | more +0
) else (
    echo [ERROR] dist 目录不存在，需要先构建
    echo.
    echo 请执行: npm run build
)

echo.
pause
