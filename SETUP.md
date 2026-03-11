# Quick Setup Guide

Follow these steps to get your GTD coach running.

## Step 1: Install Dependencies

```bash
cd ~/Projects/gtd-coach
npm install
```

This installs things-mcp and all other dependencies automatically.

## Step 2: MCP Configuration

The MCP server is configured via `.mcp.json` in the project directory.

This file has already been created for you. When you first use a GTD command, Claude Code will prompt you to approve the MCP server - just accept it.

## Step 3: Install GTD Coach Skill

Symlink the skill to Claude's skills directory:

```bash
mkdir -p ~/.claude/skills
ln -s ~/Projects/gtd-coach ~/.claude/skills/gtd-coach
```

## Step 4: Verify Things Setup

Make sure Things 3 is:
1. Installed on your Mac
2. Running
3. Has basic structure (at least one Area)

**Recommended Things setup:**

### Areas
- Work
- Personal
- [Any others you use]

### Tags
- `@computer` - for tasks requiring a computer
- `@calls` - for phone calls
- `@errands` - for tasks that require going somewhere
- `@agenda` - for topics to discuss with specific people
- `waiting-for` - for things you're waiting on from others
- `someday-maybe` - for things you might want to do someday

### Projects
You can start with none - Claude will help you create them!

## Step 5: Restart Claude Code

```bash
# Quit Claude Code if it's running, then restart it
```

## Step 6: Test It Out

Try running:

```
/gtd-capture
```

You should see Claude's GTD coach prompt. If you get an error:

1. Check that Things is running
2. Verify the things-mcp path in settings.json
3. Check logs at `~/.claude/logs/`

## Common Issues

### "Command not found: /gtd-capture"

**Solution**: The skill isn't loaded.
- Verify symlink: `ls -la ~/.claude/skills/gtd-coach`
- Restart Claude Code
- Try `/skills` to list all available skills

### "MCP server 'things' not available"

**Solution**: The things-mcp server isn't configured properly.
- Check `~/.claude/settings.json` has the correct path
- Verify dependencies are installed: `cd ~/Projects/gtd-coach && npm list things-mcp`
- Test running the server manually:
  ```bash
  node ~/Projects/gtd-coach/node_modules/things-mcp/dist/index.js
  ```
- Restart Claude Code

### "Cannot connect to Things"

**Solution**: Things isn't running or accessible.
- Launch Things 3 on your Mac
- Check Things is not in full-screen mode (MCP needs URL scheme access)
- Try running a Things URL manually:
  ```bash
  open "things:///show?id=today"
  ```

## Next Steps

Once everything is working:

1. **Try a capture session**: `/gtd-capture` and brain-dump some thoughts
2. **Set up a weekly review**: `/gtd-review` to see the guided process
3. **Plan a project**: `/gtd-plan` to break down something you're working on
4. **Customize prompts**: Edit files in `prompts/` to match your style

## Getting Help

If you're stuck:

1. Check the full README.md for more details
2. Review things-mcp docs: https://github.com/hald/things-mcp
3. Check Claude Code docs: https://docs.anthropic.com/en/docs/claude-code
4. Review your Claude Code logs: `~/.claude/logs/`
