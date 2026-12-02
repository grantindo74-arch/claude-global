# setup.md: claude-global

Last updated: 2026-12-01

## Goal

Every Claude Code session I start reads the same instructions: on my
laptop, on the droplet, and in cloud sessions. The instructions live in one
file, `GLOBAL.md`, in this repo. I edit it once, and every environment picks
up the change. Each project keeps its own `CLAUDE.md` for what's specific
to it.

**How it works:** every Claude Code session automatically reads one file on
its own computer, `~/.claude/CLAUDE.md` (the "personal note"). On each
machine, that note gets a pointer line, `@<path>/GLOBAL.md`, which tells
Claude to read GLOBAL.md as if its text were pasted there. The pointer has
to aim at a file on the same computer, so each machine keeps a copy (a
"clone") of this repo and refreshes it on a schedule.

```
Session starts
  -> reads ~/.claude/CLAUDE.md             (always, automatically)
       -> @.../claude-global/GLOBAL.md     (the shared instructions)
       -> machine-only notes               (e.g. laptop SSH tips)
  -> reads the project folder's CLAUDE.md  (project specifics)
```

## Decisions made

- One small repo, `grantindo74-arch/claude-global`, used only for this.
- **Public**, so cloud sessions can download GLOBAL.md without a key.
  Because it's public, GLOBAL.md stays impersonal: no family, money,
  health, account or private folder details.
- Anything specific to one machine stays in that machine's personal note,
  under the pointer line, not in GLOBAL.md.

## Steps

### 1. Repo contents (this commit)
- [x] Repo created on GitHub (by Grant)
- [x] `GLOBAL.md`: the shared instructions, as agreed on 2026-12-01
- [x] `setup.md`: this plan
- [x] `README.md`: kept as Grant wrote it

### 2. Laptop
- [x] Copy of this repo at `C:\Users\grant\claude-global`
- [x] Back up the current personal note to
      `C:\Users\grant\.claude\CLAUDE.md.bak-2026-12-01`
- [x] Rewrite `C:\Users\grant\.claude\CLAUDE.md` as:
      the pointer line `@C:/Users/grant/claude-global/GLOBAL.md`, then a
      "This laptop" section holding today's droplet SSH notes, unchanged,
      plus one line each for the other SSH shortcuts on the laptop
- [x] Windows Task Scheduler task "claude-global pull": every hour, runs
      `git -C C:\Users\grant\claude-global pull --ff-only` hidden (through
      `conhost.exe --headless`, so no window flashes). First run succeeded.
- [x] Test: open a new session in any folder and ask "what are my
      always-ask-first rules?" It should answer from GLOBAL.md.
      (Passed 2026-12-01.)

