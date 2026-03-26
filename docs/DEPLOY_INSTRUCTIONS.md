# Vue3 项目部署说明

## 当前状态

### ✅ 已完成
- Vue3 项目代码已更新
  - `src/views/Writing.vue` 已更新为新版短文写作页面
  - 图片路径已修正为 `writing-1.jpg.png`
- 图片资源已准备
  - `public/images/writing-1.jpg.png`
  - `public/images/writing-2.jpg.png`
  - `public/images/writing-3.jpg.png`
- Nginx 配置已上传到服务器
- SSH 免密登录已配置

### ❌ 未完成
- **项目未构建** - 缺少 Node.js 环境,无法执行 `npm run build`
- dist 目录不存在

## 部署方案

### 方案一:本地安装 Node.js (推荐 - 最简单)

**步骤:**

1. 下载并安装 Node.js
   - 访问: https://nodejs.org/
   - 下载 LTS 版本 (建议 v20.x)
   - 运行安装程序,一路点击 Next
   - 安装完成后,重启电脑或重新打开终端

2. 验证安装
   ```powershell
   node --version
   npm --version
   ```

3. 进入项目目录并构建
   ```powershell
   cd c:\Users\Lenovo\CodeBuddy\Claw
   npm install
   npm run build
   ```

4. 上传到服务器
   ```powershell
   scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no -r dist\* root@47.108.191.241:/var/www/html/
   ```

5. 重启 Nginx
   ```powershell
   ssh -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no root@47.108.191.241 "systemctl restart nginx"
   ```

6. 访问网站
   - 打开浏览器: http://www.wangzhe099.xyz
   - 按 `Ctrl + F5` 清除缓存

---

### 方案二:在服务器上构建

**步骤:**

1. 安装 Node.js (CentOS 7)
   ```bash
   ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241

   # 安装 Node.js 20
   curl -fsSL https://rpm.nodesource.com/setup_20.x | bash -
   yum install -y nodejs

   # 验证安装
   node --version
   npm --version
   ```

2. 上传源代码到服务器
   ```powershell
   # 在本地 PowerShell 执行
   ssh -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no root@47.108.191.241 "mkdir -p /tmp/vue-project"

   # 上传必要文件
   scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no c:\Users\Lenovo\CodeBuddy\Claw\package.json root@47.108.191.241:/tmp/vue-project/
   scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no c:\Users\Lenovo\CodeBuddy\Claw\vite.config.ts root@47.108.191.241:/tmp/vue-project/
   scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no c:\Users\Lenovo\CodeBuddy\Claw\tsconfig.json root@47.108.191.241:/tmp/vue-project/
   scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no c:\Users\Lenovo\CodeBuddy\Claw\index.html root@47.108.191.241:/tmp/vue-project/
   scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no -r c:\Users\Lenovo\CodeBuddy\Claw\src root@47.108.191.241:/tmp/vue-project/
   scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no -r c:\Users\Lenovo\CodeBuddy\Claw\public root@47.108.191.241:/tmp/vue-project/
   ```

3. 在服务器上构建
   ```bash
   # 在服务器上执行
   cd /tmp/vue-project

   # 安装依赖
   npm install

   # 构建项目
   npm run build

   # 验证构建
   ls -la dist/
   ```

4. 部署到网站目录
   ```bash
   # 备份旧文件
   mkdir -p /var/www/backup
   cp -r /var/www/html/* /var/www/backup/ 2>/dev/null || echo "No old files"

   # 清空并部署新文件
   rm -rf /var/www/html/*
   cp -r dist/* /var/www/html/

   # 设置权限
   chown -R nginx:nginx /var/www/html
   chmod -R 755 /var/www/html

   # 重启 Nginx
   systemctl restart nginx

   # 验证部署
   ls -la /var/www/html/
   ls -la /var/www/html/images/
   ```

5. 访问网站
   - 打开浏览器: http://www.wangzhe099.xyz
   - 按 `Ctrl + F5` 清除缓存

---

### 方案三:使用在线构建服务

如果无法安装 Node.js,可以使用 Vercel 或 Netlify 等在线构建服务:

1. 将项目推送到 GitHub
2. 连接 Vercel/Netlify 账户
3. 导入项目并自动构建
4. 下载构建后的 dist 目录
5. 按照方案一的步骤 4-6 上传到服务器

---

## 故障排查

### 网站仍显示旧版本

**检查是否部署成功:**
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "ls -la /var/www/html/"
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "cat /var/www/html/index.html | head -20"
```

**清除浏览器缓存:**
- Windows: `Ctrl + Shift + R`
- Mac: `Cmd + Shift + R`

**重启 Nginx:**
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "systemctl restart nginx"
```

**查看 Nginx 日志:**
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "tail -f /var/log/nginx/wangzhe099_error.log"
```

### 图片不显示

**检查图片文件:**
```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "ls -la /var/www/html/images/"
```

**检查文件名:**
- 代码中引用: `/images/writing-1.jpg.png`
- 文件名: `writing-1.jpg.png`

如果文件名不匹配,需要在 `src/views/Writing.vue` 中修改图片路径。

### SSH 连接失败

**检查 SSH 密钥权限(如果使用 Linux/Mac):**
```bash
chmod 400 "E:\分享专用\其它\aliyun_key.pem"
```

**测试连接:**
```powershell
ssh -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no root@47.108.191.241 "echo test"
```

---

## 项目信息

- **服务器IP**: 47.108.191.241
- **SSH 密钥**: E:\分享专用\其它\aliyun_key.pem
- **网站目录**: /var/www/html
- **Nginx 配置**: /etc/nginx/conf.d/wangzhe099.conf

- **项目路径**: c:\Users\Lenovo\CodeBuddy\Claw
- **构建命令**: npm run build
- **构建输出**: dist/
- **开发命令**: npm run dev (端口 5173)

---

## 推荐操作

**最简单的方案:**
1. 安装 Node.js (5分钟)
2. 本地构建 `npm run build` (2分钟)
3. 上传 dist 目录 (1分钟)
4. 重启 Nginx (10秒)

**总计时间**: 约 8-10 分钟

选择方案一进行部署最为快捷和可靠。
