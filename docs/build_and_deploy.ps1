# 构建并部署 Vue 项目到阿里云服务器

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "开始构建并部署 Vue 项目" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$projectPath = "c:\Users\Lenovo\CodeBuddy\Claw"
$sshKey = "E:\分享专用\其它\aliyun_key.pem"
$serverIP = "47.108.191.241"
$remotePath = "/var/www/html"

# 1. 清理旧的 dist 目录
Write-Host "`n[1/5] 清理旧的构建文件..." -ForegroundColor Yellow
if (Test-Path "$projectPath\dist") {
    Remove-Item "$projectPath\dist" -Recurse -Force
    Write-Host "  ✓ 已删除旧的 dist 目录" -ForegroundColor Green
} else {
    Write-Host "  ✓ 没有旧的 dist 目录" -ForegroundColor Green
}

# 2. 安装依赖
Write-Host "`n[2/5] 安装项目依赖..." -ForegroundColor Yellow
Set-Location $projectPath
npm install
Write-Host "  ✓ 依赖安装完成" -ForegroundColor Green

# 3. 构建项目
Write-Host "`n[3/5] 构建 Vue 项目..." -ForegroundColor Yellow
npm run build

# 检查构建是否成功
if (-not (Test-Path "$projectPath\dist")) {
    Write-Host "  ✗ 构建失败！dist 目录不存在" -ForegroundColor Red
    exit 1
}
Write-Host "  ✓ 构建成功" -ForegroundColor Green

# 显示 dist 目录内容
Write-Host "`n构建文件列表：" -ForegroundColor Cyan
Get-ChildItem "$projectPath\dist" | Format-Table Name, Length

# 4. 备份服务器上的旧文件
Write-Host "`n[4/5] 备份服务器上的旧文件..." -ForegroundColor Yellow
$backupCmd = ssh -i $sshKey -o StrictHostKeyChecking=no root@$serverIP "mkdir -p /var/www/backup && cp -r $remotePath/* /var/www/backup/ 2>/dev/null || echo 'No old files to backup'"
Write-Host "  ✓ 备份完成" -ForegroundColor Green

# 5. 上传新文件
Write-Host "`n[5/5] 上传新文件到服务器..." -ForegroundColor Yellow
scp -i $sshKey -o StrictHostKeyChecking=no -r "$projectPath\dist\*" "root@${serverIP}:${remotePath}/"

# 检查上传结果
Write-Host "`n验证上传结果：" -ForegroundColor Cyan
$checkCmd = ssh -i $sshKey -o StrictHostKeyChecking=no root@$serverIP "ls -la $remotePath/ | head -10"
Write-Host $checkCmd

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "部署完成！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "`n访问网站: http://www.wangzhe099.xyz" -ForegroundColor White
Write-Host "清除浏览器缓存后刷新查看最新版本" -ForegroundColor Yellow
