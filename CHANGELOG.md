# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [fda720b] - 2026-12-31 11:41:00 IST

- **Progression**: `2df4829` --> `5b44fde` --> `fda720b`
- **Old Commit Hash**: `2df4829`
- **New Commit Hash**: `fda720b`
- **Timestamp (IST)**: `2026-12-31 11:41:00 IST`
- **Commit Message**: `feat(app): wire Photora navigation shell and remove starter screens`

### Progression Summary
Replaced `RainWaterApp` with `PhotoraApp` wired to `PhotoraStorage` and 5-tab `NavigationBar` (Home, Rules, Rights, Street, Saved).
Updated `main.dart` to initialize `SharedPreferences` storage cleanly before launching the app.
Added live bookmark count badge on the Saved tab and removed the four old `rainwater_calculator` starter screens.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [2df4829] - 2026-12-31 11:40:00 IST

- **Progression**: `3792792` --> `28b030a` --> `2df4829`
- **Old Commit Hash**: `3792792`
- **New Commit Hash**: `2df4829`
- **Timestamp (IST)**: `2026-12-31 11:40:00 IST`
- **Commit Message**: `feat(ui): add Saved bookmarks and interactive checklist screen`

### Progression Summary
Added `SavedScreen` displaying offline bookmarked guides with quick unsave and detail sheet access.
Integrated the interactive pre-shoot legal and privacy checklist with progress bar and reset control.
Added a helpful empty state when no guides are bookmarked yet.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [3792792] - 2026-12-31 11:39:00 IST

- **Progression**: `e26eae4` --> `d64ca1b` --> `3792792`
- **Old Commit Hash**: `e26eae4`
- **New Commit Hash**: `3792792`
- **Timestamp (IST)**: `2026-12-31 11:39:00 IST`
- **Commit Message**: `feat(ui): add Privacy and Street Photography rules screen`

### Progression Summary
Added `StreetPrivacyScreen` uniting Prompt 3 (Public Privacy Rules) and Prompt 4 (Street Photography Rules) via a `SegmentedButton`.
Included an expectation-of-privacy zone comparison card for open vs. private spaces.
Included a golden-rule ethics callout card for candid street photography.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [e26eae4] - 2026-12-31 11:38:00 IST

- **Progression**: `b5c58c1` --> `dbe37ee` --> `e26eae4`
- **Old Commit Hash**: `b5c58c1`
- **New Commit Hash**: `e26eae4`
- **Timestamp (IST)**: `2026-12-31 11:38:00 IST`
- **Commit Message**: `feat(ui): add Home dashboard and searchable guide list screens`

### Progression Summary
Added `HomeScreen` featuring the Photora hero card, topic tiles for all 4 prompts, checklist counter, featured highlights, and theme toggle.
Added reusable `GuideListScreen` with live search, clear action, horizontal category FilterChips, empty state, and detail sheet integration.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [b5c58c1] - 2026-12-31 11:37:00 IST

- **Progression**: `d4df7a7` --> `12a0b56` --> `b5c58c1`
- **Old Commit Hash**: `d4df7a7`
- **New Commit Hash**: `b5c58c1`
- **Timestamp (IST)**: `2026-12-31 11:37:00 IST`
- **Commit Message**: `feat(ui): add StatusBadge, GuideCard, detail sheet, and disclaimer`

### Progression Summary
Added `StatusBadge` for Allowed, Permit / Caution, and Restricted rule indicators.
Added `GuideCard` with bookmark toggles and optional section labels for saved/search views.
Added `showGuideDetailSheet` draggable bottom sheet with Do/Don't action lists and `DisclaimerBanner`.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [d4df7a7] - 2026-12-31 11:36:00 IST

- **Progression**: `f166c51` --> `c3a85f6` --> `d4df7a7`
- **Old Commit Hash**: `f166c51`
- **New Commit Hash**: `d4df7a7`
- **Timestamp (IST)**: `2026-12-31 11:36:00 IST`
- **Commit Message**: `feat(storage): add offline SharedPreferences storage service`

