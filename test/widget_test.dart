import 'package:flutter_test/flutter_test.dart';
import 'package:servitec/core/utils/validators.dart';
import 'package:servitec/core/utils/hash_utils.dart';

void main() {
  group('Validators', () {
    test('Cedula valida', () {
      expect(Validators.validarCedula('1710034065'), isNull);
    });

    test('Cedula invalida', () {
      expect(Validators.validarCedula('1234567890'), isNotNull);
    });

    test('Cedula corta', () {
      expect(Validators.validarCedula('123'), isNotNull);
    });

    test('RUC valido (persona natural)', () {
      expect(Validators.validarRuc('1710034065001'), isNull);
    });

    test('RUC persona natural sin 001', () {
      expect(Validators.validarRuc('1710034065002'), isNotNull);
    });

    test('RUC persona natural con provincia invalida', () {
      expect(Validators.validarRuc('9910034065001'), isNotNull);
    });

    test('RUC entidad publica valida', () {
      expect(Validators.validarRuc('1760001550001'), isNull);
    });

    test('RUC empresa privada valida', () {
      expect(Validators.validarRuc('1790011674001'), isNull);
      expect(Validators.validarRuc('1291730287001'), isNull);
    });

    test('Pasaporte valido', () {
      expect(Validators.validarPasaporte('AB123456'), isNull);
      expect(Validators.validarPasaporte('ABC123456789'), isNull);
    });

    test('Pasaporte invalido', () {
      expect(Validators.validarPasaporte('12345678'), isNotNull);
    });

    test('Email valido', () {
      expect(Validators.validarEmail('test@example.com'), isNull);
    });

    test('Email invalido', () {
      expect(Validators.validarEmail('notanemail'), isNotNull);
    });

    test('Required - vacio', () {
      expect(Validators.required(null), isNotNull);
      expect(Validators.required(''), isNotNull);
      expect(Validators.required('   '), isNotNull);
    });

    test('Required - con valor', () {
      expect(Validators.required('hola'), isNull);
    });
  });

  group('HashUtils', () {
    test('SHA-256 consistente', () {
      final hash1 = HashUtils.sha256('test');
      final hash2 = HashUtils.sha256('test');
      expect(hash1, equals(hash2));
    });

    test('SHA-256 diferente para inputs diferentes', () {
      final hash1 = HashUtils.sha256('test1');
      final hash2 = HashUtils.sha256('test2');
      expect(hash1, isNot(equals(hash2)));
    });

    test('VerifyHash correcto', () {
      final hash = HashUtils.sha256('mipassword');
      expect(HashUtils.verifyHash('mipassword', hash), isTrue);
      expect(HashUtils.verifyHash('otropassword', hash), isFalse);
    });

    test('CompositeKey', () {
      final key = HashUtils.compositeKey('RUC', '1792000123001');
      expect(key, equals('RUC:1792000123001'));
      expect(HashUtils.extractTipoDocumento(key), equals('RUC'));
      expect(HashUtils.extractNumeroDocumento(key), equals('1792000123001'));
    });

    test('Checksum', () {
      final cs1 = HashUtils.checksum('contenido');
      final cs2 = HashUtils.checksum('contenido');
      final cs3 = HashUtils.checksum('otro_contenido');
      expect(cs1, equals(cs2));
      expect(cs1, isNot(equals(cs3)));
      expect(cs1.length, equals(16));
    });
  });
}
