import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';

import 'open_pdf_controller.dart';
import 'open_pdf_source.dart';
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
    Widget? title,
    OpenPdfReadingMode initialMode = OpenPdfReadingMode.light,
  }) : this(
          key: key,
          source: OpenPdfSource.asset(assetName, password: password),
          controller: controller,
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
          title: title,
          initialMode: initialMode,
        );

  /// Convenience constructor for local file PDFs.
  OpenPdfViewer.file(
    String path, {
    Key? key,
    String? password,
    OpenPdfController? controller,
    Widget? title,
    OpenPdfReadingMode initialMode = OpenPdfReadingMode.light,
  }) : this(
          key: key,
          source: OpenPdfSource.file(path, password: password),
          controller: controller,
          title: title,
          initialMode: initialMode,
        );

  final OpenPdfSource source;
  final OpenPdfController? controller;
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
  final ValueChanged<int>? onDocumentReady;
  final ValueChanged<int>? onPageChanged;
  final Widget Function(BuildContext context, Object error)? errorBuilder;

  @override
  State<OpenPdfViewer> createState() => _OpenPdfViewerState();
}

class _OpenPdfViewerState extends State<OpenPdfViewer> {
  late OpenPdfController _controller;
  late bool _ownsController;
  int _reloadKey = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ??
        OpenPdfController(initialMode: widget.initialMode);
  }

  @override
  void didUpdateWidget(covariant OpenPdfViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      if (_ownsController) {
        _controller.dispose();
      }
      _ownsController = widget.controller == null;
      _controller = widget.controller ??
          OpenPdfController(initialMode: widget.initialMode);
    }
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  PdfViewerParams _buildParams(OpenPdfThemeData theme) {
    return PdfViewerParams(
      backgroundColor: theme.backgroundColor,
      pagePaintCallbacks: [
        (canvas, pageRect, page) =>
            _controller.searcher?.pageTextMatchPaintCallback(canvas, pageRect, page),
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
        return OpenPdfLoadingView(theme: theme, progress: progress);
      },
      errorBannerBuilder: (context, error, stackTrace, documentRef) {
        if (widget.errorBuilder != null) {
          return widget.errorBuilder!(context, error);
        }
        return OpenPdfErrorView(
          theme: theme,
          error: error,
          onRetry: () => setState(() => _reloadKey++),
        );
      },
    );
  }

  Widget _buildPdfCanvas(OpenPdfThemeData theme) {
    final params = _buildParams(theme);
    final key = ValueKey(_reloadKey);
    final viewer = switch (widget.source) {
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

    final colorFilter = theme.pageColorFilterFor(_controller.readingMode);
    if (colorFilter == null) return viewer;
    return ColorFiltered(colorFilter: colorFilter, child: viewer);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final theme = widget.themeBuilder?.call(_controller.readingMode) ??
            OpenPdfThemeData.forMode(_controller.readingMode);

        return ColoredBox(
          color: theme.backgroundColor,
          child: Column(
            children: [
              if (widget.showToolbar)
                OpenPdfToolbar(
                  controller: _controller,
                  theme: theme,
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
                ),
              Expanded(child: _buildPdfCanvas(theme)),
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
  }
}
