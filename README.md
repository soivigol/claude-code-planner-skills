# Claude Code Planner Skills

Two [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skills for planning and executing software projects with a structured, phase-by-phase workflow and a built-in human review process.

## Skills Included

### `/project-planner`

Plan and build a **new software project** from scratch. Generates a complete development plan with database schema, API design, file structure, phased build steps, and Claude Code configuration.

**Workflow:** `GATHER > EXPLORE > DESIGN > PLAN > OUTPUT > BUILD > VERIFY`

**Use when:** Starting a new project, converting an idea into a structured build plan.

### `/improvement-planner`

Plan and execute **improvements, new features, refactors, or optimizations** on an existing codebase. Analyzes the current code, assesses impact and risk, and generates a phased improvement plan.

**Workflow:** `ANALYZE > SCOPE > IMPACT > PLAN > OUTPUT > BUILD > VERIFY`

**Use when:** Adding features, refactoring, optimizing performance, fixing architecture, or upgrading dependencies in an existing project.

## How It Works

Both skills follow the same core philosophy:

1. **Plan first, build second** — every change is designed before code is written.
2. **Phase-by-phase execution** — work is broken into small, testable phases.
3. **Human review gate** — Claude acts as a junior developer. You (the senior) review and approve every phase before it's marked complete.

### Phase Status Flow

```
Not Started > In Progress > In Review > Complete
                                 |
                           Changes Requested > In Progress > In Review

Any active status > Blocked (external dependency or question)
Blocked > In Progress (once resolved)
```

| Status | Emoji | Meaning |
|--------|-------|---------|
| Not Started | --- | Phase hasn't begun |
| In Progress | wrench | Claude is actively working on it |
| In Review | eyes | Claude finished, waiting for your review |
| Changes Requested | arrows | You requested modifications, Claude is fixing |
| Complete | checkmark | You approved AND tests passed |
| Blocked | no entry | Cannot proceed, waiting for resolution |

### Build Loop

```
/build-phase Phase 1 - [Title]     # Claude builds, sets to In Review
[You review the code]               # Approve or request changes
/test-phase Phase 1                 # Run after you approve
/clear                              # Reset context between phases
/build-phase Phase 2 - [Title]     # Repeat
```

## Installation

### Quick Install

```bash
git clone https://github.com/soivigol/claude-code-planner-skills.git
cd claude-code-planner-skills
chmod +x install.sh
./install.sh
```

### Manual Install

Copy the skill folders to your Claude Code skills directory:

```bash
git clone https://github.com/soivigol/claude-code-planner-skills.git
cp -r claude-code-planner-skills/project-planner ~/.claude/skills/
cp -r claude-code-planner-skills/improvement-planner ~/.claude/skills/
```

### Verify Installation

Open Claude Code and type `/project-planner` or `/improvement-planner`. The skill should be listed in the available skills.

## Usage

### New Project

Open Claude Code in your project directory and say:

```
/project-planner
```

Or use natural language:

- "Plan a new WordPress plugin for..."
- "I want to build a dashboard app with..."
- "Create a development plan for..."

### Existing Project Improvement

Open Claude Code in your project directory and say:

```
/improvement-planner
```

Or use natural language:

- "Plan an improvement to add caching to..."
- "I want to refactor the authentication system"
- "Optimize the database queries in..."

## What Gets Generated

### project-planner outputs

| File | Purpose |
|------|---------|
| `docs/DEVELOPMENT_PLAN.md` | Complete phased plan with architecture |
| `docs/DOCUMENTATION.md` | Technical reference (schema, API) |
| `docs/PROGRESS.md` | Phase tracker with status |
| `CLAUDE.md` | Project context for Claude Code |
| `.claude/skills/build-phase/` | `/build-phase` command |
| `.claude/skills/test-phase/` | `/test-phase` command |
| `.claude/skills/security-audit/` | `/security-audit` command |

### improvement-planner outputs

| File | Purpose |
|------|---------|
| `docs/IMPROVEMENT_PLAN.md` | Phased plan with impact analysis |
| `docs/PROGRESS.md` | Updated or created phase tracker |
| `CLAUDE.md` | Updated if conventions change |
| `docs/DOCUMENTATION.md` | Updated if architecture changes |

## Supported Stacks

Built-in stack profiles with conventions, file structures, and security checklists:

- **WordPress Plugin** — PHP, REST API, Gutenberg, @wordpress/scripts
- **Next.js + Supabase** — App Router, TypeScript, Tailwind, RLS
- **General Web App** — adapts patterns from the closest profile

## Requirements

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) installed and configured

## License

MIT
