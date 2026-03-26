# 推送到 GitHub 指南

## 当前状态

✅ Git 仓库已初始化
✅ 所有文件已提交到本地仓库
✅ 远程仓库已配置
❌ 推送到 GitHub 失败（网络连接问题）

## 手动推送步骤

由于网络连接问题，请按以下步骤手动推送：

### 1. 打开 PowerShell 或 CMD

```powershell
cd c:/Users/Lenovo/CodeBuddy/Claw
```

### 2. 检查当前状态

```powershell
git status
git log --oneline
```

### 3. 推送到 GitHub

```powershell
git push -u origin main
```

如果提示输入用户名和密码：
- **Username**: wangzhe099
- **Password**: 你的 GitHub Personal Access Token（不是密码）

## 获取 GitHub Personal Access Token

如果还没有，需要创建：

1. 访问 https://github.com/settings/tokens
2. 点击 "Generate new token (classic)"
3. 选择权限：
   - ✅ repo (完整仓库访问权限)
4. 点击 "Generate token"
5. 复制生成的 token（只显示一次）

## 如果推送成功

你会看到类似输出：

```
Enumerating objects: 9, done.
Counting objects: 100% (9/9), done.
Delta compression using up to 8 threads
Compressing objects: 100% (8/8), done.
Writing objects: 100% (9/9), 5.23 KiB | 5.23 MiB/s, done.
Total 9 (delta 1), reused 0 (delta 0), pack-reused 0
To https://github.com/wangzhe099/wangzhe-website.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
```

## 访问你的仓库

推送成功后访问：
https://github.com/wangzhe099/wangzhe-website

## 故障排查

### 问题 1: Connection timeout

**解决方案**：
- 检查网络连接
- 尝试使用 VPN
- 检查防火墙设置

### 问题 2: Permission denied

**解决方案**：
- 确认仓库名称正确
- 使用 Personal Access Token 而不是密码
- 检查账号权限

### 问题 3: 仓库不存在

**解决方案**：
- 首先在 GitHub 创建仓库
- 访问 https://github.com/new
- 仓库名：wangzhe-website

## 下次推送代码

更新代码后，只需：

```powershell
git add .
git commit -m "your commit message"
git push
```

## 常用 Git 命令

```powershell
# 查看状态
git status

# 查看提交历史
git log --oneline

# 查看远程仓库
git remote -v

# 拉取最新代码
git pull

# 查看分支
git branch -a
```
