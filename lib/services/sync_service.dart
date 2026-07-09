import 'dart:convert';

import 'package:drift/drift.dart' show Value, Variable;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

import '../core/constants/app_constants.dart';
import '../core/errors/exceptions.dart';
import '../data/datasources/local/servitec_database.dart';
import '../services/turso_service.dart';

/// Motor de sincronizacion bidireccional con Turso.
///
/// Reglas:
/// - Master data (usuarios, clientes, actividades, preguntas, empresa): bidireccional
/// - Informes propios: upstream ONLY (nunca descargar propios)
/// - Informes del equipo: downstream text-only (no fotos)
class SyncService {
  final ServiTecDatabase _db;
  final TursoService _turso;
  final FlutterSecureStorage _secureStorage;

  SyncService(this._db, this._turso, [FlutterSecureStorage? storage])
      : _secureStorage = storage ?? const FlutterSecureStorage();

  /// Carga las preferencias de sincronizacion del dispositivo actual.
  Future<SyncPreference?> _loadPrefs() async {
    try {
      return await _db.syncPreferencesDao.getByDeviceId(AppConstants.appPackageId);
    } catch (_) {
      return null;
    }
  }

  // ============================================================
  // DDL SCHEMA FOR TURSO (CREATE TABLE IF NOT EXISTS)
  // ============================================================

  static const _createTables = [
    // clientes
    '''CREATE TABLE IF NOT EXISTS clientes (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      nombre_cliente TEXT NOT NULL,
      tipo_documento TEXT NOT NULL,
      numero_documento TEXT NOT NULL,
      identificacion_ruc TEXT NOT NULL UNIQUE,
      tipo_cliente TEXT NOT NULL,
      email_contacto TEXT,
      telefono_contacto TEXT,
      direccion_fiscal TEXT,
      estado_sincronizacion INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )''',

    // sucursales_ubicaciones
    '''CREATE TABLE IF NOT EXISTS sucursales_ubicaciones (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      cliente_id INTEGER NOT NULL,
      direccion TEXT NOT NULL,
      contacto_sitio TEXT,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )''',

    // banco_actividades
    '''CREATE TABLE IF NOT EXISTS banco_actividades (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      descripcion_actividad TEXT NOT NULL,
      is_global INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL
    )''',

    // banco_preguntas
    '''CREATE TABLE IF NOT EXISTS banco_preguntas (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      categoria TEXT NOT NULL,
      subcategoria TEXT,
      descripcion_pregunta TEXT NOT NULL,
      tipo_respuesta TEXT NOT NULL,
      opciones_seleccion TEXT,
      unidad_medida TEXT,
      valor_minimo REAL,
      valor_maximo REAL,
      norma_referencia TEXT,
      es_obligatoria INTEGER NOT NULL DEFAULT 1,
      orden_display INTEGER NOT NULL DEFAULT 0,
      aplicable_tipos_informe TEXT NOT NULL DEFAULT '[]',
      is_global INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )''',

    // banco_evidencias_sfv
    '''CREATE TABLE IF NOT EXISTS banco_evidencias_sfv (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      titulo TEXT NOT NULL,
      descripcion_default TEXT,
      orden_display INTEGER NOT NULL DEFAULT 0,
      is_global INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL
    )''',

    // banco_cargas_sfv
    '''CREATE TABLE IF NOT EXISTS banco_cargas_sfv (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      nombre TEXT NOT NULL,
      pico_default REAL,
      nominal_default REAL,
      is_global INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL
    )''',

    // banco_inspeccion_sfv
    '''CREATE TABLE IF NOT EXISTS banco_inspeccion_sfv (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      etiqueta TEXT NOT NULL,
      clave TEXT NOT NULL,
      tipo_input TEXT NOT NULL DEFAULT 'text',
      opciones TEXT,
      orden_display INTEGER NOT NULL DEFAULT 0,
      is_global INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL
    )''',

    // informes_tecnicos
    '''CREATE TABLE IF NOT EXISTS informes_tecnicos (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      codigo_informe TEXT NOT NULL UNIQUE,
      tecnico_id_global TEXT NOT NULL,
      cliente_id INTEGER NOT NULL,
      sucursal_id INTEGER NOT NULL,
      fecha_visita TEXT NOT NULL,
      fecha_informe TEXT NOT NULL,
      tipo_informe TEXT NOT NULL,
      datos_especificos_json TEXT NOT NULL DEFAULT '{}',
      pdf_ruta_local TEXT,
      version INTEGER NOT NULL DEFAULT 1,
      motivo_revision TEXT,
      atendido_por TEXT,
      tipo_plantilla TEXT NOT NULL DEFAULT 'Levantamiento',
      estado_sincronizacion INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )''',

    // informe_actividades_detalles
    '''CREATE TABLE IF NOT EXISTS informe_actividades_detalles (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      informe_id INTEGER NOT NULL,
      actividad_id INTEGER NOT NULL,
      observacion TEXT NOT NULL,
      created_at TEXT NOT NULL
    )''',

    // informe_preguntas_respuestas
    '''CREATE TABLE IF NOT EXISTS informe_preguntas_respuestas (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      informe_id INTEGER NOT NULL,
      pregunta_id INTEGER NOT NULL,
      respuesta_texto TEXT,
      respuesta_numerica REAL,
      respuesta_seleccion TEXT,
      evidencia_foto_path TEXT,
      is_cumple INTEGER,
      observacion TEXT,
      created_at TEXT NOT NULL
    )''',

    // datos_empresa_configuracion
    '''CREATE TABLE IF NOT EXISTS datos_empresa_configuracion (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      razon_social TEXT NOT NULL,
      ruc_empresa TEXT NOT NULL,
      direccion_fiscal TEXT NOT NULL,
      telefono_principal TEXT,
      telefono_secundario TEXT,
      email_corporativo TEXT,
      sitio_web TEXT,
      logo_url TEXT,
      logo_local_path TEXT,
      representante_legal TEXT,
      firma_autorizada_nombre TEXT,
      firma_autorizada_cargo TEXT,
      email_salida_reportes TEXT,
      firma_digital_path TEXT,
      is_synced INTEGER NOT NULL DEFAULT 0,
      updated_at TEXT NOT NULL
    )''',

    // usuarios_tecnicos
    '''CREATE TABLE IF NOT EXISTS usuarios_tecnicos (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global TEXT UNIQUE,
      username TEXT NOT NULL,
      nombre TEXT NOT NULL,
      rol TEXT NOT NULL,
      password_hash TEXT NOT NULL,
      titulo_profesional TEXT,
      cedula TEXT,
      telefono TEXT,
      email TEXT,
      firma_path TEXT,
      sync_informes_texto INTEGER NOT NULL DEFAULT 0,
      is_synced INTEGER NOT NULL DEFAULT 0,
      is_deleted INTEGER NOT NULL DEFAULT 0,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )''',

    // informes_equipo_cache (local-only, created for completeness)
    '''CREATE TABLE IF NOT EXISTS informes_equipo_cache (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      id_global_informe TEXT NOT NULL UNIQUE,
      codigo_informe TEXT NOT NULL,
      tecnico_id_global TEXT NOT NULL,
      tecnico_nombre TEXT NOT NULL,
      cliente_nombre TEXT NOT NULL,
      cliente_ruc TEXT NOT NULL,
      sucursal_direccion TEXT NOT NULL,
      fecha_visita TEXT NOT NULL,
      fecha_informe TEXT NOT NULL,
      tipo_informe TEXT NOT NULL,
      datos_especificos_json TEXT NOT NULL DEFAULT '{}',
      actividades_json TEXT NOT NULL DEFAULT '[]',
      respuestas_preguntas_json TEXT,
      pdf_ruta_local TEXT,
      is_leido INTEGER NOT NULL DEFAULT 0,
      downloaded_at TEXT NOT NULL,
      created_at_turso TEXT NOT NULL
    )''',
  ];

