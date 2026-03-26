# 批量执行部署脚本

$ErrorActionPreference = "Stop"

Write-Host "开始部署..." -ForegroundColor Green

# 1. 上传执行脚本
Write-Host "`n1. 上传配置脚本..." -ForegroundColor Yellow
scp -i "C:\Users\Lenovo\.ssh\aliyun_key" "c:\Users\Lenovo\CodeBuddy\Claw\quick_setup.sh" root@47.108.191.241:/tmp/
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "chmod +x /tmp/quick_setup.sh"

# 2. 上传 Nginx 配置
Write-Host "`n2. 上传 Nginx 配置..." -ForegroundColor Yellow
scp -i "C:\Users\Lenovo\.ssh\aliyun_key" "c:\Users\Lenovo\CodeBuddy\Claw\nginx.conf" root@47.108.191.241:/tmp/nginx.conf

# 3. 执行配置脚本
Write-Host "`n3. 执行配置..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "cat /tmp/nginx.conf > /etc/nginx/sites-available/default && ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default && /tmp/quick_setup.sh"

Write-Host "`n✓ 部署完成!" -ForegroundColor Green
