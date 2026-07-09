import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/local/servitec_database.dart';
import '../../injection/dependency_injection.dart';
import '../../domain/entities/entities.dart';

class InformesRepository {
  final ServiTecDatabase _db;
  InformesRepository(this._db);

  Future<List<InformeEntity>> getAll() async {
    final informes = await _db.informesDao.getAll();
    return informes.map(_toEntity).toList();
  }

  Future<List<InformeEntity>> getByTecnico(String tecnicoIdGlobal) async {
    final informes = await _db.informesDao.getByTecnico(tecnicoIdGlobal);
    return informes.map(_toEntity).toList();
  }

  Future<InformeEntity?> getById(int id) async {
    final i = await _db.informesDao.getById(id);
    return i != null ? _toEntity(i) : null;
  }

  Future<int> create(InformeEntity informe) async {
    final companion = InformesTecnicosCompanion.insert(
      codigoInforme: informe.codigoInforme,
      tecnicoIdGlobal: informe.tecnicoIdGlobal,
      clienteId: informe.clienteId,
      sucursalId: informe.sucursalId,
      fechaVisita: informe.fechaVisita.toIso8601String(),
      fechaInforme: informe.fechaInforme.toIso8601String(),
      tipoInforme: informe.tipoInforme,
      datosEspecificosJson: Value(informe.datosEspecificosJson),
      version: Value(informe.version),
      atendidoPor: Value(informe.atendidoPor),
      tipoPlantilla: Value(informe.tipoPlantilla),
    );
    return _db.informesDao.insertInforme(companion);
  }

