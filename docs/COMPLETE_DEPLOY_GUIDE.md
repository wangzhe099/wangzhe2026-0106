# 完整部署指南 - Vue3 项目

## 当前状态

### ✅ 已完成
1. Vue3 项目代码已更新
   - `src/views/Writing.vue` - 短文写作页面已更新
   - 图片路径已修正为 `writing-1.jpg.png`
2. 图片资源已准备
   - `public/images/writing-1.jpg.png`
   - `public/images/writing-2.jpg.png`
   - `public/images/writing-3.jpg.png`
3. 代码已提交到 Git
4. GitHub Actions 工作流配置完成
5. public/CNAME 文件配置正确（域名：wangzhe099.xyz）

### ⏳ 待完成
推送代码到 GitHub，触发自动部署

---

## 完整部署步骤

### 第一步：准备 GitHub Personal Access Token

**为什么要 Token？**
- GitHub 已不再支持密码认证
- 需要使用 Personal Access Token 进行身份验证

**创建步骤：**

1. 访问：https://github.com/settings/tokens
2. 点击 "Generate new token (classic)"
3. 配置 Token：
   - Note: `wangzhe-website deployment`
   - Expiration: 选择一个过期时间（建议 90 days）
   - 勾选权限：**repo** (完整仓库访问权限)
4. 点击 "Generate token"
5. **重要**：复制生成的 Token（只显示一次，妥善保管）

**Token 权限说明：**
- `repo`：包括：
  - repo:status
  - repo_deployment
  - public_repo
  - repo:invite
  - security_events

---

### 第二步：推送到 GitHub

**方式一：使用 PowerShell 脚本（推荐）**

1. 双击运行：`push_to_github.ps1`
2. 按照提示操作
3. 当提示输入 Username 和 Password 时：
   - Username: `wangzhe099`
   - Password: 粘贴刚才创建的 Token

**方式二：使用批处理脚本**

1. 双击运行：`push_and_deploy.bat`
2. 按照提示操作
3. 当提示需要身份验证时，输入 Token

**方式三：手动命令**

打开 PowerShell，执行：

```powershell
cd c:\Users\Lenovo\CodeBuddy\Claw
git push origin main
```

当提示输入用户名和密码时：
```
Username: wangzhe099
Password: [粘贴你的 Token]
```

**预期输出：**

```
Enumerating objects: 10, done.
Counting objects: 100% (10/10), done.
Delta compression using up to 8 threads
Compressing objects: 100% (9/9), done.
Writing objects: 100% (9/9), 1.23 KiB | 1.23 MiB/s, done.
Total 9 (delta 2), reused 0 (delta 0), pack-reused 0
To https://github.com/wangzhe099/wangzhe-website.git
   a1b2c3d..e4f5g6h  main -> main
```

---

### 第三步：查看 GitHub Actions 部署状态

1. 访问：https://github.com/wangzhe099/wangzhe-website/actions
2. 查看最新的 workflow
3. 状态应该是：✅ Success（绿色对勾）
4. 整个流程约需 1-2 分钟

**工作流步骤：**
- ✅ Checkout - 检出代码
- ✅ Setup Node.js - 设置 Node.js 20 环境
- ✅ Install dependencies - 安装依赖
- ✅ Clean dist - 清理旧构建
- ✅ Build - 构建项目
- ✅ Copy public files - 复制 CNAME 等文件
- ✅ Upload artifact - 上传构建产物
- ✅ Deploy to GitHub Pages - 部署到 GitHub Pages

如果任何步骤失败，点击该步骤查看详细日志。

---

### 第四步：验证部署

**1. 检查 GitHub Pages 设置**

访问：https://github.com/wangzhe099/wangzhe-website/settings/pages

确认：
- Source: **GitHub Actions**
- Custom domain: **wangzhe099.xyz**
- DNS 检查：✅ 通过（绿色对勾）
- HTTPS：✅ 已启用（可能需要等待几分钟）

**2. 访问网站**

浏览器打开：
- https://wangzhe099.xyz
- http://wangzhe099.xyz

**3. 验证更新**

- 导航到"短文写作"页面
- 检查是否显示新的布局
- 检查图片是否正常加载
- 检查两个按钮链接是否正确

**4. 清除浏览器缓存**

如果看到旧版本，清除缓存：
- Windows: `Ctrl + Shift + R`
- Mac: `Cmd + Shift + R`

---

## 故障排查

### 问题 1：推送失败 - Repository not found

**原因：**
- 仓库不存在
- 没有访问权限
- 仓库名称错误

