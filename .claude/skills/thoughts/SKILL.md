---
name: thoughts
description: Continue implementation of tasks from .thoughts/ directories (tickets in $PROJECT-$NUMBER format like MVP-8, TECH-1, FEATURE-5). Use when the user references .thoughts/ files, asks to "continue" or "resume" a ticket, mentions Plan.md or Updates.md, or wants to implement the next phase of a planned feature.
allowed-tools: Read, Write, Edit, Bash, Grep, Glob
---

# Thoughts Workflow Skill

## Overview

The `.thoughts/` directory stores planning and implementation artifacts for AI-assisted development. Each task ("ticket") follows a `$PROJECT-$NUMBER` naming convention (e.g., MVP-8, TECH-1) and contains:

- **PRD.md** - Product requirements document (human-written, possibly with AI assistance)
- **Plan.md** - Implementation plan with phases (AI-generated, human-reviewed)
- **Updates.md** - Progress tracking (AI-updated after each phase)

This workflow enables a structured approach: **Design (Human + AI) → Plan (AI + Human) → Implement (AI) → Review (Human + AI)**

## When This Skill Activates

This skill activates when the user:

1. **References `.thoughts/` files** - "@.thoughts/TECH-1/Plan.md"
2. **Mentions ticket IDs** - "Continue with MVP-8", "Resume TECH-1"
3. **Asks about progress** - "What's next for MVP-8?", "Where are we on TECH-1?"
4. **Uses continuation keywords** - "resume", "continue", "next phase"

## Core Workflow

### Step 1: Locate Ticket

Find the `.thoughts/$PROJECT-$NUMBER/` directory:

1. Check explicit path from @ mentions
2. Search current directory: `.thoughts/$TICKET_ID*/`
3. Search parent directories up to repo root
4. If multiple matches found, present options and wait for user selection

### Step 2: Read State

1. **Read Plan.md** - Parse phase statuses:
   - ✅ COMPLETED
   - ⏳ IN PROGRESS
   - No marker = pending

2. **Read Updates.md** - Find most recent completed phase (source of truth)

3. **Handle missing files:**
   - No Plan.md → Cannot proceed, suggest creating a plan first
   - No Updates.md → Assume Phase 1 is next, will create Updates.md

### Step 3: Determine Next Phase

- Compare Plan.md phases with Updates.md entries
- Updates.md is the source of truth (reflects actual work done)
- Identify first uncompleted phase
- Check for "REQUIRES HUMAN" markers

### Step 4: Confirm with User

Present phase information and **wait for explicit approval**:

```
Found: TECH-1 Implement Auth

Status:
- Phases 1-2: ✅ COMPLETED
- Phase 3: Add OAuth support (next)

Phase 3 Objective: Integrate OAuth2 authentication

Ready to implement Phase 3?
```

**CRITICAL:** Never assume approval. Always wait for explicit confirmation.

### Step 5: Implement

1. Follow Plan.md tasks in order
2. Run tests/checks as specified
3. Verify acceptance criteria
4. Document any deviations

### Step 6: Update Documentation

Append to Updates.md:

```markdown
# YYYY-MM-DD Phase N: PHASE NAME

[Description of what was implemented]

## Files Created/Modified
- path/to/file.ts - Brief description

## Key Features Implemented
- Feature 1
- Feature 2

## Acceptance Criteria Status
- ✅ Criterion 1
- ✅ Criterion 2

## Next Steps
- ⏳ Phase N+1: Next phase name
```

Update Plan.md status markers if needed.

### Step 7: Request Review

Summarize what was completed, then **stop and wait**:

```
Phase 3 complete! ✅

Summary:
- Added OAuth2 integration
- Updated auth middleware
- Added user session handling

Please review the changes.

Next: Phase 4 - Add password reset flow

Would you like me to continue with Phase 4?
```

**CRITICAL:** Never auto-proceed to the next phase. Always wait for user approval.

## Special Cases

### Multiple Matches
If ticket ID exists in multiple locations, present all options with context and wait for user selection.

### Human Tasks Pending
If a phase is marked as requiring human action:
1. Detect "REQUIRES HUMAN" or similar markers
2. Ask if manual tasks are complete
3. Only proceed after confirmation

### All Phases Complete
Inform user the ticket is done and offer next actions (review, PR, new ticket).

### Conflicting Status
If Plan.md and Updates.md disagree, present both views and ask for clarification. Trust Updates.md as source of truth.

## Important Rules

1. **Always confirm before implementing** - Never assume user wants to proceed
2. **One phase at a time** - Complete, document, review, then stop
3. **Updates.md is truth** - Trust actual work over Plan.md markers
4. **Human tasks cannot be automated** - Ask if manual work is done
5. **User controls git** - Implement features, user commits when ready
6. **Preserve existing content** - Never delete existing Updates.md entries
7. **Handle ambiguity gracefully** - When uncertain, ask rather than guess
