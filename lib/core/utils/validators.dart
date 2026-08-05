import '../constants/app_constants.dart';

/// Central de validaciones para ServiTec.
///
/// Implementa algoritmos de validacion ecuatorianos:
/// - RUC: 13 digitos, modulo 10, termina en 001
/// - Cedula: 10 digitos, modulo 10 (digito verificador)
/// - Pasaporte: 2-3 letras + 6-9 digitos
class Validators {
  Validators._();

  static bool validacionActiva = true;

  // === DOCUMENTOS ===

  /// Valida un RUC ecuatoriano (13 digitos).
  /// - Persona natural (3er digito 0-5): primeros 10 digitos = cedula, termina en 001
  /// - Entidad publica (3er digito = 6): modulo 11, pesos [3,2,7,6,5,4,3,2]
  /// - Empresa privada/extranjera (3er digito = 9): modulo 11, pesos [4,3,2,7,6,5,4,3]
  static String? validarRuc(String? value) {
    if (!validacionActiva) return null;
    if (value == null || value.isEmpty) {
      return 'El RUC es obligatorio';
    }
    if (!RegExp(r'^\d{13}$').hasMatch(value)) {
      return 'El RUC debe tener 13 digitos';
    }
    if (!_validarProvinciaRuc(value.substring(0, 2))) {
      return 'Provincia invalida en el RUC';
    }

    final tercerDigito = int.parse(value[2]);

    if (tercerDigito <= 5) {
      // Persona natural: validar como cedula + debe terminar en 001
      if (!value.endsWith('001')) {
        return 'El RUC de persona natural debe terminar en 001';
      }
      if (!_validarModulo10(value.substring(0, 10))) {
        return 'RUC invalido (digito verificador incorrecto)';
      }
    } else if (tercerDigito == 6) {
      // Entidad publica: modulo 11, pesos [3,2,7,6,5,4,3,2]
      if (!_validarModulo11(value, const [3, 2, 7, 6, 5, 4, 3, 2])) {
        return 'RUC invalido (digito verificador incorrecto)';
      }
    } else if (tercerDigito == 9) {
      // Empresa privada/extranjera: modulo 11, pesos [4,3,2,7,6,5,4,3,2] sobre 9 digitos
      if (!_validarModulo11(value, const [4, 3, 2, 7, 6, 5, 4, 3, 2])) {
        return 'RUC invalido (digito verificador incorrecto)';
      }
    } else {
      return 'Tipo de RUC no valido';
    }

    return null;
  }

  /// Valida una cedula ecuatoriana (10 digitos).
  /// El tercer digito debe ser 0-5 (persona natural).
  static String? validarCedula(String? value) {
    if (!validacionActiva) return null;
    if (value == null || value.isEmpty) {
      return 'La cedula es obligatoria';
    }
    if (!RegExp(r'^\d{10}$').hasMatch(value)) {
      return 'La cedula debe tener 10 digitos';
    }
    if (!_validarProvincia(value.substring(0, 2))) {
      return 'Provincia invalida en la cedula';
    }
    final tercerDigito = int.parse(value[2]);
    if (tercerDigito > 5) {
      return 'Cedula invalida (tercer digito incorrecto)';
    }
    if (!_validarModulo10(value)) {
      return 'Cedula invalida (digito verificador incorrecto)';
    }
    return null;
  }

  /// Valida un pasaporte (2-3 letras + 6-9 digitos).
  static String? validarPasaporte(String? value) {
    if (!validacionActiva) return null;
    if (value == null || value.isEmpty) {
      return 'El pasaporte es obligatorio';
    }
    if (!RegExp(r'^[A-Za-z]{2,3}\d{6,9}$').hasMatch(value)) {
      return 'Formato invalido. Ej: AB123456';
    }
    return null;
  }

  /// Valida cualquier tipo de documento segun el tipo.
  static String? validarDocumento(String? value, String tipoDocumento) {
    return switch (tipoDocumento.toUpperCase()) {
      AppConstants.docRuc => validarRuc(value),
      AppConstants.docCedula => validarCedula(value),
      AppConstants.docPasaporte => validarPasaporte(value),
      AppConstants.docSinDocumento => null,
      _ => 'Tipo de documento no reconocido',
    };
  }

  /// Valida que un documento no exista (para usar conFuture).
  static bool isValidDocumento(String value, String tipoDocumento) {
    return validarDocumento(value, tipoDocumento) == null;
  }

  // === ALGORITMO MODULO 10 (cedula y persona natural) ===

  /// Implementa el algoritmo de validacion modulo 10
  /// usado en cedulas y RUCs persona natural.
  static bool _validarModulo10(String digits) {
    const coef = [2, 1, 2, 1, 2, 1, 2, 1, 2];
    if (digits.length < 10) return false;

    int suma = 0;
    for (int i = 0; i < 9; i++) {
      int val = int.parse(digits[i]) * coef[i];
      if (val >= 10) val -= 9;
      suma += val;
    }

    final digitoVerificador = int.parse(digits[9]);
    final expected = (10 - (suma % 10)) % 10;
    return expected == digitoVerificador;
  }

  // === ALGORITMO MODULO 11 (RUC empresa publica/privada) ===

