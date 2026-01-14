# create-nextjs-app Claude Code Skill

<div align="center">

**🚀 快速创建 Next.js 应用的 Claude Code 技能**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Claude Code](https://img.shields.io/badge/Claude_Code-compatible-green.svg)](https://claude.com/claude-code)

一个帮助你快速搭建 Next.js 全栈应用的 Claude Code 技能，预配置 Better Auth 身份验证和 Supabase 数据库。

[功能特性](#-功能特性) • [快速开始](#-快速开始) • [使用文档](#-使用文档) • [配置选项](#-配置选项) • [常见问题](#-常见问题)

</div>

---

## ✨ 功能特性

- 🎯 **一键创建** - 自动创建完整的 Next.js 项目结构
- 🔐 **开箱即用的认证** - 预配置 Better Auth 身份验证系统
- 🗄️ **数据库集成** - Supabase + Drizzle ORM 完整配置
- 📦 **环境变量管理** - 自动生成和配置 .env 文件
- 🐙 **GitHub 集成** - 一键推送到 GitHub 仓库
- 🌍 **出海应用模板** - 专为全球化 SaaS 应用设计

## 📋 前置要求

在安装此技能之前，请确保你已经：

1. ✅ 安装了 [Claude Code](https://claude.com/claude-code)
2. ✅ 拥有 [Supabase](https://supabase.com) 账号和项目
3. ✅ 拥有 [GitHub](https://github.com) 账号
4. ✅ 本地安装了 [Node.js](https://nodejs.org) (v18+)

## 🚀 快速开始

### 方式一：自动安装（推荐）

在 Claude Code 中执行以下命令：

```bash
# 克隆此仓库到你的 skills 目录
cd ~/.claude/skills
git clone https://github.com/ryrhappy/create-nextjs-app.git
```

### 方式二：手动安装

1. **下载技能文件**

```bash
# 创建技能目录
mkdir -p ~/.claude/skills/create-nextjs-app

# 下载 SKILL.md
curl -o ~/.claude/skills/create-nextjs-app/SKILL.md \
  https://raw.githubusercontent.com/ryrhappy/create-nextjs-app/main/src/SKILL.md
```

2. **重启 Claude Code**

关闭并重新启动 Claude Code 以加载新技能。

## 📖 使用文档

### 基础用法

在 Claude Code 中，你可以通过以下方式触发此技能：

```
# 方式 1：直接命令
/create-nextjs-app

# 方式 2：自然语言
我想创建一个 Next.js 应用
帮我搭建一个带认证的 web 项目
我想做一个出海 SaaS 应用
使用模板创建新项目
```

### 交互流程

技能启动后，会引导你完成以下步骤：

```
┌─────────────────────────────────────────────────────────┐
│  🎯 创建你的 Next.js 应用                               │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  请提供以下信息：                                        │
│                                                         │
│  1. 📁 应用名称                                          │
│     示例: article-to-image, my-saas-app                 │
│                                                         │
│  2. 🗄️ Supabase 数据库密码                              │
│     从你的 Supabase 项目设置中获取                       │
│                                                         │
│  3. 🔐 Better Auth 密钥                                 │
│     留空则自动生成                                        │
│                                                         │
│  4. 🐙 GitHub 用户名                                     │
│     用于推送代码到 GitHub                                │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

### 执行步骤

技能会自动执行以下操作：

```mermaid
graph TD
    A[开始] --> B[创建项目目录]
    B --> C[克隆模板]
    C --> D[配置 .env]
    D --> E[安装依赖]
    E --> F[初始化数据库]
    F --> G[推送到 GitHub]
    G --> H[完成!]
```

## ⚙️ 配置选项

### Supabase 配置

你需要提供 Supabase 项目的以下信息：

| 配置项 | 说明 | 获取方式 |
|--------|------|----------|
| **项目引用** | Supabase 项目唯一标识 | 项目设置 -> API -> Project ID |
| **数据库密码** | 数据库连接密码 | 项目设置 -> Database -> Password |
| **区域** | 数据库部署区域 | 默认: `aws-1-ap-southeast-1` |

### Better Auth 配置

| 配置项 | 说明 | 建议 |
|--------|------|------|
| **BETTER_AUTH_SECRET** | 认证密钥 | 32+ 位随机字符串，开发/生产使用不同密钥 |

### GitHub 配置

| 配置项 | 说明 | 示例 |
|--------|------|------|
| **用户名** | GitHub 账号用户名 | `ryrhappy` |
| **仓库名** | 默认使用应用名称 | `article-to-image` |

## 📁 项目结构

创建的项目包含以下结构：

```
your-app/
├── src/
│   ├── app/              # Next.js App Router 页面
│   │   ├── (auth)/       # 认证相关页面
│   │   ├── dashboard/    # 仪表板页面
│   │   └── layout.tsx    # 根布局
│   ├── components/       # React 组件
│   │   └── ui/           # shadcn/ui 组件
│   ├── db/               # 数据库配置
│   │   └── schema/       # Drizzle 数据模型
│   └── lib/              # 工具函数
├── drizzle/              # 数据库迁移文件
├── public/               # 静态资源
├── .env                  # 环境变量
├── package.json          # 项目配置
└── tsconfig.json         # TypeScript 配置
```

## 🔧 常用命令

项目创建后，可以使用以下命令：

```bash
# 开发
npm run dev              # 启动开发服务器

# 构建
npm run build            # 构建生产版本
npm run start            # 启动生产服务器

# 数据库
npm run db:generate      # 生成数据库迁移
npm run db:migrate       # 推送迁移到数据库
npm run db:studio        # 打开 Drizzle Studio

# 代码质量
npm run lint             # 运行 ESLint
```

## 🎨 自定义配置

### 使用自定义模板

如果你想使用不同的 Next.js 模板，可以修改 `config.json`：

```json
{
  "template": {
    "repo": "your-username/your-template",
    "url": "https://github.com/your-username/your-template.git"
  }
}
```

### 修改默认区域

在 `config.json` 中修改 Supabase 区域：

```json
{
  "supabase": {
    "region": "aws-0-us-east-1"  // 美国东部
  }
}
```

## ❓ 常见问题

### Q: 数据库迁移卡住不动？

**A:** 检查 `.env` 文件中的端口配置：
- `DATABASE_URL` 应使用端口 `6543` 并包含 `?pgbouncer=true`
- `DIRECT_URL` 应使用端口 `5432`

### Q: Git 推送失败？

**A:** 确保：
1. GitHub 仓库已在 https://github.com/new 创建
2. GitHub 凭据已正确配置
3. 尝试使用 SSH 而不是 HTTPS

### Q: 技能没有出现在 Claude Code 中？

**A:** 确保：
1. 文件位于 `~/.claude/skills/create-nextjs-app/SKILL.md`
2. 已重启 Claude Code
3. 文件名必须是 `SKILL.md`（大写）

### Q: 可以在 Windows 上使用吗？

**A:** 可以！技能支持 macOS、Linux 和 Windows。

## 📚 更多资源

- [Better Auth 文档](https://www.better-auth.com)
- [Supabase 文档](https://supabase.com/docs)
- [Drizzle ORM 文档](https://orm.drizzle.team)
- [Next.js 文档](https://nextjs.org/docs)
- [Claude Code 文档](https://claude.com/claude-code)

## 🤝 贡献指南

欢迎贡献！请查看 [CONTRIBUTING.md](CONTRIBUTING.md) 了解详情。

### 贡献方式

1. Fork 此仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🌟 致谢

- [nextjs-better-auth](https://github.com/jabirdev/nextjs-better-auth) - 原始模板
- [Better Auth](https://www.better-auth.com) - 认证解决方案
- [Supabase](https://supabase.com) - 后端即服务
- [shadcn/ui](https://ui.shadcn.com) - UI 组件库

## 📮 联系方式

- 作者: ryrhappy
- GitHub: [@ryrhappy](https://github.com/ryrhappy)
- 项目链接: [https://github.com/ryrhappy/create-nextjs-app](https://github.com/ryrhappy/create-nextjs-app)

---

<div align="center">

**如果这个技能对你有帮助，请给一个 ⭐ Star！**

Made with ❤️ by ryrhappy

</div>
