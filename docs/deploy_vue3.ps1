# Build and Deploy Vue3 Project

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Building and Deploying Vue Project" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

$projectPath = "c:\Users\Lenovo\CodeBuddy\Claw"
$sshKey = "E:\分享专用\其它\aliyun_key.pem"
$serverIP = "47.108.191.241"
$remotePath = "/var/www/html"

# 1. Clean old dist directory
Write-Host "`n[1/5] Cleaning old build files..." -ForegroundColor Yellow
if (Test-Path "$projectPath\dist") {
    Remove-Item "$projectPath\dist" -Recurse -Force
    Write-Host "  [OK] Deleted old dist directory" -ForegroundColor Green
} else {
    Write-Host "  [OK] No old dist directory" -ForegroundColor Green
}

# 2. Install dependencies
Write-Host "`n[2/5] Installing dependencies..." -ForegroundColor Yellow
Set-Location $projectPath
try {
    npm install
    Write-Host "  [OK] Dependencies installed" -ForegroundColor Green
} catch {
    Write-Host "  [ERROR] npm not found. Please install Node.js first." -ForegroundColor Red
    Write-Host "  Download from: https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

# 3. Build project
Write-Host "`n[3/5] Building Vue project..." -ForegroundColor Yellow
try {
    npm run build
    Write-Host "  [OK] Build completed" -ForegroundColor Green
} catch {
    Write-Host "  [ERROR] Build failed" -ForegroundColor Red
    exit 1
}

# Check if build succeeded
if (-not (Test-Path "$projectPath\dist")) {
    Write-Host "  [ERROR] Build failed! dist directory does not exist" -ForegroundColor Red
    exit 1
}

# Show dist contents
Write-Host "`nBuild files:" -ForegroundColor Cyan
Get-ChildItem "$projectPath\dist" | Format-Table Name, Length

# 4. Backup server files
Write-Host "`n[4/5] Backing up server files..." -ForegroundColor Yellow
try {
    $backupCmd = ssh -i $sshKey -o StrictHostKeyChecking=no root@$serverIP "mkdir -p /var/www/backup && cp -r $remotePath/* /var/www/backup/ 2>/dev/null || echo 'No old files to backup'"
    Write-Host "  [OK] Backup completed" -ForegroundColor Green
} catch {
    Write-Host "  [WARNING] Backup failed, continuing..." -ForegroundColor Yellow
}

# 5. Upload new files
Write-Host "`n[5/5] Uploading files to server..." -ForegroundColor Yellow
try {
    scp -i $sshKey -o StrictHostKeyChecking=no -r "$projectPath\dist\*" "root@${serverIP}:${remotePath}/"
    Write-Host "  [OK] Upload completed" -ForegroundColor Green
} catch {
    Write-Host "  [ERROR] Upload failed" -ForegroundColor Red
    exit 1
}

# Verify upload
Write-Host "`nVerifying upload:" -ForegroundColor Cyan
$checkCmd = ssh -i $sshKey -o StrictHostKeyChecking=no root@$serverIP "ls -la $remotePath/ | head -10"
Write-Host $checkCmd

# Verify images
Write-Host "`nVerifying images:" -ForegroundColor Cyan
$imageCheck = ssh -i $sshKey -o StrictHostKeyChecking=no root@$serverIP "ls -la $remotePath/images/ 2>/dev/null || echo 'Images not found'"
Write-Host $imageCheck

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Deployment Completed!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "`nWebsite: http://www.wangzhe099.xyz" -ForegroundColor White
Write-Host "Clear browser cache (Ctrl+F5) to see the latest version" -ForegroundColor Yellow
