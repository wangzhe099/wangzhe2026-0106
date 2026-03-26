# 推送到 GitHub 脚本

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "推送到 GitHub 并触发自动部署" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$projectPath = "c:\Users\Lenovo\CodeBuddy\Claw"
Set-Location $projectPath

# 检查状态
Write-Host "[1/2] 检查当前状态..." -ForegroundColor Yellow
git status
Write-Host ""

# 提示用户
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "重要提示" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "如果提示需要身份验证，请输入：" -ForegroundColor White
Write-Host "Username: wangzhe099" -ForegroundColor Green
Write-Host "Password: [GitHub Personal Access Token]" -ForegroundColor Green
Write-Host ""
Write-Host "Token 创建地址：" -ForegroundColor Cyan
Write-Host "https://github.com/settings/tokens" -ForegroundColor Cyan
Write-Host ""
Write-Host "权限选择：repo" -ForegroundColor Cyan
Write-Host ""
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""

# 推送
Write-Host "[2/2] 推送到 GitHub..." -ForegroundColor Yellow
Write-Host ""

try {
    git push origin main

    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "推送成功！" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "GitHub Actions 将在 1-2 分钟内自动构建和部署" -ForegroundColor White
    Write-Host ""
    Write-Host "查看部署状态：" -ForegroundColor Cyan
    Write-Host "https://github.com/wangzhe099/wangzhe-website/actions" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "访问网站：" -ForegroundColor Cyan
    Write-Host "https://wangzhe099.xyz" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "清除浏览器缓存 (Ctrl+F5) 查看最新版本" -ForegroundColor Yellow
    Write-Host ""

} catch {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "推送失败" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "请检查：" -ForegroundColor White
    Write-Host "1. 网络连接" -ForegroundColor White
    Write-Host "2. Token 是否正确" -ForegroundColor White
    Write-Host "3. 仓库地址是否正确" -ForegroundColor White
    Write-Host ""
}

Write-Host "按任意键退出..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
