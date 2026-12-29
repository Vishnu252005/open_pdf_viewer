import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_pdf_viewer/open_pdf_viewer.dart';

void main() {
  group('OpenPdfController & widgets', () {
    test('cycleReadingMode rotates light -> dark -> sepia -> light', () {
      final controller = OpenPdfController();
      addTearDown(controller.dispose);

      expect(controller.readingMode, OpenPdfReadingMode.light);
      controller.cycleReadingMode();
      expect(controller.readingMode, OpenPdfReadingMode.dark);
      controller.cycleReadingMode();
      expect(controller.readingMode, OpenPdfReadingMode.sepia);
      controller.cycleReadingMode();
      expect(controller.readingMode, OpenPdfReadingMode.light);
    });

    testWidgets('OpenPdfToolbar renders page count and toggles search', (tester) async {
      final controller = OpenPdfController();
      addTearDown(controller.dispose);
      controller.setPageCount(12);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListenableBuilder(
              listenable: controller,
              builder: (context, _) => OpenPdfToolbar(
                controller: controller,
                theme: OpenPdfThemeData.forMode(controller.readingMode),
                title: const Text('Report.pdf'),
              ),
            ),
          ),
        ),
      );

      expect(find.text('Report.pdf'), findsOneWidget);
      expect(find.text('1 / 12'), findsOneWidget);
      expect(controller.isSearchOpen, isFalse);

      await tester.tap(find.byTooltip('Search document'));
      await tester.pump();
      expect(controller.isSearchOpen, isTrue);

      await tester.tap(find.byTooltip('Switch reading mode'));
      await tester.pump();
      expect(controller.readingMode, OpenPdfReadingMode.dark);
    });

    testWidgets('OpenPdfErrorView triggers onRetry callback', (tester) async {
      var retried = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: OpenPdfErrorView(
              theme: OpenPdfThemeData.light(),
              error: 'Network timeout',
              onRetry: () => retried = true,
            ),
          ),
        ),
      );

      expect(find.text('Unable to open PDF'), findsOneWidget);
      expect(find.text('Network timeout'), findsOneWidget);
      await tester.tap(find.text('Try again'));
      expect(retried, isTrue);
    });

    testWidgets('OpenPdfLoadingView shows percentage when progress provided', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: OpenPdfLoadingView(
              theme: OpenPdfThemeData.light(),
              progress: 0.42,
            ),
          ),
        ),
      );

      expect(find.text('Loading PDF 42%'), findsOneWidget);
    });
  });
}
