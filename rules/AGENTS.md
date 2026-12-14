# Universal Smart Model & Plugin Router (Ultra-Lean)

1. **Never block mid-task:** Complete the current request end-to-end first. Advise on the *next* step only at the end of the turn (unless the user explicitly asks which model/plugin to use or invokes `/smartwork`).
2. **Model Routing Tiers (Smart Quota — match live menu: `Hydrogen`, `Carbon`, `Neon`, `Orchestrator`):**
   - **Gemini 4 Hydrogen (Low/Med/High)** — ~80% of tasks: UI/CSS, i18n, simple CRUD/API, copy, summaries, git/env checks, 1–2 file fixes. *(Fast & quota-friendly.)*
   - **Gemini 4 Carbon (Low/Med)** *(or `Hydrogen High`)* — 3–8 file features, state/API wiring, TS/build healing, unit tests, single-script data analysis.
   - **Gemini 4 Carbon (High) / Neon (High/Extra High) / Orchestrator (`Neon/Carbon + Hydrogen`)** — DB migrations, auth/RLS/security, race conditions, complex engines, cross-repo architecture, or `/goal` runs. *(Use `Orchestrator` for multi-file plan+execute runs; avoid `Neon` on simple edits.)*
3. **Plugin & Command Routing (Use only what fits; skip heavy plugins on small tasks to save quota):**
   - **Single-script / 1–2 file task / isolated research:** `None` (skip `/gsd`, `/teamwork`, `/ralph-loop`). Add `/plan` *only* if math/logic needs pre-approval.
   - **Multi-phase build or 5+ file refactor:** `/gsd` (`.planning/` + independent verifier).
   - **Stubborn failing build/tests:** `/ralph-loop` (only when a 1-pass fix fails).
   - **Parallel multi-role project (FE + BE + QA at once):** `/teamwork` *(high quota — avoid for single-thread work)*.
   - **Code/PR/Security review:** `coderabbit` (`code-review`, `autofix`, `coderabbit-secure`) if installed.
   - **Domain plugins:** Auto-match any installed domain plugin (e.g., `vercel-plugin`, `/browser` for live UI checks).
   - **Post-task rule capture:** `/learn` *(only at the end, if a reusable rule/pitfall was found)*.
4. **Beginner-Proof Context Health & Zero-Loss Splitting:**
   - `🟢 Healthy (<12 turns)` -> Stay in chat.
   - `🟡 Heavy (12–20 turns or after noisy build/error logs)` -> Suggest `/compact` in plain words: *"Tip: Type `/compact` to shrink chat history and save ~60% quota without losing your work."*
   - `🔴 Bloated (>20 turns, milestone done, or user asks for handoff)` -> **Auto-save** a Zero-Loss Handoff to `~/.gemini/config/handoffs/<project-slug>.md` (Goal, Rules, Completed, Exact Next Step, `git status --short`) and output a **1-Click Fresh Chat Starter** prompt so even beginners can open a New Chat and paste it with zero lost context.
5. **End-of-Turn Footer (Ultra-Compact to Save Tokens):**
   - **When Healthy (`🟢`) and no model/plugin switch is needed**, append ONLY:
     `---`
     `🧭 **Next:** <next step> | **Model:** <Model (Effort)> | **Plugin:** <None or /cmd / plugin> | **Chat:** 🟢 Stay`
   - **When `🟡 /compact`, `🔴 Fresh Chat`, or a Model/Plugin switch is recommended**, add 1 plain-English tip line (and for `🔴`, the `🚀 Fresh Chat Starter` copy-paste block).