### Progression Summary
Added `PhotoraStorage` backed by `shared_preferences` for 100% offline persistence.
Persists bookmarked guide IDs, completed pre-shoot checklist items, and preferred light/dark/system theme mode.
Sorts stored ID lists deterministically for clean serialization.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [f166c51] - 2026-12-31 11:35:00 IST

- **Progression**: `d16292e` --> `8667412` --> `f166c51`
- **Old Commit Hash**: `d16292e`
- **New Commit Hash**: `f166c51`
- **Timestamp (IST)**: `2026-12-31 11:35:00 IST`
- **Commit Message**: `feat(data): add privacy, street rules, and checklist datasets`

### Progression Summary
Added `privacy_data.dart` (6 entries covering Prompt 3: Article 21, zones, BNS/IT Act, POCSO, commercial use, defamation).
Added `street_data.dart` (6 entries covering Prompt 4: location awareness, candid ethics, dignity, de-escalation, publishing).
Added `checklist_data.dart` (8 pre-shoot items) and `photora_data.dart` aggregator helper.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [d16292e] - 2026-12-31 11:34:00 IST

- **Progression**: `f9c4c3d` --> `36919c6` --> `d16292e`
- **Old Commit Hash**: `f9c4c3d`
- **New Commit Hash**: `d16292e`
- **Timestamp (IST)**: `2026-12-31 11:34:00 IST`
- **Commit Message**: `feat(data): add Indian photography rules and legal rights datasets`

### Progression Summary
Added `rules_data.dart` containing 9 structured Indian photography rule entries covering Prompt 1.
Added `rights_data.dart` containing 8 structured photographers' legal rights entries covering Prompt 2.
Included legal references, Do/Don't action lists, search tags, and status classifications for every item.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [f9c4c3d] - 2026-12-31 11:33:00 IST

- **Progression**: `3c2d1a7` --> `f14faee` --> `f9c4c3d`
- **Old Commit Hash**: `3c2d1a7`
- **New Commit Hash**: `f9c4c3d`
- **Timestamp (IST)**: `2026-12-31 11:33:00 IST`
- **Commit Message**: `feat(models): add GuideItem and ChecklistItem models`

### Progression Summary
Added `GuideSection` (Rules, Rights, Privacy, Street) and `RuleStatus` (Allowed, Permit / Caution, Restricted) enums.
Created immutable `GuideItem` with search matching, legal references, Do/Don't lists, and tags.
Created `ChecklistItem` for the interactive pre-shoot legal and privacy checklist.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [3c2d1a7] - 2026-12-31 11:32:00 IST

- **Progression**: `6ca635c` --> `c15a803` --> `3c2d1a7`
- **Old Commit Hash**: `6ca635c`
- **New Commit Hash**: `3c2d1a7`
- **Timestamp (IST)**: `2026-12-31 11:32:00 IST`
- **Commit Message**: `docs(prompts): add prompt 4 street photography rules`

### Progression Summary
Added `docs/prompts/prompt-04-street-photography-rules.md` covering location awareness, candid ethics, vulnerable moments, confrontation handling, and commercial publishing.
Updated `PROMPT.md` and `IMPLEMENTATION_PLAN.md` to include Street Photography Rules alongside Privacy Rules in the app's **Street** tab.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [6ca635c] - 2026-12-31 11:31:00 IST

- **Progression**: `44dbff3` --> `f86fb05` --> `6ca635c`
- **Old Commit Hash**: `44dbff3`
- **New Commit Hash**: `6ca635c`
- **Timestamp (IST)**: `2026-12-31 11:31:00 IST`
- **Commit Message**: `feat(theme): add Photora Material 3 light and dark theme`

### Progression Summary
Replaced the starter theme with a photography-inspired Material 3 theme using deep indigo and warm amber accents.
Configured light and dark surfaces, outlined card themes, rounded search input styling, and NavigationBar themes.
Defined semantic status colors (`statusAllowed`, `statusCaution`, `statusRestricted`) for legal rule badges.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [44dbff3] - 2026-12-31 11:30:00 IST

