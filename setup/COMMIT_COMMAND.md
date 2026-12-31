Follow the repository commit workflow in `.agents/skills/commit-progression-changelog-builder/SKILL.md`:

1. Confirm staged files with the user before committing.
2. Commit staged files with a descriptive conventional commit message.
3. Prepend a progression entry to `CHANGELOG.md` (short Progression Summary and Keylogger Report status without reading log contents).
4. Commit `CHANGELOG.md` separately as `docs(changelog): record progression for <hash>`.
5. Push both commits to `origin` without force-pushing.
