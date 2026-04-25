# claude-skills

Personal Claude Code skills library for Herold's projects across Lawverra, PreLoan, and APEX Trading.

This repo contains:

1. **Skills** in `skills/` — markdown SKILL.md files that define Claude Code behaviors. Install them into `~/.claude/skills/` with one command.
2. **Project root templates** in `project-root-templates/` — drop-in files (`CLAUDE.md`, `MEMORY.md`, `TASK-REGISTRY.md`) for individual project repos that establish the session start protocol, memory log, and task registry.

## Install skills on a new machine

```bash
git clone https://github.com/hpierre00/claude-skills.git
cd claude-skills
./install.sh
```

The install script is idempotent. It will skip any skill that already exists in `~/.claude/skills/`, so running it again only adds new ones.

## Available skills

### `handoff-to-code`

Generates a structured `HANDOFF.md` file from a claude.ai conversation that Claude Code can load as its first context file. Triggered when the user says `/handoff`, "hand this off to code," or similar phrases. Includes a duplicate-check protocol that scans `TASK-REGISTRY.md` to prevent re-running completed tasks.

See `skills/handoff-to-code/SKILL.md` for the full skill definition.

## Project root templates

When you start a new project repo (or want to retrofit an existing one), copy these three files to its root:

| File | Purpose |
|---|---|
| `CLAUDE.md` | Permanent receiver. Tells Claude Code how to start every session. Includes session start protocol, handoff protocol, memory protocol, and project defaults. |
| `MEMORY.md` | Append-only session log. Claude Code adds an entry at the end of every session summarizing what was done, decisions made, and what's next. |
| `TASK-REGISTRY.md` | Source of truth for all tasks across the project. Tracks task IDs, statuses, dates. Read first by Claude Code at session start; written to immediately when statuses change. Read by claude.ai when generating handoffs to prevent duplicates. |

```bash
cp project-root-templates/* /path/to/your-project/
```

After copying, edit `TASK-REGISTRY.md` to set the project name in the title, and edit `CLAUDE.md` to fill in any project-specific defaults from your local `.env.local` file. **Do not commit real Supabase project IDs, Netlify site IDs, or admin passwords back to a public repo.**

## The handoff workflow

The skill set implements a two-way protocol between claude.ai (where you plan and converse) and Claude Code (where you execute):

1. **Plan in claude.ai.** Discuss requirements, make decisions, set scope.
2. **Run `/handoff`.** claude.ai checks the conversation for duplicates against `TASK-REGISTRY.md`, then generates a self-contained `HANDOFF.md` and a registry row.
3. **Paste the registry row** into your project's `TASK-REGISTRY.md` and commit `HANDOFF.md` to the project root.
4. **Open Claude Code.** It reads `CLAUDE.md`, then `TASK-REGISTRY.md`, then `HANDOFF.md`, then `MEMORY.md`. Within a few seconds it knows exactly what to build.
5. **Claude Code completes the task** and updates `TASK-REGISTRY.md` to `completed`, then writes `CHAT-RETURN.md` describing what was done and what decisions need human review.
6. **Paste `CHAT-RETURN.md`** back into claude.ai. Continue the conversation.

This loop prevents the most common failure mode: rebuilding the same feature twice because two parallel sessions didn't know about each other.

## Security note

This is a public repository. The included `CLAUDE.md` template is **redacted** — all real Supabase project IDs, Netlify site IDs, and admin credentials have been replaced with `[REDACTED — see .env.local]` placeholders. When you copy the template into a private project repo, fill in real values from your local `.env.local` file. **Never commit real values to any public repo, including this one.**

If you contribute to this repo, follow the same rule: project IDs are infrastructure identifiers and should not be in public files.

## License

Private use. No license granted.
