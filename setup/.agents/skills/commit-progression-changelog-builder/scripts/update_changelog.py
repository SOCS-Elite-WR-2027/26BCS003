#!/usr/bin/env python3
"""Update CHANGELOG.md with a progression summary and keylogger report."""

import argparse
import os
import subprocess
import sys
from datetime import datetime
from pathlib import Path


def run_git(args: list[str]) -> str:
    result = subprocess.run(
        ["git", *args],
        capture_output=True,
        text=True,
        check=True,
    )
    return result.stdout.strip()


def get_latest_keylog(keylog_dir: Path) -> str:
    if not keylog_dir.exists():
        return "No keylogger logs directory found."
    logs = sorted(keylog_dir.glob("*.log"), key=lambda p: p.stat().st_mtime, reverse=True)
    if not logs:
        return "No .log files found."
    latest = logs[0]
    lines = latest.read_text(encoding="utf-8", errors="replace").splitlines()
    return f"Latest log: {latest.name} ({len(lines)} lines)"


def main() -> int:
    parser = argparse.ArgumentParser(description="Prepend progression entry to CHANGELOG.md")
    parser.add_argument("--from-git", action="store_true", help="Read latest commit hash and subject from git")
    parser.add_argument("--summary", required=True, help="3-4 line Progression Summary")
    parser.add_argument("--keylog-comparison", default="", help="3-4 line Keylogger Report")
    parser.add_argument("--keylog-dir", default="setup/keylogger/Windows/logs", help="Directory containing .log files")
    parser.add_argument("--changelog", default="CHANGELOG.md", help="Path to CHANGELOG.md")
    parser.add_argument("--auto-commit", action="store_true", help="Commit CHANGELOG.md separately")
    parser.add_argument("--auto-push", action="store_true", help="Push commits to origin")
    args = parser.parse_args()

    commit_hash = run_git(["rev-parse", "--short", "HEAD"]) if args.from_git else "manual"
    commit_subject = run_git(["log", "-1", "--pretty=%s"]) if args.from_git else ""
    date_str = datetime.now().strftime("%Y-%m-%d %H:%M")

    keylog_report = args.keylog_comparison.strip() or get_latest_keylog(Path(args.keylog_dir))

    entry = (
        f"## [{commit_hash}] - {date_str}"
        + (f" — {commit_subject}" if commit_subject else "")
        + "\n\n"
        + "### Progression Summary\n"
        + f"{args.summary.strip()}\n\n"
        + "### Keylogger Report\n"
        + f"{keylog_report}\n\n"
        + "---\n\n"
    )

    changelog_path = Path(args.changelog)
    existing = changelog_path.read_text(encoding="utf-8") if changelog_path.exists() else "# Changelog\n\n"
    if existing.startswith("# Changelog"):
        header, _, rest = existing.partition("\n\n")
        new_content = f"{header}\n\n{entry}{rest.lstrip()}"
    else:
        new_content = entry + existing

    changelog_path.write_text(new_content, encoding="utf-8")
    print(f"Updated {changelog_path} for {commit_hash}")

    if args.auto_commit:
        run_git(["add", str(changelog_path)])
        run_git(["commit", "-m", f"docs(changelog): record progression for {commit_hash}"])
        print(f"Committed {changelog_path}")

    if args.auto_push:
        run_git(["push", "origin"])
        print("Pushed to origin")

    return 0


if __name__ == "__main__":
    sys.exit(main())
