import 'package:flutter/material.dart';

/// Visual reading mode applied to the viewer chrome and document canvas.
enum OpenPdfReadingMode {
  /// Standard light paper background.
  light,

  /// Soft charcoal background with inverted page colors for low-light reading.
  dark,

  /// Warm muted paper tone to reduce eye strain.
  sepia,
}

/// Visual tokens for [OpenPdfViewer].
///
/// Uses crisp rectangular radii and flat borders rather than pill/oval buttons.
@immutable
class OpenPdfThemeData {
  const OpenPdfThemeData({
    required this.backgroundColor,
    required this.surfaceColor,
    required this.borderColor,
    required this.foregroundColor,
    required this.mutedColor,
    required this.accentColor,
    this.controlRadius = 8.0,
    this.toolbarHeight = 52.0,
  });

  final Color backgroundColor;
  final Color surfaceColor;
  final Color borderColor;
  final Color foregroundColor;
  final Color mutedColor;
  final Color accentColor;
  final double controlRadius;
  final double toolbarHeight;

  /// Light reading theme.
  factory OpenPdfThemeData.light({Color? accentColor}) => OpenPdfThemeData(
        backgroundColor: const Color(0xFFF4F4F5),
        surfaceColor: const Color(0xFFFFFFFF),
        borderColor: const Color(0xFFE4E4E7),
        foregroundColor: const Color(0xFF18181B),
        mutedColor: const Color(0xFF71717A),
        accentColor: accentColor ?? const Color(0xFF18181B),
      );

  /// Dark reading theme using soft charcoal instead of pure black.
  factory OpenPdfThemeData.dark({Color? accentColor}) => OpenPdfThemeData(
        backgroundColor: const Color(0xFF18191A),
        surfaceColor: const Color(0xFF212224),
        borderColor: const Color(0xFF303236),
        foregroundColor: const Color(0xFFF4F4F5),
        mutedColor: const Color(0xFFA1A1AA),
        accentColor: accentColor ?? const Color(0xFFF4F4F5),
      );

  /// Warm sepia reading theme.
  factory OpenPdfThemeData.sepia({Color? accentColor}) => OpenPdfThemeData(
        backgroundColor: const Color(0xFFEFE6D5),
        surfaceColor: const Color(0xFFF7F0E3),
        borderColor: const Color(0xFFD9CBB3),
        foregroundColor: const Color(0xFF3B2F23),
        mutedColor: const Color(0xFF7A6A58),
        accentColor: accentColor ?? const Color(0xFF6B4F35),
      );

  /// Resolves the default theme for a given [OpenPdfReadingMode].
  factory OpenPdfThemeData.forMode(
    OpenPdfReadingMode mode, {
    Color? accentColor,
  }) =>
      switch (mode) {
        OpenPdfReadingMode.light => OpenPdfThemeData.light(accentColor: accentColor),
        OpenPdfReadingMode.dark => OpenPdfThemeData.dark(accentColor: accentColor),
        OpenPdfReadingMode.sepia => OpenPdfThemeData.sepia(accentColor: accentColor),
      };

  /// Optional color filter applied to the PDF canvas for dark or sepia modes.
  ColorFilter? pageColorFilterFor(OpenPdfReadingMode mode) => switch (mode) {
        OpenPdfReadingMode.light => null,
        OpenPdfReadingMode.dark => const ColorFilter.matrix(<double>[
            -0.88, 0, 0, 0, 232,
            0, -0.88, 0, 0, 232,
            0, 0, -0.88, 0, 234,
            0, 0, 0, 1, 0,
          ]),
        OpenPdfReadingMode.sepia => const ColorFilter.matrix(<double>[
            0.96, 0.04, 0.0, 0, 0,
            0.0, 0.90, 0.02, 0, 0,
            0.0, 0.0, 0.78, 0, 0,
            0, 0, 0, 1, 0,
          ]),
      };
}
