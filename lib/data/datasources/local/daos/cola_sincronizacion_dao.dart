import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/cola_sincronizacion.dart';

part 'cola_sincronizacion_dao.g.dart';

@DriftAccessor(tables: [ColaSincronizacion])
class ColaSincronizacionDao extends DatabaseAccessor<ServiTecDatabase>
    with _$ColaSincronizacionDaoMixin {
  ColaSincronizacionDao(super.db);

  Future<List<ColaSincronizacionItem>> getPending() =>
      (select(colaSincronizacion)
            ..where((t) => t.isProcessed.equals(false))
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .get();

  Future<List<ColaSincronizacionItem>> getPendingByDireccion(String direccion) =>
      (select(colaSincronizacion)
            ..where((t) => t.isProcessed.equals(false) & t.direccionSync.equals(direccion))
            ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
          .get();

  Future<int> enqueue(ColaSincronizacionCompanion item) =>
      into(colaSincronizacion).insert(item);

  Future<int> markProcessed(int id) =>
      (update(colaSincronizacion)..where((t) => t.id.equals(id)))
          .write(const ColaSincronizacionCompanion(isProcessed: Value(true)));

  Future<int> incrementAttempt(int id) async {
    final current = await (select(colaSincronizacion)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (current == null) return 0;
    return (update(colaSincronizacion)..where((t) => t.id.equals(id))).write(
      ColaSincronizacionCompanion(
        intentos: Value(current.intentos + 1),
        lastAttemptAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  Future<int> deleteProcessed() =>
      (delete(colaSincronizacion)..where((t) => t.isProcessed.equals(true))).go();

  Future<int> countPending() async {
    final c = customSelect('SELECT COUNT(*) AS c FROM cola_sincronizacion WHERE is_processed = 0').getSingle();
    final result = await c;
    return result.read<int>('c');
  }
}
