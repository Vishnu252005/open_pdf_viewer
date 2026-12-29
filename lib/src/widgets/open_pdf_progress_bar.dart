import 'package:flutter/material.dart';

import '../open_pdf_theme.dart';

/// Subtle linear reading progress indicator along the bottom edge of the viewer.
class OpenPdfProgressBar extends StatelessWidget {
  const OpenPdfProgressBar({
    super.key,
    required this.progress,
    required this.theme,
  });

  /// Normalized progress from 0.0 to 1.0.
  final double progress;
  final OpenPdfThemeData theme;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    return SizedBox(
      height: 2,
      child: ColoredBox(
        color: theme.borderColor,
        child: Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: clamped,
            child: ColoredBox(
              color: theme.accentColor,
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }
}
