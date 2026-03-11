#!/bin/bash

# GTD Coach Installation Script
set -e

echo "🚀 Installing GTD Coach for Claude Code..."
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check prerequisites
echo "${BLUE}Checking prerequisites...${NC}"

if ! command -v node &> /dev/null; then
    echo "${RED}❌ Node.js is not installed${NC}"
    echo "Please install Node.js from https://nodejs.org/"
    exit 1
fi
echo "${GREEN}✓${NC} Node.js found"

if ! command -v npm &> /dev/null; then
    echo "${RED}❌ npm is not installed${NC}"
    exit 1
fi
echo "${GREEN}✓${NC} npm found"

if ! open -Ra "Things3" 2>/dev/null; then
    echo "${YELLOW}⚠${NC}  Things 3 not found (continuing anyway)"
else
    echo "${GREEN}✓${NC} Things 3 found"
fi

echo ""

# Install dependencies
echo "${BLUE}Installing dependencies...${NC}"
npm install
echo "${GREEN}✓${NC} Dependencies installed"
echo ""

# Create skills directory and symlink
echo "${BLUE}Setting up Claude Code skill...${NC}"
mkdir -p ~/.claude/skills

SKILL_PATH="$HOME/.claude/skills/gtd-coach"
if [ -L "$SKILL_PATH" ]; then
    echo "${YELLOW}⚠${NC}  Skill symlink already exists"
else
    ln -s "$PWD" "$SKILL_PATH"
    echo "${GREEN}✓${NC} Skill symlinked to ~/.claude/skills/gtd-coach"
fi
echo ""

# Get the absolute path for the config
PROJECT_PATH="$PWD"

# Show configuration instructions
echo "${BLUE}Configuration needed:${NC}"
echo ""
echo "Add this to your ${YELLOW}~/.claude/settings.json${NC}:"
echo ""
echo "${GREEN}{"
echo '  "mcpServers": {'
echo '    "things": {'
echo '      "command": "npx",'
echo '      "args": ["-y", "things-mcp"],'
echo "      \"cwd\": \"$PROJECT_PATH\""
echo '    }'
echo '  }'
echo "}${NC}"
echo ""

echo "Or use the direct node path:"
echo ""
echo "${GREEN}{"
echo '  "mcpServers": {'
echo '    "things": {'
echo '      "command": "node",'
echo "      \"args\": [\"$PROJECT_PATH/node_modules/things-mcp/dist/index.js\"],"
echo '      "env": {}'
echo '    }'
echo '  }'
echo "}${NC}"
echo ""

# Final instructions
echo "${BLUE}Final steps:${NC}"
echo "1. Add the MCP configuration above to ~/.claude/settings.json"
echo "2. Restart Claude Code"
echo "3. Test with: ${YELLOW}/gtd-capture${NC}"
echo ""
echo "${GREEN}✅ Installation complete!${NC}"
echo ""
echo "For detailed setup instructions, see: ${YELLOW}SETUP.md${NC}"
echo "For usage examples, see: ${YELLOW}examples/sample-capture-session.md${NC}"
