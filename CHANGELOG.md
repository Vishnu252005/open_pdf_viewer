# Changelog

## 0.1.0

- Initial release of `open_pdf_viewer` built on `pdfrx` (`^2.4.7`).
- Added `OpenPdfSource` sealed API for `asset`, `file`, `network`, and `memory` PDFs.
- Added `OpenPdfController` wrapping `PdfViewerController` and `PdfTextSearcher`.
- Added `OpenPdfViewer` drop-in widget with responsive toolbar, inline text search bar, reading progress bar, and loading/error views.
- Added `light`, `dark` (soft charcoal), and `sepia` reading modes via `OpenPdfThemeData`.
- Added unit and widget tests plus minimal `example/` app.
