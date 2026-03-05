---
name: google-workspace-cli
description: Integrate and operate Google Workspace CLI (gws) for Gmail, Calendar, Drive automation from OpenClaw. Use when user asks to connect Google Workspace, run mailbox/calendar checks, fetch Drive files, or set up agent-friendly JSON workflows.
---

# Google Workspace CLI Skill

Command: `/gws`

## What this skill does
- Installs and verifies `@googleworkspace/cli` (`gws`)
- Helps bootstrap auth (`gws auth setup`, `gws auth login`)
- Provides safe command templates for:
  - Gmail reads/search
  - Calendar events checks
  - Drive file listing/search
- Outputs JSON-first for agent automation

## Usage

```bash
/gws status
/gws install
/gws auth setup
/gws auth login --scopes drive,gmail,calendar
/gws drive recent 10
/gws gmail unread 20
/gws calendar next 24h
```

## Quick command mapping

- `/gws status` → verify `gws` binary + auth state
- `/gws install` → install via npm (`npm i -g @googleworkspace/cli`)
- `/gws auth setup` → interactive GCP/OAuth bootstrap
- `/gws auth login --scopes ...` → constrained scope login
- `/gws drive recent <N>` → `gws drive files list --params '{"pageSize": N}'`
- `/gws gmail unread <N>` → `gws gmail users messages list ...`
- `/gws calendar next <window>` → query upcoming events

## Security defaults
- Prefer minimal scopes (`drive,gmail,calendar`) over broad presets
- Never store raw tokens in workspace files
- Use separate account/profile for automation workloads
- Prefer read-only operations unless user explicitly asks write actions

## Files
- `scripts/gws-skill.sh` — helper wrapper
- `references/commands.md` — ready-to-use command examples
- `README.md` — setup and troubleshooting
