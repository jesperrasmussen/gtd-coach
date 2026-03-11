# Quickstart

Get up and running in 5 minutes.

## TL;DR

```bash
# 1. Install
cd ~/Projects/gtd-coach
./install.sh

# 2. Add MCP config to ~/.claude/settings.json (see output from install.sh)

# 3. Restart Claude Code

# 4. Try it
/gtd-capture
```

## What You Get

Four GTD coaching commands:

- **`/gtd-capture`** - Brain-dump thoughts and process them into actions
- **`/gtd-review`** - Guided weekly review of all projects and tasks
- **`/gtd-plan`** - Break down a project into actionable steps
- **`/gtd-clarify`** - Transform vague tasks into specific actions

## First Session

Try your first capture session:

```
/gtd-capture
```

Then tell Claude what's on your mind:

```
I need to finish the quarterly report, the website is slow,
and I've been thinking about learning Rust
```

Claude will help you:
1. Clarify what each thing means
2. Determine if it's actionable
3. Define the next action
4. Create structured tasks in Things

## Weekly Workflow

Set up a recurring time for your weekly review:

```
/gtd-review
```

Claude guides you through:
1. Processing your inbox
2. Reviewing all projects
3. Checking someday/maybe items
4. Ensuring everything has next actions

## Example Output

When you capture "finish the quarterly report", Claude might help you discover it's actually three tasks:

1. ✅ Pull Q4 data from analytics dashboard (@computer)
2. ✅ Add Q4 projections section to report (@computer)
3. ✅ Send report to Jane for review (@email)

All automatically created in Things with proper tags and context.

## Customization

Edit the prompts in `prompts/` to match your style:
- Change the questions Claude asks
- Adjust the GTD process
- Add your own workflows

## Getting Help

- **Setup issues**: See `SETUP.md`
- **MCP problems**: See `MCP-INTEGRATION.md`
- **Full docs**: See `README.md`
- **Example session**: See `examples/sample-capture-session.md`

## Tips

1. **Trust the system**: If it's in Things, it's not in your head
2. **Be specific**: "Call John about proposal" not "Call John"
3. **Review weekly**: The weekly review makes GTD work
4. **One action per task**: Multiple steps = it's a project
5. **Use Claude**: When stuck, use `/gtd-clarify`

That's it! You now have a GTD thought partner in Claude Code.
