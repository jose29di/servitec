import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/constants/app_constants.dart';
import 'daos/banco_actividades_dao.dart';
import 'daos/banco_cargas_sfv_dao.dart';
import 'daos/banco_evidencias_sfv_dao.dart';
import 'daos/banco_inspeccion_sfv_dao.dart';
import 'daos/banco_preguntas_dao.dart';
import 'daos/clientes_dao.dart';
import 'daos/cola_sincronizacion_dao.dart';
import 'daos/empresa_config_dao.dart';
import 'daos/informes_dao.dart';
import 'daos/informes_equipo_dao.dart';
import 'daos/sucursales_dao.dart';
import 'daos/sync_preferences_dao.dart';
import 'daos/usuarios_dao.dart';
import 'tables/tables.dart';

part 'servitec_database.g.dart';

@DriftDatabase(
  tables: [
    UsuariosTecnicos,
    Clientes,
    SucursalesUbicaciones,
    BancoActividades,
    BancoPreguntas,
    BancoEvidenciasSfv,
    BancoCargasSfv,
    BancoInspeccionSfv,
    InformesTecnicos,
    InformeActividadesDetalles,
    ActividadesEvidenciasFotos,
    InformePreguntasRespuestas,
    DatosEmpresaConfiguracion,
    SyncPreferences,
    ColaSincronizacion,
    InformesEquipoCache,
  ],
  daos: [
    UsuariosDao,
    ClientesDao,
    SucursalesDao,
    BancoActividadesDao,
    BancoPreguntasDao,
    BancoEvidenciasSfvDao,
    BancoCargasSfvDao,
    BancoInspeccionSfvDao,
    InformesDao,
    EmpresaConfigDao,
    SyncPreferencesDao,
    ColaSincronizacionDao,
    InformesEquipoDao,
  ],
)
class ServiTecDatabase extends _$ServiTecDatabase {
  ServiTecDatabase() : super(_open());

  ServiTecDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 9;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedInitialData();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(informesTecnicos, informesTecnicos.atendidoPor);
          }
          if (from < 3) {
            await m.addColumn(informesTecnicos, informesTecnicos.tipoPlantilla);
            await m.createTable(bancoEvidenciasSfv);
            await m.createTable(bancoCargasSfv);
            await _seedSfvBancos();
          }
          if (from < 4) {
            await m.createTable(bancoInspeccionSfv);
            await _seedInspeccionBanco();
          }
          if (from < 5) {
            await m.addColumn(usuariosTecnicos, usuariosTecnicos.tituloProfesional);
            await m.addColumn(usuariosTecnicos, usuariosTecnicos.cedula);
            await m.addColumn(usuariosTecnicos, usuariosTecnicos.telefono);
            await m.addColumn(usuariosTecnicos, usuariosTecnicos.email);
            await m.addColumn(usuariosTecnicos, usuariosTecnicos.firmaPath);
          }
          if (from < 6) {
            await m.addColumn(usuariosTecnicos, usuariosTecnicos.username);
            await customStatement(
              'UPDATE usuarios_tecnicos SET username = nombre WHERE username IS NULL OR username = \'\'',
            );
          }
          if (from < 7) {
            await _addColumnSafe('ALTER TABLE datos_empresa_configuracion ADD COLUMN color_primario TEXT');
            await _addColumnSafe('ALTER TABLE datos_empresa_configuracion ADD COLUMN color_secundario TEXT');
            await _addColumnSafe('ALTER TABLE datos_empresa_configuracion ADD COLUMN footer_texto TEXT');
            await _addColumnSafe('ALTER TABLE datos_empresa_configuracion ADD COLUMN footer_imagen_path TEXT');
            await _addColumnSafe('ALTER TABLE datos_empresa_configuracion ADD COLUMN footer_activo INTEGER NOT NULL DEFAULT 1');
          }
          if (from < 8) {
            await _addColumnSafe('ALTER TABLE datos_empresa_configuracion ADD COLUMN texto_suave INTEGER NOT NULL DEFAULT 1');
          }
          if (from < 9) {
            await _addColumnSafe('ALTER TABLE datos_empresa_configuracion ADD COLUMN validar_documentos INTEGER NOT NULL DEFAULT 1');
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          await customStatement('PRAGMA journal_mode = WAL');
          await _seedDefaultCompany();
          await _seedDefaultClient();
          await _seedDefaultSucursales();
          await _seedInspeccionBanco();
        },
      );

  Future<void> _addColumnSafe(String sql) async {
    try {
      await customStatement(sql);
    } catch (_) {
      // Column already exists — ignore
    }
  }

  Future<void> _seedInitialData() async {
    final actCount = await customSelect('SELECT COUNT(*) AS c FROM banco_actividades').getSingle();
    if (actCount.read<int>('c') > 0) return;

    final actividades = [
      'Inspeccion visual del tablero principal',
      'Medicion de tension de alimentacion',
      'Medicion de corriente por fases',
      'Verificacion de protecciones principales',
      'Inspeccion de cableado de acometida',
      'Medicion de continuidad de tierra',
      'Verificacion de puesta a tierra',
      'Inspeccion de transformador de distribucion',
      'Medicion de resistencia de aislamiento',
      'Verificacion de interruptor diferencial',
      'Inspeccion de banco de condensadores',
      'Medicion de factor de potencia',
      'Inspeccion de sistema de pararrayos',
      'Verificacion de sistema de iluminacion',
      'Medicion de armonicos (THD)',
      'Inspeccion de tableros de distribucion',
      'Verificacion de rotulo de seguridad',
      'Inspeccion de canalizaciones electricas',
      'Medicion de impendancia de bucle',
      'Verificacion de secuencia de fases',
      'Inspeccion de generador de emergencia',
      'Medicion de consumo electrico',
      'Inspeccion de sistema de UPS',
      'Verificacion de sistema de tierras separadas',
      'Inspeccion de redes de comunicaciones',
      'Medicion de resistencia de malla',
      'Verificacion de diagrama unifilar',
      'Inspeccion de acumuladores/baterias',
      'Medicion de corriente de fuga',
      'Inspeccion de motores electricos',
      'Verificacion de sistema de bloqueo',
    ];

    for (final desc in actividades) {
      await customStatement(
        'INSERT INTO banco_actividades (descripcion_actividad, is_global, is_deleted, created_at) '
        'VALUES (?, 1, 0, datetime(\'now\'))',
        [desc],
      );
    }

    final preguntas = [
      ('Electrico', 'Tablero', 'El tablero principal cuenta con proteccion diferencial?', 'SiNo', null, null, null, null, 'RETIE Art. 5.2.1', true, 1, '["Residencial","Comercial","Industrial"]'),
      ('Electrico', 'Tablero', 'Los conductores estan correctamente identificados por fase?', 'SiNo', null, null, null, null, 'NEC 200-6', true, 2, '["Residencial","Comercial","Industrial"]'),
      ('Electrico', 'Cableado', 'El cableado de acometida esta en buen estado?', 'SiNo', null, null, null, null, 'NEC 310', true, 3, '["Residencial","Comercial","Industrial"]'),
      ('Electrico', 'Tierra', 'La resistencia de puesta a tierra es menor a 25 ohmios?', 'Numerico', null, 'Ohm', 0.0, 25.0, 'NEC 250-56', true, 4, '["Residencial","Comercial","Industrial"]'),
      ('Electrico', 'Tierra', 'Existe conexion equipotencial principal?', 'SiNo', null, null, null, null, 'NEC 250-92', true, 5, '["Residencial","Comercial","Industrial"]'),
      ('Electrico', 'Transformador', 'El transformador presenta niveles de ruido normales?', 'SiNo', null, null, null, null, 'IEEE C57.12.90', true, 6, '["Comercial","Industrial"]'),
      ('Electrico', 'Transformador', 'Cual es la potencia del transformador en kVA?', 'Numerico', null, 'kVA', 1.0, 5000.0, null, false, 7, '["Comercial","Industrial"]'),
      ('Electrico', 'Mediciones', 'Cual es la tension de fase L1-N?', 'Numerico', null, 'V', 90.0, 280.0, 'RETIE', true, 8, '["Residencial","Comercial","Industrial"]'),
      ('Electrico', 'Mediciones', 'Cual es la tension de fase L2-N?', 'Numerico', null, 'V', 90.0, 280.0, 'RETIE', true, 9, '["Residencial","Comercial","Industrial"]'),
      ('Electrico', 'Mediciones', 'Cual es la tension de fase L3-N?', 'Numerico', null, 'V', 90.0, 280.0, 'RETIE', true, 10, '["Comercial","Industrial"]'),
      ('Electrico', 'Mediciones', 'Cual es la corriente de la Fase 1?', 'Numerico', null, 'A', 0.0, 5000.0, null, false, 11, '["Comercial","Industrial"]'),
      ('Electrico', 'Mediciones', 'Cual es la corriente de la Fase 2?', 'Numerico', null, 'A', 0.0, 5000.0, null, false, 12, '["Comercial","Industrial"]'),
      ('Electrico', 'Mediciones', 'Cual es la corriente de la Fase 3?', 'Numerico', null, 'A', 0.0, 5000.0, null, false, 13, '["Comercial","Industrial"]'),
      ('Electrico', 'Calidad', 'El factor de potencia es mayor a 0.92?', 'Numerico', null, '', 0.0, 1.0, 'IEEE 519', true, 14, '["Comercial","Industrial"]'),
      ('Electrico', 'Calidad', 'La distorsion armonica (THD) es menor al 8%?', 'Numerico', null, '%', 0.0, 100.0, 'IEEE 519', true, 15, '["Comercial","Industrial"]'),
      ('Seguridad', 'Proteccion', 'Las protecciones tienen la capacidad correcta?', 'SiNo', null, null, null, null, 'NEC 240', true, 16, '["Residencial","Comercial","Industrial"]'),
      ('Seguridad', 'Proteccion', 'Existe proteccion contra sobrecargas?', 'SiNo', null, null, null, null, 'NEC 430', true, 17, '["Residencial","Comercial","Industrial"]'),
    ];

    for (final p in preguntas) {
      await customStatement(
        'INSERT INTO banco_preguntas (categoria, subcategoria, descripcion_pregunta, tipo_respuesta, '
        'opciones_seleccion, unidad_medida, valor_minimo, valor_maximo, norma_referencia, '
        'es_obligatoria, orden_display, aplicable_tipos_informe, is_global, is_deleted, created_at, updated_at) '
        'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1, 0, datetime(\'now\'), datetime(\'now\'))',
        [p.$1, p.$2, p.$3, p.$4, p.$5, p.$6, p.$7, p.$8, p.$9, p.$10 ? 1 : 0, p.$11, p.$12],
      );
    }

    await _seedSfvBancos();
    await _seedInspeccionBanco();
    await _seedDefaultCompany();
    await _seedDefaultClient();
    await _seedDefaultSucursales();
  }

  Future<void> _seedDefaultCompany() async {
    final count = await customSelect('SELECT COUNT(*) AS c FROM datos_empresa_configuracion').getSingle();
    if (count.read<int>('c') > 0) return;
    await customStatement(
      'INSERT INTO datos_empresa_configuracion '
      '(razon_social, ruc_empresa, direccion_fiscal, telefono_principal, '
      'email_corporativo, representante_legal, is_synced, updated_at) '
      'VALUES (?, ?, ?, ?, ?, ?, 0, datetime(\'now\'))',
      [
        'MI EMPRESA S.A.',
        '1792000123001',
        'Av. Principal #123',
        '0999999999',
        'info@miempresa.com',
        'Representante Legal',
      ],
    );
  }

  Future<void> _seedDefaultClient() async {
    final count = await customSelect('SELECT COUNT(*) AS c FROM clientes').getSingle();
    if (count.read<int>('c') > 0) return;
    await customStatement(
      'INSERT INTO clientes '
      '(nombre_cliente, tipo_documento, numero_documento, identificacion_ruc, '
      'tipo_cliente, email_contacto, telefono_contacto, direccion_fiscal, '
      'estado_sincronizacion, is_deleted, created_at, updated_at) '
      'VALUES (?, ?, ?, ?, ?, ?, ?, ?, 0, 0, datetime(\'now\'), datetime(\'now\'))',
      [
        'CLIENTE POR DEFECTO',
        'RUC',
        '1792000123001',
        'RUC:1792000123001',
        'Residencial',
        'cliente@email.com',
        '0999999999',
        'Direccion Principal',
      ],
    );
  }

  Future<void> _seedDefaultSucursales() async {
    final count = await customSelect('SELECT COUNT(*) AS c FROM sucursales_ubicaciones').getSingle();
    if (count.read<int>('c') > 0) return;

    final cliente = await customSelect(
      'SELECT id FROM clientes WHERE is_deleted = 0 ORDER BY id LIMIT 1',
    ).getSingleOrNull();
    if (cliente == null) return;
    final clienteId = cliente.read<int>('id');

    final sucursales = [
      ('Matriz - Direccion Principal', '0999999999'),
      ('Sucursal Norte', '0988888888'),
      ('Sucursal Sur', '0977777777'),
    ];

    for (final s in sucursales) {
      await customStatement(
        'INSERT INTO sucursales_ubicaciones '
        '(cliente_id, direccion, contacto_sitio, is_deleted, created_at, updated_at) '
        'VALUES (?, ?, ?, 0, datetime(\'now\'), datetime(\'now\'))',
        [clienteId, s.$1, s.$2],
      );
    }
  }

  Future<void> _seedSfvBancos() async {
    final evCount =
        await customSelect('SELECT COUNT(*) AS c FROM banco_evidencias_sfv').getSingle();
    if (evCount.read<int>('c') > 0) return;

    final evidencias = [
      ('TRANSFORMADOR', 'Transformador de distribucion', 1),
      ('MEDIDOR', 'Medidor electrico principal', 2),
      ('TABLERO PRINCIPAL', 'Tablero principal de distribucion', 3),
      ('TABLEROS SECUNDARIOS', 'Tableros secundarios', 4),
      ('GENERADOR', 'Generador de emergencia', 5),
      ('UBICACION DE EQUIPOS DEL SISTEMA Y CABLEADO DC', 'Ubicacion de equipos y cableado', 6),
      ('CUBIERTA', 'Cubierta / techo para instalacion de paneles', 7),
      ('MEDICION DE CARGAS', 'Mediciones de corriente de cargas', 8),
      ('PUNTO DE INYECCION', 'Punto de inyeccion al sistema electrico', 9),
      ('UBICACION DE INVERSOR', 'Ubicacion del inversor', 10),
      ('UBICACION DE BATERIAS', 'Ubicacion de las baterias', 11),
      ('UBICACION DE TABLERO DE RESPALDO', 'Tablero de respaldo para cargas', 12),
    ];

    for (final e in evidencias) {
      await customStatement(
        'INSERT INTO banco_evidencias_sfv (titulo, descripcion_default, orden_display, is_global, is_deleted, created_at) '
        'VALUES (?, ?, ?, 1, 0, datetime(\'now\'))',
        [e.$1, e.$2, e.$3],
      );
    }

    final cargas = [
      ('Refrigeradora', 5.0, 2.1),
      ('Iluminacion', null, null),
      ('A/A Master', 17.0, 10.0),
      ('A/A Dormitorio 1', 56.0, 7.5),
      ('A/A Dormitorio 2', 56.0, 7.0),
      ('A/A Dormitorio 3', 47.0, 4.1),
      ('A/A Sala Externa', 7.0, 6.0),
      ('Consumo Sala Externa', 7.0, 7.2),
      ('Bomba de agua', 43.0, 7.0),
      ('Lavadora', 15.0, 5.0),
      ('Secadora', 30.0, 12.0),
      ('Horno electrico', 40.0, 15.0),
      ('Microondas', 12.0, 6.0),
      ('Computadora / Router', null, 1.5),
      ('Television', null, 2.0),
    ];

    for (final c in cargas) {
      await customStatement(
        'INSERT INTO banco_cargas_sfv (nombre, pico_default, nominal_default, is_global, is_deleted, created_at) '
        'VALUES (?, ?, ?, 1, 0, datetime(\'now\'))',
        [c.$1, c.$2, c.$3],
      );
    }
  }

  Future<void> _seedInspeccionBanco() async {
    final count =
        await customSelect('SELECT COUNT(*) AS c FROM banco_inspeccion_sfv').getSingle();
    if (count.read<int>('c') > 0) return;

    final campos = <(String, String, String, String?)>[
      ('TIPO DE PROYECTO', 'tipo_proyecto', 'dropdown', '["RESIDENCIAL","COMERCIAL","INDUSTRIAL","RURAL"]'),
      ('TIPO DE ACOMETIDA ELECTRICA', 'tipo_acometida', 'dropdown', '["MONOFASICA","TRIFASICA"]'),
      ('TIPO DE CLIENTE', 'tipo_cliente', 'dropdown', '["REGULADO","NO REGULADO"]'),
      ('CAPACIDAD DEL TRANSFORMADOR', 'capacidad_transformador', 'text', null),
      ('CAPACIDAD DEL GENERADOR', 'capacidad_generador', 'text', null),
      ('VOLTAJE DE TRABAJO', 'voltaje_trabajo', 'text', null),
      ('VOLTAJE NEUTRO - TIERRA', 'voltaje_neutro_tierra', 'text', null),
      ('CONTINUIDAD NEUTRO / TIERRA', 'continuidad_neutro_tierra', 'dropdown', '["SI","NO"]'),
      ('PUNTO DE INYECCION', 'punto_ineccion', 'text', null),
      ('NO. DE TABLEROS DE DISTRIBUCION', 'no_tableros', 'text', null),
      ('SUPERFICIE PARA INST. DE PANELES', 'superficie_paneles', 'text', null),
      ('TIPO DE SUPERFICIE', 'tipo_superficie', 'text', null),
      ('ACCESO A LA CUBIERTA', 'acceso_cubierta', 'dropdown', '["SI","NO"]'),
      ('UBICACION DE INVERSOR', 'ubicacion_inversor', 'text', null),
      ('UBICACION DE BATERIAS', 'ubicacion_baterias', 'text', null),
      ('UBICACION DE TABLERO DE RESPALDO', 'ubicacion_tablero_respaldo', 'text', null),
      ('LONGITUD INVERSOR A PUNTO DE INYECCION', 'longitud_inversor_ineccion', 'text', null),
      ('LONGITUD PANELES A INVERSOR', 'longitud_paneles_inversor', 'text', null),
      ('LONGITUD TAB. DISTRIBUCION A TAB. RESPALDO', 'longitud_tablero_respaldo', 'text', null),
      ('LONGITUD INVERSOR A TAB. RESPALDO', 'longitud_inversor_respaldo', 'text', null),
      ('ACCESO A INTERNET', 'acceso_internet', 'dropdown', '["WIFI","ETHERNET","NO"]'),
      ('INTENSIDAD DE SENAL WIFI', 'intensidad_wifi', 'text', null),
      ('NIVEL DE POLUCION', 'nivel_polucion', 'dropdown', '["BAJO","MEDIO","ALTO"]'),
      ('POTENCIA NOMINAL DEL SISTEMA (kWp)', 'potencia_nominal_kwp', 'text', null),
      ('CANTIDAD DE PANELES SOLARES', 'cantidad_paneles', 'text', null),
      ('MARCA / MODELO DEL PANEL', 'marca_modelo_panel', 'text', null),
      ('POTENCIA UNITARIA DEL PANEL (W)', 'potencia_unitaria_panel', 'text', null),
      ('TIPO DE ESTRUCTURA DE MONTAJE', 'tipo_estructura_montaje', 'dropdown', '["COPLANAR","INCLINADA","SUELO","POSTE"]'),
      ('ORIENTACION DE PANELES', 'orientacion_paneles', 'dropdown', '["NORTE","SUR","ESTE","OESTE","NORESTE","NOROESTE","SURESTE","SUROESTE"]'),
      ('INCLINACION DE PANELES (grados)', 'inclinacion_paneles', 'text', null),
      ('MARCA / MODELO DEL INVERSOR', 'marca_modelo_inversor', 'text', null),
      ('POTENCIA NOMINAL DEL INVERSOR (kW)', 'potencia_inversor', 'text', null),
      ('NUMERO DE MPPT DEL INVERSOR', 'no_mppt_inversor', 'text', null),
      ('SECCION DE CABLE DC (mm2)', 'seccion_cable_dc', 'text', null),
      ('DISTANCIA ENTRE PANELES (m)', 'distancia_entre_paneles', 'text', null),
      ('FACTOR DE SOMBRA ESTIMADO', 'factor_sombra', 'dropdown', '["NINGUNO","BAJO","MEDIO","ALTO"]'),
      ('MATERIAL DE LA CUBIERTA / TECHO', 'material_techo', 'dropdown', '["HORMIGON","LOSA","TEJA","ZINC","FIBROCEMENTO","MADERA"]'),
      ('ESTADO DE LA CUBIERTA', 'estado_cubierta', 'dropdown', '["BUENO","REGULAR","MALO"]'),
      ('IMAGENES DEL SITIO', 'imagenes_sitio', 'text', null),
    ];

    for (var i = 0; i < campos.length; i++) {
      final c = campos[i];
      await customStatement(
        'INSERT INTO banco_inspeccion_sfv (etiqueta, clave, tipo_input, opciones, orden_display, is_global, is_deleted, created_at) '
        'VALUES (?, ?, ?, ?, ?, 1, 0, datetime(\'now\'))',
        [c.$1, c.$2, c.$3, c.$4, i + 1],
      );
    }
  }

  Future<void> clearAllData() async {
    await transaction(() async {
      for (final table in allTables) {
        await delete(table).go();
      }
    });
  }
}

LazyDatabase _open() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppConstants.localDbName));

    return NativeDatabase(
      file,
      setup: (db) {
        db.execute('PRAGMA foreign_keys = ON');
        db.execute('PRAGMA journal_mode = WAL');
        db.execute('PRAGMA busy_timeout = 5000');
      },
    );
  });
}
