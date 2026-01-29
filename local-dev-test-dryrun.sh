#!/bin/bash

# Quick local development testing script (DRY RUN MODE)
# Use this to test validation without actually launching Claude Code

SUPERPOWER_DIR="/Users/haizhang/superpower"

echo "=== Local Development Testing (DRY RUN) ==="
echo ""
echo "This script validates the plugin without launching Claude Code."
echo ""
echo "Target directory:"
echo "  $SUPERPOWER_DIR"
echo ""

# Check if directory exists
echo "Checking directory..."
if [ ! -d "$SUPERPOWER_DIR" ]; then
    echo "  ✗ ERROR: Directory not found: $SUPERPOWER_DIR"
    exit 1
fi
echo "  ✓ Directory exists"
echo ""

# Check if it's a valid plugin
echo "Checking plugin structure..."
if [ ! -f "$SUPERPOWER_DIR/.claude-plugin/plugin.json" ]; then
    echo "  ✗ ERROR: Not a valid Claude Code plugin (missing .claude-plugin/plugin.json)"
    exit 1
fi
echo "  ✓ plugin.json found"

# Show plugin info
echo ""
echo "Plugin information:"
if grep -q '"name"' "$SUPERPOWER_DIR/.claude-plugin/plugin.json"; then
    PLUGIN_NAME=$(grep '"name"' "$SUPERPOWER_DIR/.claude-plugin/plugin.json" | head -1 | sed 's/.*"name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/')
    echo "  Name: $PLUGIN_NAME"
fi
if grep -q '"version"' "$SUPERPOWER_DIR/.claude-plugin/plugin.json"; then
    PLUGIN_VERSION=$(grep '"version"' "$SUPERPOWER_DIR/.claude-plugin/plugin.json" | head -1 | sed 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/')
    echo "  Version: $PLUGIN_VERSION"
fi

# Check for skills
if [ -d "$SUPERPOWER_DIR/skills" ]; then
    SKILL_COUNT=$(find "$SUPERPOWER_DIR/skills" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')
    echo "  Skills: $SKILL_COUNT found"
fi
echo ""

# All checks passed
echo "✓ All validation checks passed!"
echo ""
echo "The following command would be executed:"
echo "  claude --plugin-dir \"$SUPERPOWER_DIR\""
echo ""
echo "To actually launch Claude Code with this plugin:"
echo "  ./local-dev-test.sh"
echo ""
echo "Or run manually:"
echo "  claude --plugin-dir \"$SUPERPOWER_DIR\""
