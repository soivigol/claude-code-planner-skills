---
name: project-planner
description: >
  Generate a complete, sequential development plan for any new software project,
  including database schema, API design, file structure, phased build steps,
  Claude Code configuration (CLAUDE.md, skills, agents, slash commands), and
  progress tracking. Use this skill whenever the user says things like
  "plan a new project", "create a development plan", "scaffold a new app",
  "start a new plugin", "set up a new project", "I want to build...",
  or any variation of starting a new software project from scratch.
  Also trigger when the user wants to convert a rough idea or feature list
  into a structured, phase-by-phase build plan with Claude Code integration.
---

# Project Planner

Build any software project step by step — plan first, then execute one phase
at a time with validation between each phase.

## Philosophy

Building sequentially with verification between phases catches errors early,
keeps context manageable, and produces better results than trying to build
everything at once. Each phase is a self-contained unit of work that can be
tested independently before moving to the next.

---

## Workflow Overview

```
1. GATHER  → Understand the project (interview + requirements)
2. EXPLORE → Scan existing code, docs, configs; map what exists
3. DESIGN  → Architecture, schema, API, file structure
4. PLAN    → Break into sequential phases with dependencies
5. OUTPUT  → Generate all docs + Claude Code configuration
6. BUILD   → Execute phase by phase with /build-phase
7. VERIFY  → Test each phase with /test-phase before proceeding
```

---

## Step 1 — Gather Requirements

Before designing anything, understand what the user wants to build. Extract
as much as possible from their initial message, then ask targeted questions
to fill the gaps.

### Information to collect

**Project identity**: name, one-line description, target user.

**Tech stack**: Determine from the project type or ask the user.
Read `references/stack-profiles.md` to match the project to a stack profile.

**Core features**: List every feature the user described. Number them.
Group related features together.

**Data model hints**: What entities exist? What are the relationships?
What needs to persist vs. what's computed?

**Auth & access**: Single user? Multi-user? Roles? Public access?

**UI/UX direction**: Any reference apps or screenshots? Preferred layout
patterns? Dark/light theme?

**Deployment target**: Vercel, WordPress.org, self-hosted, etc.

### Interview rules

- Extract answers from the conversation first — don't re-ask what the user
  already told you.
- Ask a maximum of 5 questions at a time, grouped by topic.
- If the user provides a screenshot or reference app, analyze it to extract
  layout patterns, column structure, navigation style, and component hierarchy.
- When in doubt about a technical decision, propose a default and explain why,
  rather than asking the user to choose.
- If the project matches a known stack profile (WordPress plugin, Next.js +
  Supabase app, etc.), load its conventions from the stack profile and confirm
  with the user.

---

## Step 2 — Explore Existing Context

Before designing anything, scan the project directory and any existing
docs, config files, code, and Claude Code setup. This step prevents
designing from scratch when there's already work done, and ensures the
plan builds on top of what exists rather than contradicting it.

### When to explore

**Always run this step.** Even for a brand-new project, the directory might
contain a README, a package.json from `npx create-next-app`, a composer.json,
or skeleton files. For projects that are partially built, this step is critical.

### What to scan

Use the explorer agent if available (`Use the explorer to scan the codebase`),
or scan manually in this order:

#### 2a — Project root inventory

Scan the root directory and list every file and folder. Identify:
- Project type markers (plugin header in .php, package.json with framework deps,
  composer.json, Dockerfile, etc.)
- Existing documentation (README, docs/, CHANGELOG, any .md files)
- Configuration files (.env, .env.example, tsconfig, tailwind.config, phpcs.xml, etc.)
- Build/dependency artifacts (node_modules/, vendor/, build/, .next/)
- Version control (.git presence, .gitignore contents)

#### 2b — Existing Claude Code configuration

Check for Claude Code setup already in place:
- `CLAUDE.md` in project root — read it fully, note conventions defined
- `.claude/` directory — list all skills and agents
- `.claude/skills/*/SKILL.md` — read each skill's name, description,
  and key patterns
