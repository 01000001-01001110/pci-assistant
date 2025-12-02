# Claude Code CLI Configuration Specification

> **Research Date:** December 2024  
> **Sources:** Official Anthropic documentation, Claude Code best practices

## Overview

Claude Code is Anthropic's agentic coding tool that operates in the terminal. It provides a flexible, unopinionated system for AI-assisted development with customizable agents, commands, and project context.

## Directory Structure

```
project-root/
├── CLAUDE.md                    # Project context (auto-loaded)
├── .claude/
│   ├── agents/                  # Project-level subagents
│   │   └── *.md                 # Agent definition files
│   └── commands/                # Project-level slash commands
│       └── *.md                 # Command definition files
└── .mcp.json                    # MCP server configuration

~/.claude/                       # User-level (global)
├── CLAUDE.md                    # Global context
├── agents/                      # User-level subagents
└── commands/                    # User-level commands
```

## Agent Definition Format

Agents are defined as Markdown files with YAML frontmatter in `.claude/agents/`:

```markdown
---
name: agent-name
description: Brief description of what this agent does. Use PROACTIVELY for auto-invocation.
tools: Read, Write, Edit, Grep, Glob, Bash
model: sonnet | opus | inherit
---

Detailed instructions for the agent's behavior.

## Context
What this agent should know about its operating environment.

## Process
Step-by-step workflow the agent should follow.

## Output Format
Expected output structure and formatting guidelines.
```

### Frontmatter Fields

| Field | Required | Description |
|-------|----------|-------------|
| `name` | Yes | Unique identifier for the agent |
| `description` | Yes | Brief description; include "PROACTIVELY" for auto-delegation |
| `tools` | No | Comma-separated list of allowed tools |
| `model` | No | Model override: `sonnet`, `opus`, or `inherit` (default) |

### Available Tools

- `Read` - Read file contents
- `Write` - Create/overwrite files
- `Edit` - Edit existing files
- `MultiEdit` - Multiple edits in one operation
- `Grep` - Search file contents
- `Glob` - File pattern matching
- `Bash` - Execute shell commands
- MCP tools (prefixed with `mcp__`)

## Command Definition Format

Commands are Markdown files in `.claude/commands/`:

```markdown
---
description: What this command does
allowed-tools: Read, Grep, Glob
---

# Command Title

## Usage
`/project:command-name <ARGUMENTS>`

## Context
- Input provided: $ARGUMENTS
- Additional context about what files will be referenced

## Instructions
Detailed instructions for executing the command.

## Output
Expected output format and location.
```

### Special Placeholders

- `$ARGUMENTS` - Replaced with user-provided arguments at invocation
- `@filename` - Reference to include file contents
- `!command` - Execute bash command before processing

## Invocation

### Commands
```bash
# Project commands
/project:command-name <args>

# User commands
/command-name <args>

# Nested commands (subdirectories)
/project:category:command-name <args>
```

### Agents
```bash
# Explicit invocation
> Use the agent-name subagent to <task>

# Automatic delegation (if description includes "PROACTIVELY")
> <task matching agent's domain>
```

## CLAUDE.md Context File

The `CLAUDE.md` file provides persistent project context:

```markdown
# Project Name

## Overview
Brief project description.

## Architecture
Key directories, patterns, and conventions.

## Commands
Common development commands (build, test, lint).

## Guidelines
Coding standards and best practices.

## Dependencies
Key libraries and their purposes.
```

### Context Loading Order

1. `~/.claude/CLAUDE.md` (global)
2. `./CLAUDE.md` (project root)
3. Subdirectory `CLAUDE.md` files (when working in subdirs)

## CLI Reference

### Key Flags

| Flag | Description |
|------|-------------|
| `-p, --print` | Non-interactive mode, output to stdout |
| `-c` | Continue most recent conversation |
| `--resume <id>` | Resume specific session |
| `--output-format json` | JSON output for automation |
| `--allowedTools` | Restrict available tools |
| `--append-system-prompt` | Add to default system prompt |
| `--agents` | Pass inline agent definitions (JSON) |

### Examples

```bash
# Interactive mode
claude

# Non-interactive with output
claude -p "Analyze this code" --output-format json

# With tool restrictions
claude --allowedTools "Read,Grep,Glob"

# Resume session
claude --resume abc123 "Continue where we left off"
```

## Best Practices

1. **Keep agents focused** - Each agent should have a single, clear responsibility
2. **Use descriptive names** - Agent and command names should indicate their purpose
3. **Document thoroughly** - Include examples and expected outputs
4. **Limit tool access** - Only grant tools the agent needs
5. **Test incrementally** - Start with simple commands, add complexity
6. **Version control** - Check `.claude/` into git for team sharing

## References

- [Claude Code Overview](https://docs.anthropic.com/en/docs/claude-code/overview)
- [CLI Reference](https://docs.claude.com/en/docs/claude-code/cli-reference)
- [Subagents Documentation](https://docs.claude.com/en/docs/claude-code/sub-agents)
- [Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)
- [CLAUDE.md Guide](https://www.claude.com/blog/using-claude-md-files)