  Future<bool> update(InformeEntity informe) async {
    if (informe.id == null) return false;
    final i = await _db.informesDao.getById(informe.id!);
    if (i == null) return false;
    return _db.informesDao.updateInforme(
      informe.id!,
      InformesTecnicosCompanion(
        fechaVisita: Value(informe.fechaVisita.toIso8601String()),
        fechaInforme: Value(informe.fechaInforme.toIso8601String()),
        datosEspecificosJson: Value(informe.datosEspecificosJson),
        version: Value(informe.version),
        motivoRevision: Value(informe.motivoRevision),
        atendidoPor: Value(informe.atendidoPor),
        tipoPlantilla: Value(informe.tipoPlantilla),
        estadoSincronizacion: const Value(false),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  Future<int> incrementVersion(int id, String motivo) =>
      _db.informesDao.incrementVersion(id, motivo);

  Future<int> delete(int id) => _db.informesDao.softDelete(id);

  // ---- Actividades Detalle ----

  Future<int> insertActividadDetalle(int informeId, int actividadId, String observacion) =>
      _db.into(_db.informeActividadesDetalles).insert(
        InformeActividadesDetallesCompanion.insert(
          informeId: informeId,
          actividadId: actividadId,
          observacion: observacion,
        ),
      );

  Future<List<InformeActividadDetalle>> getActividadesByInforme(int informeId) =>
      (_db.select(_db.informeActividadesDetalles)
            ..where((t) => t.informeId.equals(informeId)))
          .get();

  Future<int> deleteActividadesByInforme(int informeId) =>
      (_db.delete(_db.informeActividadesDetalles)
            ..where((t) => t.informeId.equals(informeId)))
          .go();

  // ---- Preguntas Respuestas ----

  Future<int> insertPreguntaRespuesta(InformePreguntasRespuestasCompanion companion) =>
      _db.into(_db.informePreguntasRespuestas).insert(companion);

  Future<List<InformePreguntaRespuesta>> getRespuestasByInforme(int informeId) =>
      (_db.select(_db.informePreguntasRespuestas)
            ..where((t) => t.informeId.equals(informeId)))
          .get();

  Future<int> deleteRespuestasByInforme(int informeId) =>
      (_db.delete(_db.informePreguntasRespuestas)
            ..where((t) => t.informeId.equals(informeId)))
          .go();

  // ---- Banco Actividades (readonly for forms) ----

  Future<List<BancoActividad>> getBancoActividades() => _db.bancoActividadesDao.getAll();

  Future<List<BancoActividad>> searchBancoActividades(String query) =>
      _db.bancoActividadesDao.search(query);

  // ---- Banco Preguntas (readonly for forms) ----

  Future<List<BancoPregunta>> getPreguntasByTipo(String tipoInforme) =>
      _db.bancoPreguntasDao.getByTipoInforme(tipoInforme);

  // ---- Entity mapping ----

  InformeEntity _toEntity(InformeTecnico i) => InformeEntity(
        id: i.id,
        codigoInforme: i.codigoInforme,
        tecnicoIdGlobal: i.tecnicoIdGlobal,
        clienteId: i.clienteId,
        sucursalId: i.sucursalId,
        fechaVisita: DateTime.parse(i.fechaVisita),
        fechaInforme: DateTime.parse(i.fechaInforme),
        tipoInforme: i.tipoInforme,
        tipoPlantilla: i.tipoPlantilla,
        datosEspecificosJson: i.datosEspecificosJson,
        pdfRutaLocal: i.pdfRutaLocal,
        version: i.version,
        motivoRevision: i.motivoRevision,
        atendidoPor: i.atendidoPor,
        estadoSincronizacion: i.estadoSincronizacion,
        isDeleted: i.isDeleted,
      );

  // ---- Banco Evidencias SFV ----

  Future<List<BancoEvidenciaSfv>> getBancoEvidenciasSfv() =>
      _db.bancoEvidenciasSfvDao.getAll();

  Future<int> createEvidenciaSfv(String titulo, String? descripcionDefault) =>
      _db.bancoEvidenciasSfvDao.insertEvidencia(
        BancoEvidenciasSfvCompanion.insert(
          titulo: titulo,
          descripcionDefault: Value(descripcionDefault),
        ),
      );

  Future<bool> updateEvidenciaSfv(BancoEvidenciaSfv e) =>
      _db.bancoEvidenciasSfvDao.updateEvidencia(e);

  Future<bool> deleteEvidenciaSfv(int id) async {
    if (await _isEvidenciaInUse(id)) return false;
    await _db.bancoEvidenciasSfvDao.softDelete(id);
    return true;
  }

  Future<bool> _isEvidenciaInUse(int evidenciaId) async {
    final evidencia = await _db.bancoEvidenciasSfvDao.getById(evidenciaId);
    if (evidencia == null) return false;
    final informes = await _db.informesDao.getAll();
    for (final i in informes) {
      if (i.tipoPlantilla != 'InspeccionSFV') continue;
      try {
        final map = jsonDecode(i.datosEspecificosJson) as Map<String, dynamic>;
        final evidencias = map['evidencias_fotograficas'] as List<dynamic>?;
        if (evidencias != null) {
          for (final e in evidencias) {
            final m = e as Map<String, dynamic>;
            if (m['titulo']?.toString() == evidencia.titulo) return true;
          }
        }
      } catch (_) {}
    }
    return false;
  }

  // ---- Banco Cargas SFV ----

  Future<List<BancoCargaSfv>> getBancoCargasSfv() =>
      _db.bancoCargasSfvDao.getAll();

  Future<int> createCargaSfv(String nombre, double? pico, double? nominal) =>
      _db.bancoCargasSfvDao.insertCarga(
        BancoCargasSfvCompanion.insert(
          nombre: nombre,
          picoDefault: Value(pico),
          nominalDefault: Value(nominal),
        ),
      );

  Future<bool> updateCargaSfv(BancoCargaSfv c) =>
      _db.bancoCargasSfvDao.updateCarga(c);

  Future<bool> deleteCargaSfv(int id) async {
    if (await _isCargaInUse(id)) return false;
    await _db.bancoCargasSfvDao.softDelete(id);
    return true;
  }

  Future<bool> _isCargaInUse(int cargaId) async {
    final carga = await _db.bancoCargasSfvDao.getById(cargaId);
    if (carga == null) return false;
    final informes = await _db.informesDao.getAll();
    for (final i in informes) {
      if (i.tipoPlantilla != 'InspeccionSFV') continue;
      try {
        final map = jsonDecode(i.datosEspecificosJson) as Map<String, dynamic>;
        final cargas = map['cargas_respaldar'] as List<dynamic>?;
        if (cargas != null) {
          for (final c in cargas) {
            final m = c as Map<String, dynamic>;
            if (m['equipo']?.toString() == carga.nombre) return true;
          }
        }
      } catch (_) {}
    }
    return false;
  }

  // ---- Banco Inspeccion SFV ----

  Future<List<BancoInspeccionSfvData>> getBancoInspeccionSfv() =>
      _db.bancoInspeccionSfvDao.getAll();

  Future<int> createCampoInspeccion(String etiqueta, String clave,
          String tipoInput, String? opciones, int orden) =>
      _db.bancoInspeccionSfvDao.insertCampo(
        BancoInspeccionSfvCompanion.insert(
          etiqueta: etiqueta,
          clave: clave,
          tipoInput: Value(tipoInput),
          opciones: Value(opciones),
          ordenDisplay: Value(orden),
        ),
      );

  Future<bool> updateCampoInspeccion(BancoInspeccionSfvData c) =>
      _db.bancoInspeccionSfvDao.updateCampo(c);

  Future<bool> deleteCampoInspeccion(int id) async {
    if (await _isCampoInUse(id)) return false;
    await _db.bancoInspeccionSfvDao.softDelete(id);
    return true;
  }

  Future<bool> _isCampoInUse(int campoId) async {
    final campo = await _db.bancoInspeccionSfvDao.getById(campoId);
    if (campo == null) return false;
    final informes = await _db.informesDao.getAll();
    for (final i in informes) {
      if (i.tipoPlantilla != 'InspeccionSFV') continue;
      try {
        final map = jsonDecode(i.datosEspecificosJson) as Map<String, dynamic>;
        final inspeccion = map['inspeccion_tecnica'] as Map<String, dynamic>?;
        if (inspeccion != null && inspeccion.containsKey(campo.clave)) {
          return true;
        }
      } catch (_) {}
    }
    return false;
  }
}

final informesRepositoryProvider = Provider<InformesRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return InformesRepository(db);
});