# Smart Model & Work Router (`model-router`)

A lightweight, universal **Google Antigravity** plugin that saves quota, avoids over-powered or under-powered model choices, recommends the exact plugins/commands to use (or skip), and protects users from long-chat bloat with beginner-friendly `/compact` nudges and zero-loss Fresh-Chat Handoffs.

---

## Key Features

1. **Pre-Flight `/smartwork` Router (`skills/smartwork/`)**
   - Type `/smartwork <your prompt or task>` before running heavy work.
   - Outputs a concise **SmartWork Routing Card** with:
     - **Best Model:** `Gemini 4 Hydrogen` (fast, ~80% of tasks), `Gemini 4 Carbon`, `Gemini 4 Neon`, or `Orchestrator` (`Neon/Carbon + Hydrogen`).
     - **Best Plugin / Command:** Recommends what fits (`/plan`, `/gsd`, `/ralph-loop`, `/teamwork`, `coderabbit`, `/browser`, domain plugins) and tells you what to **skip** so you don't waste quota.
     - **1-Click Proceed Prompt:** Ready-to-run prompt block (reply `go` or paste into a fresh chat with the suggested model).

2. **Always-On Ultra-Lean End-of-Turn Footer (`rules/AGENTS.md`)**
   - Appends a single-line status bar at the end of each turn:
     `🧭 Next: <next step> | Model: <Model (Effort)> | Plugin: <None or /cmd> | Chat: 🟢 Stay`
   - Never interrupts mid-task.

3. **Beginner-Proof Context Health & Zero-Loss Chat Splitting**
   - `🟢 Healthy (<12 turns)` — Stay in chat.
   - `🟡 Heavy (12–20 turns)` — Explains `/compact` in plain English so anyone can shrink history and save ~60% quota without losing work.
   - `🔴 Bloated (>20 turns or milestone done)` — Auto-saves a **Zero-Loss Handoff** to `~/.gemini/config/handoffs/<project-slug>.md` and gives a **1-Click Fresh Chat Starter** prompt to paste into a new chat.

4. **Multi-Project Pulse (`skills/model-advisor/`)**
   - Scans your Antigravity projects and assigns the right model tier to each active workspace.

---

## 1-Line Install

### Windows (PowerShell)
```powershell
git clone https://github.com/its-AiMMi/antigravity-smart-router.git "$HOME\.gemini\config\plugins\model-router"
```

### macOS / Linux
```bash
git clone https://github.com/its-AiMMi/antigravity-smart-router.git ~/.gemini/config/plugins/model-router
```

Open a **New Chat** in Antigravity and it activates automatically!

---

## Usage Examples

- **Pre-flight check before starting a task:**
  ```text
  /smartwork Build a Stripe checkout webhook and test it end-to-end
  ```
- **Ask for a multi-project status check:**
  ```text
  Scan all my active projects and recommend the best model for each one right now
  ```
- **Move out of a long chat without losing context:**
  ```text
  Prepare a fresh-chat handoff for this project so I can continue in a clean conversation
  ```

---

## License
MIT
