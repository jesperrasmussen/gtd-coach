# MCP Integration Guide

This document explains how the GTD Coach skill integrates with the things-mcp server.

## Overview

The skill uses Claude's MCP (Model Context Protocol) integration to communicate with Things 3 through the things-mcp server. This allows Claude to:

- Create tasks and projects
- Query existing items
- Update task details
- Organize items with tags, areas, and due dates

## MCP Server Setup

### 1. Install things-mcp

The things-mcp server is included as a dependency in this project:

```bash
cd ~/Projects/gtd-coach
npm install
```

This automatically installs things-mcp and all required dependencies.

### 2. Configure in Claude Code

Edit `~/.claude/settings.json`:

**Option A - Using npx (recommended):**

```json
{
  "mcpServers": {
    "things": {
      "command": "npx",
      "args": ["-y", "things-mcp"],
      "cwd": "/Users/dkJespRa/Projects/gtd-coach"
    }
  }
}
```

**Option B - Using node directly:**

```json
{
  "mcpServers": {
    "things": {
      "command": "node",
      "args": ["/Users/dkJespRa/Projects/gtd-coach/node_modules/things-mcp/dist/index.js"],
      "env": {}
    }
  }
}
```

## Available MCP Tools

The things-mcp server provides these tools (Claude will use them automatically):

### `things_add_todo`
Create a new task in Things.

**Parameters:**
- `title` (required): Task title
- `notes`: Additional notes/context
- `when`: When to do it (today, evening, tomorrow, etc.)
- `deadline`: Due date
- `tags`: Array of tag names
- `checklist`: Array of checklist items
- `list`: List/project name
- `heading`: Heading within a project

**Example usage in prompts:**
```markdown
Use the things_add_todo tool to create:
- Title: "Call John about proposal"
- Tags: ["@calls"]
- Notes: "Discuss Q2 pricing and timeline"
```

### `things_add_project`
Create a new project in Things.

**Parameters:**
- `title` (required): Project title
- `notes`: Project description/outcome
- `when`: When to start
- `deadline`: Project deadline
- `tags`: Array of tag names
- `area`: Area name
- `todos`: Array of tasks to add to project

**Example usage:**
```markdown
Create a project:
- Title: "Launch company podcast"
- Notes: "Desired outcome: 3 episodes published with regular schedule"
- Area: "Work"
- Add next action: "Research podcast hosting platforms"
```

### `things_search`
Search for existing tasks/projects.

**Parameters:**
- `query`: Search term

**Example usage:**
```markdown
First, search for existing tasks related to "website" to avoid duplicates.
```

### `things_show`
Open a specific task/project in Things.

**Parameters:**
- `id`: Things ID (from search results)

### `things_update`
Update an existing task/project.

**Parameters:**
- `id` (required): Things ID
- `title`: New title
- `notes`: Updated notes
- `when`: Updated timing
- `completed`: Mark as complete (true/false)

## Best Practices for Skill Prompts

### 1. Always Check for Duplicates

Before creating tasks, search to avoid duplicates:

```markdown
Before creating any tasks:
1. Search Things for similar existing tasks
2. If duplicates exist, ask the user if they want to update or create new
3. Only create new tasks if no duplicates found
```

### 2. Use Clear, Action-Oriented Titles

```markdown
Task titles should:
- Start with action verbs (Call, Review, Draft, Send, etc.)
- Be specific enough to know what to do
- Be concise (under 60 characters)

Good: "Review Sarah's feedback on homepage mockup"
Bad: "Sarah's stuff"
```

### 3. Add Context in Notes

```markdown
Use the notes field for:
- Why this task exists
- Background context
- Links to relevant resources
- Expected outcome

Example notes: "Sarah reported slow page load. Check analytics for performance bottlenecks. Target: <3s load time."
```

### 4. Tag Appropriately

```markdown
Standard tags to use:
- @computer: Requires a computer
- @calls: Phone call needed
- @errands: Need to go somewhere
- @email: Email task
- @agenda-[person]: To discuss with someone
- waiting-for: Waiting on others
- someday-maybe: Future consideration

Always ask the user which tags apply if unclear.
```

