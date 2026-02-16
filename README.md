# 🚀 Dev Day Autopilot

**Your morning routine, automated.** One Accomplish skill that organizes your Downloads, checks GitHub, grabs trending dev news, and generates a daily briefing — all in under 2 minutes.

Built for the [Automate Me If You Can](https://wemakedevs.org/hack-all-february) hackathon by WeMakeDevs × Accomplish.

---

## The Problem

Every developer's morning starts the same way:

- 📂 **Messy Downloads folder** — 20+ random files with names like `final_report_v3_FINAL(1).pdf`
- 🔔 **Unread GitHub notifications** — PRs to review, issues to respond to, mentions piling up
- 📰 **No idea what's trending** — You'll waste 20 minutes scrolling HN and Dev.to later anyway
- 📋 **No plan for the day** — You open your laptop and stare at the chaos

**Result:** 30+ minutes wasted before you write a single line of code.

---

## The Solution

**One prompt. Everything handled.**

Open Accomplish → type "Run Dev Day Autopilot" → get:

1. ✅ Organized Downloads folder (files sorted by type, old files archived)
2. ✅ GitHub notifications summarized
3. ✅ Top articles from Hacker News and Dev.to
4. ✅ A clean daily briefing document with suggested tasks

All running locally on your machine. Every action approved by you before it runs.

---

## ▶️ Demo

> [Watch the 3-minute demo](link-to-video) *(coming soon)*

| Before | After |
|--------|-------|
| 20+ files dumped in ~/Downloads | Clean subfolders: Documents, Images, Code, Installers |
| Unread GitHub notifications piling up | Summarized in your daily briefing |
| No idea what's trending in tech | Top 5 from HN + Dev.to in one doc |
| No daily plan | Actionable task list generated automatically |

---

## How It Works

```
"Run Dev Day Autopilot"
         │
         ▼
┌─────────────────────────┐
│  📂 PHASE 1: FILES      │  Scan ~/Downloads → categorize by type →
│  File Management         │  move to Sorted-* folders → archive old files
└────────────┬────────────┘
             ▼
┌─────────────────────────┐
│  🌐 PHASE 2: BROWSE     │  Open GitHub notifications → scrape HN top 5 →
│  Browser Automation      │  scrape Dev.to trending → collect data
└────────────┬────────────┘
             ▼
┌─────────────────────────┐
│  📝 PHASE 3: BRIEFING   │  Generate daily-briefing-YYYY-MM-DD.md with
│  Document Creation       │  file summary + GitHub + news + tasks
└────────────┬────────────┘
             ▼
┌─────────────────────────┐
│  ⚡ PHASE 4: SKILL      │  Saved as reusable Accomplish skill.
│  Custom Skill            │  Run it every morning with one click.
└─────────────────────────┘
```

---

## Accomplish Features Used

| Feature | How It's Used | Why It Matters |
|---------|---------------|----------------|
| **📂 File Management** | Scans, categorizes, moves, and archives files in ~/Downloads | Cleans up the #1 messiest folder on any dev machine |
| **🌐 Browser Automation** | Visits GitHub, Hacker News, Dev.to and extracts information | Replaces 20 min of manual browsing with automated scraping |
| **📝 Document Creation** | Generates a structured daily briefing markdown document | One organized doc instead of scattered tabs and notes |
| **⚡ Custom Skills** | Entire pipeline saved as a reusable one-click skill | Run it every morning without remembering the steps |

---

## Setup (2 minutes)

### 1. Install Accomplish
Download from [accomplish.ai](https://accomplish.ai) (macOS or Windows 11).

### 2. Connect AI Provider
Add your API key (OpenAI, Anthropic, Google, xAI) or use [Ollama](https://ollama.ai) for free local models.

### 3. Create the Skill
1. Open Accomplish → **Custom Skills** → **New Skill**
2. Name: `Dev Day Autopilot`
3. Copy the prompt from [`skill/dev-day-autopilot.md`](skill/dev-day-autopilot.md)
4. Paste → Save

### 4. Run It
Type: **"Run Dev Day Autopilot"**

Approve the actions as they come. Done.

---

## Sample Output

Here's what the generated daily briefing looks like:

📄 **[View sample briefing →](sample-output/briefing-2026-02-16.md)**

Key sections:
- **📁 File Organization Summary** — table of what was moved where
- **🔔 GitHub Activity** — unread notifications, recent PRs/issues
- **📰 Trending in Tech** — top 5 from HN + Dev.to with links
- **✅ Suggested Tasks** — AI-generated action items from your data
- **📊 Quick Stats** — files organized, notifications, timestamp

---

## Before & After

### Before: The Morning Chaos
```
~/Downloads/
├── final_report_v3_FINAL(1).pdf
├── Screenshot 2026-02-10 at 3.45.12 PM.png
├── node-v20.11.0-linux-x64.tar.gz
├── slack-desktop-4.36.140-amd64.deb
├── IMG_20260215_coffee.jpg
├── package.json
├── Q1-2026-Review-Draft.pdf
├── ui-mockup-v2-final-FINAL.png
├── screen-recording-2026-02-12.mp4
├── ... (20+ more files)
```
No daily plan. GitHub notifications unread. No idea what's trending.

### After: Dev Day Autopilot
```
~/Downloads/
├── Sorted-Documents/    (6 files)
├── Sorted-Images/       (5 files)
├── Sorted-Code/         (4 files)
├── Sorted-Installers/   (2 files)
├── Sorted-Videos/       (1 file)
└── Archive-2026-02-16/  (3 old files)

~/Documents/DailyBriefings/
└── briefing-2026-02-16.md  ← Your complete morning briefing
```
Clean folders. GitHub summarized. News curated. Tasks suggested. **All in 2 minutes.**

---

## Impact

| Metric | Before | After |
|--------|--------|-------|
| Morning setup time | 30+ minutes | ~2 minutes |
| Files organized | Never | Every morning |
| GitHub notifications | Check manually | Auto-summarized |
| Dev news | Scroll aimlessly | Top 5 curated |
| Daily plan | None | AI-generated tasks |
| Time saved per week | — | **2+ hours** |

---

## Tech Stack

- **[Accomplish](https://accomplish.ai)** — Open source AI desktop agent (MIT licensed)
- **AI Provider** — Your choice: OpenAI, Anthropic, Google, xAI, or Ollama (local)
- **No external dependencies** — runs entirely on your machine
- **No subscriptions** — bring your own API key or use free local models

---

## Project Structure

```
dev-day-autopilot/
├── README.md                        # You are here
├── skill/
│   └── dev-day-autopilot.md         # The Accomplish skill prompt (copy this into the app)
├── test-data/
│   └── setup-test-downloads.sh      # Creates test files for demo
├── sample-output/
│   └── briefing-2026-02-16.md       # Example daily briefing output
└── demo/
    └── demo-script.md               # 3-min video recording script
```

---

## Try It Yourself

```bash
# 1. Create test data (optional, for testing)
chmod +x test-data/setup-test-downloads.sh
./test-data/setup-test-downloads.sh

# 2. Open Accomplish and paste the skill prompt
# 3. Type: "Run Dev Day Autopilot"
# 4. Approve actions and watch the magic
```

---

## Hackathon

Built for **[Automate Me If You Can](https://wemakedevs.org/hack-all-february)** — a hackathon by [WeMakeDevs](https://wemakedevs.org) × [Accomplish](https://accomplish.ai).

**Challenge:** Use Accomplish to automate something real in your life.
**Our answer:** Automate the entire developer morning routine.

---

## License

MIT — same as Accomplish.

---

*"They can't catch you if you've already automated everything."*
