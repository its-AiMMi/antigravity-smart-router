---
name: model-advisor
description: >-
  Scans active Antigravity projects, generates step-by-step model routing plans across Gemini 4 Hydrogen, Gemini 4 Carbon, Gemini 4 Neon, and Orchestrator mode, and creates or loads zero-loss Fresh-Chat Handoff packets when conversations grow large. Activate when the user asks which model to use, wants a multi-project status check, or wants to hand off / move a large conversation into a fresh chat without losing context.
---

# Multi-Project Smart Model Advisor & Fresh-Chat Handoff

Use this skill when the user wants:
1. A **multi-project pulse check** or **step-by-step roadmap model plan**.
2. A **Fresh-Chat Handoff packet** to move out of a long/heavy conversation into a brand-new chat with zero context loss and minimal token burn.

## 1. Multi-Project Pulse Scan

Run [project-pulse.ps1](./scripts/project-pulse.ps1) to inspect all registered Antigravity projects (branches, dirty file counts, touched paths like migrations/auth vs. UI/i18n, recent commits, `STATUS.md` notes, and existing handoff snapshots):

```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\.gemini\config\plugins\model-router\skills\model-advisor\scripts\project-pulse.ps1"
```

## 2. Saving a Zero-Loss Fresh-Chat Handoff Packet

When a conversation becomes heavy (`> 20 turns`, after heavy debugging logs, or at the end of a milestone), or when the user asks to move to a fresh chat:

1. Run [save-handoff.ps1](./scripts/save-handoff.ps1) (or write directly to `C:\Users\amirs\.gemini\config\handoffs\<project-slug>.md`) to snapshot the current repo git state + structured context outside the git tree (so `git status` stays clean):

```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\.gemini\config\plugins\model-router\skills\model-advisor\scripts\save-handoff.ps1" `
  -Project "SERVx" `
  -RepoPath "C:\Users\amirs\SERVz-repo" `
  -Goal "Complete advanced insights charts & analytics suite" `
  -Completed "Optimized responsive pure CSS layout and absolute-center HUDs" `
  -NextStep "Verify DB/API aggregation queries and commit remaining 46 modified files" `
  -RecommendedModel "Gemini 4 Carbon (High)"
```

2. Give the user a **1-click Copy-Paste Starter Prompt** to paste into their new conversation:

```text
Read C:\Users\amirs\.gemini\config\handoffs\<project-slug>.md and resume immediately from "Exact Next Step" end-to-end.
```

*(Tip: Remind the user they can also type `@` in the new chat to mention the previous conversation or attach files directly.)*
