# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [18ba727] - 2026-12-30 15:08:51

- **Progression**: `7d1803f` --> `18ba727`
- **Old Commit Hash**: `7d1803f`
- **New Commit Hash**: `18ba727`
- **Timestamp (IST)**: `2026-12-30 15:08:51`
- **Commit Message**: `m1 creater`

### Progression Summary
Bootstrapped the BANKPREP Flutter 3.50.4 / Dart 3.14.4 project in Source-Code/ with Android and web platforms.
Added Material 3 light/dark themes, a five-tab bottom navigation shell (Home, Folders, Timer, Progress, To-Do), a Settings route, and local-only dependencies.
Replaced deprecated material.dart imports with package:material_ui/material_ui.dart so flutter analyze reports no issues.
Saved the first real Chrome screenshot at assets/screenshots/01-home-shell.png; flutter test passed 3 navigation smoke tests.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__15-01-15.log (newest log) captures the M1 checkpoint in Visual Studio Code.
It shows typing the commit message m1 creater with backspace corrections and the follow-up m1 confirmation to stage and commit.
The report uses only this real log; no synthetic keylogger entries were created.

---

## [50ddb9e] - 2026-12-30 14:15:50

- **Progression**: `8b52f51` --> `50ddb9e`
- **Old Commit Hash**: `8b52f51`
- **New Commit Hash**: `50ddb9e`
- **Timestamp (IST)**: `2026-12-30 14:15:50`
- **Commit Message**: `m0 completed`

### Progression Summary
Completed the M0 audit and committed the already-staged local template setup files.
The commit adds the commit-progression-changelog-builder skill files, updated klog_main.exe, and keylogger session logs.
Configured the repository-local Git identity to anutosho26bsccs-lgtm <anutosho.26bsccs@kprcas.ac.in> to allow committing.
No BANKPREP application code was changed in this checkpoint; Flutter/Dart/Python/ADB were reported missing on this machine.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__14-02-20.log (newest log) records the M0 handoff and commit steps.
It shows typing START_THE_M0, git add, /commit, m0 completed, and supplying the GitHub username and mail id.
The final lines capture corrections to the email address while configuring the identity used for commit 50ddb9e.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
