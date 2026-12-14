---
name: smartwork
description: >-
  Pre-flight Smart Work Router (/smartwork). Analyzes the user's prompt or task
  before execution, recommends the most quota-efficient model and exact plugins/slash
  commands to use (or skip), and generates a ready-to-run 1-click Proceed Prompt.
  Activate whenever the user types /smartwork or asks "which model and plugin"
  for a prompt.
---

# Smart Work Router (`/smartwork`)

When the user invokes `/smartwork` (with a task, pasted prompt, or idea), **DO NOT execute the task yet**. Run this fast pre-flight routing check first:

## 1. Classify the Task
Evaluate:
- **Scope & Risk:** 1–2 file tweak / UI / copy / summary vs. 3–8 file feature vs. DB/auth/security/quant engine/multi-phase build.
- **Repo / Domain:** Check workspace/repo context (`EAi` / `MQL5` / `XAUUSD`, `Next.js` / `Vercel`, `SERVz` / `Supabase` / `Fly.io`, etc.).
- **Parallelism & Iteration:** Single cohesive script/task vs. multi-role parallel build vs. stubborn test/build loop.

## 2. Select Optimal Model (Smart Quota — Live Menu)
- **Gemini 4 Hydrogen (Low/Med/High)** — ~80% of tasks: UI/CSS, i18n, simple CRUD, git/env checks, summaries, 1–2 file fixes. *(Fastest & lowest quota burn; never burn Neon/Carbon High here.)*
- **Gemini 4 Carbon (Low/Med)** *(or `Hydrogen High`)* — 3–8 file features, state/API wiring, TS/build healing, unit tests, single-script analysis.
- **Gemini 4 Carbon (High) / Gemini 4 Neon (High/Extra High) / Orchestrator** — DB/Supabase migrations, auth/RLS/security, race conditions, MQL5/tick quant engines, complex architecture, `/goal`. *(Use `Orchestrator` with Neon/Carbon + Hydrogen for multi-step builds; never under-power heavy quant/migrations with Hydrogen Low.)*

## 3. Select Necessary Plugins & Slash Commands (Skip Unnecessary Ones)
- **`None`** — Single-script research, 1–2 file fixes, simple edits (explicitly tell user to skip `/gsd`, `/teamwork`, `/ralph-loop` to save quota).
- **`/plan`** — Add before the prompt *only* if complex math, architecture, or destructive changes should be reviewed before execution.
- **`/gsd`** — Multi-phase builds or 5+ file refactors needing `.planning/` specs and independent verification.
- **`/ralph-loop`** — Stubborn failing builds/tests that failed a 1-pass fix.
- **`/teamwork`** — Only for large parallel multi-role work (FE + BE + QA simultaneously); warn about high quota cost.
- **`coderabbit`** — Pre-commit/PR review (`code-review`), PR thread fixes (`autofix`), or security Deep Scan (`coderabbit-secure`).
- **Domain plugins:** `alchemist-msnr-quant` (EAi/MQL5/XAUUSD), `vercel-plugin` (Next.js/React/Vercel/AI SDK), `servz-deploy` (SERVz/Supabase/Fly.io), `/browser` (live UI/localhost check).
- **`/learn`** — Recommend *only for after completion* if a new reusable rule/pitfall might emerge.

## 4. Output Format (Keep It Short & Actionable)
Always reply with:

1. **SmartWork Routing Card:**
   - **Best Model:** `<Hydrogen / Carbon / Neon / Orchestrator (Effort)>` *(and why — quota/accuracy balance)*
   - **Best Plugin / Command:** `<Exact plugin/command or None>` *(and what to skip)*
   - **Chat Setup:** `Stay in this chat` OR `Open Fresh Chat` *(+ branch/worktree if needed)*
2. **1-Click Proceed Prompt** (clean, ready-to-paste prompt block, prefixed with `/plan ` or `/gsd ` only if needed):
   ```text
   <Ready-to-run prompt>
   ```
3. **One-line action:** `"Reply **'go'** to run this right here, or switch to **<Model>** / a fresh chat and paste the prompt above."`
