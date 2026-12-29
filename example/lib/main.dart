import 'package:flutter/material.dart';
import 'package:open_pdf_viewer/open_pdf_viewer.dart';

void main() {
  runApp(const OpenPdfExampleApp());
}

class OpenPdfExampleApp extends StatelessWidget {
  const OpenPdfExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Open PDF Viewer Example',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: OpenPdfViewer.network(
            Uri.parse(
              'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
            ),
            title: const Text('Sample PDF'),
          ),
        ),
      ),
    );
  }
}