### 3. Droplet (live server, so it needs Grant's go-ahead)
Claude on the droplet runs as user `claude` (no sudo). These steps change
only that user's own files, so the droplet's Claude session can do them
itself through Remote Control. No sudo password is needed.
- [x] Read the current `/home/claude/.claude/CLAUDE.md` first and keep a
      backup copy next to it. (There wasn't one, so there was nothing to back up.)
- [x] Clone this repo to `/home/claude/claude-global`
- [x] Put the pointer line `@/home/claude/claude-global/GLOBAL.md` at the
      top of the personal note, followed by a "This droplet" heading for
      machine-only notes.
- [x] The `claude` user's own crontab (the Linux scheduler): hourly at :17,
      `git -C /home/claude/claude-global pull --ff-only --quiet`. Manual
      pull succeeded; the cron service is active.
- [x] Record it in `virtual-workbench/docs/setup-log.md`
- [x] Test the same way as the laptop: open a NEW droplet session (the
      Remote Control session that was already running won't see it).
      Passed after `/clear`, 2026-12-01.

### 4. Cloud sessions (test first)
Cloud sessions start on a fresh computer with only the project's repo, so
there's no personal note to point from. Instead, a project repo can carry
a startup hook: a small command that runs when a session starts. Its
output is handed to Claude as extra instructions.
- [x] In one test project, add to `.claude/settings.json` a SessionStart hook
      that downloads
      `https://raw.githubusercontent.com/grantindo74-arch/claude-global/main/GLOBAL.md`
      only when running in the cloud (check the `CLAUDE_CODE_REMOTE`
      variable), so laptop sessions don't read it twice.
      Done in `grantindo74-arch/virtual-workbench` (commit 1298a2b). Tested on
      the laptop: silent normally, and prints GLOBAL.md when
      `CLAUDE_CODE_REMOTE=true` is set by hand.
- [x] Start a cloud session on that repo and ask the same test question.
      Passed 2026-12-01.
- [ ] If it works, add the hook to other project repos over time. Copy
      the two files in `cloud-hook/.claude/` of this repo into the project's
      own `.claude/` folder. If the project already has a
      `.claude/settings.json`, merge the `hooks` block into it.

Facts checked in the Claude Code docs (2026-12-01): a SessionStart hook's
output is added to Claude's instructions; `CLAUDE_CODE_REMOTE` is "true"
only in cloud sessions; project hooks run in both local and cloud sessions
(hence the check); raw.githubusercontent.com is allowed by the default cloud
network setting; on Windows, hooks run through Git Bash.

### 5. claude.ai chat
CLAUDE.md files don't apply in claude.ai chat.
- [x] Claude writes a short version: `claude-ai-preferences.md` in this repo
- [x] Grant pastes it into claude.ai Settings, under personal preferences.
      (Done 2026-12-01.)
      When GLOBAL.md changes, update that file too and paste it again
      (this is the one environment that doesn't update itself).

## Tools and costs

- GitHub (free, public repo), git, Windows Task Scheduler, cron on the
  droplet, a Claude Code startup hook.
- Cost: $0. No new accounts.

## Risks

- **Public file:** anyone can read GLOBAL.md. Keep it impersonal, and check
  every change for personal details before saving it.
- **Copies go stale:** if the hourly pull fails, a machine keeps the old
  version. The test question shows which version a session sees.
- **Replacing the laptop's personal note:** mitigated by the backup in step 2.
- **Silvy shares the laptop:** her sessions also read GLOBAL.md. Her
  workspace's own CLAUDE.md says who she is, and the more specific note
  wins, so this should be fine. Check her first session after the change.
- **Cloud hook unproven:** the cloud computer might block the download, or
  the cloud-only check might not work as expected. That's why step 4 is a
  test in one repo first.

## What "done" looks like

A brand-new session on the laptop, on the droplet, and in a cloud session
each answers "what are my always-ask-first rules?" with the three rules from
GLOBAL.md. Editing GLOBAL.md on GitHub shows up on the laptop and droplet
within about an hour.

## Status

- 2026-12-01: plan written; GLOBAL.md agreed.
- 2026-12-01: step 2 (laptop) done and tested.
- 2026-12-01: step 3 (droplet) set up by the droplet's own Claude session
  after Grant confirmed there. Tested with /clear: passed.
- 2026-12-01: step 4 done. The hook is in virtual-workbench and the cloud
  test passed. Other repos get the hook over time.
- 2026-12-01: step 5 done. `claude-ai-preferences.md` is pasted into claude.ai.
- **All five steps complete (2026-12-01).** Ongoing: copy `cloud-hook/` into
  other project repos as they're worked on. When GLOBAL.md changes, update
  and re-paste `claude-ai-preferences.md`.
- 2026-12-02: GLOBAL.md v2. Added: ask when unclear, finish approved work,
  record decisions in files, test and pass score written before testing,
  end-of-session status update, high effort for design, a "Think it
  through" section (first principles, check sources, try to prove the
  answer wrong), and the repo vs Drive split. Ideas came from a friend's
  multi-AI setup. claude-ai-preferences.md updated to match; it needs
  re-pasting into claude.ai.
