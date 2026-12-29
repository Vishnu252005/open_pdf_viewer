import 'package:flutter/material.dart';

import '../open_pdf_strings.dart';
import '../open_pdf_theme.dart';

/// Default loading view displayed while a PDF document is opening.
class OpenPdfLoadingView extends StatelessWidget {
  const OpenPdfLoadingView({
    super.key,
    required this.theme,
    this.strings = const OpenPdfStrings(),
    this.progress,
  });

  final OpenPdfThemeData theme;
  final OpenPdfStrings strings;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: theme.backgroundColor,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: theme.surfaceColor,
            borderRadius: BorderRadius.circular(theme.controlRadius),
            border: Border.all(color: theme.borderColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: progress,
                  color: theme.accentColor,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                progress != null
                    ? strings.loadingProgress((progress! * 100).round())
                    : strings.loadingLabel,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: theme.foregroundColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Default error view displayed when a PDF fails to load.
class OpenPdfErrorView extends StatelessWidget {
  const OpenPdfErrorView({
    super.key,
    required this.theme,
    required this.error,
    this.strings = const OpenPdfStrings(),
    this.onRetry,
  });

  final OpenPdfThemeData theme;
  final Object error;
  final OpenPdfStrings strings;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: theme.backgroundColor,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.surfaceColor,
              borderRadius: BorderRadius.circular(theme.controlRadius),
              border: Border.all(color: theme.borderColor),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.errorTitle,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: theme.foregroundColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: theme.mutedColor,
                  ),
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 36,
                    child: OutlinedButton(
                      onPressed: onRetry,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.foregroundColor,
                        side: BorderSide(color: theme.borderColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(theme.controlRadius),
                        ),
                      ),
                      child: Text(strings.retryLabel),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
