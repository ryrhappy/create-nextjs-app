# Installation Guide

## Quick Install

### Option 1: One-line Install (macOS/Linux)

```bash
curl -sSL https://raw.githubusercontent.com/ryrhappy/create-nextjs-app/main/install.sh | bash
```

### Option 2: Manual Install

```bash
# Create skills directory
mkdir -p ~/.claude/skills/create-nextjs-app

# Download skill file
curl -o ~/.claude/skills/create-nextjs-app/SKILL.md \
  https://raw.githubusercontent.com/ryrhappy/create-nextjs-app/main/src/SKILL.md

# Optional: Download config
curl -o ~/.claude/skills/create-nextjs-app/config.json \
  https://raw.githubusercontent.com/ryrhappy/create-nextjs-app/main/src/config.json
```

### Option 3: Git Clone

```bash
cd ~/.claude/skills
git clone https://github.com/ryrhappy/create-nextjs-app.git
```

## After Installation

1. **Restart Claude Code** - Close and reopen the application

2. **Verify Installation** - The skill should appear in your skills list

3. **Start Using** - Type in Claude Code:
   ```
   /create-nextjs-app
   ```
   Or simply say:
   ```
   I want to create a Next.js app
   ```

## Uninstall

To remove this skill:

```bash
rm -rf ~/.claude/skills/create-nextjs-app
```

Then restart Claude Code.

## Troubleshooting

### Skill not appearing?

1. Check file location: `~/.claude/skills/create-nextjs-app/SKILL.md`
2. Restart Claude Code
3. Verify file name is `SKILL.md` (uppercase)

### Installation fails?

1. Check internet connection
2. Try manual installation
3. Check [Issues](https://github.com/ryrhappy/create-nextjs-app/issues)

## Need Help?

- 📖 [Full Documentation](README.md)
- 💬 [Discussions](https://github.com/ryrhappy/create-nextjs-app/discussions)
- 🐛 [Report Issues](https://github.com/ryrhappy/create-nextjs-app/issues)
