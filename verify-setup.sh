#!/bin/bash

# Verification script for MaxOrEric marketplace setup
# Run this to check if everything is configured correctly

set -e

BOLD='\033[1m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BOLD}=== MaxOrEric Marketplace Setup Verification ===${NC}\n"

# Check 1: Settings file
echo -e "${BOLD}1. Checking settings.json...${NC}"
if grep -q '"maxoreric-superpowers@maxoreric-marketplace": true' ~/.claude/settings.json 2>/dev/null; then
    echo -e "   ${GREEN}✓${NC} MaxOrEric superpowers enabled in settings"
else
    echo -e "   ${RED}✗${NC} MaxOrEric superpowers NOT enabled in settings"
    echo -e "   ${YELLOW}→ Edit ~/.claude/settings.json and set 'maxoreric-superpowers@maxoreric-marketplace': true${NC}"
fi

if grep -q '"superpowers@superpowers-marketplace": true' ~/.claude/settings.json 2>/dev/null; then
    echo -e "   ${GREEN}✓${NC} Official superpowers also enabled (both can coexist)"
else
    echo -e "   ${YELLOW}⚠${NC} Official superpowers not enabled (optional)"
fi
echo ""

# Check 2: Known marketplaces
echo -e "${BOLD}2. Checking known marketplaces...${NC}"
if grep -q 'maxoreric-marketplace' ~/.claude/plugins/known_marketplaces.json 2>/dev/null; then
    echo -e "   ${GREEN}✓${NC} MaxOrEric marketplace registered"

    # Extract the repo
    REPO=$(jq -r '."maxoreric-marketplace".source.repo // empty' ~/.claude/plugins/known_marketplaces.json 2>/dev/null)
    if [ -n "$REPO" ]; then
        echo -e "   ${GREEN}✓${NC} Source: $REPO"
    fi
else
    echo -e "   ${RED}✗${NC} MaxOrEric marketplace NOT registered"
    echo -e "   ${YELLOW}→ Run: /plugin marketplace add maxoreric/superpowers-marketplace${NC}"
fi
echo ""

# Check 3: Marketplace directory
echo -e "${BOLD}3. Checking marketplace directory...${NC}"
if [ -d ~/.claude/plugins/marketplaces/maxoreric-marketplace ]; then
    echo -e "   ${GREEN}✓${NC} Marketplace directory exists"

    if [ -f ~/.claude/plugins/marketplaces/maxoreric-marketplace/.claude-plugin/marketplace.json ]; then
        echo -e "   ${GREEN}✓${NC} marketplace.json found"

        # Check plugin entry
        PLUGIN_REPO=$(jq -r '.plugins[] | select(.name == "maxoreric-superpowers") | .source.repo // empty' \
            ~/.claude/plugins/marketplaces/maxoreric-marketplace/.claude-plugin/marketplace.json 2>/dev/null)
        if [ "$PLUGIN_REPO" = "maxoreric/superpowers" ]; then
            echo -e "   ${GREEN}✓${NC} Plugin source: $PLUGIN_REPO"
        else
            echo -e "   ${RED}✗${NC} Plugin source incorrect: $PLUGIN_REPO"
        fi
    else
        echo -e "   ${RED}✗${NC} marketplace.json NOT found"
    fi
else
    echo -e "   ${RED}✗${NC} Marketplace directory NOT found"
    echo -e "   ${YELLOW}→ Run: /plugin marketplace add maxoreric/superpowers-marketplace${NC}"
fi
echo ""

