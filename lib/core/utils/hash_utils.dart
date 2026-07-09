import 'dart:convert';
import 'package:crypto/crypto.dart' as crypto;

/// Utilidades de hash para contrasenas y identificadores.
class HashUtils {
  HashUtils._();

  /// Genera el hash SHA-256 de un texto.
  static String sha256(String text) {
    final bytes = utf8.encode(text);
    final digest = crypto.sha256.convert(bytes);
    return digest.toString();
  }

  /// Genera el hash SHA-256 de bytes.
  static String sha256Digest(List<int> bytes) {
    final digest = crypto.sha256.convert(bytes);
    return digest.toString();
  }

  /// Genera un hash con salt.
  static String hashWithSalt(String text, String salt) {
    return sha256('$salt$text$salt');
  }

  /// Genera un salt aleatorio.
  static String generateSalt() {
    final now = DateTime.now().microsecondsSinceEpoch;
    final random = now ^ (now << 32);
    return random.toRadixString(16);
  }

  /// Verifica si un texto coincide con un hash.
  static bool verifyHash(String text, String hashed) {
    return sha256(text) == hashed;
  }

  /// Verifica un hash con salt.
  static bool verifyHashWithSalt(
    String text,
    String salt,
    String hashed,
  ) {
    return hashWithSalt(text, salt) == hashed;
  }

  /// Genera un UUID v4 corto (para identificadores temporales).
  static String shortId() {
    final now = DateTime.now().microsecondsSinceEpoch;
    final random = now ^ (now << 16);
    return random.toRadixString(16).padLeft(8, '0');
  }

  /// Genera un checksum de un string (para verificacion de migraciones).
  static String checksum(String content) {
    return sha256(content).substring(0, 16);
  }

  /// Genera un identificador unico compuesto.
  static String compositeKey(String tipoDocumento, String numeroDocumento) {
    return '$tipoDocumento:$numeroDocumento';
  }

  /// Extrae el tipo de documento de una clave compuesta.
  static String? extractTipoDocumento(String compositeKey) {
    final parts = compositeKey.split(':');
    if (parts.length != 2) return null;
    return parts[0];
  }

  /// Extrae el numero de documento de una clave compuesta.
  static String? extractNumeroDocumento(String compositeKey) {
    final parts = compositeKey.split(':');
    if (parts.length != 2) return null;
    return parts[1];
  }
}
