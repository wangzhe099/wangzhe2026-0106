# 部署问题分析与解决方案

## 问题总结

### 昨天 vs 今天对比

| 项目 | 昨天的部署方式 | 今天遇到的困惑 |
|------|--------------|--------------|
| **部署目标** | GitHub Pages | 阿里云服务器 (47.108.191.241) |
| **部署方法** | GitHub Actions 自动构建 | 手动 SCP 上传 |
| **构建环境** | GitHub Actions (Ubuntu) | 需要本地/服务器 Node.js |
| **域名解析** | CNAME 指向 GitHub Pages | A 记录指向服务器 IP |
| **触发方式** | git push 触发自动部署 | 手动构建上传 |

### 今天为什么不行？

1. **混淆了部署目标**
   - 昨天部署到 GitHub Pages，通过域名 `wangzhe099.xyz` 访问
   - 今天错误地尝试部署到阿里云服务器（47.108.191.241）
   - 两者是完全不同的部署方式

2. **没有 Node.js 环境**
   - 本地没有安装 Node.js，无法执行 `npm run build`
   - 服务器也没有 Node.js，安装过程遇到系统依赖问题

3. **没有构建产物**
   - 项目从未构建过，dist 目录不存在
   - GitHub Actions 可以自动构建，但手动部署需要先构建

## 正确的部署方式（按昨天的方法）

### 方式一：GitHub Pages 自动部署（推荐）

**优势：**
- ✅ 完全免费
- ✅ 自动 HTTPS
- ✅ 自动构建
- ✅ 全球 CDN
- ✅ 无需服务器

**步骤：**

#### 1. 确认项目配置

**vite.config.ts**
```typescript
export default defineConfig({
  plugins: [vue()],
  base: './',  // 相对路径，适配 GitHub Pages
  // ... 其他配置
})
```

**public/CNAME**
```
wangzhe099.xyz
```

**src/router/index.ts**
```typescript
import { createWebHashHistory } from 'vue-router'

const router = createRouter({
  history: createWebHashHistory(),  // hash 模式
  routes
})
```

#### 2. 阿里云 DNS 解析配置

登录阿里云控制台 → 云解析 DNS → 找到域名 → 添加解析：

| 记录类型 | 主机记录 | 记录值 |
|---------|---------|-------|
| CNAME | @ | wangzhe099.github.io |
| CNAME | www | wangzhe099.github.io |

#### 3. GitHub Pages 设置

1. 访问：https://github.com/wangzhe099/wangzhe-website/settings/pages
2. Source 选择：GitHub Actions
3. Custom domain 输入：wangzhe099.xyz
4. 点击 Save，等待 DNS 检查通过

#### 4. 部署流程

```bash
# 1. 添加更改的文件
git add src/views/Writing.vue public/images/

# 2. 提交
git commit -m "update writing page"

# 3. 推送（自动触发部署）
git push origin main

# 如果提示需要身份验证，使用 Personal Access Token
# 创建 Token: https://github.com/settings/tokens
# 权限选择: repo
```

#### 5. 验证部署

1. 访问：https://wangzhe099.xyz
2. 检查：https://github.com/wangzhe099/wangzhe-website/actions
3. Actions 显示 ✅ Success 即表示部署成功

---

### 方式二：手动构建 + GitHub 部署

如果 GitHub Actions 不可用：

#### 1. 本地构建

```bash
# 安装依赖
npm install

# 构建项目
npm run build
```

#### 2. 推送到 GitHub

```bash
git add .
git commit -m "update"
git push origin main
```

---

### 方式三：部署到阿里云服务器（备选）

如果需要部署到自己的服务器：

#### 1. 本地构建

```bash
npm install
npm run build
```

#### 2. 上传到服务器

```bash
scp -i "E:\分享专用\其它\aliyun_key.pem" -o StrictHostKeyChecking=no -r dist/* root@47.108.191.241:/var/www/html/
```

#### 3. 重启 Nginx

```bash
ssh -i "E:\分享专用\其它\aliyun_key.pem" root@47.108.191.241 "systemctl restart nginx"
```

#### 4. 访问验证

浏览器访问：http://47.108.191.241

---

## 当前状态与下一步

### 已完成
- ✅ Vue3 项目代码已更新（Writing.vue）
- ✅ 图片资源已准备（public/images/）
- ✅ 代码已提交到 Git
- ❌ 推送到 GitHub 失败（仓库未找到或权限问题）

### 待完成
1. **解决 Git 推送问题**
   - 检查 GitHub 仓库是否存在
   - 确认仓库名称：wangzhe099/wangzhe-website
   - 验证权限和 Token

2. **推送到 GitHub**
   ```bash
   git push origin main
   ```

3. **等待 GitHub Actions 自动部署**
   - 访问 Actions 页面查看部署状态
   - 等待 1-2 分钟完成构建

4. **验证部署**
   - 访问：https://wangzhe099.xyz
   - 清除浏览器缓存（Ctrl + F5）
   - 检查短文写作页面

---

## 故障排查

### Git 推送失败

**错误：** `repository not found`

**解决：**
1. 确认仓库地址正确
2. 检查是否有访问权限
3. 使用 Personal Access Token 而不是密码

### GitHub Actions 部署失败

**解决：**
1. 访问 Actions 页面查看错误日志
2. 检查 `package.json` 中的 scripts 是否正确
3. 确认 `.github/workflows/deploy.yml` 文件存在

### 网站无法访问

**解决：**
1. 检查 DNS 解析是否生效
2. 等待 GitHub Pages 部署完成
3. 清除浏览器缓存（Ctrl + F5）
4. 检查 CNAME 文件配置

---

## 推荐操作

**使用 GitHub Pages 自动部署**（最快、最简单）：

1. 检查 GitHub 仓库是否存在
2. 如果不存在，创建仓库：https://github.com/new
3. 确保 `public/CNAME` 文件存在，内容为 `wangzhe099.xyz`
4. 推送代码：`git push origin main`
5. 访问 https://github.com/wangzhe099/wangzhe-website/actions 查看部署状态
6. 等待部署完成，访问 https://wangzhe099.xyz

---

## 总结

**昨天能成功的原因：**
- 使用 GitHub Pages 自动部署
- GitHub Actions 提供了完整的 Node.js 环境
- 推送代码后自动触发构建和部署

**今天遇到的问题：**
- 混淆了部署目标（GitHub Pages vs 阿里云服务器）
- 缺少 Node.js 环境
- 没有遵循之前的自动化部署流程

**正确做法：**
- 继续使用 GitHub Pages 部署
- 保持 GitHub Actions 工作流配置
- 通过 `git push` 触发自动部署
- 无需手动安装 Node.js 或构建
