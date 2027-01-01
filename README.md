# Open PDF Viewer

[![pub package](https://img.shields.io/pub/v/open_pdf_viewer.svg)](https://pub.dev/packages/open_pdf_viewer)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![CI](https://github.com/Vishnu252005/open_pdf_viewer/actions/workflows/ci.yml/badge.svg)](https://github.com/Vishnu252005/open_pdf_viewer/actions/workflows/ci.yml)
[![GitHub stars](https://img.shields.io/github/stars/Vishnu252005/open_pdf_viewer?style=social)](https://github.com/Vishnu252005/open_pdf_viewer/stargazers)
[![Good First Issues](https://img.shields.io/github/issues/Vishnu252005/open_pdf_viewer/good%20first%20issue?color=2ea44f&label=good%20first%20issues)](https://github.com/Vishnu252005/open_pdf_viewer/issues?q=is%3Aopen+label%3A%22good+first+issue%22)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)

An MIT-licensed, drop-in PDF reader UI kit for Flutter built on top of [`pdfrx`](https://pub.dev/packages/pdfrx).

`pdfrx` gives Flutter developers a fast, cross-platform PDFium engine. `open_pdf_viewer` layers a clean, ready-to-ship reader interface on top — toolbar, page navigation, zoom controls, inline text search, light/dark/sepia reading modes, loading/error views, and a reading progress bar — with **no commercial license restrictions**.

## Why Open PDF Viewer?

- **100% MIT Licensed** — safe for indie apps, startups, and enterprise teams alike.
- **Built on `pdfrx`** — leverages PDFium rendering across Android, iOS, Web, macOS, Windows, and Linux.
- **Drop-in UI** — stop rebuilding the same toolbar, search bar, and error screen on every app.
- **Light, Dark & Sepia modes** — soft charcoal dark mode (`#18191A`) with page color inversion and warm sepia.
- **Modular & hackable** — every widget is small, self-contained, and easy to swap or extend.

## Quickstart

```yaml
dependencies:
  open_pdf_viewer: ^0.1.0
```

```dart
import 'package:flutter/material.dart';
import 'package:open_pdf_viewer/open_pdf_viewer.dart';

OpenPdfViewer.network(
  Uri.parse('https://example.com/sample.pdf'),
  title: const Text('Report.pdf'),
)
```

Also supports:
- `OpenPdfViewer.asset('assets/sample.pdf')`
- `OpenPdfViewer.file('/path/to/file.pdf')`
- `OpenPdfViewer(source: OpenPdfSource.memory(bytes))`

Pass an `OpenPdfController` for programmatic control:

```dart
final controller = OpenPdfController(initialMode: OpenPdfReadingMode.dark);
await controller.goToPage(5);
controller.search('summary');
controller.cycleReadingMode();
```

## Architecture

```text
lib/
  open_pdf_viewer.dart              # Public exports
  src/
    open_pdf_source.dart            # Sealed input types (asset, file, network, memory)
    open_pdf_theme.dart             # Reading modes & flat rectangular theme tokens
    open_pdf_controller.dart        # High-level wrapper around PdfViewerController + PdfTextSearcher
    open_pdf_viewer_widget.dart     # Drop-in OpenPdfViewer widget
    widgets/
      open_pdf_toolbar.dart         # Responsive top toolbar
      open_pdf_search_bar.dart      # Inline search bar with match counter
      open_pdf_progress_bar.dart    # Subtle bottom reading progress bar
      open_pdf_state_views.dart     # Default loading & retryable error views
```

## Roadmap

- [x] Drop-in reader widget (`asset`, `file`, `network`, `memory`)
- [x] Responsive top toolbar (prev/next page, tap-to-jump page dialog, zoom + reset, reading mode, search)
- [x] Inline text search bar with match counter and prev/next navigation
- [x] Light, dark (charcoal), and sepia reading modes (instant toggle, zero reload)
- [x] Interactive right-edge page scroll thumb
- [x] Desktop & Web keyboard shortcuts (`Ctrl/Cmd+F`, `Esc`, arrows, `PageUp`/`PageDown`, `+`/`-`)
- [x] Customizable UI labels (`OpenPdfStrings`) for localization
- [x] Loading progress and retryable error views
- [ ] Thumbnail sidebar / bottom strip
- [ ] Outline / table of contents drawer
- [ ] Password-protected PDF prompt dialog
- [ ] Case-sensitive search toggle & input debounce
- [ ] Page rotation control (90°)
- [ ] Annotation & highlight overlay

## Contributing (Beginner & AI-Friendly)

Looking for a beginner-friendly, real-world open-source Flutter repo to make your first PR — manually or with AI tools like **Claude Code**, **Cursor**, **GitHub Copilot**, **Codex**, **OpenCode**, or **Gemini**? You're welcome here.

1. **Star the repo** if you find it useful or want to bookmark it for later.
2. **Pick a `good first issue`** below (or browse [all open issues](https://github.com/Vishnu252005/open_pdf_viewer/issues?q=is%3Aopen+label%3A%22good+first+issue%22)):
   - [#1](https://github.com/Vishnu252005/open_pdf_viewer/issues/1) — Case-sensitive (`Aa`) toggle button in `OpenPdfSearchBar`
   - [#2](https://github.com/Vishnu252005/open_pdf_viewer/issues/2) — Debounce search input in `OpenPdfSearchBar`
   - [#3](https://github.com/Vishnu252005/open_pdf_viewer/issues/3) — Password prompt dialog for encrypted PDFs
   - [#4](https://github.com/Vishnu252005/open_pdf_viewer/issues/4) — 90° page rotation control
   - [#5](https://github.com/Vishnu252005/open_pdf_viewer/issues/5) — Thumbnail strip / sidebar for quick page previews
   - [#6](https://github.com/Vishnu252005/open_pdf_viewer/issues/6) — Outline / table of contents drawer
   - [#7](https://github.com/Vishnu252005/open_pdf_viewer/issues/7) — Widget tests for `OpenPdfSearchBar` and `OpenPdfProgressBar`
3. **Open the repo with your AI assistant** — [`AGENTS.md`](AGENTS.md), [`CLAUDE.md`](CLAUDE.md), [`GEMINI.md`](GEMINI.md) (Antigravity / Gemini CLI), and the copy-paste **[`AI_CONTRIBUTING.md`](AI_CONTRIBUTING.md)** guide let anyone find an issue, fix it, run tests, and open a PR fast.
4. **Verify & send your PR** — run `flutter analyze --no-fatal-infos` and `flutter test`, review your diff, disclose any AI tool used, and check [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`doc/good-first-issues.md`](doc/good-first-issues.md).

## License

[MIT](LICENSE)
