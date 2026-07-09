import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/sucursales.dart';

part 'sucursales_dao.g.dart';

@DriftAccessor(tables: [SucursalesUbicaciones])
class SucursalesDao extends DatabaseAccessor<ServiTecDatabase>
    with _$SucursalesDaoMixin {
  SucursalesDao(super.db);

  Future<List<SucursalUbicacion>> getByCliente(int clienteId) =>
      (select(sucursalesUbicaciones)
            ..where((t) => t.clienteId.equals(clienteId) & t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.direccion)]))
          .get();

  Future<SucursalUbicacion?> getById(int id) =>
      (select(sucursalesUbicaciones)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertSucursal(SucursalesUbicacionesCompanion sucursal) =>
      into(sucursalesUbicaciones).insert(sucursal);

  Future<bool> updateSucursal(SucursalUbicacion sucursal) async {
    final rows = await (update(sucursalesUbicaciones)..where((t) => t.id.equals(sucursal.id)))
        .write(sucursal.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(sucursalesUbicaciones)..where((t) => t.id.equals(id)))
          .write(const SucursalesUbicacionesCompanion(isDeleted: Value(true)));

  Future<int> countByCliente(int clienteId) async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM sucursales_ubicaciones WHERE cliente_id = $clienteId').getSingle();
    
    return result.read<int>('c');
  }
}
