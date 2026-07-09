/// Jerarquia de excepciones personalizadas para ServiTec.
///
/// Estas excepciones se lanzan en la capa de datos y dominio,
/// y se convierten en [Failure] en los repositories.
sealed class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic originalError;

  const AppException(this.message, {this.code, this.originalError});

  @override
  String toString() {
    if (code != null) {
      return '$runtimeType($code): $message';
    }
    return '$runtimeType: $message';
  }
}

/// Error de servidor / base de datos remota (Turso).
class ServerException extends AppException {
  final int? statusCode;
  const ServerException(
    super.message, {
    super.code,
    this.statusCode,
    super.originalError,
  });
}

/// Error de base de datos local (Drift/SQLite).
class DatabaseException extends AppException {
  final String? sqlError;
  const DatabaseException(
    super.message, {
    super.code,
    this.sqlError,
    super.originalError,
  });
}

/// Error de cache local.
class CacheException extends AppException {
  const CacheException(super.message, {super.code, super.originalError});
}

/// Error de red / conexion.
class NetworkException extends AppException {
  final int? statusCode;
  const NetworkException(
    super.message, {
    super.code,
    this.statusCode,
    super.originalError,
  });
}

/// Error de autenticacion.
class AuthException extends AppException {
  const AuthException(super.message, {super.code, super.originalError});
}

/// Error de validacion de datos.
class ValidationException extends AppException {
  final String? fieldName;
  const ValidationException(
    super.message, {
    super.code,
    this.fieldName,
    super.originalError,
  });
}

/// Error de configuracion (falta URL/Token de Turso).
class ConfigException extends AppException {
  const ConfigException(super.message, {super.code, super.originalError});
}

/// Error de sincronizacion.
class SyncException extends AppException {
  final String? entity;
  final String? direction;
  const SyncException(
    super.message, {
    super.code,
    this.entity,
    this.direction,
    super.originalError,
  });
}

/// Error de generacion de PDF.
class PdfException extends AppException {
  const PdfException(super.message, {super.code, super.originalError});
}

/// Error de archivo / almacenamiento.
class StorageException extends AppException {
  final String? filePath;
  const StorageException(
    super.message, {
    super.code,
    this.filePath,
    super.originalError,
  });
}

/// Error de no encontrado.
class NotFoundException extends AppException {
  final String? entityId;
  const NotFoundException(
    super.message, {
    super.code,
    this.entityId,
    super.originalError,
  });
}

/// Error de permisos.
class PermissionException extends AppException {
  const PermissionException(super.message, {super.code, super.originalError});
}

/// Error de timeout.
class TimeoutException extends AppException {
  final Duration? duration;
  const TimeoutException(
    super.message, {
    super.code,
    this.duration,
    super.originalError,
  });
}

/// Error de formato / parseo.
class FormatException extends AppException {
  const FormatException(
    super.message, {
    super.code,
    super.originalError,
  });
}
