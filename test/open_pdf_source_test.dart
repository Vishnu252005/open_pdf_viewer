import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:open_pdf_viewer/open_pdf_viewer.dart';

void main() {
  group('OpenPdfSource', () {
    test('asset preserves name and password', () {
      const source = OpenPdfSource.asset('assets/sample.pdf', password: 'secret');
      expect(source, isA<OpenPdfAssetSource>());
      expect((source as OpenPdfAssetSource).assetName, 'assets/sample.pdf');
      expect(source.password, 'secret');
    });

    test('file preserves path and password', () {
      const source = OpenPdfSource.file('/tmp/doc.pdf');
      expect(source, isA<OpenPdfFileSource>());
      expect((source as OpenPdfFileSource).path, '/tmp/doc.pdf');
      expect(source.password, isNull);
    });

    test('network preserves uri and headers', () {
      final uri = Uri.parse('https://example.com/sample.pdf');
      final source = OpenPdfSource.network(
        uri,
        headers: const {'Authorization': 'Bearer token'},
      );
      expect(source, isA<OpenPdfNetworkSource>());
      expect((source as OpenPdfNetworkSource).uri, uri);
      expect(source.headers?['Authorization'], 'Bearer token');
    });

    test('memory preserves bytes and default source name', () {
      final bytes = Uint8List.fromList([37, 80, 68, 70]);
      final source = OpenPdfSource.memory(bytes);
      expect(source, isA<OpenPdfMemorySource>());
      expect((source as OpenPdfMemorySource).bytes, bytes);
      expect(source.sourceName, 'memory.pdf');
    });
  });
}
