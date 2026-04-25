---
name: handoff-to-code
description: Generate a structured Claude Code handoff document from the current claude.ai conversation. Use when the user says /handoff, "hand this off to code", "send to Claude Code", "take this to code", or when a task transitions from planning/design in chat to implementation in Claude Code. Produces a self-contained HANDOFF.md file Claude Code can load instantly with zero re-explanation.
---

# Handoff to Claude Code

The user wants to transfer work from this claude.ai conversation into a Claude Code session. Your job is to produce a single, self-contained HANDOFF.md that Claude Code can load as its first context file — no re-explanation needed, no assumptions, no missing pieces.

## What Makes a Good Handoff

Claude Code starts every session knowing nothing. A bad handoff forces the developer to re-explain everything. A good handoff means Claude Code reads one file and is immediately productive.

The handoff document must answer five questions Claude Code will have:
1. What am I building or fixing?
2. What decisions have already been made and why?
3. What is the current state of the codebase or project?
4. What exactly should I do first?
5. What constraints, preferences, and gotchas must I respect?

## Process

### Step 0: Duplicate check — do this before anything else
Before generating a handoff, scan the conversation for any mention of:
- A previous HANDOFF.md for this same task or feature
- A TASK-REGISTRY.md entry showing this task as "in-progress" or "completed"
- A CHAT-RETURN.md that already covers this work
- Any statement that Claude Code already handled or started this task

If a duplicate is detected:
- State clearly: "This task appears to already be in progress or completed. Here is what I found: [evidence]."
- Ask: "Do you want to create a new handoff anyway, resume the existing one, or mark the previous as cancelled?"
- Do not generate the HANDOFF.md until the user confirms.

If no duplicate is detected, proceed to Step 1.

### Step 1: Extract from conversation
Scan the full conversation for:
- The project name and what it does
- Tech stack (languages, frameworks, services, APIs)
- Decisions made and the reasoning behind them
- Work already completed vs. work still needed
- Any blockers, known issues, or constraints
- File paths, repo names, URLs, credentials references (not values)
- Preferred coding patterns or conventions mentioned

### Step 2: Identify the handoff task
What specifically needs to go to Claude Code? It may be:
- A feature to build
- A bug to fix
- A refactor to execute
- A new module or service to create
- An integration to wire up

State this as a single clear objective at the top of the document.

### Step 3: Write the HANDOFF.md

Use this exact structure:

---

```markdown
# HANDOFF: [Project Name] — [Task in 8 words or fewer]

**Generated:** [date]
**From:** Claude.ai conversation
**Status:** Ready for Claude Code
**Task ID:** [PROJECT-YYYYMMDD-NNN] ← unique ID, e.g. PRELOAN-20260425-001

---

## Objective
One paragraph. What Claude Code must accomplish in this session.
Be specific. Include success criteria.

## Project Context
- **What it is:** [one sentence]
- **Repo / location:** [path or URL]
- **Stack:** [languages, frameworks, key dependencies]
- **Live URLs:** [if applicable]
- **Key services:** [Supabase project ID, Stripe mode, etc.]

## Decisions Already Made
List decisions from the conversation that Claude Code must respect.
Include the reasoning so Claude Code doesn't re-litigate them.

- [Decision]: [why it was made]
- [Decision]: [why it was made]

## Current State
What exists right now. What is working. What is broken or incomplete.
Be precise. Reference actual file names and module names where known.

## Task Breakdown
Ordered list of what Claude Code should do. Phased if the task is large.

**Phase 1: [name]**
- [ ] Step one
- [ ] Step two

**Phase 2: [name]**
- [ ] Step three
- [ ] Step four

## Constraints and Preferences
Things Claude Code must not do or must always do.
- [constraint or preference]
- [constraint or preference]

## Files to Read First
Files Claude Code should load before starting work.
- `path/to/file.ext` — [why it matters]
- `path/to/file.ext` — [why it matters]

## Open Questions
Anything unresolved that Claude Code may need to decide or ask about.
- [question]

---

## On Completion
Claude Code must update TASK-REGISTRY.md with:
```
| [Task ID] | [task name] | completed | [date] | [one-line summary of what was done] |
```
Then delete this HANDOFF.md or move it to `handoffs/archive/`.

---
*Load this file at the start of your Claude Code session: `claude --context HANDOFF.md`*
*Check TASK-REGISTRY.md first to confirm this task is not already in progress.*
```

---

## Output Instructions

- Before producing anything, run Step 0 duplicate check
- Produce the complete HANDOFF.md as a code block the user can copy directly
- Generate a unique Task ID in format `[PROJECT]-[YYYYMMDD]-[NNN]` where NNN increments from 001
- After the HANDOFF.md block, produce a second code block: the TASK-REGISTRY.md row to add, formatted as a markdown table row the user can paste in
- Do not add commentary between the two blocks
- If critical information is missing (repo path, stack details), note it inside the Open Questions section rather than guessing
- Keep language terse and implementation-oriented: Claude Code is not reading prose, it's reading a spec

## TASK-REGISTRY.md Row Format

After every handoff, output this second block:

```markdown

| [Task ID] | [task name] | in-progress | [date] | [assigned to: Claude Code] |
```
