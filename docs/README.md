# 三横王者个人官网

> 稳、准、狠、长期 · 日更十年，写完退休周游列国

## 项目介绍

这是三横王者的个人 IP 官网，采用 Vue 3 + Vite + Element Plus 技术栈开发。

## 技术栈

- **前端框架**: Vue 3
- **构建工具**: Vite
- **UI 组件**: Element Plus
- **状态管理**: Pinia
- **路由**: Vue Router
- **CSS 框架**: UnoCSS
- **语言**: TypeScript

## 功能特性

- 📝 日更写作展示
- 🤖 AI 落地实战
- 📚 知识库体系
- ⭐ 王者联盟
- 📊 动态日更天数统计
- 🎨 响应式设计

## 项目结构

```
wangyeban/
├── frontend/              # 前端 Vue3 项目
│   ├── src/             # 源代码
│   │   ├── views/       # 页面组件
│   │   ├── components/  # 公共组件
│   │   └── assets/      # 静态资源
│   ├── dist/            # 构建输出
│   └── package.json     # 项目配置
├── deploy_to_aliyun.ps1 # Windows 部署脚本
├── deploy_to_aliyun.sh  # Linux 部署脚本
└── DEPLOYMENT_GUIDE.md  # 部署指南
```

## 快速开始

### 安装依赖

```bash
cd frontend
npm install
```

### 本地开发

```bash
npm run dev
```

访问 http://localhost:3000

### 构建生产版本

```bash
npm run build
```

## 部署

### 自动部署（推荐）

**Windows:**
```powershell
powershell -ExecutionPolicy Bypass -File deploy_to_aliyun.ps1
```

**Linux/Mac:**
```bash
bash deploy_to_aliyun.sh
```

### 手动部署

详细部署步骤请参考 [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)

## 网站地址

- **生产环境**: https://wangzhe099.xyz
- **开发环境**: http://localhost:3000

## 联系方式

- **邮箱**: admin@wangzhe099.xyz
- **星球**: https://t.zsxq.com/xxxxxx

## 许可证

MIT License
