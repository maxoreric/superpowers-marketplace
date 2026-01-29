# 官方版本与自定义版本并存配置

## 核心概念

本方案实现了**官方 superpowers 与自定义 fork 并存**，两个版本可以同时启用，不会产生冲突。

### 命名策略

| 类型 | 官方版本 | 自定义版本 |
|------|---------|-----------|
| **Marketplace** | `superpowers-marketplace` | `maxoreric-marketplace` |
| **插件名** | `superpowers` | `maxoreric-superpowers` |
| **完整标识** | `superpowers@superpowers-marketplace` | `maxoreric-superpowers@maxoreric-marketplace` |
| **技能命名空间** | `superpowers:brainstorming` | `maxoreric-superpowers:brainstorming` |

**关键点：** 插件名不同（`superpowers` vs `maxoreric-superpowers`），因此可以并存。

---

## 配置方式

### 1. 添加自定义 Marketplace

```bash
# 官方的已经有了，只需添加自定义的
/plugin marketplace add maxoreric/superpowers-marketplace
```

### 2. 安装自定义插件

```bash
# 官方插件保持不变
# 只需安装自定义插件
/plugin install maxoreric-superpowers@maxoreric-marketplace
```

### 3. 配置 settings.json

编辑 `~/.claude/settings.json`：

```json
{
  "enabledPlugins": {
    "superpowers@superpowers-marketplace": true,
    "maxoreric-superpowers@maxoreric-marketplace": true
  },
  "model": "sonnet"
}
```

**两个都设置为 `true`**，即可同时启用！

---

## 使用方式

### 技能命名空间

启用两个插件后，技能会有不同的命名空间：

**官方版本技能：**
```bash
/superpowers:brainstorming
/superpowers:test-driven-development
/superpowers:systematic-debugging
```

**自定义版本技能：**
```bash
/maxoreric-superpowers:brainstorming
/maxoreric-superpowers:test-driven-development
/maxoreric-superpowers:systematic-debugging
```

### 查看可用技能

在 Claude Code 会话中：
```bash
# 查看所有技能（会显示两个版本的技能）
/help

# 或者查看系统提示中的技能列表
```

---

## 文件结构

### Marketplace 仓库结构

**`maxoreric/superpowers-marketplace`** (新建)
```
.claude-plugin/
  └── marketplace.json    # 指向 maxoreric-superpowers
README.md
SETUP.md
```

**marketplace.json 内容：**
```json
{
  "name": "maxoreric-marketplace",
  "plugins": [
    {
      "name": "maxoreric-superpowers",  // ← 注意名字不同
      "source": {
        "source": "github",
        "repo": "maxoreric/superpowers"
      },
      "version": "4.1.1"
    }
  ]
}
```

### 插件仓库结构

**`maxoreric/superpowers`** (你的 fork)
```
.claude-plugin/
  └── plugin.json     # name: "maxoreric-superpowers"
skills/
  └── ... (16 个技能)
hooks/
  └── hooks.json
```

**plugin.json 内容：**
```json
{
  "name": "maxoreric-superpowers",  // ← 必须和 marketplace.json 一致
  "version": "4.1.1",
  "description": "Custom fork of superpowers...",
  "repository": "https://github.com/maxoreric/superpowers"
}
```

---

## 本地安装路径

### Marketplaces

```
~/.claude/plugins/marketplaces/
├── superpowers-marketplace/        # 官方
│   └── .claude-plugin/
│       └── marketplace.json
└── maxoreric-marketplace/          # 自定义
    └── .claude-plugin/
        └── marketplace.json
```

### 已安装插件

```
~/.claude/plugins/cache/
├── superpowers-marketplace/
│   └── superpowers/               # 官方插件
│       └── 4.1.1/
└── maxoreric-marketplace/
    └── maxoreric-superpowers/     # 自定义插件
        └── 4.1.1/
```

---

## 更新流程

### 更新自定义版本

```bash
# 更新 marketplace
/plugin marketplace update maxoreric-marketplace

# 更新插件
/plugin update maxoreric-superpowers@maxoreric-marketplace
```

