import 'dart:convert';
import 'package:crypto/crypto.dart';
import '../../../services/turso_service.dart';

/// Servicio que gestiona el schema de la base de datos en Turso.
/// Ejecuta migraciones de forma controlada y verificada.
class SchemaService {
  final TursoService _turso;

  SchemaService(this._turso);

  /// Verificar si la base de datos tiene el schema correcto.
  /// Retorna true si ya esta inicializada.
  Future<bool> isDatabaseInitialized() async {
    try {
      final result = await _turso.executeQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='schema_migrations'"
      );
      return result.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Obtener la version actual del schema
  Future<int> getCurrentVersion() async {
    try {
      final result = await _turso.executeQuery(
        'SELECT MAX(version) as current_version FROM schema_migrations'
      );
      if (result.isEmpty || result.first?['current_version'] == null) {
        return 0;
      }
      return result.first?['current_version'] as int;
    } catch (e) {
      return 0;
    }
  }

  /// Ejecutar todas las migraciones pendientes
  Future<MigrationResult> runMigrations() async {
    final migrations = _getMigrations();
    int executed = 0;
    final errors = <String>[];

    for (final migration in migrations) {
      final currentVersion = await getCurrentVersion();
      if (migration.version > currentVersion) {
        try {
          await _executeMigration(migration);
          executed++;
        } catch (e) {
          errors.add('Error en migracion ${migration.version}: $e');
        }
      }
    }

    return MigrationResult(
      executed: executed,
      errors: errors,
      finalVersion: await getCurrentVersion(),
    );
  }

  /// Ejecutar una migracion individual
  Future<void> _executeMigration(Migration migration) async {
    // Calcular checksum del SQL
    final checksum = md5.convert(utf8.encode(migration.sql)).toString();

    // Ejecutar el SQL (dividido en statements individuales)
    final statements = migration.sql
        .split(';')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty && !s.startsWith('--'))
        .toList();

    for (final statement in statements) {
      await _turso.executeQuery(statement);
    }

    // Registrar la migracion
    await _turso.executeQuery(
      "INSERT INTO schema_migrations (version, nombre, descripcion, checksum) "
      "VALUES (${migration.version}, '${migration.nombre}', '${migration.descripcion}', '$checksum')"
    );
  }

  /// Lista de todas las migraciones disponibles
  List<Migration> _getMigrations() {
    return [
      Migration(
        version: 1,
        nombre: '001_initial_schema',
        descripcion: 'Schema inicial - 13 tablas',
        sql: _getInitialSchema(),
      ),
      // Agregar futuras migraciones aqui:
      // Migration(
      //   version: 2,
      //   nombre: '002_add_campos',
      //   descripcion: 'Agregar campos adicionales',
      //   sql: _getMigration002(),
      // ),
    ];
  }