### 5. Handle Projects vs Tasks

```markdown
Determine if it's a project:
- If it requires >1 action, it's a project
- If it has a desired outcome with multiple steps, it's a project
- Single actions are tasks

For projects:
1. Create the project with clear outcome in notes
2. Identify the next action
3. Create the next action and link to project
4. Optional: Add future actions as checklist items
```

### 6. Error Handling

```markdown
If MCP tools fail:
1. Check that Things is running
2. Verify the task/project details are valid
3. Report the error to the user clearly
4. Offer alternatives (manual creation, retry, etc.)
```

## Example Integration Pattern

Here's how a typical capture session works:

```markdown
1. User says: "I need to deal with the website redesign"

2. Claude clarifies:
   - What specifically needs to happen?
   - Is this actionable now?
   - What's the next step?

3. User responds: "I need to gather my ideas first"

4. Claude uses MCP:
   - Searches for existing "website redesign" tasks
   - If none exist, creates:
     things_add_todo({
       title: "Gather ideas for website redesign",
       notes: "Desired outcome: Website redesign plan ready to review",
       tags: ["@computer"],
       list: "Work"
     })

5. Claude confirms:
   - "Created task in Things under Work area"
   - Shows what was created
   - Asks if anything needs adjustment
```

## Debugging MCP Issues

### Test MCP Connection

In Claude Code, try using MCP tools directly:

```
Can you show me my Things tasks for today?
```

If this works, MCP is connected.

### Check Logs

MCP server logs are in:
- `~/.claude/logs/mcp-things.log`

### Common Issues

**"MCP server not available"**
- Verify settings.json configuration
- Restart Claude Code
- Check that node path is correct

**"Cannot connect to Things"**
- Ensure Things 3 is running
- Try opening Things manually
- Test Things URL scheme: `open "things:///show?id=today"`

**"Task creation failed"**
- Check task parameters are valid
- Verify area/project names exist
- Try simpler task first (just title)

## Advanced Patterns

### Sequential Tasks

```markdown
For tasks that depend on each other:
1. Create all tasks
2. Use "when" parameter to sequence them
3. Add notes about dependencies
4. Consider using a project instead

Example:
- Task 1: "Pull Q4 data" (when: "today")
- Task 2: "Add Q4 projections" (notes: "After pulling data")
- Task 3: "Send to Jane" (notes: "After adding projections")
```

### Project with Multiple Next Actions

```markdown
Some projects have parallel tracks:
1. Create the project
2. Identify all parallel next actions
3. Create each as separate task
4. Link all to the project
5. Tag appropriately so user can pick based on context

Example project: "Launch company podcast"
- Next action 1: "Research hosting platforms" (@computer)
- Next action 2: "Choose topics for first 3 episodes" (@computer)
- Next action 3: "Audit recording equipment needs" (@errands)
```

### Weekly Review Workflow

```markdown
During weekly review:
1. Use things_search to find all active projects
2. For each project, check if next action exists
3. Use things_search to find stale tasks (>1 week old)
4. Help user clarify or delete stale items
5. Search for "someday-maybe" tag to review those items
```

## Permissions

The things-mcp server requires:
- Things 3 to be installed and running
- Access to Things URL scheme
- macOS (Things is Mac/iOS only)

No additional permissions needed - Things handles security.

## Future Enhancements

Potential additions to the MCP integration:

- [ ] Query completed tasks for weekly review
- [ ] Support for Things areas management
- [ ] Batch operations for efficiency
- [ ] Export/backup functionality
- [ ] Integration with calendar for scheduling
- [ ] Support for Things on iOS (if MCP becomes available)

## Resources

- [things-mcp GitHub](https://github.com/hald/things-mcp)
- [Things URL Scheme](https://culturedcode.com/things/support/articles/2803573/)
- [Claude MCP Documentation](https://docs.anthropic.com/en/docs/mcp)
- [Getting Things Done Methodology](https://gettingthingsdone.com/)
