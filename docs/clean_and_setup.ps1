# 清理并重新配置 Nginx 脚本

$ErrorActionPreference = "Stop"

Write-Host "开始清理和配置..." -ForegroundColor Green

# 1. 停止 Python 服务
Write-Host "`n1. 停止 Python 服务..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "pkill -9 python 2>/dev/null; echo 'Python 进程已停止'"

# 2. 停止并禁用可能的 Python 服务
Write-Host "`n2. 停止 Python 系统服务..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl stop python* 2>/dev/null; systemctl disable python* 2>/dev/null; echo 'Python 系统服务已停止'"

# 3. 停止旧 Nginx
Write-Host "`n3. 停止 Nginx 服务..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl stop nginx"

# 4. 删除旧配置文件
Write-Host "`n4. 删除旧 Nginx 配置..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "rm -f /etc/nginx/sites-enabled/*; rm -f /etc/nginx/conf.d/*.conf; rm -f /usr/local/nginx/conf/nginx.conf 2>/dev/null; echo '旧配置已删除'"

# 5. 上传新配置
Write-Host "`n5. 上传新 Nginx 配置..." -ForegroundColor Yellow
scp -i "C:\Users\Lenovo\.ssh\aliyun_key" "c:\Users\Lenovo\CodeBuddy\Claw\nginx.conf" root@47.108.191.241:/etc/nginx/sites-available/default
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default"

# 6. 测试配置
Write-Host "`n6. 测试 Nginx 配置..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "nginx -t"

# 7. 启动 Nginx
Write-Host "`n7. 启动 Nginx 服务..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl start nginx"

# 8. 启用开机自启
Write-Host "`n8. 启用 Nginx 开机自启..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl enable nginx"

# 9. 检查状态
Write-Host "`n9. 检查 Nginx 服务状态..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl status nginx --no-pager"

Write-Host "`n✓ 配置完成!" -ForegroundColor Green
Write-Host "`n访问网站: http://www.wangzhe099.xyz" -ForegroundColor Cyan
Write-Host "如果需要 HTTPS，运行: certbot --nginx -d www.wangzhe099.xyz -d wangzhe099.xyz" -ForegroundColor Yellow
