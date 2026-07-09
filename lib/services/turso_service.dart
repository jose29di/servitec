import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/constants/app_constants.dart';
import '../../core/errors/exceptions.dart';

/// Resultado de una consulta SQL ejecutada en Turso.
class TursoResult {
  final List<Map<String, dynamic>> rows;
  final int? rowsAffected;
  final Duration? elapsed;

  const TursoResult({
    required this.rows,
    this.rowsAffected,
    this.elapsed,
  });

  bool get isEmpty => rows.isEmpty;
  bool get isNotEmpty => rows.isNotEmpty;

  Map<String, dynamic>? get first =>
      rows.isEmpty ? null : rows.first;
  Map<String, dynamic>? get last =>
      rows.isEmpty ? null : rows.last;
}

/// Servicio que gestiona la comunicacion con Turso via HTTP API.
///
/// Convierte `libsql://` a `https://` y usa el endpoint
/// `/v2/pipeline` para ejecutar consultas SQL.
class TursoService {
  final Dio _dio;
  final FlutterSecureStorage _secureStorage;

  String? _baseUrl;
  String? _token;

  TursoService({
    required this._secureStorage,
    Dio? dio,
  }) : _dio = dio ?? Dio();

  /// Carga la URL y token desde almacenamiento seguro.
  Future<void> loadCredentials() async {
    final url = await _secureStorage.read(key: AppConstants.keyTursoUrl);
    final token = await _secureStorage.read(key: AppConstants.keyTursoToken);

    if (url == null || url.isEmpty) {
      throw const ConfigException('URL de Turso no configurada');
    }
    if (token == null || token.isEmpty) {
      throw const ConfigException('Token de Turso no configurado');
    }

    _baseUrl = _convertLibsqlToHttps(url);
    _token = token;
  }

  /// Guarda las credenciales de Turso.
  Future<void> saveCredentials(String url, String token) async {
    await _secureStorage.write(key: AppConstants.keyTursoUrl, value: url);
    await _secureStorage.write(key: AppConstants.keyTursoToken, value: token);
    _baseUrl = _convertLibsqlToHttps(url);
    _token = token;
  }

  /// Verifica si las credenciales estan configuradas.
  Future<bool> isConfigured() async {
    final url = await _secureStorage.read(key: AppConstants.keyTursoUrl);
    final token = await _secureStorage.read(key: AppConstants.keyTursoToken);
    return url != null &&
        url.isNotEmpty &&
        token != null &&
        token.isNotEmpty;
  }

  /// Limpia las credenciales guardadas.
  Future<void> clearCredentials() async {
    await _secureStorage.delete(key: AppConstants.keyTursoUrl);
    await _secureStorage.delete(key: AppConstants.keyTursoToken);
    _baseUrl = null;
    _token = null;
  }

  /// Verifica la conexion con Turso usando el endpoint /health.
  Future<bool> healthCheck() async {
    if (_baseUrl == null || _token == null) {
      await loadCredentials();
    }

    try {
      final response = await _dio.get(
        '$_baseUrl${AppConstants.tursoHealthEndpoint}',
        options: Options(
          headers: {'Authorization': 'Bearer $_token'},
          sendTimeout: AppConstants.tursoHealthTimeout,
          receiveTimeout: AppConstants.tursoHealthTimeout,
        ),
      );
      return response.statusCode == 200;
    } on DioException catch (e) {
      throw NetworkException(
        'Error de conexion con Turso: ${e.message}',
        statusCode: e.response?.statusCode,
        originalError: e,
      );
    }
  }

  /// Convierte args planos al formato tipado que exige Turso Pipeline (/v2/pipeline).
  /// Ej: [null, "hola", 42] → [{"type":"null"}, {"type":"text","value":"hola"}, {"type":"integer","value":42}]
  List<Map<String, dynamic>> _encodeArgs(List<dynamic> args) {
    return args.map((arg) {
      if (arg == null) return {'type': 'null'};
      if (arg is bool) return {'type': 'integer', 'value': arg ? 1 : 0};
      if (arg is int) return {'type': 'integer', 'value': arg};
      if (arg is double) return {'type': 'float', 'value': arg};
      if (arg is String) return {'type': 'text', 'value': arg};
      return {'type': 'text', 'value': arg.toString()};
    }).toList();
  }

