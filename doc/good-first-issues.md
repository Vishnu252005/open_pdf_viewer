# Good First Issues

These are self-contained, real improvements with exact file pointers so first-time contributors can ship a clean PR fast.

1. **Add case-sensitive toggle button to `OpenPdfSearchBar`**
   - Where: `lib/src/widgets/open_pdf_search_bar.dart` and `lib/src/open_pdf_controller.dart` (`search(..., caseInsensitive: ...)` already supports it).
   - Goal: Add a small `Aa` toggle button matching `theme.controlRadius` and re-run the active query on toggle.

2. **Add debouncing to `OpenPdfSearchBar.onChanged`**
   - Where: `lib/src/widgets/open_pdf_search_bar.dart`.
   - Goal: Debounce typing by ~250ms before triggering `ctrl.search(value)` to reduce wasted search work on large PDFs.

3. **Add password prompt dialog for encrypted PDFs**
   - Where: Create `lib/src/widgets/open_pdf_password_dialog.dart` and wire into `passwordProvider` in `lib/src/open_pdf_viewer_widget.dart`.
   - Goal: Prompt the user cleanly when a PDF requires a password and none was passed on `OpenPdfSource`.

4. **Add page rotation control (rotate 90°)**
   - Where: `lib/src/open_pdf_controller.dart` and `lib/src/widgets/open_pdf_toolbar.dart`.
   - Goal: Track rotation state (`0`, `90`, `180`, `270`) and apply cleanly in viewer UI.

5. **Add thumbnail strip / sidebar for quick page previews**
   - Where: Create `lib/src/widgets/open_pdf_thumbnails.dart` using `pdfrx`'s `PdfPageView` and toggle it from `OpenPdfToolbar`.
   - Goal: Let users preview pages and tap a thumbnail to jump straight to that page.

6. **Add outline / table of contents drawer**
   - Where: Create `lib/src/widgets/open_pdf_outline_drawer.dart` using `pdfrx` document outline nodes (`document.loadOutline()`).
   - Goal: Render nested chapter headings and jump to the matching page when tapped.

7. **Add widget tests for `OpenPdfSearchBar` and `OpenPdfProgressBar`**
   - Where: `test/open_pdf_widgets_test.dart`.
   - Goal: Cover empty query, `0 matches`, match counter formatting, and progress bar clamping (`< 0` and `> 1`).
