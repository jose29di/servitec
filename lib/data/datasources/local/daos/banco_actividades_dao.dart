import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/banco_actividades.dart';

part 'banco_actividades_dao.g.dart';

@DriftAccessor(tables: [BancoActividades])
class BancoActividadesDao extends DatabaseAccessor<ServiTecDatabase>
    with _$BancoActividadesDaoMixin {
  BancoActividadesDao(super.db);

  Future<List<BancoActividad>> getAll() =>
      (select(bancoActividades)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.descripcionActividad)]))
          .get();

  Future<List<BancoActividad>> getGlobales() =>
      (select(bancoActividades)
            ..where((t) => t.isGlobal.equals(true) & t.isDeleted.equals(false)))
          .get();

  Future<List<BancoActividad>> getLocales() =>
      (select(bancoActividades)
            ..where((t) => t.isGlobal.equals(false) & t.isDeleted.equals(false)))
          .get();

  Future<BancoActividad?> getById(int id) =>
      (select(bancoActividades)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<BancoActividad?> getByIdGlobal(String idGlobal) =>
      (select(bancoActividades)..where((t) => t.idGlobal.equals(idGlobal)))
          .getSingleOrNull();

  Future<List<BancoActividad>> search(String query) =>
      (select(bancoActividades)
            ..where((t) => t.isDeleted.equals(false) & t.descripcionActividad.like('%$query%'))
            ..orderBy([(t) => OrderingTerm(expression: t.descripcionActividad)]))
          .get();

  Future<int> insertActividad(BancoActividadesCompanion actividad) =>
      into(bancoActividades).insert(actividad);

  Future<bool> updateActividad(BancoActividad actividad) async {
    final rows = await (update(bancoActividades)..where((t) => t.id.equals(actividad.id)))
        .write(actividad.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(bancoActividades)..where((t) => t.id.equals(id)))
          .write(const BancoActividadesCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM banco_actividades').getSingle();
    return result.read<int>('c');
  }
}