  // ============================================================
  // MAIN SYNC ENTRY POINT
  // ============================================================

  /// Ejecuta una sincronizacion completa.
  /// Retorna un resumen de operaciones.
  Future<SyncResult> syncAll() async {
    final result = SyncResult();
    final prefs = await _loadPrefs();

    try {
      // 0. Asegurar que las tablas remotas existen
      // ignore: avoid_print
      print('[SYNC] Iniciando sync...');
      await _ensureTablesExist();
      // ignore: avoid_print
      print('[SYNC] Tablas remotas verificadas');

      // 1. Procesar cola upstream (enviar cambios locales a Turso)
      await _processUpstreamQueue(result);

      // 2. Subir datos locales pendientes (los que no pasaron por la cola)
      // ignore: avoid_print
      print('[SYNC] Subiendo datos pendientes...');
      await _uploadPendingChanges(result);
      // ignore: avoid_print
      print('[SYNC] Upload completado: ${result.upstreamProcessed} procesados, ${result.upstreamErrors} errores');

      // 3. Descargar master data (downstream) segun preferencias
      if (prefs?.syncClientes ?? true) {
        await _syncClientesDown(result);
      }
      if (prefs?.syncActividades ?? true) {
        await _syncActividadesDown(result);
      }
      if (prefs?.syncBancoPreguntas ?? true) {
        await _syncPreguntasDown(result);
      }
      // SFV bancos siempre se sincronizan si hay actividades
      if (prefs?.syncActividades ?? true) {
        await _syncSfvBancosDown(result);
      }
      if (prefs?.syncDatosEmpresa ?? true) {
        await _syncEmpresaDown(result);
      }

      // 3. Descargar informes del equipo (downstream text-only)
      if (prefs?.verInformesEquipo ?? true) {
        await _syncInformesEquipoDown(result);
      }

      result.success = true;
      await _saveLastSync();
      // ignore: avoid_print
      print('[SYNC] Sync completado: ${result.upstreamProcessed} subidos, ${result.totalDownloaded} descargados, ${result.totalErrors} errores');
    } catch (e) {
      result.success = false;
      result.error = e.toString();
      // ignore: avoid_print
      print('[SYNC] Error general: $e');
    }

    return result;
  }

  // ============================================================
  // ENSURE REMOTE TABLES EXIST
  // ============================================================

  /// Envia CREATE TABLE IF NOT EXISTS para todas las tablas
  /// que se usan en sincronizacion.
  Future<void> _ensureTablesExist() async {
    final statements = _createTables
        .map((sql) => (sql, null as List<dynamic>?))
        .toList();
    await _turso.executeTransaction(statements);
  }

  // ============================================================
  // UPSTREAM QUEUE PROCESSING
  // ============================================================

