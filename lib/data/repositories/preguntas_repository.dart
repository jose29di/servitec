import 'package:drift/drift.dart' show Value, Variable;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/local/servitec_database.dart';
import '../../injection/dependency_injection.dart';
import '../../domain/entities/entities.dart';

class PreguntasRepository {
  final ServiTecDatabase _db;
  PreguntasRepository(this._db);

  Future<List<PreguntaEntity>> getAll() async {
    final preguntas = await _db.bancoPreguntasDao.getAll();
    return preguntas.map(_toEntity).toList();
  }

  Future<List<PreguntaEntity>> getByTipoInforme(String tipo) async {
    final preguntas = await _db.bancoPreguntasDao.getByTipoInforme(tipo);
    return preguntas.map(_toEntity).toList();
  }

  Future<PreguntaEntity?> getById(int id) async {
    final p = await _db.bancoPreguntasDao.getById(id);
    return p != null ? _toEntity(p) : null;
  }

  Future<int> create(PreguntaEntity pregunta) async {
    final companion = BancoPreguntasCompanion.insert(
      categoria: pregunta.categoria,
      subcategoria: Value(pregunta.subcategoria),
      descripcionPregunta: pregunta.descripcionPregunta,
      tipoRespuesta: pregunta.tipoRespuesta,
      opcionesSeleccion: Value(pregunta.opcionesSeleccion),
      unidadMedida: Value(pregunta.unidadMedida),
      valorMinimo: Value(pregunta.valorMinimo),
      valorMaximo: Value(pregunta.valorMaximo),
      normaReferencia: Value(pregunta.normaReferencia),
      esObligatoria: Value(pregunta.esObligatoria),
      ordenDisplay: Value(pregunta.ordenDisplay),
      aplicableTiposInforme: Value(pregunta.aplicableTiposInforme),
    );
    return _db.bancoPreguntasDao.insertPregunta(companion);
  }

  Future<bool> update(PreguntaEntity pregunta) async {
    if (pregunta.id == null) return false;
    final p = await _db.bancoPreguntasDao.getById(pregunta.id!);
    if (p == null) return false;
    return _db.bancoPreguntasDao.updatePregunta(p.copyWith(
      categoria: pregunta.categoria,
      subcategoria: Value(pregunta.subcategoria),
      descripcionPregunta: pregunta.descripcionPregunta,
      tipoRespuesta: pregunta.tipoRespuesta,
      opcionesSeleccion: Value(pregunta.opcionesSeleccion),
      unidadMedida: Value(pregunta.unidadMedida),
      valorMinimo: Value(pregunta.valorMinimo),
      valorMaximo: Value(pregunta.valorMaximo),
      normaReferencia: Value(pregunta.normaReferencia),
      esObligatoria: pregunta.esObligatoria,
      ordenDisplay: pregunta.ordenDisplay,
      aplicableTiposInforme: pregunta.aplicableTiposInforme,
      updatedAt: DateTime.now().toIso8601String(),
    ));
  }

  Future<bool> isReferencedInInformes(int preguntaId) async {
    final result = await _db.customSelect(
      'SELECT COUNT(*) AS c FROM informe_preguntas_respuestas WHERE pregunta_id = ?',
      variables: [Variable(preguntaId)],
    ).getSingle();
    return result.read<int>('c') > 0;
  }

  Future<int> delete(int id) => _db.bancoPreguntasDao.softDelete(id);

  PreguntaEntity _toEntity(BancoPregunta p) => PreguntaEntity(
        id: p.id,
        idGlobal: p.idGlobal,
        categoria: p.categoria,
        subcategoria: p.subcategoria,
        descripcionPregunta: p.descripcionPregunta,
        tipoRespuesta: p.tipoRespuesta,
        opcionesSeleccion: p.opcionesSeleccion,
        unidadMedida: p.unidadMedida,
        valorMinimo: p.valorMinimo,
        valorMaximo: p.valorMaximo,
        normaReferencia: p.normaReferencia,
        esObligatoria: p.esObligatoria,
        ordenDisplay: p.ordenDisplay,
        aplicableTiposInforme: p.aplicableTiposInforme,
        isGlobal: p.isGlobal,
      );
}

final preguntasRepositoryProvider = Provider<PreguntasRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return PreguntasRepository(db);
});