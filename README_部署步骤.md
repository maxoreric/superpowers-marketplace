# Marketplace 仓库部署步骤

## 📁 当前位置
```
/Users/haizhang/tmp/superpowers-marketplace-setup/
```

所有文件已准备就绪！

## 🚀 部署步骤

### 方法 A：使用快速部署脚本（推荐）

1. **在 GitHub 上创建仓库**
   - 访问：https://github.com/new
   - 仓库名：`superpowers-marketplace`
   - 所有者：`maxoreric`
   - 设为：Public
   - **不要**勾选 "Initialize this repository with a README"
   - 点击 "Create repository"

2. **运行部署脚本**
   ```bash
   cd ~/tmp/superpowers-marketplace-setup
   ./快速部署.sh
   ```

   脚本会自动：
   - 初始化 Git 仓库
   - 添加远程仓库
   - 提交所有文件
   - 推送到 GitHub

### 方法 B：手动部署

1. **在 GitHub 上创建仓库**（同上）

2. **手动执行命令**
   ```bash
   cd ~/tmp/superpowers-marketplace-setup

   # 初始化 Git
   git init

   # 添加远程仓库
   git remote add origin git@github.com:maxoreric/superpowers-marketplace.git

   # 提交文件
   git add .
   git commit -m "Initial marketplace configuration"

   # 推送
   git branch -M main
   git push -u origin main
   ```

## ✅ 验证

部署成功后：
1. 访问：https://github.com/maxoreric/superpowers-marketplace
2. 确认看到以下文件：
   - `.claude-plugin/marketplace.json` ⭐ 最重要
   - `README.md`
   - `SETUP.md`
   - 其他文档和脚本

## 📋 文件清单

```
superpowers-marketplace/
├── .claude-plugin/
│   └── marketplace.json          ⭐ Marketplace 配置
├── .github/
│   └── workflows/
│       └── update-version.yml    ⭐ GitHub Actions
├── .gitignore
├── README.md
├── SETUP.md
├── COEXISTENCE.md
├── COMPARISON.md
├── verify-setup.sh
├── local-dev-test.sh
└── local-dev-test-dryrun.sh
```

## 🔍 关键文件说明

### marketplace.json
```json
{
  "name": "maxoreric-marketplace",
  "plugins": [{
    "name": "maxoreric-superpowers",
    "source": {
      "repo": "maxoreric/superpowers"
    }
  }]
}
```

这个文件告诉 Claude Code：
- Marketplace 名称是 `maxoreric-marketplace`
- 包含一个插件叫 `maxoreric-superpowers`
- 插件源码在 `maxoreric/superpowers`

## ⏭ 下一步

部署完成后，继续执行：
- **步骤 3**：配置 Claude Code
- **步骤 4**：修改 settings.json
- **步骤 5**：验证安装

详见主部署文档！
