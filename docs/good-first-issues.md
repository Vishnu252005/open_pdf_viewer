# Good First Issues (Ready to Post)

Post these as real GitHub issues with the `good first issue` label right after pushing the repo. Each includes exact file pointers so first-time contributors can ship a clean PR fast.

1. **Add editable page-jump input in `OpenPdfToolbar`**
   - Where: `lib/src/widgets/open_pdf_toolbar.dart` (the page indicator `Container` showing `$currentPage / $pageCount`).
   - Goal: Allow tapping/typing a page number and submitting to call `controller.goToPage(n)`.
   - Test: Add a widget test in `test/open_pdf_widgets_test.dart`.

2. **Add keyboard shortcuts for Desktop & Web (`Ctrl+F`, arrows, `+`/`-`, `Esc`)**
   - Where: `lib/src/open_pdf_viewer_widget.dart` (wrap with `CallbackShortcuts` + `Focus`).
   - Goal: `Ctrl/Cmd+F` opens search, `Esc` closes search, Left/Right arrows navigate pages, `+`/`-` zoom.

3. **Add customizable string labels (`OpenPdfStrings`) for localization**
   - Where: Create `lib/src/open_pdf_strings.dart`, export from `lib/open_pdf_viewer.dart`, wire defaults in `open_pdf_toolbar.dart`, `open_pdf_search_bar.dart`, and `open_pdf_state_views.dart`.
   - Goal: Let apps override tooltips, search placeholder, loading text, and error headings without forking.

4. **Add case-sensitive toggle button to `OpenPdfSearchBar`**
   - Where: `lib/src/widgets/open_pdf_search_bar.dart` and `lib/src/open_pdf_controller.dart` (`search(..., caseInsensitive: ...)` already supports it!).
   - Goal: Add a small `Aa` toggle button matching `theme.controlRadius` and re-run the active query on toggle.

5. **Add password prompt dialog for encrypted PDFs**
   - Where: Create `lib/src/widgets/open_pdf_password_dialog.dart` and wire into `passwordProvider` in `lib/src/open_pdf_viewer_widget.dart`.
   - Goal: Prompt the user cleanly when a PDF requires a password and none was passed on `OpenPdfSource`.

6. **Add optional page rotation control (rotate 90°)**
   - Where: `lib/src/open_pdf_controller.dart` and `lib/src/widgets/open_pdf_toolbar.dart`.
   - Goal: Track rotation state (`0`, `90`, `180`, `270`) and apply cleanly in viewer UI.

7. **Add zoom reset / fit-to-width button on toolbar**
   - Where: `lib/src/widgets/open_pdf_toolbar.dart` (tapping the `$zoomPercent%` label).
   - Goal: Reset zoom smoothly back to default fit using `controller.pdfController`.

8. **Add debouncing to `OpenPdfSearchBar.onChanged`**
   - Where: `lib/src/widgets/open_pdf_search_bar.dart`.
   - Goal: Debounce typing by ~250ms before triggering `ctrl.search(value)` to reduce wasted search work on large PDFs.

9. **Add widget tests for `OpenPdfSearchBar` and `OpenPdfProgressBar`**
   - Where: `test/open_pdf_widgets_test.dart`.
   - Goal: Cover empty query, `0 matches`, match counter formatting, and progress bar clamping (`< 0` and `> 1`).

10. **Add dark/sepia/light preview switcher to `example/lib/main.dart`**
    - Where: `example/lib/main.dart`.
    - Goal: Add a clean sample picker (asset/network) and demo custom `OpenPdfThemeData` overrides.
