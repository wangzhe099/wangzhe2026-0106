@echo off
chcp 65001 >nul
cd /d c:\Users\Lenovo\CodeBuddy\Claw
echo ========================================
echo 本地构建并部署到阿里云服务器
echo ========================================
echo.

REM 设置环境变量
set NODE_PATH=C:\Users\Lenovo\AppData\Local\com.tinyzhuang.tokenicode\node
set NPM_PATH=%NODE_PATH%\npm.cmd
set PATH=%NODE_PATH%;%PATH%
set SSH_KEY=E:\分享专用\其它\aliyun_key.pem
set SERVER=47.108.191.241
set WEB_DIR=/var/www/html

echo [1/6] 清理旧的构建文件...
if exist dist (
    rmdir /s /q dist
    echo   - 已删除旧 dist 目录
) else (
    echo   - 没有旧 dist 目录
)
echo.

echo [2/6] 安装依赖...
call "%NODE_PATH%\npm.cmd" install
if %errorlevel% neq 0 (
    echo   ✗ npm install 失败
    pause
    exit /b 1
)
echo   ✓ 依赖安装完成
echo.

echo [3/6] 构建项目...
call "%NODE_PATH%\npm.cmd" run build
if %errorlevel% neq 0 (
    echo   ✗ npm run build 失败
    pause
    exit /b 1
)

REM 检查构建结果
if not exist dist (
    echo   ✗ 构建失败！dist 目录不存在
    pause
    exit /b 1
)
echo   ✓ 构建成功
echo.

echo [4/6] 备份服务器上的旧文件...
ssh -i "%SSH_KEY%" -o StrictHostKeyChecking=no root@%SERVER% "mkdir -p /var/www/backup && cp -r %WEB_DIR%/* /var/www/backup/ 2>nul || echo '无旧文件'"
echo   ✓ 备份完成
echo.

echo [5/6] 上传新文件到服务器...
scp -i "%SSH_KEY%" -o StrictHostKeyChecking=no -r dist\* root@%SERVER%:%WEB_DIR%/
if %errorlevel% neq 0 (
    echo   ✗ 上传失败
    pause
    exit /b 1
)
echo   ✓ 上传完成
echo.

echo [6/6] 重启 Nginx...
ssh -i "%SSH_KEY%" -o StrictHostKeyChecking=no root@%SERVER% "systemctl restart nginx"
if %errorlevel% neq 0 (
    echo   ✗ Nginx 重启失败
    pause
    exit /b 1
)
echo   ✓ Nginx 已重启
echo.

echo ========================================
echo 部署完成！
echo ========================================
echo.
echo 访问网站: http://www.wangzhe099.xyz
echo 清除浏览器缓存 (Ctrl+F5) 查看最新版本
echo.

pause
