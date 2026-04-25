# Security Policy

## What goes here, what doesn't

**This repo is public.** The skill files and templates are designed to be safe to publish. To keep them safe, follow these rules when contributing:

### Never commit
- API keys, tokens, or secrets of any kind
- Supabase project IDs (they appear in URLs but should not be in committed files)
- Netlify site IDs
- Stripe webhook secrets, API keys, or restricted keys
- Admin passwords, database credentials, or any auth material
- Personal email addresses, phone numbers, or contact info beyond the repo owner's GitHub handle

### How project-specific values are handled
The `CLAUDE.md` template in `project-root-templates/` references project IDs and site IDs as `[REDACTED — see .env.local]` placeholders. When you copy the template into a real project repo, you fill in the real values from a local `.env.local` file that is never committed.

The `.gitignore` in this repo blocks all `.env*` files except `.env.example` (which holds documented example values, not real ones).

## Reporting a vulnerability or accidental disclosure

If you find a credential, API key, or other sensitive value committed to this repo:

1. Do not open a public issue describing the disclosure
2. Email the repo owner directly
3. The maintainer will rotate the affected credential immediately and force-push a sanitized history

## Rotation policy

If a credential is ever committed:
- Rotate the credential at the source (Supabase, Netlify, Stripe, GitHub, etc.)
- Force-push a sanitized git history removing the credential from all commits
- Audit logs at the affected service for any unauthorized use during the window