  /// Ejecuta una consulta SQL y retorna los resultados.
  Future<TursoResult> executeQuery(
    String sql, {
    List<dynamic>? args,
  }) async {
    if (_baseUrl == null || _token == null) {
      await loadCredentials();
    }

    final request = {
      'type': 'execute',
      'stmt': {
        'sql': sql,
        if (args != null && args.isNotEmpty) 'args': _encodeArgs(args),
      },
    };

    try {
      final response = await _dio.post(
        '$_baseUrl${AppConstants.tursoPipelineEndpoint}',
        data: jsonEncode({'requests': [request]}),
        options: Options(
          headers: {
            'Authorization': 'Bearer $_token',
            'Content-Type': 'application/json',
          },
          sendTimeout: AppConstants.tursoTimeout,
          receiveTimeout: AppConstants.tursoTimeout,
        ),
      );

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        throw const ServerException('Respuesta invalida de Turso');
      }

      final results = data['results'] as List;
      if (results.isEmpty) {
        return const TursoResult(rows: []);
      }

      final firstResult = results[0] as Map<String, dynamic>;
      final response_ = firstResult['response'] as Map<String, dynamic>;
      final type = response_['type'];

      if (type == 'error') {
        final error = response_['error'] as Map<String, dynamic>;
        throw ServerException(
          error['message'] as String? ?? 'Error SQL en Turso',
          code: 'TURSO_SQL_ERROR',
        );
      }

      final resultData = response_['result'] as Map<String, dynamic>;
      final cols = (resultData['cols'] as List?)
              ?.map((c) => (c as Map<String, dynamic>)['name'] as String)
              .toList() ??
          [];
      final rowsRaw = (resultData['rows'] as List?) ?? [];
      final rowsAffected = resultData['rows_aff'] as int?;

      final rows = rowsRaw.map((row) {
        final values = (row as Map<String, dynamic>)['values'] as List;
        final rowMap = <String, dynamic>{};
        for (int i = 0; i < cols.length; i++) {
          final value = i < values.length ? values[i] : null;
          rowMap[cols[i]] = _parseTursoValue(value);
        }
        return rowMap;
      }).toList();

      return TursoResult(
        rows: rows,
        rowsAffected: rowsAffected,
      );
    } on DioException catch (e) {
      throw NetworkException(
        'Error de red con Turso: ${e.message}',
        statusCode: e.response?.statusCode,
        originalError: e,
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        'Error inesperado consultando Turso: $e',
        originalError: e,
      );
    }
  }

  /// Ejecuta multiples consultas SQL en una transaccion.
  Future<List<TursoResult>> executeTransaction(
    List<(String, List<dynamic>?)> statements,
  ) async {
    if (_baseUrl == null || _token == null) {
      await loadCredentials();
    }

    final requests = statements.map((s) {
      return {
        'type': 'execute',
        'stmt': {
          'sql': s.$1,
          if (s.$2 != null && s.$2!.isNotEmpty) 'args': _encodeArgs(s.$2!),
        },
      };
    }).toList();

    try {
      final response = await _dio.post(
        '$_baseUrl${AppConstants.tursoPipelineEndpoint}',
        data: jsonEncode({'requests': requests}),
        options: Options(
          headers: {
            'Authorization': 'Bearer $_token',
            'Content-Type': 'application/json',
          },
          sendTimeout: AppConstants.tursoTimeout,
          receiveTimeout: AppConstants.tursoTimeout,
        ),
      );

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        throw const ServerException('Respuesta invalida de Turso');
      }

      final results = data['results'] as List;
      final tursoResults = <TursoResult>[];

      for (final resultEntry in results) {
        final entry = resultEntry as Map<String, dynamic>;
        final response_ = entry['response'] as Map<String, dynamic>;
        final type = response_['type'];

        if (type == 'error') {
          final error = response_['error'] as Map<String, dynamic>;
          throw ServerException(
            error['message'] as String? ?? 'Error SQL en Turso',
            code: 'TURSO_SQL_ERROR',
          );
        }

        final resultData = response_['result'] as Map<String, dynamic>;
        final cols = (resultData['cols'] as List?)
                ?.map((c) => (c as Map<String, dynamic>)['name'] as String)
                .toList() ??
            [];
        final rowsRaw = (resultData['rows'] as List?) ?? [];
        final rowsAffected = resultData['rows_aff'] as int?;

        final rows = rowsRaw.map((row) {
          final values = (row as Map<String, dynamic>)['values'] as List;
          final rowMap = <String, dynamic>{};
          for (int i = 0; i < cols.length; i++) {
            final value = i < values.length ? values[i] : null;
            rowMap[cols[i]] = _parseTursoValue(value);
          }
          return rowMap;
        }).toList();

        tursoResults.add(TursoResult(
          rows: rows,
          rowsAffected: rowsAffected,
        ));
      }

      return tursoResults;
    } on DioException catch (e) {
      throw NetworkException(
        'Error de red con Turso: ${e.message}',
        statusCode: e.response?.statusCode,
        originalError: e,
      );
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        'Error inesperado en transaccion Turso: $e',
        originalError: e,
      );
    }
  }

  /// Convierte una URL `libsql://` a `https://`.
  String _convertLibsqlToHttps(String url) {
    if (url.startsWith('libsql://')) {
      return url.replaceFirst('libsql://', 'https://');
    }
    if (url.startsWith('http://')) {
      return url.replaceFirst('http://', 'https://');
    }
    return url;
  }

  /// Parsea un valor de Turso (puede ser {"type":"...", "value":"..."}).
  dynamic _parseTursoValue(dynamic value) {
    if (value == null) return null;
    if (value is Map<String, dynamic>) {
      final type = value['type'] as String?;
      final val = value['value'];
      if (type == 'null' || val == null) return null;
      if (type == 'integer') return int.tryParse(val.toString());
      if (type == 'float') return double.tryParse(val.toString());
      if (type == 'text') return val.toString();
      if (type == 'blob') return val;
      return val;
    }
    return value;
  }
}
