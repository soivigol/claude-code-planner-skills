# Output Templates

Exact formats for every file the project planner generates.

---

## docs/DEVELOPMENT_PLAN.md

```markdown
# [Project Name] — Development Plan

## Project Overview

**[Project Name]** is [one paragraph description: what it does, who it's for,
what tech stack it uses].

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend | [framework, styling] |
| Backend | [framework, database] |
| Auth | [method] |
| Deployment | [platform] |
| [Other] | [as needed] |

---

## Database Schema

### [table_name]

| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| id | uuid | PK, default gen_random_uuid() | |
| ... | ... | ... | ... |
| created_at | timestamptz | default now() | |

**Relationships:**
- [table_name].column → [other_table].column (type)

### [Repeat for each table]

**Triggers:**
- [trigger description and when it fires]

**RLS Policies** (if Supabase):
- [policy name]: [description]

---

## API Design

### [Domain] Endpoints

| Method | Path | Auth | Description |
|--------|------|------|-------------|
| GET | /api/[resource] | [level] | [what it returns] |
| POST | /api/[resource] | [level] | [what it creates] |
| ... | ... | ... | ... |

**Request/Response shapes** (for complex endpoints):
```json
// POST /api/[resource]
// Request:
{ "field": "type" }
// Response:
{ "field": "type" }
```

---

## File Structure

```
[Complete project tree with comments explaining each file/directory]
```

---

## Phase 1 — [Title]

**Duration:** [estimate]
**Goal:** [one sentence]
**Depends on:** None

### Steps

#### 1.1 — [Step title]
- [What to build]
- [Key decisions]
- [Files to create/modify]

#### 1.2 — [Step title]
...

### Success Criteria
- [ ] [Specific, testable criterion]
- [ ] ...

---

## Phase 2 — [Title]

[Same structure as Phase 1]

---

[Repeat for all phases]
```

---

## docs/DOCUMENTATION.md

```markdown
# [Project Name] — Technical Documentation

## Overview

[Brief description of what the project does and its architecture.]

---

## Architecture Overview

```
[ASCII diagram or file tree showing how components connect]
```

---

## Database Reference

### [table_name]

[Detailed column descriptions, valid values for enums, index strategy,
example rows.]

---

## API Reference

### [Endpoint Group]

#### [METHOD] [path]

**Purpose:** [what it does]
**Auth:** [requirement]
**Parameters:**
| Name | Type | Required | Description |
|------|------|----------|-------------|
| ... | ... | ... | ... |

**Response:** [shape with example]
**Errors:** [error codes and when they occur]

---

## Configuration

[How to configure the project: environment variables, settings,
option schemas with defaults and valid values.]

---

## Security Model

[How auth works, what's protected, encryption approach,
input validation strategy.]
```

---

## docs/PROGRESS.md

```markdown
# [Project Name] — Progress Tracker

| # | Phase | Status | Completed |
|---|-------|--------|-----------|
| 1 | [Phase 1 title] | ❌ Not Started | — |
| 2 | [Phase 2 title] | ❌ Not Started | — |
| ... | ... | ... | ... |

## Status Legend
- ❌ Not Started
- 🔧 In Progress
- 👀 In Review — built by Claude, waiting for user review
- 🔄 Changes Requested — user requested changes, Claude is fixing
- ✅ Complete — user approved + test-phase passed
- 🚫 Blocked — cannot proceed, waiting for resolution

## Status Flow
```
❌ Not Started → 🔧 In Progress → 👀 In Review → ✅ Complete
                                        ↓
                                  🔄 Changes Requested → 🔧 In Progress → 👀 In Review

Any active status → 🚫 Blocked (external dependency or question)
🚫 Blocked → 🔧 In Progress (once resolved)
```

## Notes

_Updated by Claude Code at every status transition. A phase only reaches
✅ Complete after user approval AND passing all success criteria._
```

---

## CLAUDE.md

Keep under 150 lines. Structure:

```markdown
# [Project Name]

[One paragraph: what this project is, the tech stack, the target user.]

## Quick Reference
- Plan: docs/DEVELOPMENT_PLAN.md
- Docs: docs/DOCUMENTATION.md
- Progress: docs/PROGRESS.md

## Architecture
[3-5 bullet points: key architectural decisions]

## Coding Standards
[5-10 rules specific to this project's stack]

## Security Rules
[3-5 non-negotiable security requirements]

## Data Model Summary
[Brief description of main entities and relationships —
NOT the full schema, just enough for Claude to orient itself]

## Key Patterns
[Patterns that repeat throughout the codebase:
how to create endpoints, how to add components, how to handle errors]

## What NOT to Do
[Anti-patterns specific to this project]
```

---

## .claude/skills/ templates

See `references/claude-code-templates.md` for the exact content of each
slash command and project skill.
