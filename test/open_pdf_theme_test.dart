import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_pdf_viewer/open_pdf_viewer.dart';

void main() {
  group('OpenPdfThemeData', () {
    test('forMode resolves distinct background colors', () {
      final light = OpenPdfThemeData.forMode(OpenPdfReadingMode.light);
      final dark = OpenPdfThemeData.forMode(OpenPdfReadingMode.dark);
      final sepia = OpenPdfThemeData.forMode(OpenPdfReadingMode.sepia);

      expect(light.backgroundColor, isNot(dark.backgroundColor));
      expect(dark.backgroundColor, isNot(sepia.backgroundColor));
      expect(light.backgroundColor, isNot(sepia.backgroundColor));
    });

    test('dark mode uses soft charcoal rather than pure black', () {
      final dark = OpenPdfThemeData.dark();
      expect(dark.backgroundColor, isNot(Colors.black));
    });

    test('light mode applies no color filter; dark and sepia apply filters', () {
      final theme = OpenPdfThemeData.light();
      expect(theme.pageColorFilterFor(OpenPdfReadingMode.light), isNull);
      expect(theme.pageColorFilterFor(OpenPdfReadingMode.dark), isNotNull);
      expect(theme.pageColorFilterFor(OpenPdfReadingMode.sepia), isNotNull);
    });
  });
}
