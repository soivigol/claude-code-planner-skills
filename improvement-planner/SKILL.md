---
name: improvement-planner
description: >
  Plan improvements, new features, refactors, or optimizations for an existing
  software project. Analyzes the current codebase, assesses impact, and generates
  a phased improvement plan with review workflow. Use this skill when the user says
  things like "plan an improvement", "add a feature to...", "refactor...",
  "optimize...", "improve the...", "plan changes to...", "I want to change...",
  "upgrade...", "fix the architecture of...", or any variation of modifying,
  enhancing, or extending an existing project. Do NOT use for brand-new projects —
  use project-planner instead.
---

# Improvement Planner

Plan and execute improvements to an existing codebase — analyze first, change
safely, verify everything.

## Philosophy

Improving an existing project is fundamentally different from building one from
scratch. The codebase already has architecture, conventions, dependencies, and
users. Every change must respect what exists, minimize risk, and be reversible.
You are a junior developer — you analyze, propose, and build, but the senior
(the user) reviews and approves every phase.

---

## Workflow Overview

```
1. ANALYZE → Deep scan of the existing codebase
2. SCOPE   → Understand what the user wants to change
3. IMPACT  → Map affected files, dependencies, and risks
4. PLAN    → Break into sequential phases with rollback steps
5. OUTPUT  → Generate improvement plan + update project docs
6. BUILD   → Execute phase by phase with /build-phase
7. VERIFY  → Test each phase with /test-phase after user approval
```

---

## Step 1 — Analyze the Existing Codebase

Before proposing any changes, deeply understand what exists. This is the most
critical step — skipping it leads to plans that break existing functionality.

### What to scan

Use the explorer agent if available, or scan manually in this order:

#### 1a — Project root inventory

Scan the root directory and list every file and folder. Identify:
- Project type markers (plugin header in .php, package.json, composer.json, etc.)
- Existing documentation (README, docs/, CHANGELOG, any .md files)
- Configuration files (.env, .env.example, tsconfig, tailwind.config, phpcs.xml)
- Build artifacts (node_modules/, vendor/, build/, .next/)
- Version control (.git, .gitignore, recent commit history)

#### 1b — Existing Claude Code configuration

