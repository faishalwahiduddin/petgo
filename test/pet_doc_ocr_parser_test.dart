import 'package:flutter_test/flutter_test.dart';
import 'package:petgo/core/ml/pet_doc_ocr_parser.dart';
import 'package:petgo/core/models/pet.dart';

void main() {
  group('PetDocOcrParser.parseDocument', () {
    test('detects vaccine card and expiry date', () {
      const sample = '''
      KARTU VAKSIN RABIES KUCING
      KLINIK HEWAN SEHAT
      BERLAKU HINGGA : 20-11-2027
      ''';
      final res = PetDocOcrParser.parseDocument(sample);
      expect(res.title, 'KARTU VAKSIN RABIES KUCING');
      expect(res.kind, DocKind.vaccineCard);
      expect(res.expiresAt, DateTime.utc(2027, 11, 20));
    });
  });
}
