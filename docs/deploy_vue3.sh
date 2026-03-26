#!/bin/bash
# 在服务器上构建并部署 Vue3 项目

SERVER_IP="47.108.191.241"
SSH_KEY="E:\分享专用\其它\aliyun_key.pem"
PROJECT_DIR="/tmp/vue-project"
WEB_DIR="/var/www/html"

echo "=== Vue3 项目部署脚本 ==="

# 1. 清理旧文件
echo "[1/8] 清理临时目录..."
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP "mkdir -p $PROJECT_DIR && rm -rf $PROJECT_DIR/*"

# 2. 上传源文件
echo "[2/8] 上传源代码..."
scp -i "$SSH_KEY" -o StrictHostKeyChecking=no \
  c:\Users\Lenovo\CodeBuddy\Claw\package.json \
  c:\Users\Lenovo\CodeBuddy\Claw\vite.config.ts \
  c:\Users\Lenovo\CodeBuddy\Claw\tsconfig.json \
  c:\Users\Lenovo\CodeBuddy\Claw\index.html \
  "root@${SERVER_IP}:${PROJECT_DIR}/"

scp -i "$SSH_KEY" -o StrictHostKeyChecking=no -r \
  c:\Users\Lenovo\CodeBuddy\Claw\src \
  c:\Users\Lenovo\CodeBuddy\Claw\public \
  "root@${SERVER_IP}:${PROJECT_DIR}/"

echo "   ✓ 源代码上传完成"

# 3. 检查并安装 Node.js
echo "[3/8] 检查 Node.js..."
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP << 'ENDSSH'
if ! command -v node &> /dev/null; then
  echo "   正在安装 Node.js 20.x..."
  curl -fsSL https://rpm.nodesource.com/setup_20.x | bash -
  yum install -y nodejs
  echo "   ✓ Node.js 安装完成"
  node --version
  npm --version
else
  echo "   ✓ Node.js 已安装"
  node --version
fi
ENDSSH

# 4. 安装依赖
echo "[4/8] 安装项目依赖..."
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP "cd $PROJECT_DIR && npm install"

# 5. 构建项目
echo "[5/8] 构建项目..."
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP "cd $PROJECT_DIR && npm run build"

# 6. 备份旧文件
echo "[6/8] 备份旧文件..."
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP "mkdir -p /var/www/backup && cp -r $WEB_DIR/* /var/www/backup/ 2>/dev/null || echo '   无旧文件'"

# 7. 部署新文件
echo "[7/8] 部署新文件..."
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP << 'ENDSSH'
# 清空网站目录
rm -rf /var/www/html/*

# 复制新文件
cp -r /tmp/vue-project/dist/* /var/www/html/

# 设置权限
chown -R nginx:nginx /var/www/html
chmod -R 755 /var/www/html

echo "   ✓ 文件部署完成"
ENDSSH

# 8. 重启 Nginx 并验证
echo "[8/8] 重启 Nginx..."
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP "systemctl restart nginx"

# 验证部署
echo ""
echo "=== 验证部署结果 ==="
ssh -i "$SSH_KEY" -o StrictHostKeyChecking=no root@$SERVER_IP << 'ENDSSH'
echo "网站目录内容:"
ls -lh /var/www/html/ | head -15
echo ""
echo "图片目录:"
ls -lh /var/www/html/images/ 2>/dev/null || echo "   图片目录不存在"
echo ""
echo "Nginx 状态:"
systemctl status nginx --no-pager | grep Active
ENDSSH

echo ""
echo "========================================"
echo "部署完成！"
echo "========================================"
echo ""
echo "访问网站: http://www.wangzhe099.xyz"
echo "清除浏览器缓存 (Ctrl+F5) 查看最新版本"
echo ""
