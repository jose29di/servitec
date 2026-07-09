import 'exceptions.dart';

/// Clases de fallo para la capa de presentacion.
///
/// Los [Failure] representan errores de forma agnostica y segura
/// para mostrar al usuario. Se crean en los repositories a partir
/// de [AppException].
sealed class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() => '$runtimeType: $message';
}

/// Fallo de servidor.
class ServerFailure extends Failure {
  final int? statusCode;
  const ServerFailure(super.message, {super.code, this.statusCode});
}

/// Fallo de base de datos local.
class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, {super.code});
}

/// Fallo de cache.
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// Fallo de red.
class NetworkFailure extends Failure {
  final int? statusCode;
  const NetworkFailure(super.message, {super.code, this.statusCode});
}

/// Fallo de autenticacion.
class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.code});
}

/// Fallo de validacion.
class ValidationFailure extends Failure {
  final String? fieldName;
  const ValidationFailure(super.message, {super.code, this.fieldName});
}

/// Fallo de configuracion.
class ConfigFailure extends Failure {
  const ConfigFailure(super.message, {super.code});
}

/// Fallo de sincronizacion.
class SyncFailure extends Failure {
  final String? entity;
  final String? direction;
  const SyncFailure(super.message, {super.code, this.entity, this.direction});
}

/// Fallo de generacion de PDF.
class PdfFailure extends Failure {
  const PdfFailure(super.message, {super.code});
}

/// Fallo de almacenamiento.
class StorageFailure extends Failure {
  final String? filePath;
  const StorageFailure(super.message, {super.code, this.filePath});
}

/// Fallo de no encontrado.
class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message, {super.code});
}

/// Fallo de permisos.
class PermissionFailure extends Failure {
  const PermissionFailure(super.message, {super.code});
}

/// Fallo de timeout.
class TimeoutFailure extends Failure {
  const TimeoutFailure(super.message, {super.code});
}

/// Fallo generico / inesperado.
class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message, {super.code});
}

/// Mapea [AppException] a [Failure] correspondiente.
Failure mapExceptionToFailure(AppException exception) {
  return switch (exception) {
    ServerException e => ServerFailure(e.message, code: e.code, statusCode: e.statusCode),
    DatabaseException e => DatabaseFailure(e.message, code: e.code),
    CacheException e => CacheFailure(e.message, code: e.code),
    NetworkException e => NetworkFailure(e.message, code: e.code, statusCode: e.statusCode),
    AuthException e => AuthFailure(e.message, code: e.code),
    ValidationException e => ValidationFailure(e.message, code: e.code, fieldName: e.fieldName),
    ConfigException e => ConfigFailure(e.message, code: e.code),
    SyncException e => SyncFailure(e.message, code: e.code, entity: e.entity, direction: e.direction),
    PdfException e => PdfFailure(e.message, code: e.code),
    StorageException e => StorageFailure(e.message, code: e.code, filePath: e.filePath),
    NotFoundException e => NotFoundFailure(e.message, code: e.code),
    PermissionException e => PermissionFailure(e.message, code: e.code),
    TimeoutException e => TimeoutFailure(e.message, code: e.code),
    FormatException e => ValidationFailure(e.message, code: e.code),
  };
}
