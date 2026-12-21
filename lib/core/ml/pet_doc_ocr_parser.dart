import '../models/pet.dart';

class PetDocOcrResult {
  final String? title;
  final DocKind? kind;
  final DateTime? expiresAt;

  const PetDocOcrResult({
    this.title,
    this.kind,
    this.expiresAt,
  });

  bool get isEmpty => title == null && kind == null && expiresAt == null;
}

/// Pure-Dart parser for pet vaccine booklets and vet prescriptions/invoices.
class PetDocOcrParser {
  static final RegExp _dateRegex = RegExp(r'\b(\d{2})[-/](\d{2})[-/](20\d{2})\b');

  static PetDocOcrResult parseDocument(String rawText) {
    final lines = rawText
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (lines.isEmpty) return const PetDocOcrResult();

    final upper = rawText.toUpperCase();

    String? title;
    for (final line in lines) {
      if (line.length >= 3 && !RegExp(r'^[\d\W]+$').hasMatch(line)) {
        title = line.length > 48 ? line.substring(0, 48).trim() : line;
        break;
      }
    }

    DocKind? kind;
    if (upper.contains('VAKSIN') ||
        upper.contains('VACCINE') ||
        upper.contains('RABIES')) {
      kind = DocKind.vaccineCard;
    } else if (upper.contains('RESEP') ||
        upper.contains('PRESCRIPTION') ||
        upper.contains('OBAT')) {
      kind = DocKind.prescription;
    } else if (upper.contains('ASURANSI') || upper.contains('INSURANCE')) {
      kind = DocKind.insurance;
    }

    DateTime? expiresAt;
    final m = _dateRegex.firstMatch(upper);
    if (m != null) {
      final d = int.tryParse(m.group(1)!);
      final mo = int.tryParse(m.group(2)!);
      final y = int.tryParse(m.group(3)!);
      if (d != null && mo != null && y != null && mo >= 1 && mo <= 12 && d >= 1 && d <= 31) {
        expiresAt = DateTime.utc(y, mo, d);
      }
    }

    return PetDocOcrResult(title: title, kind: kind, expiresAt: expiresAt);
  }
}
