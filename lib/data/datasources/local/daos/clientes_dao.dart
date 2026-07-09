import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/clientes.dart';

part 'clientes_dao.g.dart';

@DriftAccessor(tables: [Clientes])
class ClientesDao extends DatabaseAccessor<ServiTecDatabase>
    with _$ClientesDaoMixin {
  ClientesDao(super.db);

  Future<List<Cliente>> getAll() =>
      (select(clientes)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm(expression: t.nombreCliente)]))
          .get();

  Future<List<Cliente>> getByTipoCliente(String tipo) =>
      (select(clientes)
            ..where((t) => t.isDeleted.equals(false) & t.tipoCliente.equals(tipo))
            ..orderBy([(t) => OrderingTerm(expression: t.nombreCliente)]))
          .get();

  Future<Cliente?> getById(int id) =>
      (select(clientes)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<Cliente?> getByIdGlobal(String idGlobal) =>
      (select(clientes)..where((t) => t.idGlobal.equals(idGlobal)))
          .getSingleOrNull();

  Future<Cliente?> getByIdentificacion(String identificacionRuc) =>
      (select(clientes)..where((t) => t.identificacionRuc.equals(identificacionRuc)))
          .getSingleOrNull();

  Future<List<Cliente>> search(String query) =>
      (select(clientes)
            ..where((t) => t.isDeleted.equals(false) & t.nombreCliente.like('%$query%'))
            ..orderBy([(t) => OrderingTerm(expression: t.nombreCliente)]))
          .get();

  Future<int> insertCliente(ClientesCompanion cliente) =>
      into(clientes).insert(cliente);

  Future<bool> updateCliente(Cliente cliente) async {
    final rows = await (update(clientes)..where((t) => t.id.equals(cliente.id)))
        .write(cliente.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(clientes)..where((t) => t.id.equals(id)))
          .write(const ClientesCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM clientes').getSingle();
    return result.read<int>('c');
  }

  Future<List<Cliente>> getUnsynced() =>
      (select(clientes)..where((t) => t.estadoSincronizacion.equals(false))).get();
}
