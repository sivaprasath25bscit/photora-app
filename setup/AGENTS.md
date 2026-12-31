# Repository Workflow — AGENTS.md

## Commit workflow — required for every commit

Every commit in this repository uses the
[`commit-progression-changelog-builder`](../.agents/skills/commit-progression-changelog-builder/SKILL.md)
workflow:

1. Commit the intended project changes with a clear conventional commit message.
2. Prepend a progression entry to `CHANGELOG.md` (short Progression Summary plus Keylogger Report status).
3. Commit `CHANGELOG.md` separately as `docs(changelog): record progression for <hash>`.
4. Push both commits to `origin` without force-pushing.

## Safety rules

- Never force-push or commit secrets or `android/local.properties`.
- Keylogger log contents must **not** be read or committed; report only whether a log file exists and explicitly state that its contents were not read.
- Do not pad history with empty or no-op commits.

## Layout

- `Source-Code/` contains the Flutter application (`Photora`).
- `.agents/` contains the changelog builder skill.
- `setup/` contains project workflow docs and scripts.
