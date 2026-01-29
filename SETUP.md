# Setup Guide: Custom Superpowers Marketplace

## Overview

This guide will help you add `maxoreric/superpowers` as an **additional plugin** alongside the official `obra/superpowers`. Both versions can coexist and be enabled simultaneously.

## Prerequisites

- Claude Code installed and working
- GitHub account with access to `maxoreric/superpowers-marketplace` and `maxoreric/superpowers`

## Step-by-Step Setup

### 1. Create the Marketplace Repository on GitHub

1. Go to GitHub and create a new repository: `maxoreric/superpowers-marketplace`
2. Clone this repository:
   ```bash
   git clone https://github.com/maxoreric/superpowers-marketplace.git
   cd superpowers-marketplace
   ```

3. Copy the marketplace structure:
   ```bash
   # Copy the files from the scratchpad
   cp -r /private/tmp/claude-501/-Users-haizhang-superpower/fb832c5d-1eae-4f47-885f-b64c8df791f2/scratchpad/maxoreric-marketplace/* .
   ```

4. Commit and push:
   ```bash
   git add .
   git commit -m "Initial marketplace configuration"
   git push origin main
   ```

### 2. Add the Marketplace to Claude Code

```bash
# In any Claude Code session, run:
/plugin marketplace add maxoreric/superpowers-marketplace
```

This will:
- Clone the marketplace repository to `~/.claude/plugins/marketplaces/maxoreric-marketplace`
- Register it in `~/.claude/plugins/known_marketplaces.json`

### 3. Update Settings

Edit `~/.claude/settings.json` to enable **both** versions:

```json
{
  "enabledPlugins": {
    "huggingface-skills@claude-plugins-official": false,
    "superpowers@superpowers-marketplace": true,
    "maxoreric-superpowers@maxoreric-marketplace": true
  },
  "model": "sonnet"
}
```

**Note:** The plugin is named `maxoreric-superpowers` (not just `superpowers`) to avoid conflicts with the official version.

### 4. Install the Plugin

```bash
/plugin install maxoreric-superpowers@maxoreric-marketplace
```

This will:
- Clone `maxoreric/superpowers` to `~/.claude/plugins/cache/maxoreric-marketplace/maxoreric-superpowers/4.1.1`
- Register it in `~/.claude/plugins/installed_plugins.json`

### 5. Verify Installation

```bash
# List marketplaces
/plugin marketplace list

# List installed plugins
/plugin list

# Start a new session and check if skills are available
claude
```

In the new session, you should see skills from **both** plugins:
- Official: `superpowers:brainstorming`, `superpowers:test-driven-development`
- Custom: `maxoreric-superpowers:brainstorming`, `maxoreric-superpowers:test-driven-development`

## Verification Checklist

- [ ] Marketplace repository exists on GitHub
- [ ] Marketplace added to Claude Code (`/plugin marketplace list`)
- [ ] Plugin installed (`/plugin list`)
- [ ] Settings updated with correct enabled plugin
- [ ] Skills available in new Claude Code session
- [ ] Git commit SHA in installed_plugins.json matches `maxoreric/superpowers`

## Troubleshooting

### Skills not showing up

1. Check settings are correct:
   ```bash
   cat ~/.claude/settings.json
   ```

2. Verify plugin is installed:
   ```bash
   cat ~/.claude/plugins/installed_plugins.json | grep maxoreric
   ```

3. Restart Claude Code completely

### Wrong version being used

Check the git commit SHA:
```bash
cat ~/.claude/plugins/installed_plugins.json | jq '.plugins."superpowers@maxoreric-marketplace"'
```

Compare with your fork:
```bash
cd /path/to/maxoreric/superpowers
git rev-parse HEAD
```

### Update not working

```bash
# Force update marketplace
/plugin marketplace update maxoreric-marketplace

# Force update plugin
/plugin update superpowers@maxoreric-marketplace
```

## Alternative: Local Development (Quick Testing)

For rapid iteration without the marketplace:

```bash
# Start Claude Code with your local fork
claude --plugin-dir /Users/haizhang/superpower
```

This is useful for:
- Testing changes before pushing to GitHub
- Development and debugging
- Quick experiments

**Note:** This bypasses the marketplace system entirely.

## Maintenance

### Updating Your Fork

```bash
cd /path/to/maxoreric/superpowers
git pull origin main
# Make your changes
git commit -am "Your changes"
git push origin main
```

### Updating in Claude Code

```bash
/plugin marketplace update maxoreric-marketplace
/plugin update superpowers@maxoreric-marketplace
```

### Version Management

When releasing a new version:

1. Update version in your plugin's `.claude-plugin/plugin.json`
2. Update version in marketplace's `.claude-plugin/marketplace.json`
3. Commit and push both repositories
4. Users can update with `/plugin update`

## Migration Path

If you need to switch back to official version:

```bash
# Edit settings.json
{
  "enabledPlugins": {
    "superpowers@superpowers-marketplace": true,
    "superpowers@maxoreric-marketplace": false
  }
}
```

## Next Steps

After setup:
1. Test all skills work correctly
2. Verify SessionStart hook loads
3. Check that custom modifications are active
4. Share setup instructions with team if needed
