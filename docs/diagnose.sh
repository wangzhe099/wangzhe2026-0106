#!/bin/bash

echo "=== 服务器诊断 ==="

echo ""
echo "1. Python 进程状态:"
ps aux | grep -E "python|gunicorn" | grep -v grep || echo "  无 Python 进程"

echo ""
echo "2. Nginx 进程状态:"
ps aux | grep nginx | grep -v grep || echo "  无 Nginx 进程"

echo ""
echo "3. Nginx 服务状态:"
systemctl status nginx --no-pager 2>&1 | head -20

echo ""
echo "4. Nginx 配置文件:"
echo "  /etc/nginx/sites-enabled/:"
ls -la /etc/nginx/sites-enabled/ 2>/dev/null || echo "    目录不存在"
echo "  /etc/nginx/conf.d/:"
ls -la /etc/nginx/conf.d/ 2>/dev/null || echo "    目录不存在"

echo ""
echo "5. 包含域名的配置文件:"
grep -r "wangzhe099.xyz" /etc/nginx/ 2>/dev/null || echo "  未找到"

echo ""
echo "6. 网站目录:"
ls -la /var/www/html 2>/dev/null || echo "  /var/www/html 不存在"
ls -la /var/www/wangyeban 2>/dev/null || echo "  /var/www/wangyeban 不存在"

echo ""
echo "7. Nginx 日志 (最后 10 行):"
tail -10 /var/log/nginx/error.log 2>/dev/null || echo "  日志文件不存在"

echo ""
echo "8. 监听端口:"
netstat -tlnp 2>/dev/null | grep nginx || ss -tlnp 2>/dev/null | grep nginx || echo "  无 Nginx 监听端口"

echo ""
echo "9. Nginx 可执行文件位置:"
which nginx 2>/dev/null || echo "  未找到"
ls -la /usr/local/nginx/sbin/nginx 2>/dev/null || echo "  /usr/local/nginx/sbin/nginx 不存在"

echo ""
echo "=== 诊断完成 ==="