**解决：**
1. 访问：https://github.com/wangzhe099/wangzhe-website
2. 如果不存在，创建仓库：
   - 访问：https://github.com/new
   - Repository name: `wangzhe-website`
   - 选择 Public
   - 点击 "Create repository"

### 问题 2：推送失败 - Authentication failed

**原因：**
- Token 错误或过期
- Token 权限不足

**解决：**
1. 重新创建 Token
2. 确保勾选 `repo` 权限
3. 使用新的 Token 进行推送

### 问题 3：GitHub Actions 构建失败

**原因：**
- package.json 中的 scripts 配置错误
- 依赖安装失败
- TypeScript 编译错误

**解决：**
1. 访问 Actions 页面查看详细日志
2. 检查失败步骤的错误信息
3. 修复错误后重新推送

### 问题 4：网站无法访问

**原因：**
- DNS 解析未生效
- GitHub Pages 未部署成功
- CNAME 配置错误

**解决：**
1. 等待 DNS 传播（5-10 分钟）
2. 检查 GitHub Pages 设置
3. 确认 public/CNAME 文件存在且正确
4. 清除浏览器缓存

### 问题 5：图片不显示

**原因：**
- 图片路径错误
- 图片文件未正确提交
- 文件名大小写问题

**解决：**
1. 检查 `src/views/Writing.vue` 中的图片路径
2. 确认图片文件在 `public/images/` 目录
3. 确保文件名一致（区分大小写）

---

## 验证部署成功的标志

### 1. Git 推送成功
```
git push origin main
# 显示：main -> main
```

### 2. GitHub Actions 状态
- Actions 页面显示：✅ Success
- 所有步骤都完成
- 没有红色错误标记

### 3. GitHub Pages 状态
- Settings → Pages 显示：
  - Source: GitHub Actions
  - Custom domain: wangzhe099.xyz
  - DNS: ✅ 通过
  - HTTPS: ✅ 已启用

### 4. 网站可访问
- https://wangzhe099.xyz 能正常打开
- 页面内容正常显示
- "短文写作"页面显示新布局
- 图片正常加载

---

## 后续更新流程

更新网站只需三步：

```bash
# 1. 修改代码后，添加更改
git add .

# 2. 提交更改
git commit -m "your commit message"

# 3. 推送到 GitHub（自动触发部署）
git push origin main
```

**示例：**

```bash
# 更新某个页面后
git add src/views/Writing.vue
git commit -m "update writing page layout"
git push origin main
```

推送后：
1. GitHub Actions 自动构建和部署（1-2 分钟）
2. 访问 https://github.com/wangzhe099/wangzhe-website/actions 查看状态
3. 部署完成后，访问网站验证

---

## 常用命令

```bash
# 查看状态
git status

# 查看提交历史
git log --oneline

# 查看远程仓库
git remote -v

# 拉取最新代码
git pull origin main

# 查看分支
git branch -a

# 如果本地落后于远程
git pull --rebase origin main
git push origin main

# 撤销最后的提交
git reset --soft HEAD~1
```

---

## 项目信息

- **GitHub 仓库**: https://github.com/wangzhe099/wangzhe-website
- **网站域名**: https://wangzhe099.xyz
- **Actions 状态**: https://github.com/wangzhe099/wangzhe-website/actions
- **Pages 设置**: https://github.com/wangzhe099/wangzhe-website/settings/pages

---

## 快速参考

### 一键部署命令
```bash
cd c:\Users\Lenovo\CodeBuddy\Claw
git push origin main
```

### 查看部署状态
```
https://github.com/wangzhe099/wangzhe-website/actions
```

### 访问网站
```
https://wangzhe099.xyz
```

### 清除浏览器缓存
- Windows: `Ctrl + Shift + R`
- Mac: `Cmd + Shift + R`

---

## 总结

**部署流程（昨天的方法）：**

1. ✅ 修改代码
2. ✅ 添加到 Git：`git add .`
3. ✅ 提交：`git commit -m "message"`
4. ⏳ 推送：`git push origin main`
5. ⏳ 等待 GitHub Actions 自动构建（1-2 分钟）
6. ⏳ 验证部署：访问网站

**关键点：**

- ✅ 使用 GitHub Pages 自动部署
- ✅ GitHub Actions 提供完整的 Node.js 环境
- ✅ 推送代码后自动触发构建
- ✅ 无需手动安装 Node.js 或构建
- ✅ 完全免费，包含 HTTPS

**现在你需要做的是：**

1. 创建 GitHub Personal Access Token
2. 运行推送脚本或手动执行 `git push origin main`
3. 等待 GitHub Actions 部署完成
4. 访问 https://wangzhe099.xyz 查看更新

就这么简单！🚀
