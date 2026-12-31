# Photora — Implementation Plan

## Goal
Build **Photora**, an offline-first Flutter mobile application that helps photographers in India understand:
1. **Photographic Rules in India** (Prompt 1)
2. **Photographers' Basic Legal Rights** (Prompt 2)
3. **Privacy Rules in Public Places** (Prompt 3)
4. **Street Photography Rules** (Prompt 4)

## Navigation Structure (5 Destinations)
1. **Home** — Overview hero card, quick stats, scenario status chips ("Allowed", "Permit / Caution", "Restricted"), featured highlights across all 4 prompts, theme toggle, and legal disclaimer.
2. **Rules** — Searchable & filterable Indian photography rules with status badges, governing laws, and detailed Do/Don't bottom sheets.
3. **Rights** — Photographers' core legal rights with actionable "Know Your Right" tips, limits, and bookmarking.
4. **Street** — Combined **Privacy in Public Places** & **Street Photography Rules** guide (mode switch between Privacy Rules & Street Ethics, expectation of privacy zones, BNS/IT Act, minors/POCSO, and handling confrontations).
5. **Saved** — Offline bookmarked guides plus an interactive **Pre-Shoot Legal & Privacy Checklist** with completion progress.

## Architecture & File Layout (`Source-Code/lib/`)
```text
lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart
├── models/
│   └── guide_item.dart
├── data/
│   ├── rules_data.dart
│   ├── rights_data.dart
│   ├── privacy_data.dart
│   └── checklist_data.dart
├── services/
│   └── photora_storage.dart
├── widgets/
│   ├── guide_card.dart
│   ├── guide_detail_sheet.dart
│   ├── status_badge.dart
│   └── disclaimer_banner.dart
└── screens/
    ├── home_screen.dart
    ├── rules_screen.dart
    ├── rights_screen.dart
    ├── privacy_screen.dart
    └── saved_screen.dart
```

## Theme & Persistence
- **Design:** Material 3 (`package:material_ui/material_ui.dart`) with photography-inspired deep indigo/slate seed and warm amber accents, supporting **System**, **Light**, and **Dark** themes.
- **Persistence:** `shared_preferences` storing bookmarked guide IDs, completed checklist IDs, and selected theme mode — 100% offline.

## Milestones (Two-Commit Workflow Each)
1. Baseline merge & template conflict cleanup
2. Photora specification & captured prompts 1–3
3. Implementation plan (`IMPLEMENTATION_PLAN.md`)
4. Rebrand project metadata (`pubspec.yaml`, Android, Web) to **Photora**
5. Material 3 theme & app navigation shell
6. Core data models (`GuideItem`, `ChecklistItem`, enums)
7. Offline datasets for Rules, Rights, Privacy, and Checklist
8. Local storage service (`PhotoraStorage` via `shared_preferences`)
9. Reusable UI widgets (badges, cards, detail sheet, disclaimer)
10. Home dashboard screen
11. Rules screen (Prompt 1) with search & category filters
12. Rights screen (Prompt 2) with search & action tips
13. Privacy screen (Prompt 3) with zone comparison & protections
14. Saved bookmarks & interactive pre-shoot checklist screen
15. Unit & widget tests + static analysis verification
16. Updated `README.md` documentation for Photora

## Verification
- `flutter analyze` (0 errors/warnings)
- `flutter test` (unit tests for data/storage + widget tests for navigation, search, detail sheet, bookmarks, checklist, and theme toggle)
