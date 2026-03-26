@echo off
chcp 65001 >nul
cd /d c:\Users\Lenovo\CodeBuddy\Claw
echo ========================================
echo 推送到 GitHub 并触发自动部署
echo ========================================
echo.

echo [1/2] 检查当前状态...
git status
echo.

echo [2/2] 推送到 GitHub...
echo.
echo ========================================
echo 注意：如果提示需要身份验证
echo 请输入 GitHub Personal Access Token
echo 而不是 GitHub 密码
echo ========================================
echo.
echo Token 创建地址：
echo https://github.com/settings/tokens
echo.
echo 权限选择：repo
echo ========================================
echo.

git push origin main

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo 推送成功！
    echo ========================================
    echo.
    echo GitHub Actions 将在 1-2 分钟内自动构建和部署
    echo.
    echo 查看部署状态：
    echo https://github.com/wangzhe099/wangzhe-website/actions
    echo.
    echo 访问网站：
    echo https://wangzhe099.xyz
    echo.
    echo 清除浏览器缓存 (Ctrl+F5) 查看最新版本
    echo.
) else (
    echo.
    echo ========================================
    echo 推送失败
    echo ========================================
    echo.
    echo 请检查：
    echo 1. 网络连接
    echo 2. Token 是否正确
    echo 3. 仓库地址是否正确
    echo.
)

pause