# Check 4: Installed plugins
echo -e "${BOLD}4. Checking installed plugins...${NC}"
if jq -e '.plugins."maxoreric-superpowers@maxoreric-marketplace"' ~/.claude/plugins/installed_plugins.json >/dev/null 2>&1; then
    echo -e "   ${GREEN}✓${NC} Plugin installed"

    # Get version
    VERSION=$(jq -r '.plugins."maxoreric-superpowers@maxoreric-marketplace"[0].version // empty' \
        ~/.claude/plugins/installed_plugins.json 2>/dev/null)
    echo -e "   ${GREEN}✓${NC} Version: $VERSION"

    # Get commit SHA
    SHA=$(jq -r '.plugins."maxoreric-superpowers@maxoreric-marketplace"[0].gitCommitSha // empty' \
        ~/.claude/plugins/installed_plugins.json 2>/dev/null)
    if [ -n "$SHA" ]; then
        echo -e "   ${GREEN}✓${NC} Git commit: ${SHA:0:8}"
    fi

    # Get install path
    INSTALL_PATH=$(jq -r '.plugins."maxoreric-superpowers@maxoreric-marketplace"[0].installPath // empty' \
        ~/.claude/plugins/installed_plugins.json 2>/dev/null)
    if [ -d "$INSTALL_PATH" ]; then
        echo -e "   ${GREEN}✓${NC} Plugin directory exists"
    else
        echo -e "   ${RED}✗${NC} Plugin directory NOT found: $INSTALL_PATH"
    fi
else
    echo -e "   ${RED}✗${NC} Plugin NOT installed"
    echo -e "   ${YELLOW}→ Run: /plugin install maxoreric-superpowers@maxoreric-marketplace${NC}"
fi
echo ""

# Check 5: Check for official version (coexistence)
echo -e "${BOLD}5. Checking official version (both can coexist)...${NC}"
if jq -e '.plugins."superpowers@superpowers-marketplace"' ~/.claude/plugins/installed_plugins.json >/dev/null 2>&1; then
    echo -e "   ${GREEN}✓${NC} Official superpowers ALSO installed (this is fine!)"
    echo -e "   ${GREEN}✓${NC} Both versions can work together"
else
    echo -e "   ${YELLOW}⚠${NC} Official superpowers not installed (optional)"
fi
echo ""

# Check 6: Compare commit SHAs
echo -e "${BOLD}6. Verifying source repository...${NC}"
if [ -d /Users/haizhang/superpower/.git ]; then
    LOCAL_SHA=$(cd /Users/haizhang/superpower && git rev-parse HEAD 2>/dev/null)
    INSTALLED_SHA=$(jq -r '.plugins."maxoreric-superpowers@maxoreric-marketplace"[0].gitCommitSha // empty' \
        ~/.claude/plugins/installed_plugins.json 2>/dev/null)

    if [ -n "$LOCAL_SHA" ] && [ -n "$INSTALLED_SHA" ]; then
        if [ "$LOCAL_SHA" = "$INSTALLED_SHA" ]; then
            echo -e "   ${GREEN}✓${NC} Installed version matches local repository"
        else
            echo -e "   ${YELLOW}⚠${NC} Version mismatch:"
            echo -e "      Local:     ${LOCAL_SHA:0:8}"
            echo -e "      Installed: ${INSTALLED_SHA:0:8}"
            echo -e "   ${YELLOW}→ Run: /plugin update maxoreric-superpowers@maxoreric-marketplace${NC}"
        fi
    fi
else
    echo -e "   ${YELLOW}⚠${NC} Local repository not found at /Users/haizhang/superpower"
fi
echo ""

# Summary
echo -e "${BOLD}=== Summary ===${NC}"
echo ""
echo "Next steps:"
echo "1. If any checks failed, follow the suggestions above"
echo "2. Restart Claude Code completely"
echo "3. Start a new session and verify skills are available"
echo "4. Check that SessionStart hook loads using-superpowers"
echo ""
echo "To test in a new session:"
echo "  claude"
echo "  # Check for skills like:"
echo "  #   Official: /superpowers:brainstorming"
echo "  #   Custom:   /maxoreric-superpowers:brainstorming"
echo ""
echo "For local development testing:"
echo "  claude --plugin-dir /Users/haizhang/superpower"
