# Open PDF Viewer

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

## Contributing

Contributions of all sizes are welcome — bug fixes, new widgets, docs, tests, and translations.
Check out [`CONTRIBUTING.md`](CONTRIBUTING.md) and [`docs/good-first-issues.md`](docs/good-first-issues.md) for beginner-friendly tasks with exact file pointers.

## License

[MIT](LICENSE)
