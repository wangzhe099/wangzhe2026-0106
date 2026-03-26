@echo off
chcp 65001 >nul
echo ========================================
echo 开始清理和配置 Nginx
echo ========================================
echo.

echo 正在准备脚本文件...
type c:\Users\Lenovo\CodeBuddy\Claw\server_commands.sh > %TEMP%\remote_script.sh

echo.
echo ========================================
echo 请在 PowerShell 中执行以下命令：
echo ========================================
echo.
echo powershell -Command "type c:\Users\Lenovo\CodeBuddy\Claw\server_commands.sh ^| ssh root@47.108.191.241 'cat ^> /tmp/clean.sh ^&^& bash /tmp/clean.sh'"
echo.
echo ========================================
echo 或者手动 SSH 连接后执行：
echo ========================================
echo.
echo ssh root@47.108.191.241
echo (输入密码后执行)
echo bash /tmp/server_commands.sh
echo.
echo ========================================

pause