### 更新官方版本

```bash
# 官方的更新方式不变
/plugin marketplace update superpowers-marketplace
/plugin update superpowers@superpowers-marketplace
```

---

## 验证配置

### 1. 检查 known_marketplaces.json

```bash
cat ~/.claude/plugins/known_marketplaces.json
```

应该包含：
```json
{
  "superpowers-marketplace": { ... },
  "maxoreric-marketplace": { ... }
}
```

### 2. 检查 installed_plugins.json

```bash
cat ~/.claude/plugins/installed_plugins.json
```

应该包含：
```json
{
  "plugins": {
    "superpowers@superpowers-marketplace": [ ... ],
    "maxoreric-superpowers@maxoreric-marketplace": [ ... ]
  }
}
```

### 3. 检查 settings.json

```bash
cat ~/.claude/settings.json
```

应该看到：
```json
{
  "enabledPlugins": {
    "superpowers@superpowers-marketplace": true,
    "maxoreric-superpowers@maxoreric-marketplace": true
  }
}
```

### 4. 运行验证脚本

```bash
./verify-setup.sh
```

---

## 常见问题

### Q: 两个版本会冲突吗？

**A:** 不会。因为插件名不同：
- 官方：`superpowers`
- 自定义：`maxoreric-superpowers`

技能命名空间也不同，完全隔离。

### Q: 可以只启用自定义版本吗？

**A:** 可以。在 settings.json 中：
```json
{
  "enabledPlugins": {
    "superpowers@superpowers-marketplace": false,
    "maxoreric-superpowers@maxoreric-marketplace": true
  }
}
```

### Q: 如何知道使用的是哪个版本的技能？

**A:** 看技能名称的命名空间：
- `/superpowers:xxx` → 官方版本
- `/maxoreric-superpowers:xxx` → 自定义版本

### Q: SessionStart hook 会执行两次吗？

**A:** 如果两个插件都定义了 SessionStart hook，会执行两次。可以在自定义版本中禁用或修改 hook 配置。

### Q: 本地开发时如何测试？

**A:** 使用 `--plugin-dir` 标志：
```bash
claude --plugin-dir /Users/haizhang/superpower
```

这会**临时替换所有插件**，只加载本地版本，适合开发测试。

---

## 迁移路径

### 从"替换"模式迁移到"并存"模式

如果之前配置的是替换官方版本（插件名都叫 `superpowers`），需要：

1. **修改本地 fork 的 plugin.json**
   ```json
   {
     "name": "maxoreric-superpowers"  // 改成新名字
   }
   ```

2. **修改 marketplace.json**
   ```json
   {
     "plugins": [{
       "name": "maxoreric-superpowers"  // 改成新名字
     }]
   }
   ```

3. **重新安装**
   ```bash
   /plugin uninstall superpowers@maxoreric-marketplace
   /plugin marketplace update maxoreric-marketplace
   /plugin install maxoreric-superpowers@maxoreric-marketplace
   ```

4. **更新 settings.json**
   ```json
   {
     "enabledPlugins": {
       "superpowers@superpowers-marketplace": true,
       "maxoreric-superpowers@maxoreric-marketplace": true
     }
   }
   ```

---

## 优势

✅ **官方版本继续可用** - 不影响现有工作流
✅ **自定义版本独立** - 可以自由修改实验
✅ **并行开发** - 同时使用两个版本的优势
✅ **清晰隔离** - 命名空间不同，不会混淆
✅ **易于切换** - 通过 settings.json 控制启用

---

## 下一步

1. ✅ 已修改本地 `/Users/haizhang/superpower/.claude-plugin/plugin.json`
2. ✅ 已修改 marketplace.json
3. ✅ 已更新所有文档
4. ⏭ 提交更改到 Git
5. ⏭ 推送到 `maxoreric/superpowers`
6. ⏭ 创建 `maxoreric/superpowers-marketplace` 仓库
7. ⏭ 按照 SETUP.md 完成配置
