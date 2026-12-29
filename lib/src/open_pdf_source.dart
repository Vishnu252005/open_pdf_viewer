import 'dart:typed_data';

/// Represents a PDF input source for [OpenPdfViewer].
sealed class OpenPdfSource {
  const OpenPdfSource();

  /// Loads a PDF bundled in Flutter assets.
  const factory OpenPdfSource.asset(
    String assetName, {
    String? password,
  }) = OpenPdfAssetSource;

  /// Loads a PDF from a local filesystem path.
  const factory OpenPdfSource.file(
    String path, {
    String? password,
  }) = OpenPdfFileSource;

  /// Loads a PDF from a remote HTTP/HTTPS URL.
  const factory OpenPdfSource.network(
    Uri uri, {
    Map<String, String>? headers,
    String? password,
  }) = OpenPdfNetworkSource;

  /// Loads a PDF directly from in-memory bytes.
  const factory OpenPdfSource.memory(
    Uint8List bytes, {
    String sourceName,
    String? password,
  }) = OpenPdfMemorySource;

  /// Optional password used for encrypted PDFs.
  String? get password;
}

/// Asset-backed PDF source.
final class OpenPdfAssetSource extends OpenPdfSource {
  const OpenPdfAssetSource(this.assetName, {this.password});

  final String assetName;

  @override
  final String? password;
}

/// File-backed PDF source.
final class OpenPdfFileSource extends OpenPdfSource {
  const OpenPdfFileSource(this.path, {this.password});

  final String path;

  @override
  final String? password;
}

/// Network-backed PDF source.
final class OpenPdfNetworkSource extends OpenPdfSource {
  const OpenPdfNetworkSource(this.uri, {this.headers, this.password});

  final Uri uri;
  final Map<String, String>? headers;

  @override
  final String? password;
}

/// In-memory byte-backed PDF source.
final class OpenPdfMemorySource extends OpenPdfSource {
  const OpenPdfMemorySource(
    this.bytes, {
    this.sourceName = 'memory.pdf',
    this.password,
  });

  final Uint8List bytes;
  final String sourceName;

  @override
  final String? password;
}
