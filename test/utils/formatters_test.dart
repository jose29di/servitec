import 'package:flutter_test/flutter_test.dart';
import 'package:servitec/core/utils/formatters.dart';

void main() {
  group('Formatters.ruc', () {
    test('allows only digits up to 13', () {
      final formatter = Formatters.ruc();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'abc1710034065001'),
      );
      expect(result.text, '1710034065001');
    });

    test('blocks input beyond 13 characters', () {
      final formatter = Formatters.ruc();
      const oldValue = TextEditingValue(text: '1710034065001');
      const newValue = TextEditingValue(text: '17100340650012');
      final result = formatter.formatEditUpdate(oldValue, newValue);
      expect(result.text, '1710034065001');
    });
  });

  group('Formatters.cedula', () {
    test('allows only digits up to 10', () {
      final formatter = Formatters.cedula();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'abc1710034065'),
      );
      expect(result.text, '1710034065');
    });

    test('blocks input beyond 10 characters', () {
      final formatter = Formatters.cedula();
      const oldValue = TextEditingValue(text: '1710034065');
      const newValue = TextEditingValue(text: '17100340656');
      final result = formatter.formatEditUpdate(oldValue, newValue);
      expect(result.text, '1710034065');
    });
  });

  group('Formatters.pasaporte', () {
    test('converts to uppercase and removes invalid chars', () {
      final formatter = Formatters.pasaporte();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'ab123456'),
      );
      expect(result.text, 'AB123456');
    });

    test('blocks input beyond 12 characters', () {
      final formatter = Formatters.pasaporte();
      const oldValue = TextEditingValue(text: 'AB1234567890');
      const newValue = TextEditingValue(text: 'AB12345678901');
      final result = formatter.formatEditUpdate(oldValue, newValue);
      expect(result.text, 'AB1234567890');
    });
  });

  group('Formatters.telefono', () {
    test('allows only up to 10 digits', () {
      final formatter = Formatters.telefono();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'abc0991234567'),
      );
      expect(result.text, isEmpty);
    });
  });

  group('Formatters.soloLetras', () {
    test('removes numbers and special chars', () {
      final formatter = Formatters.soloLetras();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'Juan123!'),
      );
      expect(result.text, 'Juan');
    });
  });

  group('Formatters.soloNumeros', () {
    test('removes non-digit characters', () {
      final formatter = Formatters.soloNumeros();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'abc123def'),
      );
      expect(result.text, '123');
    });
  });

  group('Formatters.mayusculas', () {
    test('converts to uppercase', () {
      final formatter = Formatters.mayusculas();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'Hola Mundo'),
      );
      expect(result.text, 'HOLA MUNDO');
    });
  });

  group('Formatters.capitalizar', () {
    test('capitalizes first letter of each word', () {
      final formatter = Formatters.capitalizar();
      final result = formatter.formatEditUpdate(
        const TextEditingValue(text: ''),
        const TextEditingValue(text: 'juan perez'),
      );
      expect(result.text, 'Juan Perez');
    });
  });
}
