import 'package:flutter/foundation.dart';
import 'package:pdfrx/pdfrx.dart';

import 'open_pdf_theme.dart';

/// High-level controller wrapping [PdfViewerController] and [PdfTextSearcher].
class OpenPdfController extends ChangeNotifier {
  OpenPdfController({
    OpenPdfReadingMode initialMode = OpenPdfReadingMode.light,
  })  : _pdfController = PdfViewerController(),
        _readingMode = initialMode {
    _pdfController.addListener(_onUnderlyingChange);
  }

  final PdfViewerController _pdfController;
  PdfTextSearcher? _searcher;

  OpenPdfReadingMode _readingMode;
  bool _isSearchOpen = false;
  int _pageCount = 0;

  /// Underlying `pdfrx` viewer controller for advanced use cases.
  PdfViewerController get pdfController => _pdfController;

  /// Underlying `pdfrx` text searcher once the viewer is attached and ready.
  ///
  /// Lazily created because `pdfrx`'s `PdfTextSearcher` requires an attached
  /// [PdfViewerController].
  PdfTextSearcher? get searcher => _searcher;

  /// Ensures the underlying [PdfTextSearcher] is initialized after attachment.
  PdfTextSearcher? ensureSearcher() {
    if (_searcher != null) return _searcher;
    if (!_pdfController.isReady) return null;
    final created = PdfTextSearcher(_pdfController);
    created.addListener(_onUnderlyingChange);
    _searcher = created;
    return created;
  }

  /// Whether the underlying document is loaded and ready.
  bool get isReady => _pdfController.isReady;

  /// Current 1-indexed page number (defaults to 1 before load).
  int get currentPage => _pdfController.isReady ? (_pdfController.pageNumber ?? 1) : 1;

  /// Total number of pages in the loaded document.
  int get pageCount => _pageCount;

  /// Current zoom level.
  double get currentZoom => _pdfController.isReady ? _pdfController.currentZoom : 1.0;

  /// Current reading mode.
  OpenPdfReadingMode get readingMode => _readingMode;

  /// Whether the inline search bar is currently visible.
  bool get isSearchOpen => _isSearchOpen;

  /// Total text search matches found so far.
  int get matchCount => _searcher?.matches.length ?? 0;

  /// 1-indexed active match number, or 0 when there are no matches.
  int get activeMatchNumber {
    final searcher = _searcher;
    final index = searcher?.currentIndex;
    if (searcher == null || index == null || searcher.matches.isEmpty) return 0;
    return index + 1;
  }

  /// Reading progress from 0.0 to 1.0.
  double get readingProgress {
    if (_pageCount <= 0) return 0.0;
    return (currentPage / _pageCount).clamp(0.0, 1.0);
  }

  /// Updates the cached page count when a document finishes loading.
  void setPageCount(int count) {
    if (_pageCount == count) return;
    _pageCount = count;
    notifyListeners();
  }

  /// Jumps to a 1-indexed page number clamped to valid bounds.
  Future<void> goToPage(int pageNumber) async {
    if (!_pdfController.isReady || _pageCount <= 0) return;
    final clamped = pageNumber.clamp(1, _pageCount);
    await _pdfController.goToPage(pageNumber: clamped);
  }

  /// Moves to the previous page if available.
  Future<void> previousPage() => goToPage(currentPage - 1);

  /// Moves to the next page if available.
  Future<void> nextPage() => goToPage(currentPage + 1);

  /// Zooms in one step.
  Future<void> zoomIn() async {
    if (!_pdfController.isReady) return;
    await _pdfController.zoomUp();
  }

  /// Zooms out one step.
  Future<void> zoomOut() async {
    if (!_pdfController.isReady) return;
    await _pdfController.zoomDown();
  }

  /// Resets the zoom level back to fit the current page width.
  Future<void> resetZoom() async {
    if (!_pdfController.isReady) return;
    await _pdfController.goToPage(
      pageNumber: currentPage,
      anchor: PdfPageAnchor.top,
    );
  }

  /// Cycles through light -> dark -> sepia reading modes.
  void cycleReadingMode() {
    final values = OpenPdfReadingMode.values;
    final nextIndex = (values.indexOf(_readingMode) + 1) % values.length;
    setReadingMode(values[nextIndex]);
  }

  /// Sets an explicit [OpenPdfReadingMode].
  void setReadingMode(OpenPdfReadingMode mode) {
    if (_readingMode == mode) return;
    _readingMode = mode;
    notifyListeners();
  }

  /// Shows or hides the inline search bar.
  void setSearchOpen(bool open) {
    if (_isSearchOpen == open) return;
    _isSearchOpen = open;
    if (!open) {
      _searcher?.resetTextSearch();
    }
    notifyListeners();
  }

  /// Toggles the inline search bar.
  void toggleSearch() => setSearchOpen(!_isSearchOpen);

  /// Starts a text search across the PDF document.
  void search(String query, {bool caseInsensitive = true}) {
    final searcher = ensureSearcher();
    if (searcher == null) return;
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      searcher.resetTextSearch();
      notifyListeners();
      return;
    }
    searcher.startTextSearch(
      trimmed,
      caseInsensitive: caseInsensitive,
      goToFirstMatch: true,
    );
  }

  /// Jumps to the next search match.
  Future<void> nextMatch() async {
    final searcher = _searcher;
    if (searcher == null || !searcher.hasMatches) return;
    await searcher.goToNextMatch();
  }

  /// Jumps to the previous search match.
  Future<void> previousMatch() async {
    final searcher = _searcher;
    if (searcher == null || !searcher.hasMatches) return;
    await searcher.goToPrevMatch();
  }

  /// Clears active search query and highlights.
  void clearSearch() {
    _searcher?.resetTextSearch();
    notifyListeners();
  }

  void _onUnderlyingChange() {
    notifyListeners();
  }

  @override
  void dispose() {
    _pdfController.removeListener(_onUnderlyingChange);
    _searcher?.removeListener(_onUnderlyingChange);
    _searcher?.dispose();
    super.dispose();
  }
}
