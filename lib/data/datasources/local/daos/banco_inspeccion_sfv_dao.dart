import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/banco_inspeccion_sfv.dart';

part 'banco_inspeccion_sfv_dao.g.dart';

@DriftAccessor(tables: [BancoInspeccionSfv])
class BancoInspeccionSfvDao extends DatabaseAccessor<ServiTecDatabase>
    with _$BancoInspeccionSfvDaoMixin {
  BancoInspeccionSfvDao(super.db);

  Future<List<BancoInspeccionSfvData>> getAll() =>
      (select(bancoInspeccionSfv)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.ordenDisplay)]))
          .get();

  Future<BancoInspeccionSfvData?> getById(int id) =>
      (select(bancoInspeccionSfv)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertCampo(BancoInspeccionSfvCompanion c) =>
      into(bancoInspeccionSfv).insert(c);

  Future<bool> updateCampo(BancoInspeccionSfvData c) async {
    final rows = await (update(bancoInspeccionSfv)..where((t) => t.id.equals(c.id)))
        .write(c.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(bancoInspeccionSfv)..where((t) => t.id.equals(id)))
          .write(const BancoInspeccionSfvCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result =
        await customSelect('SELECT COUNT(*) AS c FROM banco_inspeccion_sfv').getSingle();
    return result.read<int>('c');
  }
}
