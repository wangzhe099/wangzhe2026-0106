@echo off
echo 开始清理和配置...

set PASSWORD=Yuxin@1217
set HOST=47.108.191.241

echo 1. 停止 Python...
echo %PASSWORD% | plink -pw %PASSWORD% root@%HOST% "pkill -9 python 2>/dev/null; systemctl stop python* 2>/dev/null"

echo 2. 停止 Nginx...
echo %PASSWORD% | plink -pw %PASSWORD% root@%HOST% "systemctl stop nginx 2>/dev/null"

echo 3. 清理配置...
echo %PASSWORD% | plink -pw %PASSWORD% root@%HOST% "rm -f /etc/nginx/sites-enabled/* /etc/nginx/conf.d/*.conf /usr/local/nginx/conf/nginx.conf"

echo 4. 上传新配置...
echo %PASSWORD% | plink -pw %PASSWORD% root@%HOST% "cat > /etc/nginx/sites-available/default << 'ENDCONFIG'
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
ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default"

echo 5. 测试并启动...
echo %PASSWORD% | plink -pw %PASSWORD% root@%HOST% "nginx -t && systemctl start nginx && systemctl enable nginx && systemctl status nginx --no-pager | head -10"

echo 完成!
pause
