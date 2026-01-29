#!/bin/bash

# Quick local development testing script
# Use this to test your fork without the marketplace

SUPERPOWER_DIR="/Users/haizhang/superpower"

echo "=== Local Development Testing ==="
echo ""
echo "Starting Claude Code with local plugin directory:"
echo "  $SUPERPOWER_DIR"
echo ""
echo "This bypasses the marketplace system and loads your local fork directly."
echo "Perfect for rapid iteration and testing."
echo ""
echo "Press Ctrl+C to exit Claude Code when done."
echo ""

# Check if directory exists
if [ ! -d "$SUPERPOWER_DIR" ]; then
    echo "ERROR: Directory not found: $SUPERPOWER_DIR"
    exit 1
fi

# Check if it's a valid plugin
if [ ! -f "$SUPERPOWER_DIR/.claude-plugin/plugin.json" ]; then
    echo "ERROR: Not a valid Claude Code plugin (missing .claude-plugin/plugin.json)"
    exit 1
fi

# Start Claude Code with plugin dir
claude --plugin-dir "$SUPERPOWER_DIR"
