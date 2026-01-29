#!/bin/bash

echo "=========================================="
echo "Marketplace 仓库快速部署脚本"
echo "=========================================="
echo ""

# 检查是否在正确的目录
if [ ! -f ".claude-plugin/marketplace.json" ]; then
    echo "❌ 错误：请在 marketplace 仓库目录中运行此脚本"
    exit 1
fi

echo "📋 步骤 1: 初始化 Git 仓库"
if [ -d ".git" ]; then
    echo "   ✓ Git 仓库已存在"
else
    git init
    echo "   ✓ Git 仓库已初始化"
fi
echo ""

echo "📋 步骤 2: 添加远程仓库"
REMOTE_URL="git@github.com:maxoreric/superpowers-marketplace.git"
if git remote | grep -q "origin"; then
    echo "   ℹ 远程仓库已存在，更新 URL"
    git remote set-url origin "$REMOTE_URL"
else
    git remote add origin "$REMOTE_URL"
fi
echo "   ✓ 远程仓库: $REMOTE_URL"
echo ""

echo "📋 步骤 3: 提交所有文件"
git add .
git commit -m "Initial marketplace configuration for maxoreric-superpowers

- Configure marketplace for custom superpowers fork
- Plugin name: maxoreric-superpowers
- Can coexist with official superpowers plugin
- Includes setup documentation and verification scripts"
echo "   ✓ 文件已提交"
echo ""

echo "📋 步骤 4: 推送到 GitHub"
echo "   准备推送到: $REMOTE_URL"
echo ""
read -p "   确认推送？(y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git branch -M main
    git push -u origin main
    echo "   ✓ 推送成功！"
    echo ""
    echo "=========================================="
    echo "✅ Marketplace 仓库部署完成！"
    echo "=========================================="
    echo ""
    echo "下一步："
    echo "1. 访问: https://github.com/maxoreric/superpowers-marketplace"
    echo "2. 确认文件已上传"
    echo "3. 继续执行步骤 3（配置 Claude Code）"
else
    echo "   ⏸ 已取消推送"
    echo ""
    echo "手动推送命令："
    echo "   git branch -M main"
    echo "   git push -u origin main"
fi
