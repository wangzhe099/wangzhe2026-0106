$password = "Yuxin@1217"
$commands = @(
    "pkill -9 python 2>/dev/null",
    "systemctl stop nginx 2>/dev/null",
    "rm -f /etc/nginx/sites-enabled/* /etc/nginx/conf.d/*.conf /usr/local/nginx/conf/nginx.conf",
    "cat > /etc/nginx/sites-available/default << 'EOF'
server {
    listen 80;
    server_name www.wangzhe099.xyz wangzhe099.xyz;
    return 301 https://`$server_name`$request_uri;
}

server {
    listen 443 ssl http2;
    server_name www.wangzhe099.xyz wangzhe099.xyz;
    root /var/www/html;
    index index.html;

    location / {
        try_files `$uri `$uri/ /index.html;
    }

    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ {
        expires 30d;
        add_header Cache-Control "public";
    }
}
EOF",
    "ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default",
    "nginx -t",
    "systemctl start nginx && systemctl enable nginx",
    "systemctl status nginx --no-pager | head -10"
)

foreach ($cmd in $commands) {
    Write-Host "执行: $cmd" -ForegroundColor Yellow
    echo $password | ssh -o StrictHostKeyChecking=no root@47.108.191.241 $cmd
}

Write-Host "完成!" -ForegroundColor Green
