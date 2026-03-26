# 部署状态与下一步操作

## 当前状态

### ✅ 已完成
1. Vue3 项目代码已更新 (`src/views/Writing.vue`)
2. 图片资源已准备 (`public/images/writing-1.jpg.png` 等)
3. Nginx 配置已上传到服务器
4. SSH 密钥已配置 (`E:\分享专用\其它\aliyun_key.pem`)

### ❌ 待完成
1. **本地未安装 Node.js** - 无法执行 `npm run build`
2. dist 目录不存在 - 没有构建产物

## 解决方案

### 方案 A: 在服务器上构建 (推荐)

#### 步骤 1: 在服务器上安装 Node.js
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241

# 检查系统类型
cat /etc/os-release

# CentOS/RHEL 系统:
curl -fsSL https://rpm.nodesource.com/setup_20.x | bash -
yum install -y nodejs

# Ubuntu/Debian 系统:
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt-get install -y nodejs

# 验证安装
node --version
npm --version
```

#### 步骤 2: 上传源代码到服务器
```powershell
# 在本地 PowerShell 执行
cd c:\Users\Lenovo\CodeBuddy\Claw

# 创建临时目录并上传
scp -i "E:\分享专用\其它\aliyun_key.pem" -r package.json vite.config.ts tsconfig.json index.html src public root@47.108.191.241:/tmp/vue-project/
```

#### 步骤 3: 在服务器上构建并部署
```bash
# 在服务器上执行 (SSH 连接后)
cd /tmp/vue-project

# 安装依赖
npm install

# 构建项目
npm run build

# 备份旧文件
mkdir -p /var/www/backup
cp -r /var/www/html/* /var/www/backup/ 2>/dev/null || echo "No old files"

# 部署新文件
cp -r dist/* /var/www/html/

# 设置权限
chown -R nginx:nginx /var/www/html
chmod -R 755 /var/www/html

# 重启 Nginx
systemctl restart nginx

# 验证
ls -la /var/www/html/
ls -la /var/www/html/images/
```

### 方案 B: 在线构建服务

如果服务器无法安装 Node.js,可以使用在线构建服务:

1. 将项目推送到 GitHub
2. 使用 Vercel/Netlify 构建
3. 下载 dist 目录
4. 上传到服务器

### 方案 C: 本地安装 Node.js (需要用户操作)

1. 访问 https://nodejs.org/
2. 下载并安装 LTS 版本 (v20+)
3. 重启终端
4. 执行:
```powershell
cd c:\Users\Lenovo\CodeBuddy\Claw
npm install
npm run build
.\deploy_vue3.ps1
```

## 一键脚本 (方案 A - 服务器端构建)

将以下内容保存为 `build_on_server.sh` 并执行:

```bash
#!/bin/bash
set -e

SERVER_IP="47.108.191.241"
SSH_KEY="E:\分享专用\其它\aliyun_key.pem"
REMOTE_PATH="/tmp/vue-project"
WEB_PATH="/var/www/html"

echo "=== Building Vue3 Project on Server ==="

# 1. Upload source files
echo "[1/4] Uploading source files..."
scp -i "$SSH_KEY" -r \
  c:\Users\Lenovo\CodeBuddy\Claw\package.json \
  c:\Users\Lenovo\CodeBuddy\Claw\vite.config.ts \
  c:\Users\Lenovo\CodeBuddy\Claw\tsconfig.json \
  c:\Users\Lenovo\CodeBuddy\Claw\index.html \
  c:\Users\Lenovo\CodeBuddy\Claw\src \
  c:\Users\Lenovo\CodeBuddy\Claw\public \
  "root@${SERVER_IP}:${REMOTE_PATH}/"

# 2. Install dependencies and build
echo "[2/4] Installing dependencies and building..."
ssh -i "$SSH_KEY" root@$SERVER_IP << 'ENDSSH'
cd /tmp/vue-project

# Install Node.js if not exists
if ! command -v node &> /dev/null; then
  echo "Installing Node.js..."
  if [ -f /etc/redhat-release ]; then
    curl -fsSL https://rpm.nodesource.com/setup_20.x | bash -
    yum install -y nodejs
  else
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
    apt-get install -y nodejs
  fi
fi

# Install dependencies
npm install

# Build project
npm run build

# Backup old files
mkdir -p /var/www/backup
cp -r /var/www/html/* /var/www/backup/ 2>/dev/null || true

# Deploy new files
rm -rf /var/www/html/*
cp -r dist/* /var/www/html/

# Set permissions
chown -R nginx:nginx /var/www/html
chmod -R 755 /var/www/html

# Verify
echo "=== Build Results ==="
ls -la /var/www/html/
echo "=== Images ==="
ls -la /var/www/html/images/
ENDSSH

# 3. Restart Nginx
echo "[3/4] Restarting Nginx..."
ssh -i "$SSH_KEY" root@$SERVER_IP "systemctl restart nginx"

# 4. Verify
echo "[4/4] Verifying deployment..."
ssh -i "$SSH_KEY" root@$SERVER_IP "curl -I http://localhost"

echo "=== Deployment Complete ==="
echo "Website: http://www.wangzhe099.xyz"
echo "Clear browser cache (Ctrl+F5) to see changes"
```

## 验证部署

部署完成后:

1. 访问 http://www.wangzhe099.xyz
2. 按 Ctrl+F5 清除浏览器缓存
3. 检查是否显示新版界面
4. 导航到"短文写作"页面
5. 确认图片正常显示

## 故障排查

### 网站仍显示旧版本
```bash
# 检查服务器文件
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "ls -la /var/www/html/"

# 查看 Nginx 日志
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "tail -f /var/log/nginx/wangzhe099_error.log"
```

### 图片不显示
```bash
# 检查图片文件
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "ls -la /var/www/html/images/"

# 检查图片命名 (注意: 文件名是 writing-1.jpg.png 而不是 writing-1.jpg)
# 需要在代码中更新图片路径
```

### Node.js 安装失败
```bash
# 手动安装
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241

# 检查系统
cat /etc/os-release

# 使用 nvm 安装 (推荐)
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install 20
nvm use 20
```

## 注意事项

1. **图片文件名问题**: 当前图片文件名为 `writing-1.jpg.png`,代码中引用的是 `/images/writing-1.jpg`
   - 需要重命名文件或更新代码
   - 建议重命名为: `writing-1.jpg`, `writing-2.jpg`, `writing-3.jpg`

2. **缓存问题**: 部署后务必清除浏览器缓存 (Ctrl+F5)

3. **Nginx 配置**: 已上传,但可能需要重启:
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "systemctl restart nginx"
```

## 推荐操作顺序

**最简单的方法**:
1. 先在本地安装 Node.js (5分钟)
2. 本地构建 `npm run build`
3. 使用 `.\deploy_vue3.ps1` 自动部署

**最快的方法**:
1. 直接 SSH 到服务器
2. 安装 Node.js
3. 上传源代码
4. 在服务器上构建

选择任一方案即可完成部署。
