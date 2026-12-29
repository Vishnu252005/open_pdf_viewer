import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdfrx/pdfrx.dart';

import 'open_pdf_controller.dart';
import 'open_pdf_source.dart';
import 'open_pdf_strings.dart';
import 'open_pdf_theme.dart';
import 'widgets/open_pdf_progress_bar.dart';
import 'widgets/open_pdf_search_bar.dart';
import 'widgets/open_pdf_state_views.dart';
import 'widgets/open_pdf_toolbar.dart';

/// Drop-in, MIT-licensed PDF reader UI built on top of `pdfrx`.
class OpenPdfViewer extends StatefulWidget {
  const OpenPdfViewer({
    super.key,
    required this.source,
    this.controller,
    this.strings = const OpenPdfStrings(),
    this.title,
    this.leading,
    this.trailing = const [],
    this.initialMode = OpenPdfReadingMode.light,
    this.themeBuilder,
    this.showToolbar = true,
    this.showSearchButton = true,
    this.showZoomControls = true,
    this.showReadingModeButton = true,
    this.showProgressBar = true,
    this.showScrollThumb = true,
    this.enableKeyboardShortcuts = true,
    this.onDocumentReady,
    this.onPageChanged,
    this.errorBuilder,
  });

  /// Convenience constructor for bundled Flutter asset PDFs.
  OpenPdfViewer.asset(
    String assetName, {
    Key? key,
    String? password,
    OpenPdfController? controller,
    OpenPdfStrings strings = const OpenPdfStrings(),
    Widget? title,
    OpenPdfReadingMode initialMode = OpenPdfReadingMode.light,
  }) : this(
          key: key,
          source: OpenPdfSource.asset(assetName, password: password),
          controller: controller,
          strings: strings,
          title: title,
          initialMode: initialMode,
        );

  /// Convenience constructor for remote PDF URLs.
  OpenPdfViewer.network(
    Uri uri, {
    Key? key,
    Map<String, String>? headers,
    String? password,
    OpenPdfController? controller,
    OpenPdfStrings strings = const OpenPdfStrings(),
    Widget? title,
    OpenPdfReadingMode initialMode = OpenPdfReadingMode.light,
  }) : this(
          key: key,
          source: OpenPdfSource.network(
            uri,
            headers: headers,
            password: password,
          ),
          controller: controller,
          strings: strings,
          title: title,
          initialMode: initialMode,
        );

  /// Convenience constructor for local file PDFs.
  OpenPdfViewer.file(
    String path, {
    Key? key,
    String? password,
    OpenPdfController? controller,
    OpenPdfStrings strings = const OpenPdfStrings(),
    Widget? title,
    OpenPdfReadingMode initialMode = OpenPdfReadingMode.light,
  }) : this(
          key: key,
          source: OpenPdfSource.file(path, password: password),
          controller: controller,
          strings: strings,
          title: title,
          initialMode: initialMode,
        );

  final OpenPdfSource source;
  final OpenPdfController? controller;
  final OpenPdfStrings strings;
  final Widget? title;
  final Widget? leading;
  final List<Widget> trailing;
  final OpenPdfReadingMode initialMode;
  final OpenPdfThemeData Function(OpenPdfReadingMode mode)? themeBuilder;
  final bool showToolbar;
  final bool showSearchButton;
  final bool showZoomControls;
  final bool showReadingModeButton;
  final bool showProgressBar;
  final bool showScrollThumb;
  final bool enableKeyboardShortcuts;
  final ValueChanged<int>? onDocumentReady;
  final ValueChanged<int>? onPageChanged;
  final Widget Function(BuildContext context, Object error)? errorBuilder;

  @override
  State<OpenPdfViewer> createState() => _OpenPdfViewerState();
}

class _OpenPdfViewerState extends State<OpenPdfViewer> {
  late OpenPdfController _controller;
  late bool _ownsController;
  late OpenPdfThemeData _cachedTheme;
  late OpenPdfReadingMode _cachedMode;
  late Widget _cachedViewer;
  int _reloadKey = 0;

