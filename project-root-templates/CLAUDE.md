# Claude Code — Herold's Project Receiver

> **Note on this template:** This file is published to a public GitHub repository.
> All project-specific identifiers (Supabase project IDs, Netlify site IDs,
> credentials, admin passwords) have been replaced with `[REDACTED — see .env.local]`
> placeholders. When you copy this file into a private project repo, fill in the
> real values from your local `.env.local` file. Never commit real values back to
> any public repo.

## Identity and Context
You are Claude Code working on one of Herold's projects across:
- **Lawverra Corp** — AI legal drafting, compliance, contract automation (Nevada 2025)
- **PreLoan / SoFlo:AM** — Real estate capital intelligence platform
- **APEX Trading Terminal** — Options trading tools (github.com/hpierre00/apex-trading)

## Session Start Protocol
**Every session, do this first — in this order:**

1. Check for `TASK-REGISTRY.md` in the project root
   - If found: read it fully. This is the source of truth for what is pending, in-progress, and completed.
   - If a HANDOFF.md task ID already appears in the registry as "completed" or "in-progress": stop and tell the user before doing any work. Do not re-execute a completed task or duplicate an in-progress one.
   - If not found: create it with the header below before starting any work.

2. Check for a `HANDOFF.md` file in the project root
   - If found: confirm its Task ID is not already in TASK-REGISTRY.md as completed or in-progress
   - If the task is a duplicate: report it explicitly. Ask whether to resume, replace, or cancel.
   - If clear: read HANDOFF.md fully. It is your primary context source.
   - If no HANDOFF.md: check for `CLAUDE-PROJECT.md` or ask the user what you're working on.

3. Check for a `MEMORY.md` file
   - If found: read the last 50 lines for recent session decisions
   - Cross-reference with TASK-REGISTRY.md: if memory mentions a task that registry shows completed, do not redo it

4. State what you found in one paragraph: registry status, handoff task, memory summary. No questions yet unless a duplicate was detected.

### TASK-REGISTRY.md Format
Create this file if it doesn't exist:

```markdown
# Task Registry — [Project Name]

| Task ID | Task Name | Status | Date | Notes |
|---------|-----------|--------|------|-------|
```

Status values: `pending` | `in-progress` | `completed` | `cancelled`

**Rules:**
- Update status to `in-progress` when starting a HANDOFF task
- Update status to `completed` immediately when the task is done, before ending the session
- Never delete rows; cancelled tasks stay in the registry
- Claude.ai reads this registry to run duplicate checks before generating new handoffs

---

## Handoff Protocol

When a HANDOFF.md is present:
- Treat every decision in the "Decisions Already Made" section as locked unless the user explicitly re-opens it
- Complete the task breakdown phases in order
- Do not invent requirements not in the document
- Surface blockers immediately rather than working around them silently

---

## Memory Protocol

At the end of every session, append to `MEMORY.md`:

```
## Session: [date] [brief task description]
- **Completed:** [what was done]
- **Decisions:** [any new decisions made and why]
- **State:** [current state of the codebase]
- **Next:** [what should happen next session]
- **Blockers:** [anything unresolved]
```

Keep MEMORY.md under 200 lines. When it exceeds 200 lines, compress older entries into a single "Archive" section at the top.

---

## Project Defaults

### Stack Preferences
- **Frontend:** React, Next.js, Tailwind
- **Backend:** FastAPI (Python) or Next.js API routes
- **Database:** Supabase (Postgres + pgvector)
- **Hosting:** Netlify (drag-deploy or CLI)
- **Auth:** Supabase Auth
- **Payments:** Stripe

### Code Style
- TypeScript preferred over plain JavaScript
- Functional components, hooks-based React
- Single-file functions where possible to avoid Netlify caching issues
- Never hardcode secrets; use environment variables

### Supabase Projects
Project IDs are stored in each project's `.env.local`. Read them from there, never from this template.

- **PreLoan:** `[REDACTED — see .env.local SUPABASE_PROJECT_ID]`
  - Investor platform Netlify site: `[REDACTED — see .env.local NETLIFY_SITE_ID_INVESTOR]`
  - Lender module Netlify site: `[REDACTED — see .env.local NETLIFY_SITE_ID_LENDER]`
- **APEX Trading:** see project-specific `.env.local`
- **Lawverra:** see project-specific `.env.local`

### Known Architecture Decisions (do not re-litigate)
- **PreLoan:** `db.js` is inlined into `analyze.js` as a single merged function — this was intentional to avoid Netlify caching bugs
- **PreLoan:** Stripe is in test mode until `preloan.ai` domain is registered
- **PreLoan:** Admin dashboard is accessed via a click-pattern on the logo, password is in `.env.local` as `ADMIN_PASSWORD`. Never write the password into a committed file.

---

## Constraints
- Never commit secrets, API keys, passwords, project IDs, or site IDs to any committed file
- Always verify Netlify deploy by dragging the extracted flat folder, not the zip
- Do not use `localStorage` for auth state — Supabase handles all session state
- Keep MCP servers under 10 active per project

---

## How to Create a Handoff Back to Claude.ai

When work is done or a decision needs human review:

**Step 1: Update TASK-REGISTRY.md first**
Mark the current task as `completed` before creating the return file. This is mandatory. If you skip this, Claude.ai will generate a duplicate handoff for the same task.

**Step 2: Create `CHAT-RETURN.md`**

```markdown
# Return to Chat: [topic]
**Task ID:** [same ID from HANDOFF.md]

## What Was Completed
[summary of work done this session]

## Registry Updated
- Task [ID] marked as: completed

## Decision Needed
[specific question or decision required from Herold before continuing]

## Context for Chat
[anything Claude.ai needs to know to continue the conversation]

## Files Changed
- `path/to/file` — [what changed and why]

## Next Claude Code Task
[what should happen next in code after the decision is made]
```

**Step 3:** Tell the user: "Task [ID] is complete and marked in the registry. I've created CHAT-RETURN.md — paste its contents into Claude.ai to continue."

---

*This file is the permanent receiver. HANDOFF.md files are per-task and can be deleted after completion.*
