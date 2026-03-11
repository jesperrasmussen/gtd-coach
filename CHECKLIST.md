# Installation Checklist

Use this checklist to ensure everything is set up correctly.

## Prerequisites

- [ ] macOS (Things is Mac/iOS only)
- [ ] Things 3 installed and running
- [ ] Claude Code CLI installed
- [ ] Node.js installed (for things-mcp)

## Installation Steps

### 1. Install Project Dependencies

- [ ] Navigate to project: `cd ~/Projects/gtd-coach`
- [ ] Install dependencies: `npm install`
- [ ] Verify things-mcp installed: `npm list things-mcp`

### 2. Claude Code Configuration

- [ ] Locate settings file: `~/.claude/settings.json`
- [ ] Add things-mcp configuration (see SETUP.md)
- [ ] Use either npx or node command format
- [ ] Save settings file

### 3. GTD Coach Skill

- [ ] Project directory exists: `~/Projects/gtd-coach`
- [ ] Create skills directory: `mkdir -p ~/.claude/skills`
- [ ] Create symlink: `ln -s ~/Projects/gtd-coach ~/.claude/skills/gtd-coach`
- [ ] Verify symlink: `ls -la ~/.claude/skills/gtd-coach`

### 4. Things Setup

- [ ] Things 3 is running
- [ ] At least one Area exists in Things (e.g., "Work", "Personal")
- [ ] Recommended tags created:
  - [ ] `@computer`
  - [ ] `@calls`
  - [ ] `@errands`
  - [ ] `@email`
  - [ ] `waiting-for`
  - [ ] `someday-maybe`

### 5. Test Everything

- [ ] Restart Claude Code
- [ ] Test MCP connection: Ask Claude "Can you show me my Things tasks?"
- [ ] Test skill: Run `/gtd-capture`
- [ ] Test task creation: Try creating a simple task through capture
- [ ] Verify in Things: Check that task appears in Things app

## Troubleshooting

If any step fails, check the relevant section:

- **MCP not connecting**: See MCP-INTEGRATION.md
- **Skill not appearing**: See SETUP.md troubleshooting
- **Task creation fails**: Check Things is running and MCP logs

## Verification Commands

```bash
# Check skill is installed
ls -la ~/.claude/skills/gtd-coach

# Check things-mcp is installed as dependency
cd ~/Projects/gtd-coach && npm list things-mcp

# Verify things-mcp binary exists
ls ~/Projects/gtd-coach/node_modules/things-mcp/dist/index.js

# Check settings file
cat ~/.claude/settings.json | grep things

# Test Things URL scheme
open "things:///show?id=today"
```

## Success Criteria

You're ready when:
- [ ] `/gtd-capture` starts the capture session
- [ ] Claude can create tasks that appear in Things
- [ ] Claude can query your existing Things tasks
- [ ] All four commands work: `/gtd-capture`, `/gtd-review`, `/gtd-plan`, `/gtd-clarify`

## Next Steps

Once everything works:
1. Read through the example capture session: `examples/sample-capture-session.md`
2. Try a real capture session with `/gtd-capture`
3. Set up a weekly review: `/gtd-review`
4. Customize prompts if needed: Edit files in `prompts/`

## Support

- Review README.md for detailed documentation
- Check SETUP.md for troubleshooting
- See MCP-INTEGRATION.md for MCP-specific issues
- Review things-mcp docs: https://github.com/hald/things-mcp
