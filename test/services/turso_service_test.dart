import 'package:flutter_test/flutter_test.dart';
import 'package:servitec/services/turso_service.dart';

void main() {
  group('TursoResult', () {
    test('isEmpty returns true when rows is empty', () {
      final result = const TursoResult(rows: []);
      expect(result.isEmpty, isTrue);
      expect(result.isNotEmpty, isFalse);
    });

    test('isNotEmpty returns true when rows is not empty', () {
      final result = const TursoResult(rows: [{'id': 1}]);
      expect(result.isEmpty, isFalse);
      expect(result.isNotEmpty, isTrue);
    });

    test('first returns first row', () {
      final result = const TursoResult(rows: [
        {'id': 1, 'name': 'a'},
        {'id': 2, 'name': 'b'},
      ]);
      expect(result.first, {'id': 1, 'name': 'a'});
    });

    test('first returns null when empty', () {
      final result = const TursoResult(rows: []);
      expect(result.first, isNull);
    });

    test('last returns last row', () {
      final result = const TursoResult(rows: [
        {'id': 1, 'name': 'a'},
        {'id': 2, 'name': 'b'},
      ]);
      expect(result.last, {'id': 2, 'name': 'b'});
    });

    test('last returns null when empty', () {
      final result = const TursoResult(rows: []);
      expect(result.last, isNull);
    });

    test('rowsAffected is accessible', () {
      final result = const TursoResult(rows: [], rowsAffected: 3);
      expect(result.rowsAffected, 3);
    });
  });

  group('TursoService', () {
    test('class is constructable', () {
      // Just verify the class exists and can be referenced
      expect(TursoService, isNotNull);
    });
  });
}
