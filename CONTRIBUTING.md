# Contributing to Open PDF Viewer

Thanks for helping improve `open_pdf_viewer`! We want this to be a welcoming, fast-moving MIT-licensed alternative for the Flutter community.

## Local Setup (under 2 minutes)

```bash
git clone https://github.com/Vishnu252005/open_pdf_viewer.git
cd open_pdf_viewer
flutter pub get
flutter analyze
flutter test
```

## Making a Pull Request

1. Pick an open issue (check `good first issue` or `doc/good-first-issues.md`).
2. Create a short, descriptive branch (e.g. `feat/page-jump-input` or `fix/search-clear-focus`).
3. Keep PRs focused on one logical change.
4. Add or update unit/widget tests under `test/`.
5. Run `flutter analyze` and `flutter test` before opening your PR.
6. Write a short PR description explaining what changed and how you tested it.

## Design Guidelines

- Keep widgets small, modular, and under `lib/src/widgets/`.
- Use crisp rectangular border radii via `theme.controlRadius` (avoid pill/oval buttons).
- Support `light`, `dark`, and `sepia` reading modes via `OpenPdfThemeData`.
- Avoid adding heavy dependencies unless clearly necessary.

## AI-Assisted Contributions

AI-assisted PRs (Claude Code, Cursor, GitHub Copilot, OpenCode, Codex, Gemini, etc.) are welcome here!

To help your PR get merged quickly:
- Read [`AGENTS.md`](AGENTS.md) first (it maps the repo, design rules, and test commands for your assistant).
- Keep the change scoped to a single issue or small improvement.
- Run `flutter analyze --no-fatal-infos` and `flutter test` locally.
- Review the full diff yourself before opening the PR.
- Add a one-line note in the PR description mentioning which AI tool you used.

## Need Help?

Open an issue or comment on the task you'd like to work on — we aim to respond within 24 hours.
