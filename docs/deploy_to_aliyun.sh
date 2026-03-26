#!/bin/bash

# 阿里云服务器部署脚本 - 三横王者官网
# 服务器: 47.108.191.241

set -e

# 配置变量
SERVER_IP="47.108.191.241"
SSH_PORT="22"
SSH_USER="root"
SSH_KEY_PATH="C:\\Users\\Lenovo\\.ssh\\aliyun_key"
PROJECT_NAME="wangyeban"
REMOTE_DIR="/var/www/$PROJECT_NAME"
BUILD_DIR="./wangyeban/frontend/dist"

echo "=========================================="
echo "部署到阿里云服务器"
echo "=========================================="
echo "服务器 IP: $SERVER_IP"
echo "项目: $PROJECT_NAME"
echo "=========================================="

# 在 Windows 上，我们需要使用不同的路径格式
WIN_SSH_KEY_PATH="C:/Users/Lenovo/.ssh/aliyun_key"

echo "步骤 1: 检查服务器环境..."
ssh -i "$WIN_SSH_KEY_PATH" -o StrictHostKeyChecking=no -p $SSH_PORT $SSH_USER@$SERVER_IP << 'ENDSSH'
    echo "服务器连接成功！"
    echo "系统信息:"
    uname -a
    echo ""
    echo "操作系统信息:"
    cat /etc/os-release
    echo ""
    echo "检查现有软件包..."
    which nginx || echo "Nginx 未安装"
    which git || echo "Git 未安装"
ENDSSH

echo ""
echo "步骤 2: 安装系统依赖..."
ssh -i "$WIN_SSH_KEY_PATH" -o StrictHostKeyChecking=no -p $SSH_PORT $SSH_USER@$SERVER_IP << 'ENDSSH'
    # 更新软件包列表
    apt-get update -y

    # 安装必要软件包
    apt-get install -y nginx git curl wget

    # 创建项目目录
    mkdir -p /var/www/wangyeban

    echo "系统依赖安装完成！"
ENDSSH

echo ""
echo "步骤 3: 上传构建文件..."
# 先检查本地构建文件是否存在
if [ ! -d "$BUILD_DIR" ]; then
    echo "错误: 构建目录不存在 $BUILD_DIR"
    echo "请先运行: cd wangyeban/frontend && npm run build"
    exit 1
fi

# 使用 scp 上传文件（需要转换路径格式）
scp -i "$WIN_SSH_KEY_PATH" -o StrictHostKeyChecking=no -P $SSH_PORT -r "$BUILD_DIR"/* $SSH_USER@$SERVER_IP:$REMOTE_DIR/

echo ""
echo "步骤 4: 配置 Nginx..."
ssh -i "$WIN_SSH_KEY_PATH" -o StrictHostKeyChecking=no -p $SSH_PORT $SSH_USER@$SERVER_IP << 'ENDSSH'
    # 备份默认配置
    cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.backup

    # 创建新的 Nginx 配置
    cat > /etc/nginx/sites-available/wangyeban << 'NGINXCONF'
server {
    listen 80;
    server_name _;

    root /var/www/wangyeban;
    index index.html;

    # Gzip 压缩
    gzip on;
    gzip_vary on;
    gzip_min_length 1024;
    gzip_types text/plain text/css text/xml text/javascript application/x-javascript application/xml+rss application/json application/javascript;

    # 静态资源缓存
    location ~* \.(jpg|jpeg|png|gif|ico|css|js|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # Vue Router 支持
    location / {
        try_files $uri $uri/ /index.html;
    }

    # 禁止访问隐藏文件
    location ~ /\. {
        deny all;
    }
}
NGINXCONF

    # 启用新配置
    ln -sf /etc/nginx/sites-available/wangyeban /etc/nginx/sites-enabled/
    rm -f /etc/nginx/sites-enabled/default

    # 测试 Nginx 配置
    nginx -t

    # 重启 Nginx
    systemctl restart nginx

    # 设置 Nginx 开机自启
    systemctl enable nginx

    echo "Nginx 配置完成！"
ENDSSH

echo ""
echo "步骤 5: 设置文件权限..."
ssh -i "$WIN_SSH_KEY_PATH" -o StrictHostKeyChecking=no -p $SSH_PORT $SSH_USER@$SERVER_IP << 'ENDSSH'
    chown -R www-data:www-data /var/www/wangyeban
    chmod -R 755 /var/www/wangyeban
    echo "文件权限设置完成！"
ENDSSH

echo ""
echo "步骤 6: 配置防火墙（如果启用了 UFW）..."
ssh -i "$WIN_SSH_KEY_PATH" -o StrictHostKeyChecking=no -p $SSH_PORT $SSH_USER@$SERVER_IP << 'ENDSSH'
    if command -v ufw >/dev/null 2>&1; then
        ufw allow 80/tcp
        ufw allow 443/tcp
        ufw allow 22/tcp
        echo "防火墙规则已配置！"
    else
        echo "UFW 未安装，跳过防火墙配置"
    fi
ENDSSH

echo ""
echo "=========================================="
echo "✅ 部署完成！"
echo "=========================================="
echo "访问地址: http://47.108.191.241"
echo "=========================================="
echo ""
echo "接下来你可以："
echo "1. 在浏览器访问 http://47.108.191.241 查看网站"
echo "2. 配置域名解析指向 47.108.191.241"
echo "3. 配置 SSL 证书以启用 HTTPS"
echo ""
