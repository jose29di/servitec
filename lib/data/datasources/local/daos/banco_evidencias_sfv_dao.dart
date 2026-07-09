import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/banco_evidencias_sfv.dart';

part 'banco_evidencias_sfv_dao.g.dart';

@DriftAccessor(tables: [BancoEvidenciasSfv])
class BancoEvidenciasSfvDao extends DatabaseAccessor<ServiTecDatabase>
    with _$BancoEvidenciasSfvDaoMixin {
  BancoEvidenciasSfvDao(super.db);

  Future<List<BancoEvidenciaSfv>> getAll() =>
      (select(bancoEvidenciasSfv)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.ordenDisplay)]))
          .get();

  Future<BancoEvidenciaSfv?> getById(int id) =>
      (select(bancoEvidenciasSfv)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertEvidencia(BancoEvidenciasSfvCompanion e) =>
      into(bancoEvidenciasSfv).insert(e);

  Future<bool> updateEvidencia(BancoEvidenciaSfv e) async {
    final rows = await (update(bancoEvidenciasSfv)..where((t) => t.id.equals(e.id)))
        .write(e.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(bancoEvidenciasSfv)..where((t) => t.id.equals(id)))
          .write(const BancoEvidenciasSfvCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result =
        await customSelect('SELECT COUNT(*) AS c FROM banco_evidencias_sfv').getSingle();
    return result.read<int>('c');
  }
}
