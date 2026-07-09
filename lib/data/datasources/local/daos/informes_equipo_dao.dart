import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/informes_equipo_cache.dart';

part 'informes_equipo_dao.g.dart';

@DriftAccessor(tables: [InformesEquipoCache])
class InformesEquipoDao extends DatabaseAccessor<ServiTecDatabase>
    with _$InformesEquipoDaoMixin {
  InformesEquipoDao(super.db);

  Future<List<InformeEquipoCache>> getAll() =>
      (select(informesEquipoCache)
            ..orderBy([(t) => OrderingTerm.desc(t.downloadedAt)]))
          .get();

  Future<List<InformeEquipoCache>> getByTecnico(String tecnicoIdGlobal) =>
      (select(informesEquipoCache)
            ..where((t) => t.tecnicoIdGlobal.equals(tecnicoIdGlobal))
            ..orderBy([(t) => OrderingTerm.desc(t.fechaVisita)]))
          .get();

  Future<List<InformeEquipoCache>> getUnread() =>
      (select(informesEquipoCache)
            ..where((t) => t.isLeido.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.downloadedAt)]))
          .get();

  Future<InformeEquipoCache?> getByIdGlobal(String idGlobal) =>
      (select(informesEquipoCache)..where((t) => t.idGlobalInforme.equals(idGlobal)))
          .getSingleOrNull();

  Future<int> insertCache(InformesEquipoCacheCompanion item) =>
      into(informesEquipoCache).insert(item);

  Future<int> markAsRead(String idGlobal) =>
      (update(informesEquipoCache)..where((t) => t.idGlobalInforme.equals(idGlobal)))
          .write(const InformesEquipoCacheCompanion(isLeido: Value(true)));

  Future<int> deleteByIdGlobal(String idGlobal) =>
      (delete(informesEquipoCache)..where((t) => t.idGlobalInforme.equals(idGlobal))).go();

  Future<int> countAll() async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM informes_equipo_cache').getSingle();
    return result.read<int>('c');
  }
}
