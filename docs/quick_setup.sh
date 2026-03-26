#!/bin/bash
# 在服务器上执行的清理和配置脚本

echo "=== 开始清理和配置 ==="

# 1. 停止 Python 服务
echo "1. 停止 Python 服务..."
pkill -9 python 2>/dev/null
systemctl stop python* 2>/dev/null
systemctl disable python* 2>/dev/null

# 2. 停止 Nginx
echo "2. 停止 Nginx..."
systemctl stop nginx

# 3. 清理旧配置
echo "3. 清理旧 Nginx 配置..."
rm -f /etc/nginx/sites-enabled/*
rm -f /etc/nginx/conf.d/*.conf
rm -f /usr/local/nginx/conf/nginx.conf 2>/dev/null

# 4. 等待配置文件上传
echo "4. 等待上传配置文件..."
sleep 2

# 5. 检查配置
echo "5. 检查 Nginx 配置..."
nginx -t

# 6. 启动 Nginx
echo "6. 启动 Nginx..."
systemctl start nginx
systemctl enable nginx

# 7. 检查状态
echo "7. 检查 Nginx 状态..."
systemctl status nginx --no-pager

echo "=== 配置完成 ==="
