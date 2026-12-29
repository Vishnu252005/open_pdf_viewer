import 'package:flutter/foundation.dart';

/// Customizable UI strings for [OpenPdfViewer] localization.
@immutable
class OpenPdfStrings {
  const OpenPdfStrings({
    this.previousPageTooltip = 'Previous page',
    this.nextPageTooltip = 'Next page',
    this.jumpToPageTitle = 'Go to page',
    this.jumpToPageHint = 'Page number',
    this.goLabel = 'Go',
    this.cancelLabel = 'Cancel',
    this.zoomInTooltip = 'Zoom in',
    this.zoomOutTooltip = 'Zoom out',
    this.resetZoomTooltip = 'Reset zoom',
    this.readingModeTooltip = 'Switch reading mode',
    this.searchTooltip = 'Search document',
    this.searchPlaceholder = 'Find in document...',
    this.previousMatchTooltip = 'Previous match',
    this.nextMatchTooltip = 'Next match',
    this.closeSearchTooltip = 'Close search',
    this.noMatchesLabel = '0 matches',
    this.loadingLabel = 'Loading PDF...',
    this.errorTitle = 'Unable to open PDF',
    this.retryLabel = 'Try again',
  });

  final String previousPageTooltip;
  final String nextPageTooltip;
  final String jumpToPageTitle;
  final String jumpToPageHint;
  final String goLabel;
  final String cancelLabel;
  final String zoomInTooltip;
  final String zoomOutTooltip;
  final String resetZoomTooltip;
  final String readingModeTooltip;
  final String searchTooltip;
  final String searchPlaceholder;
  final String previousMatchTooltip;
  final String nextMatchTooltip;
  final String closeSearchTooltip;
  final String noMatchesLabel;
  final String loadingLabel;
  final String errorTitle;
  final String retryLabel;

  /// Formats the loading percentage banner.
  String loadingProgress(int percent) => 'Loading PDF $percent%';
}
