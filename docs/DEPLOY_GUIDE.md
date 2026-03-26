# 新版 Vue3 项目部署指南

## 方法一：手动构建和部署（推荐）

### 步骤 1：构建项目

打开 PowerShell 或 CMD，执行：

```bash
cd c:\Users\Lenovo\CodeBuddy\Claw
npm run build
```

等待构建完成，会生成 `dist` 目录。

### 步骤 2：验证构建

检查 `dist` 目录是否生成：

```bash
dir c:\Users\Lenovo\CodeBuddy\Claw\dist
```

应该看到 `index.html` 和 `assets` 文件夹。

### 步骤 3：上传到服务器

```bash
scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no -r c:\Users\Lenovo\CodeBuddy\Claw\dist\* root@47.108.191.241:/var/www/html/
```

### 步骤 4：验证部署

```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "ls -lh /var/www/html/index.html"
```

### 步骤 5：访问网站

打开浏览器访问：
- http://www.wangzhe099.xyz
- http://wangzhe099.xyz

**注意**：按 `Ctrl + Shift + R` 强制刷新浏览器缓存。

---

## 方法二：使用批处理脚本（一键执行）

我已经为您创建了自动化脚本，双击执行即可：

1. **构建并部署**：双击 `DEPLOY_NOW.ps1`
2. **仅构建**：双击 `QUICK_BUILD.bat`
3. **检查构建**：双击 `check_build.bat`

---

## 方法三：使用 SSH 直接在服务器上构建

### 1. 连接服务器

```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241
```

### 2. 备份旧文件

```bash
mkdir -p /var/www/backup
cp -r /var/www/html/* /var/www/backup/
```

### 3. 清空网站目录

```bash
rm -rf /var/www/html/*
```

### 4. 退出服务器

```bash
exit
```

### 5. 上传新版文件

```bash
scp -i "E:\分享专用\其它\aliyun_key.pem" -r c:\Users\Lenovo\CodeBuddy\Claw\dist\* root@47.108.191.241:/var/www/html/
```

---

## 常见问题

### Q1: 构建失败

**检查 Node.js 版本**：
```bash
node -v
npm -v
```

需要 Node.js >= 18.x

**重新安装依赖**：
```bash
cd c:\Users\Lenovo\CodeBuddy\Claw
rm -rf node_modules
npm install
npm run build
```

### Q2: 上传失败

**检查密钥权限**（Linux）：
```bash
chmod 400 "E:\分享专用\其它\aliyun_key.pem"
```

**检查 SSH 连接**：
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "echo test"
```

### Q3: 网站还是旧版本

**清除浏览器缓存**：
- Windows: `Ctrl + Shift + R`
- Mac: `Cmd + Shift + R`

**清除 Nginx 缓存**：
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "systemctl restart nginx"
```

---

## 快速参考

### 服务器信息
- IP: 47.108.191.241
- SSH 密钥: E:\分享专用\其它\aliyun_key.pem
- 网站目录: /var/www/html
- Nginx 配置: /etc/nginx/sites-available/default

### 项目信息
- 项目路径: c:\Users\Lenovo\CodeBuddy\Claw
- 构建命令: npm run build
- 构建输出: dist/
- 开发命令: npm run dev (端口 5173)

---

## 完整一键命令

```bash
# 构建并上传
cd c:\Users\Lenovo\CodeBuddy\Claw && npm run build && scp -i "E:\分享专用\其它\aliyun_key.pem" -r dist\* root@47.108.191.241:/var/www/html/
```

执行完成后，访问 http://www.wangzhe099.xyz 查看新版网站！
