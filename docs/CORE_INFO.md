# 王者IP项目 - 核心信息

## 项目信息（必须记住）

- **项目路径**: `c:\Users\Lenovo\CodeBuddy\Claw`
- **GitHub 仓库**: `wangzhe099/wangzheip`
- **仓库地址**: `https://github.com/wangzhe099/wangzheip.git`
- **域名**: `wangzhe099.xyz`
- **网站地址**: `https://wangzhe099.xyz`

## 技术栈

- Vue 3.5.13
- Vite 6.x
- Element Plus
- TypeScript
- Vue Router (hash 模式)

## 关键配置

- **Vite**: `base: './'` (相对路径)
- **Router**: `createWebHashHistory()` (hash 模式)
- **CNAME**: `wangzhe099.xyz` (在 public/ 目录)

## 部署流程（3步）

```bash
# 1. 添加更改
git add .

# 2. 提交
git commit -m "your message"

# 3. 推送（自动触发部署）
git push origin main
```

**重要**：
- 无需手动运行 `npm run build`
- GitHub Actions 会自动构建和部署
- 部署时间：1-2 分钟
- 访问 Actions 状态：https://github.com/wangzhe099/wangzheip/actions

## 验证部署

1. 访问 https://github.com/wangzhe099/wangzheip/actions
2. 等待所有步骤显示 ✅ Success
3. 访问 https://wangzhe099.xyz
4. 清除浏览器缓存（Ctrl + F5）

## 项目结构

```
Claw/
├── public/              # 静态资源
│   ├── images/         # 图片文件
│   ├── CNAME          # 域名配置
│   └── vite.svg
├── src/               # 源代码
│   ├── components/    # 组件
│   ├── views/         # 页面
│   ├── router/        # 路由
│   ├── App.vue
│   └── main.ts
├── docs/              # 文档
├── wangyeban/         # 旧项目（Flask后端，忽略）
├── package.json
├── vite.config.ts
└── tsconfig.json
```

## 常用命令

```bash
# 查看状态
git status

# 查看提交历史
git log --oneline

# 查看远程仓库
git remote -v

# 拉取最新
git pull origin main

# 如果推送失败
git pull --rebase origin main
git push origin main
```

## 快速参考

| 项目 | 信息 |
|------|------|
| 仓库 | https://github.com/wangzhe099/wangzheip |
| Actions | https://github.com/wangzhe099/wangzheip/actions |
| 网站 | https://wangzhe099.xyz |
| Pages | https://github.com/wangzhe099/wangzheip/settings/pages |

## 注意事项

1. **不要混淆项目**
   - 新版 Vue3：`c:\Users\Lenovo\CodeBuddy\Claw`（根目录）
   - 旧版 Flask：`wangyeban/`（子目录，已废弃）

2. **GitHub 仓库**
   - ✅ 正确：`wangzhe099/wangzheip`
   - ❌ 错误：`wangzhe-website`

3. **部署方式**
   - ✅ 正确：推送到 GitHub，Actions 自动部署
   - ❌ 错误：手动构建 + SCP 上传到服务器

4. **域名**
   - 通过 CNAME 配置
   - GitHub Pages 自动 HTTPS
   - 无需服务器配置

## 修改页面示例

```bash
# 1. 修改某个页面
# 编辑 src/views/Writing.vue

# 2. 添加更改
git add src/views/Writing.vue

# 3. 提交
git commit -m "update writing page"

# 4. 推送
git push origin main

# 5. 等待 1-2 分钟
# 6. 访问 https://wangzhe099.xyz 查看
```

## 故障排查

### 网站仍显示旧版本
- 等待 GitHub Actions 部署完成
- 清除浏览器缓存（Ctrl + F5）
- 检查 Actions 状态

### Actions 部署失败
- 访问 Actions 页面查看错误日志
- 检查代码语法
- 修复后重新推送

### 图片不显示
- 确认图片在 `public/images/` 目录
- 检查图片路径
- 清除浏览器缓存

## 总结

**核心流程**：修改代码 → git add → git commit → git push → 等待 1-2 分钟 → 访问网站

**核心信息**：
- 仓库：`wangzhe099/wangzheip`
- 路径：`c:\Users\Lenovo\CodeBuddy\Claw`
- 域名：`wangzhe099.xyz`

**重要原则**：
- ✅ 使用 GitHub Actions 自动部署
- ✅ 所有文件放在 Claw 根目录
- ✅ 文档放在 docs/ 目录
- ❌ 不要手动构建
- ❌ 不要使用服务器部署
- ❌ 不要混淆项目和仓库

---

**记住这个就够了！**
