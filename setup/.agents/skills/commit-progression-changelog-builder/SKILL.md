---
name: commit-progression-changelog-builder
description: Commit staged files with a user-provided commit message, prepend a progression and keylogger report entry to CHANGELOG.md, commit CHANGELOG.md separately, and push both commits to origin.
---

# Commit Progression Changelog Builder

Follow this workflow for every commit in this repository:

1. **Ask the user for the commit message** before committing anything.
2. **Commit only the files already staged** (`git commit -m "<user message>"`). Do not stage unstaged files on your own.
3. **Prepend the progression entry to `CHANGELOG.md`**:
   - Include a 3–4 line **Progression Summary** describing what changed in the commit.
   - Include a 3–4 line **Keylogger Report** sourced from the newest `.log` file in `setup/keylogger/Windows/logs/`.
   - If `setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py` is available, you may run it with `--from-git --summary "..." --keylog-comparison "..." --auto-commit --auto-push --keylog-dir setup/keylogger/Windows/logs`.
4. **Commit `CHANGELOG.md` separately** as:
   `docs(changelog): record progression for <hash>`
5. **Push both commits to `origin`** (`git push origin`). Never force-push.
