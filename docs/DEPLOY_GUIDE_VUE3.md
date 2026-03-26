# 部署指南 - Vue3 项目

## 当前状态
- ✅ Vue3 项目代码已更新 (Writing.vue)
- ✅ 图片资源已准备 (public/images/)
- ✅ Nginx 配置已上传
- ❌ 项目未构建 (需要 Node.js 环境)
- ❌ dist 目录不存在

## 部署步骤

### 方案一: 本地构建 + 上传 (推荐)

#### 1. 安装 Node.js
下载并安装 Node.js: https://nodejs.org/
建议安装 v20 或更高版本

#### 2. 安装依赖并构建
```powershell
cd c:\Users\Lenovo\CodeBuddy\Claw
npm install
npm run build
```

#### 3. 上传到服务器
```powershell
cd c:\Users\Lenovo\CodeBuddy\Claw
.\build_and_deploy.ps1
```

或者手动上传:
```powershell
# 备份服务器文件
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "mkdir -p /var/www/backup && cp -r /var/www/html/* /var/www/backup/"

# 上传新文件
scp -i "E:\分享专用\其它\aliyun_key.pem" -r dist\* root@47.108.191.241:/var/www/html/

# 验证上传
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "ls -la /var/www/html/"
```

### 方案二: 服务器端构建

#### 1. 在服务器上安装 Node.js
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241

# 安装 Node.js (以 CentOS/RHEL 为例)
curl -fsSL https://rpm.nodesource.com/setup_20.x | bash -
yum install -y nodejs

# 或 Ubuntu/Debian
# curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
# apt-get install -y nodejs
```

#### 2. 上传源代码到服务器
```powershell
cd c:\Users\Lenovo\CodeBuddy\Claw
scp -i "E:\分享专用\其它\aliyun_key.pem" -r src public package.json vite.config.ts tsconfig.json index.html root@47.108.191.241:/tmp/vue-project/
```

#### 3. 在服务器上构建
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241

cd /tmp/vue-project
npm install
npm run build

# 备份并部署
mkdir -p /var/www/backup && cp -r /var/www/html/* /var/www/backup/
cp -r dist/* /var/www/html/

# 设置权限
chown -R nginx:nginx /var/www/html
chmod -R 755 /var/www/html
```

### 方案三: 使用在线构建服务

可以使用 Vercel、Netlify 等服务构建,然后下载 dist 目录。

## Nginx 配置

配置文件已上传到服务器: `/etc/nginx/conf.d/wangzhe099.conf`

如需修改,使用以下命令:
```bash
# 编辑配置
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "vi /etc/nginx/conf.d/wangzhe099.conf"

# 测试配置
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "nginx -t"

# 重启 Nginx
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "systemctl restart nginx"
```

## 验证部署

部署完成后:
1. 访问 http://www.wangzhe099.xyz
2. 按 Ctrl+F5 清除浏览器缓存
3. 检查是否显示新版的 Vue3 界面
4. 导航到"短文写作"页面,确认图片显示正常

## 故障排查

### 网站仍显示旧版本
- 检查 dist 是否上传: `ls -la /var/www/html/`
- 清除浏览器缓存 (Ctrl+F5)
- 检查 Nginx 日志: `tail -f /var/log/nginx/wangzhe099_error.log`

### 图片不显示
- 确认图片已上传: `ls -la /var/www/html/images/`
- 检查图片路径: Writing.vue 中应为 `/images/writing-1.jpg`

### Nginx 配置问题
```bash
# 检查配置文件
cat /etc/nginx/conf.d/wangzhe099.conf

# 检查错误日志
tail -100 /var/log/nginx/wangzhe099_error.log

# 重启 Nginx
systemctl restart nginx
```

## 一键部署脚本 (需要 Node.js)

本地已准备好以下脚本:
- `BUILD.bat` - 仅构建项目
- `build_and_deploy.ps1` - 构建并部署到服务器
- `DEPLOY_NOW.ps1` - 快速部署 (假设已构建)
