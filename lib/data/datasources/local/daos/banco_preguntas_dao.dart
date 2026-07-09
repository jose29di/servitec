import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/banco_preguntas.dart';

part 'banco_preguntas_dao.g.dart';

@DriftAccessor(tables: [BancoPreguntas])
class BancoPreguntasDao extends DatabaseAccessor<ServiTecDatabase>
    with _$BancoPreguntasDaoMixin {
  BancoPreguntasDao(super.db);

  Future<List<BancoPregunta>> getAll() =>
      (select(bancoPreguntas)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.ordenDisplay)]))
          .get();

  Future<List<BancoPregunta>> getByCategoria(String categoria) =>
      (select(bancoPreguntas)
            ..where((t) => t.categoria.equals(categoria) & t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.ordenDisplay)]))
          .get();

  Future<List<BancoPregunta>> getByTipoInforme(String tipoInforme) =>
      (select(bancoPreguntas)
            ..where((t) => t.aplicableTiposInforme.like('%$tipoInforme%') & t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.ordenDisplay)]))
          .get();

  Future<BancoPregunta?> getById(int id) =>
      (select(bancoPreguntas)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<BancoPregunta?> getByIdGlobal(String idGlobal) =>
      (select(bancoPreguntas)..where((t) => t.idGlobal.equals(idGlobal)))
          .getSingleOrNull();

  Future<int> insertPregunta(BancoPreguntasCompanion pregunta) =>
      into(bancoPreguntas).insert(pregunta);

  Future<bool> updatePregunta(BancoPregunta pregunta) async {
    final rows = await (update(bancoPreguntas)..where((t) => t.id.equals(pregunta.id)))
        .write(pregunta.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(bancoPreguntas)..where((t) => t.id.equals(id)))
          .write(const BancoPreguntasCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM banco_preguntas').getSingle();
    return result.read<int>('c');
  }
}
