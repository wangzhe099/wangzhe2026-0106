@echo off
chcp 65001 >nul
cd /d c:\Users\Lenovo\CodeBuddy\Claw
echo ========================================
echo 开始部署 Vue 项目到服务器
echo ========================================
echo.

echo [1/5] 上传源代码到服务器...
set SSH_KEY=E:\分享专用\其它\aliyun_key.pem
set SERVER=47.108.191.241
set REMOTE_DIR=/tmp/vue-project

REM 创建远程目录
ssh -i "%SSH_KEY%" -o StrictHostKeyChecking=no root@%SERVER% "mkdir -p %REMOTE_DIR% && rm -rf %REMOTE_DIR%/*"

REM 上传文件
scp -i "%SSH_KEY%" -o StrictHostKeyChecking=no -r src public package.json vite.config.ts tsconfig.json index.html root@%SERVER%:%REMOTE_DIR%/
if %errorlevel% neq 0 (
    echo ✗ 上传失败
    pause
    exit /b 1
)
echo ✓ 上传完成
echo.

echo [2/5] 在服务器上安装 Node.js...
ssh -i "%SSH_KEY%" -o StrictHostKeyChecking=no root@%SERVER% "bash -c '
if ! command -v node &> /dev/null; then
    echo \"Node.js already installed\"
    node --version
else
    echo \"Installing Node.js...\"
    curl -fsSL https://rpm.nodesource.com/setup_20.x | bash -
    yum install -y nodejs
    node --version
    npm --version
fi
'"
echo ✓ Node.js 安装完成
echo.

echo [3/5] 安装依赖并构建项目...
ssh -i "%SSH_KEY%" -o StrictHostKeyChecking=no root@%SERVER% "bash -c '
cd %REMOTE_DIR%
npm install
npm run build
'"
echo ✓ 构建完成
echo.

echo [4/5] 部署到网站目录...
ssh -i "%SSH_KEY%" -o StrictHostKeyChecking=no root@%SERVER% "bash -c '
# 备份旧文件
mkdir -p /var/www/backup
cp -r /var/www/html/* /var/www/backup/ 2>/dev/null || true

# 清空网站目录
rm -rf /var/www/html/*

# 复制新文件
cp -r %REMOTE_DIR%/dist/* /var/www/html/

# 设置权限
chown -R nginx:nginx /var/www/html
chmod -R 755 /var/www/html
'"
echo ✓ 部署完成
echo.

echo [5/5] 重启 Nginx...
ssh -i "%SSH_KEY%" -o StrictHostKeyChecking=no root@%SERVER% "systemctl restart nginx"
echo ✓ Nginx 已重启
echo.

echo ========================================
echo 部署完成！
echo ========================================
echo.
echo 访问网站: http://www.wangzhe099.xyz
echo 清除浏览器缓存 (Ctrl+F5) 查看最新版本
echo.
pause