- `.claude/agents/*.md` — read each agent's role and tools
- `~/.claude/skills/` and `~/.claude/agents/` — note which global skills
  and agents are available (these don't need to be recreated)

#### 2c — Documentation and plans

Look for existing project documentation:
- `docs/DEVELOPMENT_PLAN.md` or similar — existing phased plan
- `docs/DOCUMENTATION.md` or similar — technical reference
- `docs/PROGRESS.md` or similar — what phases are done/in-progress
- Any API docs, schema docs, architecture decision records

Read these fully. They represent decisions already made.

#### 2d — Source code analysis

If source code exists, analyze:
- **File structure** — map every source file with a one-line purpose
- **Database/schema** — existing tables, migrations, models, post meta keys,
  option keys
- **API surface** — existing endpoints, routes, REST registrations,
  server actions
- **Components/classes** — existing architecture, what's built, what's stubbed
- **Dependencies** — what's installed (read package.json, composer.json)
- **Tests** — existing test files, what's covered, test framework in use

#### 2e — Hooks and integration points (WordPress-specific)

If the project is a WordPress plugin or theme:
- Every `add_action()` / `add_filter()` with hook name and priority
- Every `register_rest_route()` with method, path, permission callback
- Every `register_post_meta()` / `register_setting()`
- Every `wp_enqueue_script()` / `wp_enqueue_style()` and their dependencies
- Cron events via `wp_schedule_event()`

#### 2f — State and stores (React/Next.js-specific)

If the project uses React or Next.js:
- Zustand stores / Context providers / Redux slices — shape and actions
- Custom hooks — name, parameters, return type
- Data fetching patterns — server components, client fetches, SWR/React Query
- Route structure — pages, layouts, route groups

### Explore output

Produce a structured summary (keep under 150 lines):

```
## Exploration Summary

### Project Type: [WordPress Plugin | Next.js + Supabase | etc.]
### Stack: [detected tech stack with versions if found]

### What Exists
- [X files across Y directories]
- [Key files and their roles]

### Claude Code Setup
- CLAUDE.md: [exists/missing] — [summary of conventions if exists]
- Skills: [list existing skills]
- Agents: [list existing agents]
- Global skills available: [list relevant global skills]

### Documentation
- [list existing docs and their status — current/outdated/partial]

### Architecture Already Defined
- Schema: [tables/entities found, or "not yet defined"]
- API: [endpoints found, or "not yet defined"]
- Components: [component tree, or "not yet defined"]

### Progress
- [what's built and working]
- [what's partially done]
- [what's planned but not started]
- [what's not mentioned yet but needed based on requirements]

### Decisions Already Made
- [key conventions, patterns, or architectural choices already in code/docs]

### Gaps and Conflicts
- [anything missing that the requirements need]
- [any conflicts between existing code and stated requirements]
- [any existing code that doesn't follow the conventions in CLAUDE.md]
```

### How this feeds into Design

The exploration summary directly informs Step 3 (Design):

- **What exists stays** — don't redesign what's already built and working.
  Design around it.
- **Respect existing conventions** — if CLAUDE.md says "REST namespace:
  arsum/v1", don't propose a different namespace.
- **Fill gaps, don't rebuild** — if 3 of 8 phases are done, the plan starts
  at Phase 4, not Phase 1.
- **Flag conflicts early** — if existing code contradicts the requirements,
  surface it before designing. Let the user decide whether to refactor
  or adjust requirements.
- **Reuse existing Claude Code config** — if global skills cover WordPress
  or React patterns, don't recreate them as project skills. Reference them.

---

## Step 3 — Design the Architecture

Once requirements are gathered and the existing codebase is explored,
design the full technical architecture. Build on top of what exists —
never contradict decisions already made in code or documentation.

### 2.1 — Database Schema

For every entity, define:
- Table name, columns, types, constraints
- Primary keys, foreign keys, indexes
- Relationships (1:1, 1:N, N:N with junction tables)
- Triggers and computed columns if applicable
- RLS policies (if Supabase) or capability checks (if WordPress)

Present the schema as a clear table format with relationships diagrammed.

### 2.2 — API Design

Define every endpoint or function the app needs:
- Route/endpoint path and HTTP method
- Input parameters with types and validation rules
- Output shape
- Auth/permission requirements
- Error responses

Group endpoints by domain (e.g., tasks, clients, settings).

### 2.3 — File Structure

Design the complete project file tree including:
- Source code directories and key files
- Configuration files
- Build/output directories
- Documentation location
- Claude Code configuration (.claude/ directory)

Use the conventions from the matching stack profile in
`references/stack-profiles.md`.

### 2.4 — Component / Class Architecture

For frontend-heavy projects: define the component tree with data flow.
For backend-heavy projects: define the class hierarchy with responsibilities.

---

## Step 4 — Create the Phased Build Plan

Break the project into 5–8 sequential phases. Each phase must be:

1. **Self-contained** — Can be built and tested independently.
2. **Dependency-aware** — Only depends on phases that come before it.
3. **Testable** — Has clear success criteria that can be verified.
4. **Context-friendly** — Small enough to build in a single Claude Code session
   without hitting context limits.

### Phase structure template

For each phase, define:

```
## Phase N — [Title]

**Duration estimate:** X days
**Goal:** One sentence describing what this phase achieves.
**Depends on:** Phase(s) that must be complete first.

### Steps

N.1 — [Step title]
  - What to build
  - Key decisions or patterns to follow
  - Files to create or modify

N.2 — [Step title]
  ...

### Success criteria
- [ ] Criterion 1 (specific, testable)
- [ ] Criterion 2
- [ ] ...
```

### Phase ordering principles

Follow this general order (adapt to the project type):

1. **Scaffolding & Configuration** — Project init, dependencies, base config,
   database setup, auth.
2. **Data Layer** — Schema creation, migrations, seed data, API/REST
   foundation.
3. **Core Business Logic** — The main feature that makes the app useful.
   Build backend first, then connect frontend.
4. **Secondary Features** — Features that depend on the core being in place.
5. **UI/UX Polish** — Drag-and-drop, animations, responsive design,
   loading states, error handling.
6. **Reporting / Export** — PDF generation, analytics, dashboards.
7. **Testing & Security** — Comprehensive testing, security audit,
   performance review.
8. **Deployment & Polish** — Production config, final QA, documentation.

### Cross-cutting concerns to weave into every phase

- Input validation and sanitization from Phase 1
- Error handling patterns established in Phase 1, used everywhere
- Security checks (auth, permissions) in every endpoint from the start
- Loading states and feedback for every async operation

---

## Step 5 — Generate Output Files

Produce these deliverables. Read `references/output-templates.md` for
the exact format of each file.

### Required outputs

| File | Purpose |
|------|---------|
| `docs/DEVELOPMENT_PLAN.md` | Complete phased plan with all design decisions |
| `docs/DOCUMENTATION.md` | Technical reference (schema, API, architecture) |
| `docs/PROGRESS.md` | Phase tracker (all phases listed, all "Not Started") |
| `CLAUDE.md` | Project context file for Claude Code |

### Claude Code configuration outputs

| File | Purpose |
|------|---------|
| `.claude/skills/build-phase/SKILL.md` | `/build-phase` slash command |
| `.claude/skills/test-phase/SKILL.md` | `/test-phase` slash command |
| `.claude/skills/security-audit/SKILL.md` | `/security-audit` slash command |
| Project-specific skills | 1–3 skills based on the project's domain |

Read `references/claude-code-templates.md` for the exact content of each
Claude Code configuration file.

---

## Step 6 — The Build Loop

After the plan is approved, the user executes phases one at a time.
You are a junior developer — you build and submit for review, but you
never mark your own work as complete. Only the senior (the user) approves.

### Phase status flow

```
❌ Not Started → 🔧 In Progress → 👀 In Review → ✅ Complete
                                        ↓
                                  🔄 Changes Requested → 🔧 In Progress → 👀 In Review

Any active status → 🚫 Blocked (external dependency or question)
🚫 Blocked → 🔧 In Progress (once resolved)
```

### Status definitions

| Status | Emoji | Meaning |
|--------|-------|---------|
| Not Started | ❌ | Phase hasn't begun |
| In Progress | 🔧 | Claude is actively working on it |
| In Review | 👀 | Claude finished, waiting for user review |
| Changes Requested | 🔄 | User reviewed and requested modifications |
| Complete | ✅ | User approved AND /test-phase passed |
| Blocked | 🚫 | Cannot proceed — external dependency, question, or blocker |

### The loop

```
/build-phase Phase 1 — [Title]
  → Claude reads DEVELOPMENT_PLAN.md
  → Builds all steps in Phase 1
  → Updates PROGRESS.md to 👀 In Review
  → Summarizes what was built and asks the user to review

[User reviews the code]
  → If changes needed: user describes what to fix
  → Claude makes changes, updates PROGRESS.md to 🔄 Changes Requested
    while working, then back to 👀 In Review when resubmitted
  → Repeat until user approves

[User approves]
  → /test-phase Phase 1
  → Claude verifies success criteria
  → Reports pass/fail, fixes any issues
  → Only after all tests pass: updates PROGRESS.md to ✅ Complete

/clear  ← Reset context between phases

/build-phase Phase 2 — [Title]
  → Repeat
```

### Rules for the build loop

- **One phase per session.** Use `/clear` between phases to keep context
  clean. CLAUDE.md reloads automatically on the new session.
- **Never self-approve.** After building, set status to 👀 In Review and
  wait for the user to review. Never skip to ✅ Complete.
- **Changes requested loop.** When the user requests changes, set status
  to 🔄 Changes Requested, make the fixes, then set back to 👀 In Review.
- **Test only after approval.** Run `/test-phase` only after the user
  explicitly approves the phase. The test phase is the final gate.
- **Complete only after tests pass.** A phase reaches ✅ Complete only
  when the user has approved AND all success criteria pass.
- **Use Blocked when stuck.** If you hit a dependency, need a decision from
  the user, or can't proceed for any external reason, set the phase to
  🚫 Blocked and clearly explain what's blocking progress.
- **Update PROGRESS.md** at every status transition.
- **If a phase is too large** (takes more than one session), split it into
  sub-phases: Phase 3a, Phase 3b, etc.

---

## Adapting to Project Type

This skill works for any project type. The stack profile determines
which conventions, patterns, and tools apply.

Read `references/stack-profiles.md` to select the right profile based
on the user's project. The profiles currently cover:

- **WordPress Plugin** — PHP, REST API, Gutenberg, wp_options, post meta
- **Next.js + Supabase** — App Router, RLS, Zustand, Tailwind
- **General Web App** — Adapt patterns from the closest profile

When the user describes a project that doesn't match an existing profile,
create a lightweight ad-hoc profile by extracting the relevant patterns
from the closest match and adapting them.

---

## Presenting the Plan to the User

After generating all outputs:

1. Show a **summary table** of all phases with titles and durations.
2. Highlight any **design decisions you made** and why — give the user
   a chance to override them.
3. Ask if they want to **adjust, add, or remove any phases**.
4. Once approved, tell them to start with:
   ```
   /build-phase Phase 1 — [Title]
   ```

---

## Quality Checklist

Before delivering the plan, verify:

- [ ] Exploration was performed — existing code and docs were scanned
- [ ] Plan doesn't contradict existing architecture or conventions
- [ ] Existing Claude Code config (CLAUDE.md, skills, agents) is preserved
- [ ] Plan starts from current progress, not from scratch
- [ ] Global skills aren't duplicated as project skills
- [ ] Every feature from the requirements maps to at least one phase step
- [ ] No phase depends on a later phase
- [ ] Every phase has testable success criteria
- [ ] Status flow includes review gate (👀 In Review, 🔄 Changes Requested)
- [ ] /build-phase never sets ✅ Complete — only /test-phase after approval does
- [ ] Database schema covers all entities and relationships
- [ ] API design covers all CRUD + custom operations
- [ ] File structure is complete (no orphan references)
- [ ] CLAUDE.md is under 150 lines
- [ ] Security is addressed from Phase 1, not deferred to the end
- [ ] Error handling patterns are established early
