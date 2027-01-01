# AGENTS.md — Open PDF Viewer

Instructions for AI coding assistants (Claude Code, OpenCode, Codex, Cursor, GitHub Copilot, Gemini CLI, Antigravity) helping contributors work on `open_pdf_viewer`.

## Project overview

`open_pdf_viewer` is an MIT-licensed, drop-in PDF reader UI kit for Flutter built on top of `pdfrx`.

- Public barrel export: `lib/open_pdf_viewer.dart`
- Core code:
  - `lib/src/open_pdf_source.dart` — sealed input types (`asset`, `file`, `network`, `memory`)
  - `lib/src/open_pdf_theme.dart` — reading modes (`light`, `dark`, `sepia`) and flat rectangular theme tokens
  - `lib/src/open_pdf_controller.dart` — wrapper around `PdfViewerController` and `PdfTextSearcher`
  - `lib/src/open_pdf_viewer_widget.dart` — drop-in `OpenPdfViewer` widget
  - `lib/src/widgets/open_pdf_toolbar.dart` — responsive top toolbar
  - `lib/src/widgets/open_pdf_search_bar.dart` — inline search bar with match counter
  - `lib/src/widgets/open_pdf_progress_bar.dart` — bottom reading progress bar
  - `lib/src/widgets/open_pdf_state_views.dart` — loading and retryable error views
- Tests: `test/`
- Good first issues guide: `doc/good-first-issues.md`
- Step-by-step AI PR guide: `AI_CONTRIBUTING.md`

## Setup & verification commands

Run these before opening a PR:

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
```

## Coding & design rules

1. Keep PRs small and focused on one issue or logical change.
2. Keep widgets small, modular, and under `lib/src/widgets/`.
3. Use crisp rectangular radii via `theme.controlRadius` (do **not** use oval/pill `StadiumBorder` or `rounded-full` buttons).
4. Support `light`, `dark`, and `sepia` reading modes via `OpenPdfThemeData`.
5. Avoid adding heavy external dependencies unless clearly needed.
6. Add or update unit/widget tests under `test/` for every behavioral change.
7. Never commit secrets, build artifacts, or unrelated formatting churn.

## Open beginner-friendly issues

Check GitHub Issues (`good first issue`) or `doc/good-first-issues.md` for self-contained tasks (`#1`–`#7`), including search case-sensitivity toggle, search debounce, encrypted PDF password dialog, 90° page rotation, thumbnail strip, outline/TOC drawer, and widget tests.

## PR checklist

- Reference the issue number (e.g. `Closes #1`).
- Mention what changed and the exact `flutter analyze` / `flutter test` output.
- Disclose any AI tool used in the PR description and confirm you reviewed the diff.
