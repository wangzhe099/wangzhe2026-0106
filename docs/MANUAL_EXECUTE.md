# 手动执行指南

由于 SSH 需要交互式输入密码，请按照以下步骤手动执行：

## 方法1: 使用 PowerShell（推荐）

打开 PowerShell，执行以下命令：

```powershell
# 连接到服务器
ssh root@47.108.191.241
```

输入密码：`Yuxin@1217`

连接成功后，执行：

```bash
bash /tmp/server_commands.sh
```

## 方法2: 一行命令

```powershell
ssh root@47.108.191.241 "bash /tmp/server_commands.sh"
```

然后输入密码：`Yuxin@1217`

## 方法3: 分步执行

```powershell
# 1. 连接
ssh root@47.108.191.241
# 输入密码: Yuxin@1217

# 2. 停止 Python
pkill -9 python
systemctl stop python* 2>/dev/null

# 3. 停止 Nginx
systemctl stop nginx
/usr/local/nginx/sbin/nginx -s stop 2>/dev/null
killall nginx 2>/dev/null

# 4. 等待
sleep 2

# 5. 清理配置
rm -f /etc/nginx/sites-enabled/*
rm -f /etc/nginx/conf.d/*.conf
rm -f /usr/local/nginx/conf/nginx.conf 2>/dev/null
rm -f /etc/nginx/sites-available/*.conf.bak*

# 6. 删除包含域名的配置
find /etc/nginx -name "*.conf" -exec grep -l "wangzhe099" {} \; 2>/dev/null | xargs rm -f 2>/dev/null

# 7. 上传新配置
cat > /etc/nginx/sites-available/default << 'EOF'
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
EOF

ln -sf /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default

# 8. 测试
nginx -t

# 9. 启动
systemctl start nginx
systemctl enable nginx

# 10. 检查状态
systemctl status nginx --no-pager
```

## 验证

执行完成后，访问：`http://www.wangzhe099.xyz`

如果需要 HTTPS，执行：
```bash
certbot --nginx -d www.wangzhe099.xyz -d wangzhe099.xyz
```

## 注意事项

1. 脚本会停止所有 Python 进程，确保没有重要服务
2. 脚本会删除所有旧配置，无需备份
3. 配置完成后，网站会自动重启