  static const _identityFilter = ColorFilter.mode(
    Colors.transparent,
    BlendMode.dst,
  );

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        OpenPdfController(initialMode: widget.initialMode);
    _cachedMode = _controller.readingMode;
    _cachedTheme = _resolveTheme(_cachedMode);
    _cachedViewer = _buildPdfViewer(_cachedTheme);
  }

  @override
  void didUpdateWidget(covariant OpenPdfViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    final controllerChanged = oldWidget.controller != widget.controller;
    if (controllerChanged) {
      if (_ownsController) {
        _controller.dispose();
      }
      _ownsController = widget.controller == null;
      _controller = widget.controller ??
          OpenPdfController(initialMode: widget.initialMode);
    }
    if (controllerChanged || oldWidget.source != widget.source) {
      _cachedMode = _controller.readingMode;
      _cachedTheme = _resolveTheme(_cachedMode);
      _cachedViewer = _buildPdfViewer(_cachedTheme);
    }
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  OpenPdfThemeData _resolveTheme(OpenPdfReadingMode mode) {
    return widget.themeBuilder?.call(mode) ?? OpenPdfThemeData.forMode(mode);
  }

  void _handleTextMatchPaint(Canvas canvas, Rect pageRect, PdfPage page) {
    _controller.searcher?.pageTextMatchPaintCallback(canvas, pageRect, page);
  }

  void _handleRetry() {
    setState(() {
      _reloadKey++;
      _cachedViewer = _buildPdfViewer(_cachedTheme);
    });
  }

  PdfViewerParams _buildParams(OpenPdfThemeData theme) {
    return PdfViewerParams(
      backgroundColor: theme.backgroundColor,
      margin: 12,
      pageDropShadow: const BoxShadow(
        color: Color(0x14000000),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
      pagePaintCallbacks: [_handleTextMatchPaint],
      viewerOverlayBuilder: (context, size, handleLinkTap) => [
        if (widget.showScrollThumb)
          PdfViewerScrollThumb(
            controller: _controller.pdfController,
            orientation: ScrollbarOrientation.right,
            thumbSize: const Size(38, 28),
            margin: 6,
            thumbBuilder: (context, thumbSize, pageNumber, controller) {
              return Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _cachedTheme.surfaceColor,
                  borderRadius: BorderRadius.circular(
                    _cachedTheme.controlRadius - 2,
                  ),
                  border: Border.all(color: _cachedTheme.borderColor),
                ),
                child: Text(
                  '${pageNumber ?? 1}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _cachedTheme.foregroundColor,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              );
            },
          ),
      ],
      onViewerReady: (document, _) {
        _controller.ensureSearcher();
        _controller.setPageCount(document.pages.length);
        widget.onDocumentReady?.call(document.pages.length);
      },
      onPageChanged: (pageNumber) {
        if (pageNumber != null) {
          widget.onPageChanged?.call(pageNumber);
        }
      },
      loadingBannerBuilder: (context, bytesDownloaded, totalBytes) {
        final progress = (totalBytes != null && totalBytes > 0)
            ? bytesDownloaded / totalBytes
            : null;
        return OpenPdfLoadingView(
          theme: _cachedTheme,
          strings: widget.strings,
          progress: progress,
        );
      },
      errorBannerBuilder: (context, error, stackTrace, documentRef) {
        if (widget.errorBuilder != null) {
          return widget.errorBuilder!(context, error);
        }
        return OpenPdfErrorView(
          theme: _cachedTheme,
          strings: widget.strings,
          error: error,
          onRetry: _handleRetry,
        );
      },
    );
  }

  Widget _buildPdfViewer(OpenPdfThemeData theme) {
    final params = _buildParams(theme);
    final key = ValueKey(_reloadKey);
    return switch (widget.source) {
      OpenPdfAssetSource(:final assetName, :final password) => PdfViewer.asset(
          assetName,
          key: key,
          controller: _controller.pdfController,
          passwordProvider: password == null ? null : () async => password,
          params: params,
        ),
      OpenPdfFileSource(:final path, :final password) => PdfViewer.file(
          path,
          key: key,
          controller: _controller.pdfController,
          passwordProvider: password == null ? null : () async => password,
          params: params,
        ),
      OpenPdfNetworkSource(:final uri, :final headers, :final password) =>
        PdfViewer.uri(
          uri,
          key: key,
          headers: headers,
          controller: _controller.pdfController,
          passwordProvider: password == null ? null : () async => password,
          params: params,
        ),
      OpenPdfMemorySource(:final bytes, :final sourceName, :final password) =>
        PdfViewer.data(
          bytes,
          key: key,
          sourceName: sourceName,
          controller: _controller.pdfController,
          passwordProvider: password == null ? null : () async => password,
          params: params,
        ),
    };
  }

  Map<ShortcutActivator, VoidCallback> _buildShortcuts() => {
        const SingleActivator(LogicalKeyboardKey.keyF, control: true): () =>
            _controller.setSearchOpen(true),
        const SingleActivator(LogicalKeyboardKey.keyF, meta: true): () =>
            _controller.setSearchOpen(true),
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            _controller.setSearchOpen(false),
        const SingleActivator(LogicalKeyboardKey.arrowLeft):
            _controller.previousPage,
        const SingleActivator(LogicalKeyboardKey.pageUp):
            _controller.previousPage,
        const SingleActivator(LogicalKeyboardKey.arrowRight):
            _controller.nextPage,
        const SingleActivator(LogicalKeyboardKey.pageDown): _controller.nextPage,
        const SingleActivator(LogicalKeyboardKey.equal): _controller.zoomIn,
        const SingleActivator(LogicalKeyboardKey.minus): _controller.zoomOut,
      };

  @override
  Widget build(BuildContext context) {
    final content = ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final mode = _controller.readingMode;
        if (mode != _cachedMode) {
          _cachedMode = mode;
          _cachedTheme = _resolveTheme(mode);
        }
        final theme = _cachedTheme;
        final colorFilter = theme.pageColorFilterFor(mode);

        return ColoredBox(
          color: theme.backgroundColor,
          child: Column(
            children: [
              if (widget.showToolbar)
                OpenPdfToolbar(
                  controller: _controller,
                  theme: theme,
                  strings: widget.strings,
                  title: widget.title,
                  leading: widget.leading,
                  trailing: widget.trailing,
                  showSearchButton: widget.showSearchButton,
                  showZoomControls: widget.showZoomControls,
                  showReadingModeButton: widget.showReadingModeButton,
                ),
              if (_controller.isSearchOpen)
                OpenPdfSearchBar(
                  controller: _controller,
                  theme: theme,
                  strings: widget.strings,
                ),
              Expanded(
                child: ColorFiltered(
                  colorFilter: colorFilter ?? _identityFilter,
                  child: _cachedViewer,
                ),
              ),
              if (widget.showProgressBar)
                OpenPdfProgressBar(
                  progress: _controller.readingProgress,
                  theme: theme,
                ),
            ],
          ),
        );
      },
    );

    if (!widget.enableKeyboardShortcuts) return content;
    return CallbackShortcuts(
      bindings: _buildShortcuts(),
      child: Focus(autofocus: false, child: content),
    );
  }
}
