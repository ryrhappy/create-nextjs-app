#!/bin/bash

# create-nextjs-app Skill 安装脚本
# 使用方法: curl -sSL https://raw.githubusercontent.com/ryrhappy/create-nextjs-app/main/install.sh | bash

set -e

echo "🚀 正在安装 create-nextjs-app Claude Code 技能..."
echo ""

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检测 Claude Code 技能目录
SKILLS_DIR="$HOME/.claude/skills"

if [ ! -d "$SKILLS_DIR" ]; then
    echo -e "${YELLOW}⚠️  Claude Code 技能目录不存在: $SKILLS_DIR${NC}"
    echo "请确保已安装 Claude Code"
    exit 1
fi

# 目标目录
TARGET_DIR="$SKILLS_DIR/create-nextjs-app"

# 创建备份（如果已存在）
if [ -d "$TARGET_DIR" ]; then
    echo -e "${YELLOW}📦 检测到已存在的安装，正在备份...${NC}"
    BACKUP_DIR="$TARGET_DIR.backup.$(date +%Y%m%d%H%M%S)"
    mv "$TARGET_DIR" "$BACKUP_DIR"
    echo "已备份到: $BACKUP_DIR"
fi

# 创建目标目录
echo "📁 创建目标目录: $TARGET_DIR"
mkdir -p "$TARGET_DIR"

# 下载文件
echo "⬇️  下载技能文件..."

# 下载 SKILL.md
curl -sSL -o "$TARGET_DIR/SKILL.md" \
    "https://raw.githubusercontent.com/ryrhappy/create-nextjs-app/main/src/SKILL.md"

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ SKILL.md 下载成功${NC}"
else
    echo -e "${YELLOW}⚠️  SKILL.md 下载失败，请检查网络连接${NC}"
    rm -rf "$TARGET_DIR"
    exit 1
fi

# 下载 config.json（可选）
curl -sSL -o "$TARGET_DIR/config.json" \
    "https://raw.githubusercontent.com/ryrhappy/create-nextjs-app/main/src/config.json"

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ config.json 下载成功${NC}"
else
    echo -e "${YELLOW}⚠️  config.json 下载失败（可选文件）${NC}"
fi

# 完成
echo ""
echo -e "${GREEN}🎉 安装完成！${NC}"
echo ""
echo "📝 安装位置: $TARGET_DIR"
echo ""
echo "🔄 下一步："
echo "   1. 重启 Claude Code"
echo "   2. 在 Claude Code 中输入: /create-nextjs-app"
echo "   3. 或说: '我想创建一个 Next.js 应用'"
echo ""
echo "📚 更多信息: https://github.com/ryrhappy/create-nextjs-app"
echo ""
