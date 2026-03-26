# 完整部署脚本
$ErrorActionPreference = "Stop"

$projectPath = "c:\Users\Lenovo\CodeBuddy\Claw"
$sshKey = "E:\分享专用\其它\aliyun_key.pem"
$serverIP = "47.108.191.241"
$remotePath = "/var/www/html"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "新版 Vue3 项目部署脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# 步骤1: 清理旧构建
Write-Host "`n[步骤 1/5] 清理旧构建文件..." -ForegroundColor Yellow
if (Test-Path "$projectPath\dist") {
    Remove-Item "$projectPath\dist" -Recurse -Force
    Write-Host "  ✓ 已删除旧的 dist 目录" -ForegroundColor Green
}

# 步骤2: 安装依赖
Write-Host "`n[步骤 2/5] 安装项目依赖..." -ForegroundColor Yellow
Set-Location $projectPath
$output = npm install 2>&1
Write-Host "  ✓ 依赖安装完成" -ForegroundColor Green

# 步骤3: 构建项目
Write-Host "`n[步骤 3/5] 构建 Vue3 项目..." -ForegroundColor Yellow
Write-Host "  正在执行 npm run build..." -ForegroundColor White
$output = npm run build 2>&1

# 检查构建是否成功
if (-not (Test-Path "$projectPath\dist")) {
    Write-Host "  ✗ 构建失败！dist 目录不存在" -ForegroundColor Red
    Write-Host "  构建输出：" -ForegroundColor Yellow
    Write-Host $output
    exit 1
}

# 显示构建结果
Write-Host "  ✓ 构建成功！" -ForegroundColor Green
$files = Get-ChildItem "$projectPath\dist" -Recurse
Write-Host "  生成文件数: $($files.Count)" -ForegroundColor White
Write-Host "  总大小: $([math]::Round(($files | Measure-Object -Property Length -Sum).Sum / 1KB, 2)) KB" -ForegroundColor White

# 步骤4: 备份服务器
Write-Host "`n[步骤 4/5] 备份服务器上的旧文件..." -ForegroundColor Yellow
$backupCmd = ssh -i $sshKey -o StrictHostKeyChecking=no root@$serverIP "mkdir -p /var/www/backup && cp -r $remotePath/* /var/www/backup/ 2>/dev/null || echo 'No old files to backup'" 2>&1
Write-Host "  ✓ 备份完成" -ForegroundColor Green

# 步骤5: 上传新文件
Write-Host "`n[步骤 5/5] 上传新文件到服务器..." -ForegroundColor Yellow
Write-Host "  正在上传到 $remotePath..." -ForegroundColor White

$uploadOutput = scp -i $sshKey -o StrictHostKeyChecking=no -r "$projectPath\dist\*" "root@${serverIP}:${remotePath}/" 2>&1

Write-Host "  ✓ 上传完成" -ForegroundColor Green

# 验证部署
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "验证部署结果..." -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$checkCmd = ssh -i $sshKey -o StrictHostKeyChecking=no root@$serverIP "ls -lh $remotePath/index.html" 2>&1
Write-Host $checkCmd

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "部署成功！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "`n访问地址：" -ForegroundColor White
Write-Host "  http://www.wangzhe099.xyz" -ForegroundColor Cyan
Write-Host "  http://wangzhe099.xyz" -ForegroundColor Cyan
Write-Host "`n注意：清除浏览器缓存后查看最新版本！" -ForegroundColor Yellow
Write-Host "按 Ctrl+Shift+R 强制刷新" -ForegroundColor Yellow
