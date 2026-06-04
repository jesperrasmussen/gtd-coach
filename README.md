# GTD Coach for Claude Code

A personal GTD (Getting Things Done) coach that helps you clarify thoughts and structure actions in Things.

## Features

- **💭 Capture & Process** (`/gtd-capture`): Brain-dump thoughts and have Claude help you process them into actionable items
- **🎯 Focus** (`/gtd-focus`): Get one task to work on based on your current context (computer, home, work, etc.)
- **🔍 Weekly Review** (`/gtd-review`): Guided weekly review of your projects and tasks
- **📋 Project Planning** (`/gtd-plan`): Break down projects into concrete next actions
- **✨ Clarify Tasks** (`/gtd-clarify`): Transform vague tasks into specific, actionable items
- **🤖 Auto-Clarify** (`/gtd-auto-clarify`): Automatically scan and refine unclear tasks with minimal interaction

## Prerequisites

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code)
- [Things 3](https://culturedcode.com/things/) (Mac only)
- [uv](https://docs.astral.sh/uv/) Python package manager

## Installation

### 1. Install uv

```bash
brew install uv
```

### 2. Configure Things MCP Server

The Things MCP server is already configured in this project's `.mcp.json`:

```json
{
  "mcpServers": {
    "things": {
      "command": "uvx",
      "args": ["things-mcp"]
    }
  }
}
```

When you first use a GTD skill, Claude Code will prompt you to approve the Things MCP server. Make sure Things 3 is running.

### 3. Install GTD Coach Skills

The skills are located in `~/.claude/skills/` as individual commands:

- `/gtd-capture` - `~/.claude/skills/gtd-capture/`
- `/gtd-focus` - `~/.claude/skills/gtd-focus/`
- `/gtd-review` - `~/.claude/skills/gtd-review/`
- `/gtd-plan` - `~/.claude/skills/gtd-plan/`
- `/gtd-clarify` - `~/.claude/skills/gtd-clarify/`
- `/gtd-auto-clarify` - `~/.claude/skills/gtd-auto-clarify/`

### 4. Restart Claude Code

Restart Claude Code to load the new skill and MCP server.

## Usage

### Capture & Process Thoughts

When you have things on your mind:

```
/gtd-capture
```

Claude will guide you through:
1. Brain-dumping everything on your mind
2. Clarifying what each item means
3. Determining if it's actionable
4. Creating structured tasks/projects in Things

### Focus on One Task

When you're ready to work and want to know what to do next:

```
/gtd-focus
```

Tell Claude your context (computer, home, errands, work, phone) and get:
1. ONE prioritized task matching your context
2. Explanation of why this task was selected
3. Option to work on it with Claude's help or independently
4. Automatic task completion tracking
5. Quick transition to the next task when ready

### Weekly Review

For your weekly GTD review:

```
/gtd-review
```

Claude will guide you through:
1. Getting clear (process inbox)
2. Getting current (review projects, calendar)
3. Getting creative (someday/maybe, new ideas)
4. Ensuring all projects have next actions

### Plan a Project

When starting a new project:

```
/gtd-plan
```

Claude will help you:
1. Define the desired outcome
2. Brainstorm all components
3. Organize into sequence
4. Identify the critical next action
5. Structure everything in Things

### Clarify Vague Tasks

To clean up unclear tasks:

```
/gtd-clarify
```

Claude will:
1. Review your existing tasks
2. Identify vague or unclear items
3. Help you rewrite them to be specific and actionable
4. Update them in Things

### Auto-Clarify (Fast Mode)

For quick bulk refinement with minimal interaction:

```
/gtd-auto-clarify
```

Claude will:
1. Scan all your tasks and score them for clarity
2. Identify unclear tasks (score < 6/10)
3. Auto-generate refined versions using AI inference
4. Present batch suggestions for one-click approval
5. Update multiple tasks at once

**When to use:**
- `/gtd-clarify` - Interactive, thorough, best for a few tasks
- `/gtd-auto-clarify` - Fast, autonomous, best for bulk cleanup

## GTD Principles

This coach follows David Allen's GTD methodology:

### The Five Steps
1. **Capture**: Collect what has your attention
2. **Clarify**: Process what it means
3. **Organize**: Put it where it belongs
4. **Reflect**: Review frequently
5. **Engage**: Simply do

### Key Concepts
- **Next Actions**: Single, physical, completable actions starting with verbs
- **Projects**: Outcomes requiring more than one action
- **Waiting For**: Things you're waiting on from others
- **Someday/Maybe**: Things you might want to do later
- **Weekly Review**: Regular review to stay current and clear

## Things Integration

The skills use the [things-mcp](https://github.com/hald/things-mcp) Python-based server to:
- **Read** tasks from all Things lists (Inbox, Today, Anytime, etc.)
- **Create** tasks and projects with rich metadata
- **Update** existing tasks and projects
- **Search** and analyze your Things data
- **Query** specific areas, projects, and tags

### Things Structure

**Recommended setup:**
- **Areas**: Work, Personal, etc.
- **Tags**: @computer, @calls, @errands, waiting-for, someday-maybe
- **Projects**: Multi-step outcomes
- **Tasks**: Single next actions

## Tips for Success

1. **Trust the system**: If it's in Things, you don't have to hold it in your head
2. **Be specific**: "Call John about proposal" not "Call John"
3. **One action per task**: If there are multiple steps, it's a project
4. **Review weekly**: The weekly review is non-negotiable for GTD to work
5. **Let Claude help**: When stuck, use `/gtd-clarify` to unstick yourself

## Customization

### Modify Skills

Each skill is a separate directory in `~/.claude/skills/` with a `SKILL.md` file. To customize:

1. Edit the `SKILL.md` file in `~/.claude/skills/gtd-*/`
2. Modify the instructions, process flow, or examples
3. Restart Claude Code to load changes

### Add Custom Workflows

To add new GTD workflows:

1. Create a new directory: `~/.claude/skills/gtd-yourcommand/`
2. Add a `SKILL.md` file with frontmatter and instructions
3. Restart Claude Code
4. Invoke with `/gtd-yourcommand`

## Troubleshooting

### Things MCP not connecting

1. **Check Things is running** - The Things 3 app must be open
2. **Verify uv is installed** - Run `which uv` to confirm
3. **Enable Things URLs** - Go to Things → Settings → General → Enable Things URLs
4. **Check MCP approval** - You must approve the Things MCP server when first prompted
5. **Restart Claude Code** - After configuration changes

### Skills not appearing

1. **Verify skills exist** - Check that `~/.claude/skills/gtd-*` directories exist
2. **Check SKILL.md files** - Each skill needs a `SKILL.md` file in its directory
3. **Restart Claude Code** - Skills are loaded at startup
4. **List available skills** - Type `/` to see all available commands

## Philosophy

This tool is designed to help you:

- **Get things out of your head** and into a trusted system
- **Make vague thoughts concrete** through dialogue
- **Stay on top of commitments** without feeling overwhelmed
- **Make better decisions** about what to do next

The goal is not to create a perfect system, but to give you a thought partner that helps you think clearly and act deliberately.

## Contributing

This is a personal tool, but if you have suggestions or improvements:

1. Fork the repository
2. Make your changes
3. Submit a pull request

## Resources

- [Getting Things Done book](https://gettingthingsdone.com/)
- [Things 3](https://culturedcode.com/things/)
- [things-mcp](https://github.com/hald/things-mcp)
- [Claude Code docs](https://docs.anthropic.com/en/docs/claude-code)

## License

MIT
