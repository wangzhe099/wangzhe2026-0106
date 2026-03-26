@echo off
chcp 65001 >nul
echo ========================================
echo 开始清理和配置 Nginx
echo ========================================
echo.

echo [1/6] 停止 Python 服务...
ssh -o StrictHostKeyChecking=no root@47.108.191.241 "pkill -9 python 2>/dev/null; systemctl stop python* 2>/dev/null; systemctl stop wangzhe-aipro 2>/dev/null; echo Python stopped"

echo.
echo [2/6] 停止 Nginx 服务...
ssh -o StrictHostKeyChecking=no root@47.108.191.241 "systemctl stop nginx 2>/dev/null; /usr/local/nginx/sbin/nginx -s stop 2>/dev/null; killall nginx 2>/dev/null; echo Nginx stopped"

echo.
echo [3/6] 等待进程停止...
timeout /t 2 /nobreak >nul

echo.
echo [4/6] 清理旧配置...
ssh -o StrictHostKeyChecking=no root@47.108.191.241 "rm -f /etc/nginx/sites-enabled/* /etc/nginx/conf.d/*.conf /usr/local/nginx/conf/nginx.conf 2>/dev/null; find /etc/nginx -name '*.conf' -exec grep -l 'wangzhe099' {} \; 2>/dev/null | xargs rm -f 2>/dev/null; echo Config cleaned"

echo.
echo [5/6] 上传新配置...
ssh -o StrictHostKeyChecking=no root@47.108.191.241 "cat > /etc/nginx/sites-available/default << 'ENDCONFIG'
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
        add_header Cache-Control 'public';
    }
}
ENDCONFIG
ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default
echo New config uploaded"

echo.
echo [6/6] 测试并启动 Nginx...
ssh -o StrictHostKeyChecking=no root@47.108.191.241 "nginx -t && systemctl start nginx && systemctl enable nginx && echo Nginx started"

echo.
echo ========================================
echo 检查服务状态...
echo ========================================
ssh -o StrictHostKeyChecking=no root@47.108.191.241 "systemctl status nginx --no-pager | head -15"

echo.
echo ========================================
echo 完成！
echo 访问: http://www.wangzhe099.xyz
echo ========================================
pause
