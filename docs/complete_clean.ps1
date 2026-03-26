# 彻底清理并重新配置 Nginx

$ErrorActionPreference = "Stop"

Write-Host "=== 开始彻底清理 ===" -ForegroundColor Green

# 1. 停止所有 Python 进程
Write-Host "`n1. 停止 Python 服务..." -ForegroundColor Yellow
$stopPython = @'
pkill -9 python 2>/dev/null || true
systemctl stop python* 2>/dev/null || true
systemctl stop wangzhe-aipro 2>/dev/null || true
systemctl disable python* 2>/dev/null || true
systemctl disable wangzhe-aipro 2>/dev/null || true
echo "Python services stopped"
'@

ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 $stopPython

# 2. 停止所有 Nginx 实例
Write-Host "`n2. 停止所有 Nginx 实例..." -ForegroundColor Yellow
$stopNginx = @'
systemctl stop nginx 2>/dev/null || true
/usr/local/nginx/sbin/nginx -s stop 2>/dev/null || true
killall nginx 2>/dev/null || true
echo "All Nginx instances stopped"
'@

ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 $stopNginx

# 3. 等待进程完全停止
Write-Host "`n3. 等待进程停止..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

# 4. 检查并确认进程已停止
Write-Host "`n4. 验证进程状态..." -ForegroundColor Yellow
$checkProcess = @'
echo "=== Python 进程 ==="
ps aux | grep -E "python|gunicorn" | grep -v grep || echo "无 Python 进程"
echo ""
echo "=== Nginx 进程 ==="
ps aux | grep nginx | grep -v grep || echo "无 Nginx 进程"
'@

ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 $checkProcess

# 5. 查找并删除所有 Nginx 配置文件
Write-Host "`n5. 清理所有 Nginx 配置..." -ForegroundColor Yellow
$cleanConfig = @'
# 删除系统 Nginx 配置
rm -f /etc/nginx/sites-enabled/*
rm -f /etc/nginx/conf.d/*.conf
rm -f /etc/nginx/sites-available/*.conf.bak*

# 删除源码安装的 Nginx 配置
rm -f /usr/local/nginx/conf/nginx.conf 2>/dev/null || true
rm -f /usr/local/nginx/conf/vhost/*.conf 2>/dev/null || true

# 查找并删除所有包含域名的配置文件
find /etc/nginx -name "*.conf" -exec grep -l "wangzhe099\.xyz" {} \; 2>/dev/null | while read file; do
    echo "删除配置文件: $file"
    rm -f "$file"
done

find /usr/local/nginx -name "*.conf" -exec grep -l "wangzhe099\.xyz" {} \; 2>/dev/null | while read file; do
    echo "删除配置文件: $file"
    rm -f "$file"
done

echo "All configurations cleaned"
'@

ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 $cleanConfig

# 6. 上传新的 Nginx 配置
Write-Host "`n6. 上传新 Nginx 配置..." -ForegroundColor Yellow
$uploadConfig = @'
cat > /etc/nginx/sites-available/default << 'NGINX_EOF'
server {
    listen 80;
    server_name www.wangzhe099.xyz wangzhe099.xyz;

    # 重定向到 HTTPS
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name www.wangzhe099.xyz wangzhe099.xyz;

    # SSL 证书配置（如果还没有证书，请先运行 certbot 获取）
    # ssl_certificate /etc/letsencrypt/live/www.wangzhe099.xyz/fullchain.pem;
    # ssl_certificate_key /etc/letsencrypt/live/www.wangzhe099.xyz/privkey.pem;
    # ssl_protocols TLSv1.2 TLSv1.3;
    # ssl_ciphers HIGH:!aNULL:!MD5;

    # 网站根目录
    root /var/www/html;
    index index.html;

    # 日志
    access_log /var/log/nginx/wangzhe099_access.log;
    error_log /var/log/nginx/wangzhe099_error.log;

    # 主要路由
    location / {
        try_files $uri $uri/ /index.html;
    }

    # 静态资源缓存
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
        expires 30d;
        add_header Cache-Control "public, immutable";
    }
}
NGINX_EOF

ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default
echo "New configuration uploaded"
'@

ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 $uploadConfig

# 7. 测试配置
Write-Host "`n7. 测试 Nginx 配置..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "nginx -t"

# 8. 启动 Nginx
Write-Host "`n8. 启动 Nginx 服务..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl start nginx && systemctl enable nginx"

# 9. 检查服务状态
Write-Host "`n9. 检查 Nginx 服务状态..." -ForegroundColor Yellow
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 "systemctl status nginx --no-pager"

# 10. 验证配置
Write-Host "`n10. 验证最终配置..." -ForegroundColor Yellow
$verify = @'
echo "=== 启用的配置文件 ==="
ls -la /etc/nginx/sites-enabled/
echo ""
echo "=== Nginx 进程 ==="
ps aux | grep nginx | grep -v grep
echo ""
echo "=== 监听端口 ==="
netstat -tlnp | grep nginx || ss -tlnp | grep nginx
'@

ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241 $verify

Write-Host "`n=== 清理和配置完成 ===" -ForegroundColor Green
Write-Host "`n访问网站: http://www.wangzhe099.xyz" -ForegroundColor Cyan
Write-Host "如需 HTTPS，运行: certbot --nginx -d www.wangzhe099.xyz -d wangzhe099.xyz" -ForegroundColor Yellow