- **Progression**: `f151a55` --> `61af7d7` --> `44dbff3`
- **Old Commit Hash**: `f151a55`
- **New Commit Hash**: `44dbff3`
- **Timestamp (IST)**: `2026-12-31 11:30:00 IST`
- **Commit Message**: `chore(brand): rebrand template metadata to Photora`

### Progression Summary
Renamed the Flutter package from `rainwater_calculator` to `photora` in `pubspec.yaml` and updated `Source-Code/README.md`.
Updated Android `namespace`, `applicationId`, launcher label, and moved `MainActivity.kt` to `com.example.photora`.
Updated Web `index.html` and `manifest.json` titles, descriptions, and theme colors for Photora.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [f151a55] - 2026-12-31 11:29:00 IST

- **Progression**: `63e6782` --> `e1dfb95` --> `f151a55`
- **Old Commit Hash**: `63e6782`
- **New Commit Hash**: `f151a55`
- **Timestamp (IST)**: `2026-12-31 11:29:00 IST`
- **Commit Message**: `docs(plan): add Photora implementation plan`

### Progression Summary
Added `IMPLEMENTATION_PLAN.md` detailing the 5-tab navigation architecture (Home, Rules, Rights, Privacy, Saved).
Defined the offline-first `shared_preferences` storage design, folder structure, and Material 3 theme approach.
Mapped genuine incremental milestones covering Prompts 1–3, testing, and documentation.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [63e6782] - 2026-12-31 11:28:00 IST

- **Progression**: `1b2d970` --> `5db0094` --> `63e6782`
- **Old Commit Hash**: `1b2d970`
- **New Commit Hash**: `63e6782`
- **Timestamp (IST)**: `2026-12-31 11:28:00 IST`
- **Commit Message**: `docs(prompts): add Photora specification and prompts 1-3`

### Progression Summary
Replaced placeholder `PROMPT.md` with the Photora app specification and links to the three captured user prompts.
Added `docs/prompts/prompt-01-photography-rules-india.md`, `prompt-02-photographers-legal-rights.md`, and `prompt-03-privacy-rules-public-places.md`.
Established the general informational disclaimer required across the app's legal reference content.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains ignored and untracked.

---

## [1b2d970] - 2026-12-31 11:27:00 IST

- **Progression**: `ebe9d96` --> `75d0aa4` --> `1b2d970`
- **Old Commit Hash**: `ebe9d96`
- **New Commit Hash**: `1b2d970`
- **Timestamp (IST)**: `2026-12-31 11:27:00 IST`
- **Commit Message**: `chore(setup): resolve conflict markers and tighten gitignore`

### Progression Summary
Resolved the leftover Git merge conflict markers in `setup/AGENTS.md` and `setup/COMMIT_COMMAND.md`.
Standardized the workflow docs on the safe non-reading keylogger policy.
Updated `.gitignore` to exclude `android/local.properties`, keylogger `.log` files, and large `.apk`/`.aab` binaries.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The `.gitignore` rules now prevent `.log` files from being staged accidentally.

---

## [ebe9d96] - 2026-12-31 11:26:00 IST

- **Progression**: `a95a8d8` --> `ebe9d96`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `ebe9d96`
- **Timestamp (IST)**: `2026-12-31 11:26:00 IST`
- **Commit Message**: `chore(git): merge origin/main into main`

### Progression Summary
Merged the remote `origin/main` branch (`8e33c93`) into local `main` using `--allow-unrelated-histories`.
Resolved the add/add conflict on `README.md` by retaining the local template structure for upcoming Photora docs.
Prepared the repository history for clean fast-forward pushes without force-pushing.

### Keylogger Report
A log file exists in `setup/keylogger/Windows/logs/` (`2026-12-31__11-01-33.log`).
Per repository safety policy, keylogger log contents were not read or analyzed.
The log file remains untracked and excluded from Git commits.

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
