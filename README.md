# Kairos — Weekly Scheduler

Kairos is built around a simple idea: you have a list of things you need to do, and you should be able to drag them straight onto your week and schedule them — no friction, no fuss. Start with your tasks on the right, drag them onto the calendar on the left, and your week plans itself.

A fully offline weekly planner that lives in a single HTML file. Kairos is a fork of [Chronos](https://github.com/alekseiavgustin/ChronOs) by Aleksei Avgustin, with extra features: weekend toggle, custom typography, PDF options, file save, browser notifications, and an autosave that survives page refreshes.  
No accounts. No server. No dependencies. Just open and schedule.

## Screenshots

**Week view** — drag-and-drop planning, expanded subtask checklist, multi-day continuation blocks, categories and stats:

![Week view](assets/screenshot-week.svg)

**Gantt view** — multi-week timeline, dependencies, milestones ◆, expandable subtask tree, and the add-task button right below the list:

![Gantt view](assets/screenshot-gantt.svg)

> *Illustrative renders of the interface (dark theme).*

---

## What Kairos adds to Chronos

- **Gantt view** (`📊 Gantt`) — multi-week timeline (1–12 weeks) with a per-task **Week** selector, tasks spanning several days, dependency arrows (drag the `↔` handle from one task to another, cycle detection included), **milestones ◆**, an editable category column, inline renaming (double-click a name), and a **＋ New task** button right below the task list. Double-click empty track space to create a task at that exact day & time.
- **Subtasks** — add checklists to any task: in the editor, inline in the Gantt (click the `+` next to a task), or in the week view (click the `☑ x/y` badge on a block to expand it into a checklist). Progress badges appear on blocks, Gantt bars and PDF exports.
- **Multi-day tasks** — set an **End day** in the editor; the continuation days show as dashed ghost blocks in the week view and as one continuous bar in the Gantt.
- **Overlap option** — choose in Preferences whether events may overlap (shown side by side) or are prevented (default).
- **4 themes** — Dark (default), Light, Pastel and Midnight blue.
- **3 languages** — English, Français, Español (⚙ Preferences).
- **15 Google Fonts** — pick the app font, the event-block font and the calendar font; serif / sans-serif labels included.
- **Exports** — `.ics` calendar (4 weeks → 1 year), PDF (portrait/landscape, optional stats, week or Gantt view), portable `.json` file, standalone **⬇ App** HTML file, **✉ email share**, and **Markdown** (see below).
- **Markdown import/export** — **⬇ MD** downloads a human-readable `.md` of the whole project; **📂 Load** accepts `.md` files back (events, weeks, times, categories, milestones, done state and subtasks are restored; lines without a time range become unplaced tasks).
- **Project duration** — when creating a new project (✦ New), pick how many weeks it spans (1–12); the Gantt and task scheduling follow.
- **Weekend toggle, zebra hours, category show/hide** — in ⚙ Preferences and the category chips.

---

## Features

- **Drag-and-drop scheduling** — drag task cards from the panel onto the calendar grid
- **Draw to create** — click and drag directly on the calendar to draw a new event
- **Recurring events** — weekly or biweekly, on specific days you choose
- **Biweekly W1 / W2 view** — toggle between alternating week groups
- **Resize events** — drag the bottom edge of any event to adjust duration
- **Conflict detection** — red outline when a drop would overlap an existing event
- **Lock & Done** — lock events so they can't be moved; mark events as done
- **Undo / Redo** — full history with Ctrl+Z / Ctrl+Y, up to 40 steps
- **Categories** — 6 built-in colour categories, fully editable, add custom ones
- **Stats tab** — hours by category, hours by day, daily target progress bar
- **Outline tab** — chronological text view of the week, click to scroll the calendar
- **Save / Load** — produces a portable base64 code; paste it back on any device to restore
- **Apple Calendar export** — `.ics` export with configurable date range (4 weeks → 1 year)
- **PDF / Print** — opens a clean, print-ready pop-up of the current week
- **Bulk import** — paste a comma-separated task list; live preview before committing
- **Weekend toggle** — hide Saturday & Sunday for a Mon–Fri week
- **Custom typography** — app font, event block font and block text size
- **PDF options** — portrait or landscape, statistics optional
- **File save/load** — download the schedule as a `.json` file
- **Browser notifications** — reminder 10 min before each event
- **Autosave** — the schedule survives a page refresh (localStorage)
- **AI integration** — built-in prompt and schedule-sharing tab for use with Claude or any LLM
- **Draggable divider** — resize the calendar / task panel split to your liking
- **Fully offline** — the entire app is one `.html` file; no data leaves your browser

---

## Usage

**Online:** visit the link above — nothing to install.

**Offline / self-hosted:**
```
1. Download index.html
2. Open it in any modern browser
3. That's it
```

---

## Keyboard Shortcuts

| Key | Action |
|-----|--------|
| `N` | New task |
| `L` | Bulk import |
| `T` | Jump to today |
| `← →` | Previous / next week |
| `1` / `2` | Switch W1 / W2 biweekly view |
| `Ctrl+Z` | Undo |
| `Ctrl+Y` | Redo |
| `?` | Show shortcuts |
| `Dbl-click` event | Edit event |
| `Right-click` event | Context menu |

---

## Bulk Import Format

Click the **⋮** list button (or press `L`) and paste tasks in this format:

```
Name, duration, category, repeat, days
```

Examples:
```
Morning run, 45m, Health, weekly, Mon Wed Fri
Deep work, 2h, Work
Team sync, 30m, Work, biweekly, Mon Wed
Read, 1h 30m, Learning, weekly, Mon Tue Wed Thu Fri
```

- **Duration:** `45m` · `2h` · `1h 30m` · `90` (bare number = minutes)
- **Category:** Work · Personal · Health · Social · Learning · Other · or any custom name
- **Repeat:** `weekly` or `biweekly` followed by day names

---

## Save Format

The **💾 Save** button produces a Base64 code, and the **⬇ File** button downloads a portable `.json` file. The code a Base64-encoded JSON blob. Paste it into **📂 Load** on any device to restore your full schedule including categories, events, tasks, and settings. Nothing is stored server-side — the code is entirely self-contained.

---

## Markdown Format

**⬇ MD** exports the whole project as readable Markdown. Example:

```markdown
# Kairos — MY SCHEDULE

## Week 1
### Monday 5/1
- 09:00–11:00 — Deep work [Work] ☑1/2
  - [x] prep
  - [ ] review spec
### Wednesday 7/1
- ◆ 14:00–15:00 — Kickoff [Work]
### Friday 9/1
- [x] 10:00–10:30 — Cleanup [Personal]
```

Import it back with **📂 Load** (accepts `.json` and `.md`). Parsing accepts English or French day names, `–` `-` or `—` separators, `[x]` done state, `◆` milestones, `→ until <day> <time>` multi-day endings, and trailing `☑d/t` progress badges. It can be edited by hand or generated by any tool — a good bridge for importing a task list written by an LLM.

---

## Example Workflows

**Plan a two-week sprint**
1. ✦ New → name it, choose *2 weeks* duration.
2. Bulk-import your backlog (`L`), then drag tasks onto week 1 and 2 (or use the *Week* selector).
3. Switch to 📊 Gantt, link *Design* → *Build* → *Test* with the `↔` handles, mark *Go live* as a milestone ◆.
4. Track progress by checking subtasks; watch the `☑ x/y` badges fill in.
5. Export: ⬇ MD for your notes, 🖨 PDF (Gantt, landscape) for the team, 📅 for your calendar.

**Hand a schedule to someone without Kairos**
- **⬇ App** downloads a single HTML file with the schedule embedded — they double-click it and open the full app.
- **⬇ MD** gives them a plain-text version readable anywhere.

---

## Local AI with Jan (jan.ai)

Kairos can chat with your own local models through [Jan](https://jan.ai)'s OpenAI-compatible local server — everything stays on your computer. Open the **✦ AI** panel → **JAN · Local** tab.

### One-time setup (Jan desktop, v0.8.8+)

1. **Settings → Local API Server → ⚙ Configuration** and note the host/port (default `http://127.0.0.1:1337`).
2. In **Trusted Hosts** (server stopped — fields are disabled while it runs), add:
   `null, file://, localhost, 127.0.0.1`
   (`null` and `file://` allow Kairos opened as a local file; add `http://localhost:8000` too if you launch Kairos with the bundled `serve-kairos.bat`).
3. Keep the **CORS** toggle enabled.

### Starting a session (order matters!)

1. **Settings → Model Providers → Llama.cpp → Start** next to the model you want — this loads it into memory and registers the server route.
2. **Only then** click **Start Server** in Local API Server.
3. Double-click **`serve-kairos.bat`** — it starts the local server and opens Kairos in your browser automatically (needs Python; one-time install from the Microsoft Store).
4. In Kairos: ✦ AI → JAN · Local → **↻** to load the model list, pick a model, write your request, **✦ Send to JAN**.

Loading the model by chatting first (without starting it from the provider) leaves the server without a route and every request returns 404.

### Tips

- **Speed**: small instruct models are best. Reasoning models (Qwen 3.5) spend many tokens "thinking" first — expect **2–5 min** per answer on CPU. Gemma E2B/E4B are much faster for schedule generation.
- **Import the result**: if the reply contains a task list in Kairos bulk format, use **⎘ Copy reply** then import it with the **List (⋮)** button in the task panel.
- Quick health check from a terminal: `curl http://127.0.0.1:1337/v1/models`.

---

## Version

**v1.8** — see the Stats panel footer inside the app. Changelog highlights: Gantt multi-week, subtasks everywhere, Markdown I/O, themes, i18n (EN/FR/ES), multi-day tasks, PDF logo, category palettes, Jan local AI integration.

---

## Telegram Bot

A companion Telegram bot lets you paste a Kairos save code and receive reminders before your events. See [`kairos_bot.py`](kairos_bot.py) and [`SETUP.md`](SETUP.md) to self-host your own instance.

---

## Tech Stack

| Layer | Choice |
|-------|--------|
| UI | Vanilla HTML + CSS + JavaScript — zero frameworks |
| Fonts | Instrument Serif · JetBrains Mono · DM Sans (Google Fonts) |
| Storage | None — all state is in-memory; export is manual |
| Build | None — single file, open directly |

---

## License

MIT — see [LICENSE](LICENSE).  
Free to use, modify, and self-host. Attribution appreciated.

---

## Authors

Original **Chronos** by **Aleksei Avgustin** — [Alekseiavgustin25@gmail.com](mailto:Alekseiavgustin25@gmail.com), built with the assistance of Claude AI by Anthropic.  
**Kairos** fork maintained by the Kairos contributors.
