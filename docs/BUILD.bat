@echo off
chcp 65001 >nul
cd /d c:\Users\Lenovo\CodeBuddy\Claw
echo ========================================
echo 开始构建 Vue 项目
echo ========================================
echo.
echo [1/3] 清理旧的构建文件...
if exist dist rmdir /s /q dist
echo 完成
echo.
echo [2/3] 运行 npm build...
call npm run build
echo.
echo [3/3] 检查构建结果...
if exist dist (
    echo.
    echo ========================================
    echo 构建成功！
    echo ========================================
    echo.
    echo dist 目录内容：
    dir /b dist
) else (
    echo.
    echo ========================================
    echo 构建失败！dist 目录不存在
    echo ========================================
)
echo.
pause
