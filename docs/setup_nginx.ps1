# 设置 Nginx 配置脚本

$ErrorActionPreference = "Stop"

Write-Host "开始配置 Nginx..." -ForegroundColor Green

# 检查配置文件是否存在
if (-not (Test-Path "nginx.conf")) {
    Write-Host "错误: 找不到 nginx.conf 文件" -ForegroundColor Red
    exit 1
}

# 1. 备份原配置
Write-Host "`n1. 备份原 Nginx 配置..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.backup.$(date +%Y%m%d_%H%M%S)"

# 2. 上传新配置
Write-Host "`n2. 上传新 Nginx 配置..." -ForegroundColor Yellow
scp -i "C:\Users\Lenovo\.ssh\aliyun_key" nginx.conf root@47.108.191.241:/etc/nginx/sites-available/default

# 3. 检查配置语法
Write-Host "`n3. 检查 Nginx 配置语法..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "nginx -t"

# 4. 重载 Nginx
Write-Host "`n4. 重载 Nginx 服务..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl reload nginx"

# 5. 检查服务状态
Write-Host "`n5. 检查 Nginx 服务状态..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl status nginx --no-pager"

Write-Host "`n✓ Nginx 配置完成!" -ForegroundColor Green
Write-Host "`n下一步操作：" -ForegroundColor Cyan
Write-Host "1. 如果还没有 SSL 证书，运行以下命令获取：" -ForegroundColor White
Write-Host "   certbot --nginx -d www.wangzhe099.xyz -d wangzhe099.xyz" -ForegroundColor Yellow
Write-Host "2. 访问网站: http://www.wangzhe099.xyz" -ForegroundColor White
