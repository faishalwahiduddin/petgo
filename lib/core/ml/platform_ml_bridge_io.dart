import 'dart:io';

import 'package:flutter/services.dart';
import 'package:google_mlkit_document_scanner/google_mlkit_document_scanner.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

/// Platform-separated on-device OCR bridge:
/// - iOS: Apple Vision (VNDocumentCameraViewController + VNRecognizeTextRequest)
/// - Android: Google ML Kit (DocumentScanner + TextRecognizer)
class PlatformMlBridge {
  PlatformMlBridge._();
  static final PlatformMlBridge instance = PlatformMlBridge._();

  static const MethodChannel _iosChannel = MethodChannel('id.faishal.petgo/ml');

  bool get isSupported => Platform.isIOS || Platform.isAndroid;

  Future<String?> scanAndRecognizeText() async {
    if (Platform.isIOS) {
      return await _iosChannel.invokeMethod<String>('scanAndRecognizeText');
    }
    if (Platform.isAndroid) {
      final scanner = DocumentScanner(
        options: DocumentScannerOptions(
          documentFormats: {DocumentFormat.jpeg},
          mode: ScannerMode.full,
          pageLimit: 1,
          isGalleryImport: true,
        ),
      );
      final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
      try {
        final scanResult = await scanner.scanDocument();
        final images = scanResult.images;
        if (images == null || images.isEmpty) return null;
        final inputImage = InputImage.fromFilePath(images.first);
        final recognized = await recognizer.processImage(inputImage);
        return recognized.text;
      } finally {
        await scanner.close();
        await recognizer.close();
      }
    }
    return null;
  }
}