Check for Claude Code setup already in place:
- `CLAUDE.md` in project root — read fully, note conventions
- `.claude/` directory — list all skills and agents
- `.claude/skills/*/SKILL.md` — read each skill
- `.claude/agents/*.md` — read each agent
- `~/.claude/skills/` and `~/.claude/agents/` — note global skills/agents
  (don't recreate these)

#### 1c — Documentation and plans

Look for existing project documentation:
- `docs/DEVELOPMENT_PLAN.md` — existing phased plan
- `docs/IMPROVEMENT_PLAN.md` — previous improvement plans
- `docs/DOCUMENTATION.md` — technical reference
- `docs/PROGRESS.md` — current progress
- Any API docs, schema docs, architecture decision records

Read these fully. They represent decisions already made.

#### 1d — Source code architecture

Analyze the codebase structure:
- **File structure** — map every source file with a one-line purpose
- **Database/schema** — tables, migrations, models, meta keys, option keys
- **API surface** — endpoints, routes, REST registrations, server actions
- **Components/classes** — architecture, what's built, what's stubbed
- **Dependencies** — what's installed (package.json, composer.json, etc.)
- **Tests** — existing test files, coverage, test framework
- **Tech debt** — known issues, TODO comments, deprecated patterns,
  inconsistencies

#### 1e — Patterns and conventions

Identify the project's established patterns:
- Naming conventions (files, classes, functions, variables)
- Error handling approach
- State management patterns
- Data flow patterns
- Code organization style (by feature, by layer, hybrid)

#### 1f — Stack-specific scan

**WordPress plugins/themes:**
- Every `add_action()` / `add_filter()` with hook name and priority
- Every `register_rest_route()` with method, path, permission callback
- Every `register_post_meta()` / `register_setting()`
- Every `wp_enqueue_script()` / `wp_enqueue_style()` with dependencies
- Cron events via `wp_schedule_event()`

**React/Next.js apps:**
- Zustand stores / Context providers / Redux slices — shape and actions
- Custom hooks — name, parameters, return type
- Data fetching patterns — server components, SWR, React Query
- Route structure — pages, layouts, route groups

### Analysis output

Produce a structured summary (keep under 200 lines):

```
## Codebase Analysis

### Project: [Name]
### Type: [WordPress Plugin | Next.js App | etc.]
### Stack: [detected tech stack with versions]

### Architecture Overview
- [How the codebase is organized]
- [Key architectural decisions in place]
- [Data flow description]

### Current State
- [X files across Y directories]
- [Key files and their roles]
- [What's working well]
- [Known issues or tech debt]

### Test Coverage
- [Test framework in use]
- [What's tested, what's not]
- [Test quality assessment]

### Claude Code Setup
- CLAUDE.md: [exists/missing] — [summary if exists]
- Skills: [list existing skills]
- Agents: [list existing agents]

### Conventions in Use
- [Naming patterns]
- [Error handling approach]
- [Code organization style]
- [Key patterns that any change must follow]
```

---

## Step 2 — Scope the Improvement

Understand exactly what the user wants to change. Extract as much as possible
from their initial message, then ask targeted questions to fill gaps.

### Information to collect

**Improvement type**: Categorize the change:
- **New feature** — adding functionality that doesn't exist
- **Enhancement** — improving existing functionality
- **Refactor** — restructuring without changing behavior
- **Performance** — optimizing speed, memory, or efficiency
- **Security** — hardening, fixing vulnerabilities
- **UX/UI** — improving user experience or interface
- **Bug fix** — fixing incorrect behavior (for complex multi-phase fixes)
- **Migration** — upgrading dependencies, changing tech stack components

**Desired outcome**: What should the project look like after the improvement?
What problem does this solve?

**Constraints**: Any limitations?
- Must maintain backward compatibility?
- Must not change the public API?
- Must not require a database migration?
- Time or scope constraints?

**Priority**: If multiple improvements are requested, which order matters?

### Interview rules

- Extract answers from the conversation first — don't re-ask what the user
  already told you.
- Ask a maximum of 5 questions at a time, grouped by topic.
- When in doubt about a technical decision, propose a default based on the
  existing codebase patterns and explain why.
- Reference the codebase analysis to inform your questions — don't ask about
  things you already discovered.

---

## Step 3 — Impact Analysis

Before planning the implementation, map the full impact of the proposed changes.
This prevents surprises during implementation.

### 3a — Affected files

List every file that will need to be:
- **Created** — new files needed
- **Modified** — existing files that need changes
- **Deleted** — files that become obsolete (rare — confirm with user)

For each modified file, describe what changes are needed and why.

### 3b — Dependency mapping

Identify:
- **Internal dependencies** — what other code depends on the files being changed?
  Will those need updates too?
- **External dependencies** — do we need new packages? Do existing packages
  need upgrading?
- **Database changes** — schema changes, migrations, data backfilling?
- **Configuration changes** — new env vars, settings, build config?

### 3c — Risk assessment

For each major change, assess:

| Change | Risk Level | Reason | Mitigation |
|--------|-----------|--------|------------|
| [change] | 🟢 Low / 🟡 Medium / 🔴 High | [why] | [how to reduce risk] |

Risk factors:
- **Breaking changes** — does this change any public API, data format, or
  user-facing behavior?
- **Data loss potential** — could this corrupt or lose existing data?
- **Rollback difficulty** — how hard is it to undo this change?
- **Blast radius** — how many features/components are affected?

### 3d — Rollback strategy

For each phase, define how to undo the changes if something goes wrong:
- Git-based rollback (revert commits)
- Database rollback (down migrations)
- Feature flags (if applicable)
- Data backup requirements

### Impact summary

```
## Impact Summary

### Scope
- [X] files to create
- [Y] files to modify
- [Z] files to delete

### Dependencies
- New packages: [list or "none"]
- Upgrades needed: [list or "none"]
- Database changes: [yes/no — describe if yes]

### Risk Level: [🟢 Low | 🟡 Medium | 🔴 High]
### Reason: [one sentence explaining the overall risk]

### Breaking Changes: [yes/no — describe if yes]
### Rollback Strategy: [brief description]
```

Present this to the user for confirmation before proceeding to planning.

---

## Step 4 — Create the Phased Improvement Plan

Break the improvement into 3–5 sequential phases. Each phase must be:

1. **Self-contained** — can be built and tested independently
2. **Dependency-aware** — only depends on phases that come before it
3. **Testable** — has clear success criteria that can be verified
4. **Reversible** — can be rolled back without affecting other phases
5. **Context-friendly** — small enough to build in a single Claude Code session

### Phase structure template

```
## Phase N — [Title]

**Goal:** One sentence describing what this phase achieves.
**Depends on:** Phase(s) that must be complete first.
**Risk level:** 🟢 Low | 🟡 Medium | 🔴 High

### Steps

N.1 — [Step title]
  - What to change
  - Key decisions or patterns to follow
  - Files to create or modify

N.2 — [Step title]
  ...

### Success Criteria
- [ ] Criterion 1 (specific, testable)
- [ ] Criterion 2
- [ ] Existing functionality X still works (regression check)
- [ ] ...

### Rollback
- [How to undo this phase if needed]
```

### Phase ordering principles for improvements

Follow this general order (adapt to the specific improvement):

1. **Preparation** — Create feature branch, backup data if needed, add
   missing tests for code that will change (safety net).
2. **Foundation** — Schema changes, new dependencies, configuration updates,
   new base classes or utilities.
3. **Core Change** — The main modification. Build the new behavior or refactor
   the existing code.
4. **Integration** — Connect the changes to existing code. Update consumers,
   fix broken references, update imports.
5. **Polish & Cleanup** — Remove old code (if replacing), update documentation,
   final UI/UX adjustments.

### Cross-cutting concerns

Weave these into every phase:
- Regression testing — verify existing features still work after each phase
- Backward compatibility — maintain unless explicitly approved to break
- Documentation updates — keep docs in sync with changes
- Security — don't introduce new vulnerabilities while changing code

---

## Step 5 — Generate Output Files

### Required outputs

| File | Purpose |
|------|---------|
| `docs/IMPROVEMENT_PLAN.md` | Complete phased improvement plan |
| `docs/PROGRESS.md` | Phase tracker (update if exists, create if not) |

Read `references/output-templates.md` for the exact format of each file.

### Conditional outputs

| File | When to create/update |
|------|----------------------|
| `CLAUDE.md` | Update if conventions change, create if missing |
| `docs/DOCUMENTATION.md` | Update if architecture changes |
| `.claude/skills/build-phase/SKILL.md` | Create if doesn't exist |
| `.claude/skills/test-phase/SKILL.md` | Create if doesn't exist |
| `.claude/skills/security-audit/SKILL.md` | Create if doesn't exist |

For build-phase, test-phase, and security-audit templates, reference
the project-planner's shared templates at:
`~/.claude/skills/project-planner/references/claude-code-templates.md`

For stack-specific conventions, reference:
`~/.claude/skills/project-planner/references/stack-profiles.md`

### Rules for updating existing files

- **PROGRESS.md** — if it exists with phases from a previous plan, add the
  improvement phases as a new section, don't overwrite existing progress.
- **CLAUDE.md** — only add or modify lines relevant to the improvement.
  Never delete existing conventions unless they conflict.
- **DOCUMENTATION.md** — update the sections affected by the improvement.
  Don't rewrite unaffected sections.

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

Any active status → 🚫 Blocked (when an external dependency or question prevents progress)
🚫 Blocked → 🔧 In Progress (once the blocker is resolved)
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
  → Claude reads IMPROVEMENT_PLAN.md
  → Builds all steps in Phase 1
  → Updates PROGRESS.md to 👀 In Review
  → Presents a Review Summary and asks the user to review

[User reviews the code]
  → If changes needed: user describes what to fix
  → Claude updates PROGRESS.md to 🔄 Changes Requested
  → Claude makes changes
  → Claude updates PROGRESS.md back to 👀 In Review
  → Repeat until user approves

[User approves]
  → /test-phase Phase 1
  → Claude verifies success criteria + regression checks
  → Reports pass/fail, fixes any issues
  → Only after all tests pass: updates PROGRESS.md to ✅ Complete

/clear  ← Reset context between phases

/build-phase Phase 2 — [Title]
  → Repeat
```

### Review Summary format

When moving a phase to 👀 In Review, present:

```
## Phase N — Ready for Review 👀

### What was done
- [Bullet list of changes made]

### Files changed
- path/to/file.ext (new | modified | deleted)
- ...

### Regression check
- [Existing feature X] — verified still working
- [Existing feature Y] — verified still working

### Notes / concerns
- [Anything the user should pay attention to]
- [Decisions made during implementation that need confirmation]

Waiting for your review. Let me know if you'd like changes or if this
is approved.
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
- **Regression first.** Before modifying any file, verify the existing
  functionality that file supports. After modifying, verify it still works.
- **Update PROGRESS.md** at every status transition.
- **If a phase is too large** (takes more than one session), split it into
  sub-phases: Phase 2a, Phase 2b, etc.

---

## Step 7 — Verify and Close

After all phases are complete:

1. Run `/test-phase` on the full improvement (not just the last phase).
2. Run `/security-audit` if the improvement touched auth, data, or APIs.
3. Verify all regression checks pass.
4. Update `docs/DOCUMENTATION.md` if architecture changed.
5. Update `CLAUDE.md` if new conventions were established.
6. Present a final summary of everything that was changed.

---

## Adapting to Project Type

This skill works for any project type. Use the stack profiles from
`~/.claude/skills/project-planner/references/stack-profiles.md` to
determine which conventions and patterns apply.

When the existing codebase doesn't match a known profile, extract
conventions from the codebase analysis (Step 1) instead.

---

## Presenting the Plan to the User

After generating the improvement plan:

1. Show the **Impact Summary** — affected files, risk level, breaking changes.
2. Show a **summary table** of all phases with titles and risk levels.
3. Highlight any **design decisions you made** and why — give the user
   a chance to override them.
4. Ask if they want to **adjust, add, or remove any phases**.
5. Once approved, tell them to start with:
   ```
   /build-phase Phase 1 — [Title]
   ```

---

## Quality Checklist

Before delivering the plan, verify:

- [ ] Codebase analysis was thorough — existing code deeply understood
- [ ] Plan doesn't contradict existing architecture or conventions
- [ ] Impact analysis is complete — all affected files identified
- [ ] Risk levels are honest — not downplayed
- [ ] Rollback strategy exists for every phase
- [ ] Regression checks are included in every phase's success criteria
- [ ] Existing tests still pass after each phase
- [ ] No phase depends on a later phase
- [ ] Every phase has testable success criteria
- [ ] Backward compatibility is maintained (or breaking changes are flagged)
- [ ] Existing Claude Code config is preserved and respected
- [ ] Documentation updates are included where needed
- [ ] Security is not degraded by any change
