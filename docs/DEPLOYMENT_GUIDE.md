# 阿里云服务器部署指南

## 快速部署

### 方法 1: 使用 PowerShell 脚本（推荐）

```powershell
cd c:/Users/Lenovo/CodeBuddy/Claw
powershell -ExecutionPolicy Bypass -File deploy_to_aliyun.ps1
```

### 方法 2: 手动部署步骤

#### 1. 连接服务器测试
```powershell
ssh -i "C:\Users\Lenovo\.ssh\aliyun_key" root@47.108.191.241
```

#### 2. 安装系统依赖
```bash
# 在服务器上执行
apt-get update -y
apt-get install -y nginx git curl wget
mkdir -p /var/www/wangyeban
```

#### 3. 上传构建文件
```powershell
# 在本地执行
scp -i "C:\Users\Lenovo\.ssh\aliyun_key" -r "wangyeban\frontend\dist\*" root@47.108.191.241:/var/www/wangyeban/
```

#### 4. 配置 Nginx
```bash
# 在服务器上执行
cat > /etc/nginx/sites-available/wangyeban << 'EOF'
server {
    listen 80;
    server_name _;

    root /var/www/wangyeban;
    index index.html;

    # Gzip compression
    gzip on;
    gzip_vary on;
    gzip_min_length 1024;
    gzip_types text/plain text/css text/xml text/javascript application/x-javascript application/xml+rss application/json application/javascript;

    # Static asset caching
    location ~* \.(jpg|jpeg|png|gif|ico|css|js|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # Vue Router support
    location / {
        try_files $uri $uri/ /index.html;
    }

    # Deny access to hidden files
    location ~ /\. {
        deny all;
    }
}
EOF

# 启用配置
ln -sf /etc/nginx/sites-available/wangyeban /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default

# 测试并重启 Nginx
nginx -t
systemctl restart nginx
systemctl enable nginx
```

#### 5. 设置文件权限
```bash
# 在服务器上执行
chown -R www-data:www-data /var/www/wangyeban
chmod -R 755 /var/www/wangyeban
```

#### 6. 配置防火墙
```bash
# 在服务器上执行（如果使用 UFW）
ufw allow 80/tcp
ufw allow 443/tcp
ufw allow 22/tcp
```

## 访问网站

部署完成后，在浏览器中访问：
```
http://47.108.191.241
```

## 后续配置

### 配置域名

1. 在阿里云 DNS 控制台添加域名解析：
   - 记录类型: A
   - 主机记录: @（或 www）
   - 记录值: 47.108.191.241

2. 更新 Nginx 配置中的 `server_name`:
```nginx
server_name your-domain.com www.your-domain.com;
```

### 配置 SSL 证书（HTTPS）

使用 Let's Encrypt 免费证书：

```bash
# 在服务器上安装 Certbot
apt-get install -y certbot python3-certbot-nginx

# 自动配置 SSL 证书
certbot --nginx -d your-domain.com -d www.your-domain.com

# 设置自动续期
certbot renew --dry-run
```

## 故障排查

### 1. 无法访问网站
```bash
# 检查 Nginx 状态
systemctl status nginx

# 查看 Nginx 日志
tail -f /var/log/nginx/error.log
```

### 2. SSH 连接失败
```bash
# 检查 SSH 密钥权限（在本地）
icacls "C:\Users\Lenovo\.ssh\aliyun_key"

# 如果需要，重置权限
icacls "C:\Users\Lenovo\.ssh\aliyun_key" /inheritance:r
icacls "C:\Users\Lenovo\.ssh\aliyun_key" /grant:r "$env:USERNAME:F"
```

### 3. 文件上传失败
```bash
# 检查服务器目录权限
ls -la /var/www/

# 重新创建目录
mkdir -p /var/www/wangyeban
chmod 755 /var/www/wangyeban
```

## 更新部署

修改代码后，只需重新构建并上传：

```powershell
# 1. 重新构建
cd wangyeban\frontend
npm run build

# 2. 上传新文件
cd ..
scp -i "C:\Users\Lenovo\.ssh\aliyun_key" -r "frontend\dist\*" root@47.108.191.241:/var/www/wangyeban/
```

## 常用命令

```bash
# 查看服务器资源
top
htop

# 查看 Nginx 配置
nginx -T

# 重启 Nginx
systemctl restart nginx

# 查看 Nginx 访问日志
tail -f /var/log/nginx/access.log

# 查看 Nginx 错误日志
tail -f /var/log/nginx/error.log
```

## 安全建议

1. 定期更新系统：
```bash
apt-get update && apt-get upgrade -y
```

2. 配置防火墙：
```bash
ufw enable
ufw status
```

3. 定期备份数据：
```bash
# 备份网站文件
tar -czf wangyeban-backup-$(date +%Y%m%d).tar.gz /var/www/wangyeban

# 下载到本地
scp root@47.108.191.241:/root/wangyeban-backup-*.tar.gz ./
```

## 联系支持

如遇到问题，请检查：
- SSH 密钥是否正确
- 服务器防火墙规则
- 阿里云安全组设置
- Nginx 配置语法