  /// SQL del schema inicial
  String _getInitialSchema() {
    return '''
      -- 1. USUARIOS / TECNICOS
      CREATE TABLE IF NOT EXISTS usuarios_tecnicos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_global TEXT UNIQUE,
        nombre TEXT NOT NULL CHECK (length(nombre) BETWEEN 1 AND 200),
        rol TEXT NOT NULL CHECK (length(rol) BETWEEN 1 AND 50),
        password_hash TEXT NOT NULL CHECK (length(password_hash) = 64),
        sync_informes_texto INTEGER NOT NULL DEFAULT 0,
        is_synced INTEGER NOT NULL DEFAULT 0,
        is_deleted INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now')),
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_usuarios_id_global ON usuarios_tecnicos(id_global);
      CREATE INDEX IF NOT EXISTS idx_usuarios_rol ON usuarios_tecnicos(rol);

      -- 2. CLIENTES
      CREATE TABLE IF NOT EXISTS clientes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_global TEXT UNIQUE,
        nombre_cliente TEXT NOT NULL CHECK (length(nombre_cliente) BETWEEN 1 AND 200),
        tipo_documento TEXT NOT NULL CHECK (tipo_documento IN ('RUC', 'CEDULA', 'PASSAPORTE')),
        numero_documento TEXT NOT NULL CHECK (length(numero_documento) BETWEEN 1 AND 20),
        identificacion_ruc TEXT UNIQUE NOT NULL,
        tipo_cliente TEXT NOT NULL CHECK (tipo_cliente IN ('Residencial', 'Comercial', 'Industrial')),
        email_contacto TEXT,
        telefono_contacto TEXT,
        direccion_fiscal TEXT,
        estado_sincronizacion INTEGER NOT NULL DEFAULT 0,
        is_deleted INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now')),
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_clientes_id_global ON clientes(id_global);
      CREATE INDEX IF NOT EXISTS idx_clientes_tipo_documento ON clientes(tipo_documento);
      CREATE INDEX IF NOT EXISTS idx_clientes_numero_documento ON clientes(numero_documento);
      CREATE INDEX IF NOT EXISTS idx_clientes_tipo_cliente ON clientes(tipo_cliente);

      -- 3. SUCURSALES / UBICACIONES
      CREATE TABLE IF NOT EXISTS sucursales_ubicaciones (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_global TEXT UNIQUE,
        cliente_id INTEGER NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
        direccion TEXT NOT NULL CHECK (length(direccion) BETWEEN 1 AND 500),
        contacto_sitio TEXT CHECK (length(contacto_sitio) <= 200),
        is_deleted INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now')),
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_sucursales_id_global ON sucursales_ubicaciones(id_global);
      CREATE INDEX IF NOT EXISTS idx_sucursales_cliente_id ON sucursales_ubicaciones(cliente_id);

      -- 4. BANCO DE ACTIVIDADES
      CREATE TABLE IF NOT EXISTS banco_actividades (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_global TEXT UNIQUE,
        descripcion_actividad TEXT NOT NULL CHECK (length(descripcion_actividad) BETWEEN 1 AND 500),
        is_global INTEGER NOT NULL DEFAULT 0,
        is_deleted INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_actividades_id_global ON banco_actividades(id_global);
      CREATE INDEX IF NOT EXISTS idx_actividades_is_global ON banco_actividades(is_global);

      -- 5. BANCO DE PREGUNTAS
      CREATE TABLE IF NOT EXISTS banco_preguntas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_global TEXT UNIQUE,
        categoria TEXT NOT NULL CHECK (length(categoria) BETWEEN 1 AND 100),
        subcategoria TEXT CHECK (length(subcategoria) <= 100),
        descripcion_pregunta TEXT NOT NULL CHECK (length(descripcion_pregunta) BETWEEN 1 AND 1000),
        tipo_respuesta TEXT NOT NULL CHECK (tipo_respuesta IN ('Si/No', 'Numerico', 'TextoLibre', 'Seleccion', 'FotoObligatoria')),
        opcionesSeleccion TEXT,
        unidad_medida TEXT CHECK (length(unidad_medida) <= 50),
        valor_minimo REAL,
        valor_maximo REAL,
        norma_referencia TEXT CHECK (length(norma_referencia) <= 200),
        es_obligatoria INTEGER NOT NULL DEFAULT 1,
        orden_display INTEGER NOT NULL DEFAULT 0,
        aplicable_tipos_informe TEXT NOT NULL,
        is_global INTEGER NOT NULL DEFAULT 0,
        is_deleted INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now')),
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_preguntas_id_global ON banco_preguntas(id_global);
      CREATE INDEX IF NOT EXISTS idx_preguntas_categoria ON banco_preguntas(categoria);
      CREATE INDEX IF NOT EXISTS idx_preguntas_is_global ON banco_preguntas(is_global);

      -- 6. INFORMES TECNICOS
      CREATE TABLE IF NOT EXISTS informes_tecnicos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        codigo_informe TEXT UNIQUE NOT NULL,
        tecnico_id_global TEXT NOT NULL,
        cliente_id INTEGER NOT NULL REFERENCES clientes(id) ON DELETE CASCADE,
        sucursal_id INTEGER NOT NULL REFERENCES sucursales_ubicaciones(id) ON DELETE CASCADE,
        fecha_visita TEXT NOT NULL,
        fecha_informe TEXT NOT NULL,
        tipo_informe TEXT NOT NULL CHECK (tipo_informe IN ('Residencial', 'Comercial', 'Industrial')),
        datos_especificos_json TEXT NOT NULL DEFAULT '{}',
        pdf_ruta_local TEXT,
        version INTEGER NOT NULL DEFAULT 1,
        motivo_revision TEXT,
        estado_sincronizacion INTEGER NOT NULL DEFAULT 0,
        is_deleted INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now')),
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_informes_codigo ON informes_tecnicos(codigo_informe);
      CREATE INDEX IF NOT EXISTS idx_informes_tecnico_id_global ON informes_tecnicos(tecnico_id_global);
      CREATE INDEX IF NOT EXISTS idx_informes_cliente_id ON informes_tecnicos(cliente_id);
      CREATE INDEX IF NOT EXISTS idx_informes_sucursal_id ON informes_tecnicos(sucursal_id);
      CREATE INDEX IF NOT EXISTS idx_informes_tipo ON informes_tecnicos(tipo_informe);
      CREATE INDEX IF NOT EXISTS idx_informes_fecha_visita ON informes_tecnicos(fecha_visita);
      CREATE INDEX IF NOT EXISTS idx_informes_version ON informes_tecnicos(version);

      -- 7. DETALLE DE ACTIVIDADES DEL INFORME
      CREATE TABLE IF NOT EXISTS informe_actividades_detalles (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        informe_id INTEGER NOT NULL REFERENCES informes_tecnicos(id) ON DELETE CASCADE,
        actividad_id INTEGER NOT NULL REFERENCES banco_actividades(id) ON DELETE CASCADE,
        observacion TEXT NOT NULL CHECK (length(observacion) BETWEEN 1 AND 2000),
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_detalle_informe_id ON informe_actividades_detalles(informe_id);
      CREATE INDEX IF NOT EXISTS idx_detalle_actividad_id ON informe_actividades_detalles(actividad_id);

      -- 8. EVIDENCIAS FOTOGRAFICAS
      CREATE TABLE IF NOT EXISTS actividades_evidencias_fotos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        informe_actividad_id INTEGER NOT NULL REFERENCES informe_actividades_detalles(id) ON DELETE CASCADE,
        ruta_foto_dispositivo TEXT NOT NULL,
        ruta_cloudinary TEXT,
        is_synced INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_fotos_actividad_id ON actividades_evidencias_fotos(informe_actividad_id);

      -- 9. RESPUESTAS A PREGUNTAS DEL BANCO
      CREATE TABLE IF NOT EXISTS informe_preguntas_respuestas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        informe_id INTEGER NOT NULL REFERENCES informes_tecnicos(id) ON DELETE CASCADE,
        pregunta_id INTEGER NOT NULL REFERENCES banco_preguntas(id) ON DELETE CASCADE,
        respuesta_texto TEXT,
        respuesta_numerica REAL,
        respuesta_seleccion TEXT,
        evidencia_foto_path TEXT,
        is_cumple INTEGER,
        observacion TEXT CHECK (length(observacion) <= 1000),
        created_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE INDEX IF NOT EXISTS idx_respuestas_informe_id ON informe_preguntas_respuestas(informe_id);
      CREATE INDEX IF NOT EXISTS idx_respuestas_pregunta_id ON informe_preguntas_respuestas(pregunta_id);

      -- 10. DATOS DE EMPRESA (CONFIGURACION GLOBAL)
      CREATE TABLE IF NOT EXISTS datos_empresa_configuracion (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_global TEXT UNIQUE,
        razon_social TEXT NOT NULL CHECK (length(razon_social) BETWEEN 1 AND 300),
        ruc_empresa TEXT NOT NULL CHECK (length(ruc_empresa) BETWEEN 10 AND 13),
        direccion_fiscal TEXT NOT NULL CHECK (length(direccion_fiscal) BETWEEN 1 AND 500),
        telefono_principal TEXT CHECK (length(telefono_principal) <= 50),
        telefono_secundario TEXT CHECK (length(telefono_secundario) <= 50),
        email_corporativo TEXT CHECK (length(email_corporativo) <= 200),
        sitio_web TEXT CHECK (length(sitio_web) <= 300),
        logo_url TEXT,
        logo_local_path TEXT,
        representante_legal TEXT CHECK (length(representante_legal) <= 200),
        firma_autorizada_nombre TEXT CHECK (length(firma_autorizada_nombre) <= 200),
        firma_autorizada_cargo TEXT CHECK (length(firma_autorizada_cargo) <= 100),
        email_salida_reportes TEXT CHECK (length(email_salida_reportes) <= 200),
        firma_digital_path TEXT,
        is_synced INTEGER NOT NULL DEFAULT 0,
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      CREATE UNIQUE INDEX IF NOT EXISTS idx_empresa_unico ON datos_empresa_configuracion(id_global);

      -- 11. PREFERENCIAS DE SINCRONIZACION
      CREATE TABLE IF NOT EXISTS sync_preferences (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        device_id TEXT UNIQUE NOT NULL,
        sync_clientes INTEGER NOT NULL DEFAULT 1,
        sync_actividades INTEGER NOT NULL DEFAULT 1,
        sync_datos_empresa INTEGER NOT NULL DEFAULT 1,
        sync_banco_preguntas INTEGER NOT NULL DEFAULT 1,
        sync_informes_texto INTEGER NOT NULL DEFAULT 0,
        sync_informes_fotos INTEGER NOT NULL DEFAULT 0,
        intervalo_sync_minutos INTEGER NOT NULL DEFAULT 15,
        sync_solo_wifi INTEGER NOT NULL DEFAULT 0,
        ver_informes_equipo INTEGER NOT NULL DEFAULT 1,
        ultima_sync_completa TEXT,
        updated_at TEXT NOT NULL DEFAULT (datetime('now'))
      );

      -- 12. COLA DE SINCRONIZACION
      CREATE TABLE IF NOT EXISTS cola_sincronizacion (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        entidad TEXT NOT NULL,
        entidad_id TEXT NOT NULL,
        operacion TEXT NOT NULL CHECK (operacion IN ('create', 'update', 'delete')),
        payload_json TEXT NOT NULL,
        direccion_sync TEXT NOT NULL CHECK (direccion_sync IN ('upstream', 'downstream')),
        intentos INTEGER NOT NULL DEFAULT 0,
        max_intentos INTEGER NOT NULL DEFAULT 5,
        is_processed INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL DEFAULT (datetime('now')),
        last_attempt_at TEXT
      );

      CREATE INDEX IF NOT EXISTS idx_cola_is_processed ON cola_sincronizacion(is_processed);
      CREATE INDEX IF NOT EXISTS idx_cola_entidad ON cola_sincronizacion(entidad);
      CREATE INDEX IF NOT EXISTS idx_cola_direccion ON cola_sincronizacion(direccion_sync);
      CREATE INDEX IF NOT EXISTS idx_cola_created_at ON cola_sincronizacion(created_at);

      -- 13. INFORMES DEL EQUIPO (CACHE LOCAL)
      CREATE TABLE IF NOT EXISTS informes_equipo_cache (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        id_global_informe TEXT UNIQUE NOT NULL,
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
        downloaded_at TEXT NOT NULL DEFAULT (datetime('now')),
        created_at_turso TEXT NOT NULL
      );

      CREATE INDEX IF NOT EXISTS idx_equipo_tecnico_id ON informes_equipo_cache(tecnico_id_global);
      CREATE INDEX IF NOT EXISTS idx_equipo_tipo_informe ON informes_equipo_cache(tipo_informe);
      CREATE INDEX IF NOT EXISTS idx_equipo_fecha ON informes_equipo_cache(fecha_visita);

      -- Crear tabla de control de migraciones
      CREATE TABLE IF NOT EXISTS schema_migrations (
        version INTEGER PRIMARY KEY,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        executed_at TEXT NOT NULL DEFAULT (datetime('now')),
        checksum TEXT
      );

      -- Registrar esta migracion
      INSERT INTO schema_migrations (version, nombre, descripcion)
      VALUES (1, '001_initial_schema', 'Schema inicial - 13 tablas');
    ''';
  }
}

/// Modelo de una migracion
class Migration {
  final int version;
  final String nombre;
  final String descripcion;
  final String sql;

  const Migration({
    required this.version,
    required this.nombre,
    required this.descripcion,
    required this.sql,
  });
}

/// Resultado de la ejecucion de migraciones
class MigrationResult {
  final int executed;
  final List<String> errors;
  final int finalVersion;

  const MigrationResult({
    required this.executed,
    required this.errors,
    required this.finalVersion,
  });

  bool get hasErrors => errors.isNotEmpty;
  bool get success => errors.isEmpty;
}
