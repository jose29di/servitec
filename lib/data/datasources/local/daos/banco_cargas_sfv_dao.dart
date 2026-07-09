import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/banco_cargas_sfv.dart';

part 'banco_cargas_sfv_dao.g.dart';

@DriftAccessor(tables: [BancoCargasSfv])
class BancoCargasSfvDao extends DatabaseAccessor<ServiTecDatabase>
    with _$BancoCargasSfvDaoMixin {
  BancoCargasSfvDao(super.db);

  Future<List<BancoCargaSfv>> getAll() =>
      (select(bancoCargasSfv)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.nombre)]))
          .get();

  Future<BancoCargaSfv?> getById(int id) =>
      (select(bancoCargasSfv)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertCarga(BancoCargasSfvCompanion c) =>
      into(bancoCargasSfv).insert(c);

  Future<bool> updateCarga(BancoCargaSfv c) async {
    final rows = await (update(bancoCargasSfv)..where((t) => t.id.equals(c.id)))
        .write(c.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(bancoCargasSfv)..where((t) => t.id.equals(id)))
          .write(const BancoCargasSfvCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result =
        await customSelect('SELECT COUNT(*) AS c FROM banco_cargas_sfv').getSingle();
    return result.read<int>('c');
  }
}
