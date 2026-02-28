# Output Templates

Exact formats for every file the improvement planner generates.

---

## docs/IMPROVEMENT_PLAN.md

```markdown
# [Project Name] — Improvement Plan

## Improvement Summary

**Project:** [Project Name]
**Improvement:** [One-line description of what's being improved]
**Type:** [New Feature | Enhancement | Refactor | Performance | Security | UX/UI | Bug Fix | Migration]
**Risk Level:** 🟢 Low | 🟡 Medium | 🔴 High

---

## Current State

[2-3 paragraphs describing the relevant parts of the current codebase.
What works, what doesn't, what's being changed and why.]

### Architecture (relevant parts)

```
[ASCII diagram or file tree showing the parts of the architecture
that this improvement touches]
```

### Current Behavior

[Describe the current behavior that will change, or the gap being filled.]

---

## Proposed Changes

### What changes

[Clear description of the changes being made. Be specific about what
is being added, modified, or removed.]

### What stays the same

[Explicitly list major features/behaviors that will NOT change.
This serves as a regression contract.]

---

## Impact Analysis

### Files Affected

| File | Action | Changes |
|------|--------|---------|
| path/to/file.ext | Create | [what this new file does] |
| path/to/existing.ext | Modify | [what changes and why] |
| path/to/old.ext | Delete | [why it's being removed] |

### Dependencies

| Type | Details |
|------|---------|
| New packages | [list or "none"] |
| Package upgrades | [list or "none"] |
| Database changes | [describe migrations or "none"] |
| Config changes | [new env vars, settings, or "none"] |
| External services | [new API integrations or "none"] |

### Breaking Changes

[List any breaking changes, or "None — fully backward compatible"]

### Risk Assessment

| Change | Risk | Reason | Mitigation |
|--------|------|--------|------------|
| [change] | 🟢/🟡/🔴 | [why] | [how to reduce risk] |

---

## Phase 1 — [Title]

**Goal:** [one sentence]
**Depends on:** None
**Risk level:** 🟢 Low | 🟡 Medium | 🔴 High

### Steps

#### 1.1 — [Step title]
- What to change
- Key decisions or patterns to follow
- Files to create or modify

#### 1.2 — [Step title]
...

### Success Criteria
- [ ] [Specific, testable criterion]
- [ ] [Regression check: existing feature X still works]
- [ ] ...

### Rollback
- [How to undo this phase]

---

## Phase 2 — [Title]

[Same structure as Phase 1]

---

[Repeat for all phases — typically 3 to 5]

---

## Rollback Strategy

### Full rollback (undo entire improvement)

[Step-by-step instructions to revert all changes if the improvement
needs to be completely undone after partial or full implementation.]

### Per-phase rollback

| Phase | Rollback method |
|-------|----------------|
| Phase 1 | [how to undo] |
| Phase 2 | [how to undo] |
| ... | ... |
```

---

## docs/PROGRESS.md

### When creating new (no existing PROGRESS.md)

```markdown
# [Project Name] — Progress Tracker

## Current Improvement: [Improvement title]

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

### When updating existing PROGRESS.md

Add a new section below the existing phases:

```markdown
---

## Improvement: [Improvement title]
_Started: [date]_

| # | Phase | Status | Completed |
|---|-------|--------|-----------|
| 1 | [Phase 1 title] | ❌ Not Started | — |
| 2 | [Phase 2 title] | ❌ Not Started | — |
| ... | ... | ... | ... |
```

Do NOT overwrite existing progress sections. They are historical records.

---

## CLAUDE.md updates

When the improvement requires updating CLAUDE.md, follow these rules:

- Only add or modify lines relevant to the improvement
- Never delete existing conventions unless they directly conflict
- Keep total file under 150 lines
- Add a comment indicating what improvement introduced the change

Example addition:

```markdown
## Key Patterns
- [existing patterns stay]
- Cache invalidation: always invalidate on write, TTL of 5min for reads
  <!-- Added by improvement: caching layer -->
```

---

## docs/DOCUMENTATION.md updates

When updating existing documentation:

- Only modify sections affected by the improvement
- Add new sections if the improvement introduces new concepts
- Don't rewrite unaffected sections
- Update the architecture diagram if the structure changed

If DOCUMENTATION.md doesn't exist, only create it if the improvement is
substantial enough to warrant it (new API endpoints, new data model, etc.).
