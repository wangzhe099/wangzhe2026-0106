#!/bin/bash
# 完整清理和配置命令

echo "=== 开始执行清理和配置 ==="

# 1. 停止 Python
echo "1. 停止 Python 服务..."
pkill -9 python 2>/dev/null
systemctl stop python* 2>/dev/null

# 2. 停止 Nginx
echo "2. 停止 Nginx 服务..."
systemctl stop nginx 2>/dev/null
/usr/local/nginx/sbin/nginx -s stop 2>/dev/null
killall nginx 2>/dev/null

# 3. 等待
echo "3. 等待进程停止..."
sleep 2

# 4. 清理配置
echo "4. 清理旧配置..."
rm -f /etc/nginx/sites-enabled/*
rm -f /etc/nginx/conf.d/*.conf
rm -f /usr/local/nginx/conf/nginx.conf 2>/dev/null
rm -f /etc/nginx/sites-available/*.conf.bak*

# 5. 删除包含域名的配置
echo "5. 删除包含域名的配置..."
find /etc/nginx -name "*.conf" -exec grep -l "wangzhe099" {} \; 2>/dev/null | xargs rm -f 2>/dev/null

# 6. 上传新配置
echo "6. 上传新配置..."
cat > /etc/nginx/sites-available/default << 'ENDCONFIG'
server {
    listen 80;
    server_name www.wangzhe099.xyz wangzhe099.xyz;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name www.wangzhe099.xyz wangzhe099.xyz;
    root /var/www/html;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 30d;
        add_header Cache-Control "public";
    }
}
ENDCONFIG

ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default

# 7. 测试
echo "7. 测试配置..."
nginx -t

# 8. 启动
echo "8. 启动 Nginx..."
systemctl start nginx
systemctl enable nginx

# 9. 状态
echo "9. 检查状态..."
systemctl status nginx --no-pager | head -15

# 10. 验证配置
echo "10. 验证配置..."
ls -la /etc/nginx/sites-enabled/
ps aux | grep nginx | grep -v grep

echo "=== 完成 ==="
echo "访问: http://www.wangzhe099.xyz"
