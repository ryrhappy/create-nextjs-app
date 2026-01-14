# 贡献指南

感谢你有兴趣为 create-nextjs-app 技能做出贡献！

## 🤝 如何贡献

### 报告问题

如果你发现了 bug 或有功能建议：

1. 在 [Issues](https://github.com/ryrhappy/create-nextjs-app/issues) 中搜索是否已存在类似问题
2. 如果没有，创建一个新的 Issue，包含：
   - 清晰的标题
   - 详细的问题描述
   - 复现步骤
   - 预期行为 vs 实际行为
   - 截图（如适用）
   - 你的环境信息（操作系统、Claude Code 版本等）

### 提交代码

1. **Fork 仓库**

   点击右上角的 Fork 按钮

2. **克隆到本地**

   ```bash
   git clone https://github.com/你的用户名/create-nextjs-app.git
   cd create-nextjs-app
   ```

3. **创建分支**

   ```bash
   git checkout -b feature/你的特性名称
   # 或
   git checkout -b fix/修复的问题
   ```

4. **进行更改**

   - 确保 SKILL.md 格式正确
   - 测试你的更改
   - 更新相关文档

5. **提交更改**

   ```bash
   git add .
   git commit -m "feat: 添加某功能"
   ```

   提交信息格式：
   - `feat:` 新功能
   - `fix:` Bug 修复
   - `docs:` 文档更新
   - `style:` 代码格式调整
   - `refactor:` 代码重构
   - `test:` 测试相关
   - `chore:` 构建/工具链相关

6. **推送到 GitHub**

   ```bash
   git push origin feature/你的特性名称
   ```

7. **创建 Pull Request**

   - 访问原仓库
   - 点击 "New Pull Request"
   - 填写 PR 描述模板
   - 等待审核

## 📝 开发指南

### 技能文件结构

```
create-nextjs-app/
├── src/
│   ├── SKILL.md      # 技能核心文件（必需）
│   └── config.json   # 配置文件（可选）
├── README.md         # 项目说明
├── LICENSE           # 许可证
└── CONTRIBUTING.md   # 贡献指南
```

### SKILL.md 格式要求

技能文件必须以 YAML frontmatter 开头：

```markdown
---
name: skill-name
description: 技能的简短描述
version: 1.0.0
license: MIT
---

# 技能标题

技能的详细内容...
```

### 代码规范

- **Markdown**: 使用标准 Markdown 语法
- **语言**: 中文文档，英文代码
- **格式化**: 使用 2 空格缩进
- **标题**: 使用 `#` `##` `###` 层级标题
- **列表**: 使用 `-` 作为无序列表
- **代码块**: 指定语言类型，如 \```bash

### 测试你的更改

1. **本地测试**

   ```bash
   # 复制到技能目录
   cp -r create-nextjs-app ~/.claude/skills/

   # 重启 Claude Code
   ```

2. **功能测试**

   - 在 Claude Code 中触发技能
   - 验证所有步骤正常工作
   - 检查生成的项目是否可以运行

3. **文档测试**

   - 按照 README 中的说明操作
   - 确保文档清晰、准确
   - 检查链接是否有效

## 🎯 优先事项

我们欢迎各种贡献，但以下事项优先级更高：

- 🐛 Bug 修复
- ✨ 新功能
- 📚 文档改进
- 🌍 国际化
- ♿ 可访问性改进

## 📜 行为准则

- 尊重所有贡献者
- 欢迎不同观点
- 建设性反馈
- 关注问题本身而非个人

## 🙋 获取帮助

如果你有任何问题：

- 查看 [文档](README.md)
- 搜索 [Issues](https://github.com/ryrhappy/create-nextjs-app/issues)
- 创建新的 Issue 提问
- 通过 GitHub Discussions 讨论

## 📜 许可

通过贡献代码，你同意你的贡献将使用 [MIT 许可证](LICENSE) 进行许可。

---

再次感谢你的贡献！🎉