  /// Procesa la cola de sincronizacion upstream.
  Future<void> _processUpstreamQueue(SyncResult result) async {
    final pending = await _db.colaSincronizacionDao.getPendingByDireccion('upstream');

    for (final item in pending) {
      if (item.intentos >= item.maxIntentos) {
        await _db.colaSincronizacionDao.markProcessed(item.id);
        continue;
      }

      try {
        final payload = jsonDecode(item.payloadJson) as Map<String, dynamic>;
        final (sql, args) = _buildUpsert(item.entidad, payload);
        await _turso.executeQuery(sql, args: args);

        await _db.colaSincronizacionDao.markProcessed(item.id);
        result.upstreamProcessed++;
      } catch (e) {
        if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
          await _db.colaSincronizacionDao.markProcessed(item.id);
        } else {
          await _db.colaSincronizacionDao.incrementAttempt(item.id);
          result.upstreamErrors++;
        }
      }
    }
  }

  // ============================================================
  // UPLOAD PENDING (UNSYNCED LOCAL DATA)
  // ============================================================

  /// Escanea tablas locales por registros no sincronizados y los sube a Turso.
  Future<void> _uploadPendingChanges(SyncResult result) async {
    // --- CLIENTES ---
    try {
      final unsyncedClientes = await _db.clientesDao.getUnsynced();
      if (unsyncedClientes.isNotEmpty) {
        // ignore: avoid_print
        print('[SYNC] Clientes pendientes: ${unsyncedClientes.length}');
      }
      for (final c in unsyncedClientes) {
        try {
          final idGlobal = c.idGlobal ?? const Uuid().v4();
          final payload = {
            'id_global': idGlobal,
            'nombre_cliente': c.nombreCliente,
            'tipo_documento': c.tipoDocumento,
            'numero_documento': c.numeroDocumento,
            'identificacion_ruc': c.identificacionRuc,
            'tipo_cliente': c.tipoCliente,
            'email_contacto': c.emailContacto ?? '',
            'telefono_contacto': c.telefonoContacto ?? '',
            'direccion_fiscal': c.direccionFiscal ?? '',
          };
          final (sql, args) = _buildUpsert('clientes', payload);
          await _turso.executeQuery(sql, args: args);
          if (c.idGlobal == null) {
            await _db.customUpdate(
              'UPDATE clientes SET id_global = ?, estado_sincronizacion = 1 WHERE id = ?',
              variables: [Variable(idGlobal), Variable(c.id)],
            );
          } else {
            await _db.customUpdate(
              'UPDATE clientes SET estado_sincronizacion = 1 WHERE id = ?',
              variables: [Variable(c.id)],
            );
          }
          result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE clientes SET estado_sincronizacion = 1 WHERE id = ?',
              variables: [Variable(c.id)],
            );
          } else {
            result.addError('Cliente #${c.id}: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Clientes query: $e');
      result.upstreamErrors++;
    }

    // --- INFORMES ---
    try {
      final unsyncedInformes = await _db.informesDao.getUnsynced();
      for (final i in unsyncedInformes) {
        try {
          final payload = {
          'codigo_informe': i.codigoInforme,
          'tecnico_id_global': i.tecnicoIdGlobal,
          'cliente_id': i.clienteId,
          'sucursal_id': i.sucursalId,
          'fecha_visita': i.fechaVisita,
          'fecha_informe': i.fechaInforme,
          'tipo_informe': i.tipoInforme,
          'datos_especificos_json': i.datosEspecificosJson,
          'version': i.version,
          'motivo_revision': i.motivoRevision ?? '',
          'atendido_por': i.atendidoPor ?? '',
          'tipo_plantilla': i.tipoPlantilla,
        };
        final (sql, args) = _buildUpsert('informes', payload);
        await _turso.executeQuery(sql, args: args);
        await _db.customUpdate(
          'UPDATE informes_tecnicos SET estado_sincronizacion = 1 WHERE id = ?',
          variables: [Variable(i.id)],
        );
        result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE informes_tecnicos SET estado_sincronizacion = 1 WHERE id = ?',
              variables: [Variable(i.id)],
            );
          } else {
            result.addError('Informe #${i.id}: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Informes query: $e');
      result.upstreamErrors++;
    }

    // --- USUARIOS (perfil tecnico) ---
    try {
      final unsyncedUsuarios = await _db.customSelect(
        'SELECT * FROM usuarios_tecnicos WHERE is_synced = 0 AND is_deleted = 0',
      ).get();
      for (final row in unsyncedUsuarios) {
        try {
          final existingId = row.read<String?>('id_global');
          final idGlobal = existingId ?? const Uuid().v4();
          final payload = {
            'id_global': idGlobal,
            'username': row.read<String>('username'),
            'nombre': row.read<String>('nombre'),
            'rol': row.read<String>('rol'),
            'password_hash': row.read<String>('password_hash'),
            'titulo_profesional': row.read<String?>('titulo_profesional') ?? '',
            'cedula': row.read<String?>('cedula') ?? '',
            'telefono': row.read<String?>('telefono') ?? '',
            'email': row.read<String?>('email') ?? '',
            'firma_path': row.read<String?>('firma_path') ?? '',
          };
          final (sql, args) = _buildUpsert('usuarios_tecnicos', payload);
          await _turso.executeQuery(sql, args: args);
          if (existingId == null) {
            await _db.customUpdate(
              'UPDATE usuarios_tecnicos SET id_global = ?, is_synced = 1 WHERE id = ?',
              variables: [Variable(idGlobal), Variable(row.read<int>('id'))],
            );
          } else {
            await _db.customUpdate(
              'UPDATE usuarios_tecnicos SET is_synced = 1 WHERE id = ?',
              variables: [Variable(row.read<int>('id'))],
            );
          }
          result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE usuarios_tecnicos SET is_synced = 1 WHERE id = ?',
              variables: [Variable(row.read<int>('id'))],
            );
          } else {
            result.addError('Usuario: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Usuarios query: $e');
      result.upstreamErrors++;
    }

    // --- BANCO ACTIVIDADES ---
    try {
      final rows = await _db.customSelect(
        'SELECT * FROM banco_actividades WHERE is_deleted = 0',
      ).get();
      for (final row in rows) {
        try {
          final existingId = row.read<String?>('id_global');
          final idGlobal = existingId ?? const Uuid().v4();
          final payload = {
            'id_global': idGlobal,
            'descripcion_actividad': row.read<String>('descripcion_actividad'),
          };
          final (sql, args) = _buildUpsert('banco_actividades', payload);
          await _turso.executeQuery(sql, args: args);
          if (existingId == null) {
            await _db.customUpdate(
              'UPDATE banco_actividades SET id_global = ?, is_global = 1 WHERE id = ?',
              variables: [Variable(idGlobal), Variable(row.read<int>('id'))],
            );
          }
          result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE banco_actividades SET is_global = 1 WHERE id = ?',
              variables: [Variable(row.read<int>('id'))],
            );
          } else {
            result.addError('Actividad: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Actividades query: $e');
      result.upstreamErrors++;
    }

    // --- BANCO PREGUNTAS ---
    try {
      final rows = await _db.customSelect(
        'SELECT * FROM banco_preguntas WHERE is_deleted = 0',
      ).get();
      for (final row in rows) {
        try {
          final existingId = row.read<String?>('id_global');
          final idGlobal = existingId ?? const Uuid().v4();
          final payload = {
            'id_global': idGlobal,
            'categoria': row.read<String>('categoria'),
            'subcategoria': row.read<String?>('subcategoria') ?? '',
            'descripcion_pregunta': row.read<String>('descripcion_pregunta'),
            'tipo_respuesta': row.read<String>('tipo_respuesta'),
            'opciones_seleccion': row.read<String?>('opciones_seleccion') ?? '',
            'unidad_medida': row.read<String?>('unidad_medida') ?? '',
            'valor_minimo': row.read<double?>('valor_minimo'),
            'valor_maximo': row.read<double?>('valor_maximo'),
            'norma_referencia': row.read<String?>('norma_referencia') ?? '',
            'es_obligatoria': row.read<bool>('es_obligatoria'),
            'orden_display': row.read<int>('orden_display'),
            'aplicable_tipos_informe': row.read<String?>('aplicable_tipos_informe') ?? '[]',
          };
          final (sql, args) = _buildUpsert('banco_preguntas', payload);
          await _turso.executeQuery(sql, args: args);
          if (existingId == null) {
            await _db.customUpdate(
              'UPDATE banco_preguntas SET id_global = ?, is_global = 1 WHERE id = ?',
              variables: [Variable(idGlobal), Variable(row.read<int>('id'))],
            );
          }
          result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE banco_preguntas SET is_global = 1 WHERE id = ?',
              variables: [Variable(row.read<int>('id'))],
            );
          } else {
            result.addError('Pregunta: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Preguntas query: $e');
      result.upstreamErrors++;
    }

    // --- BANCO EVIDENCIAS SFV ---
    try {
      final rows = await _db.customSelect(
        'SELECT * FROM banco_evidencias_sfv WHERE is_deleted = 0',
      ).get();
      for (final row in rows) {
        try {
          final existingId = row.read<String?>('id_global');
          final idGlobal = existingId ?? const Uuid().v4();
          final payload = {
            'id_global': idGlobal,
            'titulo': row.read<String>('titulo'),
            'descripcion_default': row.read<String?>('descripcion_default') ?? '',
            'orden_display': row.read<int>('orden_display'),
          };
          final (sql, args) = _buildUpsert('banco_evidencias_sfv', payload);
          await _turso.executeQuery(sql, args: args);
          if (existingId == null) {
            await _db.customUpdate(
              'UPDATE banco_evidencias_sfv SET id_global = ?, is_global = 1 WHERE id = ?',
              variables: [Variable(idGlobal), Variable(row.read<int>('id'))],
            );
          }
          result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE banco_evidencias_sfv SET is_global = 1 WHERE id = ?',
              variables: [Variable(row.read<int>('id'))],
            );
          } else {
            result.addError('Evidencia SFV: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Evidencias SFV query: $e');
      result.upstreamErrors++;
    }

    // --- BANCO CARGAS SFV ---
    try {
      final rows = await _db.customSelect(
        'SELECT * FROM banco_cargas_sfv WHERE is_deleted = 0',
      ).get();
      for (final row in rows) {
        try {
          final existingId = row.read<String?>('id_global');
          final idGlobal = existingId ?? const Uuid().v4();
          final payload = {
            'id_global': idGlobal,
            'nombre': row.read<String>('nombre'),
            'pico_default': row.read<double?>('pico_default'),
            'nominal_default': row.read<double?>('nominal_default'),
          };
          final (sql, args) = _buildUpsert('banco_cargas_sfv', payload);
          await _turso.executeQuery(sql, args: args);
          if (existingId == null) {
            await _db.customUpdate(
              'UPDATE banco_cargas_sfv SET id_global = ?, is_global = 1 WHERE id = ?',
              variables: [Variable(idGlobal), Variable(row.read<int>('id'))],
            );
          }
          result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE banco_cargas_sfv SET is_global = 1 WHERE id = ?',
              variables: [Variable(row.read<int>('id'))],
            );
          } else {
            result.addError('Carga SFV: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Cargas SFV query: $e');
      result.upstreamErrors++;
    }

    // --- BANCO INSPECCION SFV ---
    try {
      final rows = await _db.customSelect(
        'SELECT * FROM banco_inspeccion_sfv WHERE is_deleted = 0',
      ).get();
      for (final row in rows) {
        try {
          final existingId = row.read<String?>('id_global');
          final idGlobal = existingId ?? const Uuid().v4();
          final payload = {
            'id_global': idGlobal,
            'etiqueta': row.read<String>('etiqueta'),
            'clave': row.read<String>('clave'),
            'tipo_input': row.read<String?>('tipo_input') ?? 'text',
            'opciones': row.read<String?>('opciones') ?? '',
            'orden_display': row.read<int>('orden_display'),
          };
          final (sql, args) = _buildUpsert('banco_inspeccion_sfv', payload);
          await _turso.executeQuery(sql, args: args);
          if (existingId == null) {
            await _db.customUpdate(
              'UPDATE banco_inspeccion_sfv SET id_global = ?, is_global = 1 WHERE id = ?',
              variables: [Variable(idGlobal), Variable(row.read<int>('id'))],
            );
          }
          result.upstreamProcessed++;
        } catch (e) {
          if (e.toString().contains('UNIQUE constraint') || e.toString().contains('NOT NULL constraint')) {
            await _db.customUpdate(
              'UPDATE banco_inspeccion_sfv SET is_global = 1 WHERE id = ?',
              variables: [Variable(row.read<int>('id'))],
            );
          } else {
            result.addError('Inspeccion SFV: $e');
            result.upstreamErrors++;
          }
        }
      }
    } catch (e) {
      result.addError('Inspeccion SFV query: $e');
      result.upstreamErrors++;
    }
  }

  // ============================================================
  // BUILD UPSERT QUERY (PARAMETERIZED)
  // ============================================================

  /// Construye un INSERT ... ON CONFLICT ... DO UPDATE
  /// parametrizado (SQL + args) para la entidad dada.
  (String, List<dynamic>) _buildUpsert(String entidad, Map<String, dynamic> p) {
    final now = DateTime.now().toIso8601String();

    switch (entidad) {
      case 'clientes':
        return (
          '''INSERT INTO clientes (id_global, nombre_cliente, tipo_documento, numero_documento, identificacion_ruc, tipo_cliente, email_contacto, telefono_contacto, direccion_fiscal, estado_sincronizacion, is_deleted, created_at, updated_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 1, 0, ?, ?)
             ON CONFLICT(identificacion_ruc) DO UPDATE SET
               nombre_cliente = excluded.nombre_cliente,
               tipo_documento = excluded.tipo_documento,
               numero_documento = excluded.numero_documento,
               tipo_cliente = excluded.tipo_cliente,
               email_contacto = excluded.email_contacto,
               telefono_contacto = excluded.telefono_contacto,
               direccion_fiscal = excluded.direccion_fiscal,
               estado_sincronizacion = 1,
               updated_at = excluded.updated_at''',
          [
            p['id_global'],
            p['nombre_cliente'],
            p['tipo_documento'],
            p['numero_documento'],
            p['identificacion_ruc'],
            p['tipo_cliente'],
            p['email_contacto'] ?? '',
            p['telefono_contacto'] ?? '',
            p['direccion_fiscal'] ?? '',
            now, now,
          ],
        );

      case 'informes':
        return (
          '''INSERT INTO informes_tecnicos (codigo_informe, tecnico_id_global, cliente_id, sucursal_id, fecha_visita, fecha_informe, tipo_informe, datos_especificos_json, version, motivo_revision, atendido_por, tipo_plantilla, estado_sincronizacion, is_deleted, created_at, updated_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, 0, ?, ?)
             ON CONFLICT(codigo_informe) DO UPDATE SET
               version = excluded.version,
               datos_especificos_json = excluded.datos_especificos_json,
               fecha_informe = excluded.fecha_informe,
               estado_sincronizacion = 1,
               updated_at = excluded.updated_at''',
          [
            p['codigo_informe'],
            p['tecnico_id_global'],
            p['cliente_id'],
            p['sucursal_id'],
            p['fecha_visita'],
            p['fecha_informe'],
            p['tipo_informe'],
            p['datos_especificos_json'] ?? '{}',
            p['version'] ?? 1,
            p['motivo_revision'] ?? '',
            p['atendido_por'] ?? '',
            p['tipo_plantilla'] ?? 'Levantamiento',
            now, now,
          ],
        );

      case 'usuarios_tecnicos':
        return (
          '''INSERT INTO usuarios_tecnicos (id_global, username, nombre, rol, password_hash, titulo_profesional, cedula, telefono, email, firma_path, sync_informes_texto, is_synced, is_deleted, created_at, updated_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0, 1, 0, ?, ?)
             ON CONFLICT(id_global) DO UPDATE SET
               username = excluded.username,
               nombre = excluded.nombre,
               titulo_profesional = excluded.titulo_profesional,
               cedula = excluded.cedula,
               telefono = excluded.telefono,
               email = excluded.email,
               firma_path = excluded.firma_path,
               is_synced = 1,
               updated_at = excluded.updated_at''',
          [
            p['id_global'],
            p['username'],
            p['nombre'],
            p['rol'],
            p['password_hash'],
            p['titulo_profesional'] ?? '',
            p['cedula'] ?? '',
            p['telefono'] ?? '',
            p['email'] ?? '',
            p['firma_path'] ?? '',
            now, now,
          ],
        );

      case 'sucursales_ubicaciones':
        return (
          '''INSERT INTO sucursales_ubicaciones (id_global, cliente_id, direccion, contacto_sitio, is_deleted, created_at, updated_at)
             VALUES (?, ?, ?, ?, 0, ?, ?)
             ON CONFLICT(id_global) DO UPDATE SET
               direccion = excluded.direccion,
               contacto_sitio = excluded.contacto_sitio,
               updated_at = excluded.updated_at''',
          [
            p['id_global'],
            p['cliente_id'],
            p['direccion'],
            p['contacto_sitio'] ?? '',
            now, now,
          ],
        );

      case 'banco_actividades':
        return (
          '''INSERT INTO banco_actividades (id_global, descripcion_actividad, is_global, is_deleted, created_at)
             VALUES (?, ?, 1, 0, ?)
             ON CONFLICT(id_global) DO UPDATE SET
               descripcion_actividad = excluded.descripcion_actividad''',
          [
            p['id_global'],
            p['descripcion_actividad'],
            now,
          ],
        );

      case 'banco_preguntas':
        return (
          '''INSERT INTO banco_preguntas (id_global, categoria, subcategoria, descripcion_pregunta, tipo_respuesta, opciones_seleccion, unidad_medida, valor_minimo, valor_maximo, norma_referencia, es_obligatoria, orden_display, aplicable_tipos_informe, is_global, is_deleted, created_at, updated_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, 0, ?, ?)
             ON CONFLICT(id_global) DO UPDATE SET
               descripcion_pregunta = excluded.descripcion_pregunta,
               updated_at = excluded.updated_at''',
          [
            p['id_global'],
            p['categoria'],
            p['subcategoria'] ?? '',
            p['descripcion_pregunta'],
            p['tipo_respuesta'],
            p['opciones_seleccion'] ?? '',
            p['unidad_medida'] ?? '',
            p['valor_minimo'],
            p['valor_maximo'],
            p['norma_referencia'] ?? '',
            p['es_obligatoria'] == true ? 1 : 0,
            p['orden_display'] ?? 0,
            p['aplicable_tipos_informe'] ?? '[]',
            now, now,
          ],
        );

      case 'banco_evidencias_sfv':
        return (
          '''INSERT INTO banco_evidencias_sfv (id_global, titulo, descripcion_default, orden_display, is_global, is_deleted, created_at)
             VALUES (?, ?, ?, ?, 1, 0, ?)
             ON CONFLICT(id_global) DO UPDATE SET
               titulo = excluded.titulo,
               descripcion_default = excluded.descripcion_default''',
          [
            p['id_global'],
            p['titulo'],
            p['descripcion_default'] ?? '',
            p['orden_display'] ?? 0,
            now,
          ],
        );

      case 'banco_cargas_sfv':
        return (
          '''INSERT INTO banco_cargas_sfv (id_global, nombre, pico_default, nominal_default, is_global, is_deleted, created_at)
             VALUES (?, ?, ?, ?, 1, 0, ?)
             ON CONFLICT(id_global) DO UPDATE SET
               nombre = excluded.nombre,
               pico_default = excluded.pico_default,
               nominal_default = excluded.nominal_default''',
          [
            p['id_global'],
            p['nombre'],
            p['pico_default'],
            p['nominal_default'],
            now,
          ],
        );

      case 'banco_inspeccion_sfv':
        return (
          '''INSERT INTO banco_inspeccion_sfv (id_global, etiqueta, clave, tipo_input, opciones, orden_display, is_global, is_deleted, created_at)
             VALUES (?, ?, ?, ?, ?, ?, 1, 0, ?)
             ON CONFLICT(id_global) DO UPDATE SET
               etiqueta = excluded.etiqueta,
               clave = excluded.clave,
               tipo_input = excluded.tipo_input,
               opciones = excluded.opciones''',
          [
            p['id_global'],
            p['etiqueta'],
            p['clave'],
            p['tipo_input'] ?? 'text',
            p['opciones'] ?? '',
            p['orden_display'] ?? 0,
            now,
          ],
        );

      default:
        throw SyncException('Entidad no soportada para upstream: $entidad');
    }
  }

  // ============================================================
  // DOWNSTREAM: CLIENTES
  // ============================================================

  Future<void> _syncClientesDown(SyncResult result) async {
    try {
      final lastSync = await _getLastSync() ?? '1970-01-01';
      final tursoResult = await _turso.executeQuery(
        'SELECT * FROM clientes WHERE is_deleted = 0 AND updated_at > ?',
        args: [lastSync],
      );
      for (final row in tursoResult.rows) {
        await _db.into(_db.clientes).insertOnConflictUpdate(
              ClientesCompanion.insert(
                idGlobal: Value(row['id_global'] as String?),
                nombreCliente: row['nombre_cliente'] as String,
                tipoDocumento: row['tipo_documento'] as String,
                numeroDocumento: row['numero_documento'] as String,
                identificacionRuc: row['identificacion_ruc'] as String,
                tipoCliente: row['tipo_cliente'] as String,
                emailContacto: Value(row['email_contacto'] as String?),
                telefonoContacto: Value(row['telefono_contacto'] as String?),
                direccionFiscal: Value(row['direccion_fiscal'] as String?),
                estadoSincronizacion: const Value(true),
              ),
            );
        result.downloadedClientes++;
      }
    } catch (e) {
      result.downstreamErrors++;
    }
  }

  // ============================================================
  // DOWNSTREAM: ACTIVIDADES
  // ============================================================

  Future<void> _syncActividadesDown(SyncResult result) async {
    try {
      final tursoResult = await _turso.executeQuery(
        'SELECT * FROM banco_actividades WHERE is_deleted = 0 AND is_global = 1',
      );
      for (final row in tursoResult.rows) {
        await _db.into(_db.bancoActividades).insertOnConflictUpdate(
              BancoActividadesCompanion.insert(
                idGlobal: Value(row['id_global'] as String?),
                descripcionActividad: row['descripcion_actividad'] as String,
                isGlobal: const Value(true),
              ),
            );
        result.downloadedActividades++;
      }
    } catch (e) {
      result.downstreamErrors++;
    }
  }

  // ============================================================
  // DOWNSTREAM: PREGUNTAS
  // ============================================================

  Future<void> _syncPreguntasDown(SyncResult result) async {
    try {
      final tursoResult = await _turso.executeQuery(
        'SELECT * FROM banco_preguntas WHERE is_deleted = 0 AND is_global = 1',
      );
      for (final row in tursoResult.rows) {
        await _db.into(_db.bancoPreguntas).insertOnConflictUpdate(
              BancoPreguntasCompanion.insert(
                idGlobal: Value(row['id_global'] as String?),
                categoria: row['categoria'] as String,
                subcategoria: Value(row['subcategoria'] as String?),
                descripcionPregunta: row['descripcion_pregunta'] as String,
                tipoRespuesta: row['tipo_respuesta'] as String,
                opcionesSeleccion: Value(row['opciones_seleccion'] as String?),
                unidadMedida: Value(row['unidad_medida'] as String?),
                valorMinimo: Value(row['valor_minimo'] as double?),
                valorMaximo: Value(row['valor_maximo'] as double?),
                normaReferencia: Value(row['norma_referencia'] as String?),
                esObligatoria: Value(row['es_obligatoria'] as bool? ?? true),
                ordenDisplay: Value(row['orden_display'] as int? ?? 0),
                aplicableTiposInforme: Value(row['aplicable_tipos_informe'] as String? ?? '[]'),
                isGlobal: const Value(true),
              ),
            );
        result.downloadedPreguntas++;
      }
    } catch (e) {
      result.downstreamErrors++;
    }
  }

  // ============================================================
  // DOWNSTREAM: SFV BANCOS
  // ============================================================

  Future<void> _syncSfvBancosDown(SyncResult result) async {
    try {
      // Evidencias SFV
      final evResult = await _turso.executeQuery(
        'SELECT * FROM banco_evidencias_sfv WHERE is_deleted = 0 AND is_global = 1',
      );
      for (final row in evResult.rows) {
        await _db.into(_db.bancoEvidenciasSfv).insertOnConflictUpdate(
              BancoEvidenciasSfvCompanion.insert(
                idGlobal: Value(row['id_global'] as String?),
                titulo: row['titulo'] as String,
                descripcionDefault: Value(row['descripcion_default'] as String?),
                isGlobal: const Value(true),
              ),
            );
      }

      // Cargas SFV
      final caResult = await _turso.executeQuery(
        'SELECT * FROM banco_cargas_sfv WHERE is_deleted = 0 AND is_global = 1',
      );
      for (final row in caResult.rows) {
        await _db.into(_db.bancoCargasSfv).insertOnConflictUpdate(
              BancoCargasSfvCompanion.insert(
                idGlobal: Value(row['id_global'] as String?),
                nombre: row['nombre'] as String,
                picoDefault: Value(row['pico_default'] as double?),
                nominalDefault: Value(row['nominal_default'] as double?),
                isGlobal: const Value(true),
              ),
            );
      }

      // Inspeccion SFV
      final inResult = await _turso.executeQuery(
        'SELECT * FROM banco_inspeccion_sfv WHERE is_deleted = 0 AND is_global = 1',
      );
      for (final row in inResult.rows) {
        await _db.into(_db.bancoInspeccionSfv).insertOnConflictUpdate(
              BancoInspeccionSfvCompanion.insert(
                idGlobal: Value(row['id_global'] as String?),
                etiqueta: row['etiqueta'] as String,
                clave: row['clave'] as String,
                tipoInput: Value(row['tipo_input'] as String? ?? 'text'),
                opciones: Value(row['opciones'] as String?),
                isGlobal: const Value(true),
              ),
            );
      }
    } catch (e) {
      result.downstreamErrors++;
    }
  }

  // ============================================================
  // DOWNSTREAM: EMPRESA
  // ============================================================

  Future<void> _syncEmpresaDown(SyncResult result) async {
    try {
      final tursoResult = await _turso.executeQuery('SELECT * FROM datos_empresa_configuracion LIMIT 1');
      if (tursoResult.isNotEmpty) {
        final row = tursoResult.rows.first;
        final existing = await _db.empresaConfigDao.getConfig();
        if (existing != null) {
          await _db.empresaConfigDao.updateConfig(existing.copyWith(
            razonSocial: row['razon_social'] as String,
            rucEmpresa: row['ruc_empresa'] as String,
            direccionFiscal: row['direccion_fiscal'] as String,
            telefonoPrincipal: Value(row['telefono_principal'] as String?),
            emailCorporativo: Value(row['email_corporativo'] as String?),
            isSynced: true,
          ));
        }
        result.downloadedEmpresa++;
      }
    } catch (e) {
      result.downstreamErrors++;
    }
  }

  // ============================================================
  // DOWNSTREAM: INFORMES DEL EQUIPO
  // ============================================================

  Future<void> _syncInformesEquipoDown(SyncResult result) async {
    try {
      final tecnicoId = await _getCurrentTecnicoIdGlobal();
      if (tecnicoId == null) return;

      final tursoResult = await _turso.executeQuery(
        'SELECT i.codigo_informe, i.tecnico_id_global, i.fecha_visita, i.fecha_informe, '
        'i.tipo_informe, i.datos_especificos_json, i.created_at, '
        'u.nombre as tecnico_nombre, '
        'c.nombre_cliente, c.identificacion_ruc as cliente_ruc, '
        's.direccion as sucursal_direccion '
        'FROM informes_tecnicos i '
        'JOIN usuarios_tecnicos u ON i.tecnico_id_global = u.id_global '
        'LEFT JOIN clientes c ON i.cliente_id = c.id '
        'LEFT JOIN sucursales_ubicaciones s ON i.sucursal_id = s.id '
        'WHERE i.is_deleted = 0 AND u.sync_informes_texto = 1 '
        'AND i.tecnico_id_global != ? '
        'ORDER BY i.created_at DESC LIMIT 50',
        args: [tecnicoId],
      );

      for (final row in tursoResult.rows) {
        await _db.into(_db.informesEquipoCache).insertOnConflictUpdate(
              InformesEquipoCacheCompanion.insert(
                idGlobalInforme: row['codigo_informe'] as String,
                codigoInforme: row['codigo_informe'] as String,
                tecnicoIdGlobal: row['tecnico_id_global'] as String,
                tecnicoNombre: row['tecnico_nombre'] as String? ?? 'N/A',
                clienteNombre: row['nombre_cliente'] as String? ?? 'N/A',
                clienteRuc: row['cliente_ruc'] as String? ?? 'N/A',
                sucursalDireccion: row['sucursal_direccion'] as String? ?? 'N/A',
                fechaVisita: row['fecha_visita'] as String,
                fechaInforme: row['fecha_informe'] as String,
                tipoInforme: row['tipo_informe'] as String,
                datosEspecificosJson: Value(row['datos_especificos_json'] as String? ?? '{}'),
                createdAtTurso: row['created_at'] as String? ?? DateTime.now().toIso8601String(),
              ),
            );
        result.downloadedInformesEquipo++;
      }
    } catch (e) {
      result.downstreamErrors++;
    }
  }

  // ============================================================
  // HELPERS
  // ============================================================

  Future<String?> _getCurrentTecnicoIdGlobal() async {
    final idStr = await _secureStorage.read(key: AppConstants.keySessionUserId);
    if (idStr == null) return null;
    final user = await _db.usuariosDao.getById(int.tryParse(idStr) ?? -1);
    return user?.idGlobal ?? idStr;
  }

  Future<String?> _getLastSync() async {
    return _secureStorage.read(key: AppConstants.keyLastSync);
  }

  Future<void> _saveLastSync() async {
    await _secureStorage.write(
      key: AppConstants.keyLastSync,
      value: DateTime.now().toIso8601String(),
    );
  }

}

// ============================================================
// SYNC RESULT
// ============================================================

/// Resultado de una operacion de sincronizacion.
class SyncResult {
  bool success = false;
  String? error;

  int upstreamProcessed = 0;
  int upstreamErrors = 0;
  final List<String> upstreamErrorDetails = [];

  int downloadedClientes = 0;
  int downloadedActividades = 0;
  int downloadedPreguntas = 0;
  int downloadedEmpresa = 0;
  int downloadedInformesEquipo = 0;
  int downstreamErrors = 0;

  void addError(String msg) {
    if (upstreamErrorDetails.length < 10) {
      upstreamErrorDetails.add(msg);
    }
  }

  int get totalDownloaded =>
      downloadedClientes +
      downloadedActividades +
      downloadedPreguntas +
      downloadedEmpresa +
      downloadedInformesEquipo;

  int get totalErrors => upstreamErrors + downstreamErrors;

  @override
  String toString() =>
      'SyncResult(success: $success, upstream: $upstreamProcessed, downloaded: $totalDownloaded, errors: $totalErrors)';
}