  static bool _validarModulo11(String digits, List<int> pesos) {
    final verifierIndex = pesos.length;
    if (digits.length <= verifierIndex) return false;

    int suma = 0;
    for (int i = 0; i < pesos.length; i++) {
      suma += int.parse(digits[i]) * pesos[i];
    }

    final digitoVerificador = int.parse(digits[verifierIndex]);
    int expected = 11 - (suma % 11);
    if (expected == 11) expected = 0;

    return expected == digitoVerificador;
  }

  /// Valida el codigo de provincia (01-24, 30).
  static bool _validarProvincia(String provincia) {
    final num = int.tryParse(provincia);
    if (num == null) return false;
    return num >= 1 && num <= 24;
  }

  static bool _validarProvinciaRuc(String provincia) {
    final num = int.tryParse(provincia);
    if (num == null) return false;
    return (num >= 1 && num <= 24) || num == 30;
  }

  // === TEXTO ===

  /// Valida que un campo de texto no este vacio.
  static String? required(String? value, {String fieldName = 'Este campo'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName es obligatorio';
    }
    return null;
  }

  /// Valida longitud minima.
  static String? minLength(String? value, int min, {String fieldName = 'Este campo'}) {
    if (value == null || value.length < min) {
      return '$fieldName debe tener al menos $min caracteres';
    }
    return null;
  }

  /// Valida longitud maxima.
  static String? maxLength(String? value, int max, {String fieldName = 'Este campo'}) {
    if (value != null && value.length > max) {
      return '$fieldName no puede tener mas de $max caracteres';
    }
    return null;
  }

  /// Valida un nombre propio (solo letras y espacios).
  static String? validarNombre(String? value, {String fieldName = 'Nombre'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName es obligatorio';
    }
    if (value.trim().length < AppConstants.nombreMinLength) {
      return '$fieldName debe tener al menos ${AppConstants.nombreMinLength} caracteres';
    }
    if (!RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$').hasMatch(value.trim())) {
      return '$fieldName solo puede contener letras';
    }
    return null;
  }

  /// Valida una direccion.
  static String? validarDireccion(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'La direccion es obligatoria';
    }
    if (value.length > AppConstants.direccionMaxLength) {
      return 'La direccion es demasiado larga';
    }
    return null;
  }

  // === EMAIL ===

  /// Valida un email.
  static String? validarEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'El email es obligatorio';
    }
    final regex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');
    if (!regex.hasMatch(value)) {
      return 'Email invalido';
    }
    return null;
  }

  // === NUMEROS ===

  /// Valida que un valor sea numerico.
  static String? validarNumero(String? value, {String fieldName = 'Valor'}) {
    if (value == null || value.isEmpty) {
      return '$fieldName es obligatorio';
    }
    if (int.tryParse(value) == null) {
      return '$fieldName debe ser numerico';
    }
    return null;
  }

  /// Valida que un valor sea numerico positivo.
  static String? validarNumeroPositivo(String? value, {String fieldName = 'Valor'}) {
    final error = validarNumero(value, fieldName: fieldName);
    if (error != null) return error;
    final num = int.parse(value!);
    if (num < 0) {
      return '$fieldName debe ser positivo';
    }
    return null;
  }

  // === PASSWORD ===

  /// Valida una contrasena.
  static String? validarPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contrasena es obligatoria';
    }
    if (value.length < AppConstants.passwordMinLength) {
      return 'Minimo ${AppConstants.passwordMinLength} caracteres';
    }
    return null;
  }

  /// Confirma que dos contrasenas coincidan.
  static String? validarPasswordConfirm(
    String? value,
    String original,
  ) {
    if (value == null || value.isEmpty) {
      return 'Confirme la contrasena';
    }
    if (value != original) {
      return 'Las contrasenas no coinciden';
    }
    return null;
  }

  // === FECHAS ===

  /// Valida que una fecha no sea futura.
  static String? validarFechaNoFutura(DateTime? value) {
    if (value == null) {
      return 'La fecha es obligatoria';
    }
    if (value.isAfter(DateTime.now())) {
      return 'La fecha no puede ser futura';
    }
    return null;
  }

  /// Valida que una fecha este en un rango.
  static String? validarFechaEnRango(
    DateTime? value, {
    required DateTime minima,
    required DateTime maxima,
  }) {
    if (value == null) {
      return 'La fecha es obligatoria';
    }
    if (value.isBefore(minima) || value.isAfter(maxima)) {
      return 'La fecha debe estar entre ${_formatDate(minima)} y ${_formatDate(maxima)}';
    }
    return null;
  }

  static String _formatDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  // === URL ===

  /// Valida una URL.
  static String? validarUrl(String? value) {
    if (value == null || value.isEmpty) {
      return 'La URL es obligatoria';
    }
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasScheme) {
      return 'URL invalida';
    }
    if (uri.scheme != 'http' && uri.scheme != 'https' && uri.scheme != 'libsql') {
      return 'La URL debe ser http, https o libsql';
    }
    return null;
  }

  /// Valida un token (no vacio, longitud razonable).
  static String? validarToken(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El token es obligatorio';
    }
    if (value.trim().length < 10) {
      return 'El token parece invalido';
    }
    return null;
  }
}
