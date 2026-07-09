import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/local/servitec_database.dart';
import '../../injection/dependency_injection.dart';
import '../../domain/entities/entities.dart';

class ClientesRepository {
  final ServiTecDatabase _db;
  ClientesRepository(this._db);

  Future<List<ClienteEntity>> getAll() async {
    final clientes = await _db.clientesDao.getAll();
    return clientes.map(_toEntity).toList();
  }

  Future<List<ClienteEntity>> search(String query) async {
    final clientes = await _db.clientesDao.search(query);
    return clientes.map(_toEntity).toList();
  }

  Future<ClienteEntity?> getById(int id) async {
    final c = await _db.clientesDao.getById(id);
    return c != null ? _toEntity(c) : null;
  }

  Future<ClienteEntity?> getByIdentificacion(String identificacionRuc) async {
    final c = await _db.clientesDao.getByIdentificacion(identificacionRuc);
    return c != null ? _toEntity(c) : null;
  }

  Future<int> create(ClienteEntity cliente) async {
    final companion = ClientesCompanion.insert(
      idGlobal: Value(cliente.idGlobal),
      nombreCliente: cliente.nombreCliente,
      tipoDocumento: cliente.tipoDocumento,
      numeroDocumento: cliente.numeroDocumento,
      identificacionRuc: cliente.identificacionRuc,
      tipoCliente: cliente.tipoCliente,
      emailContacto: Value(cliente.emailContacto),
      telefonoContacto: Value(cliente.telefonoContacto),
      direccionFiscal: Value(cliente.direccionFiscal),
    );
    return _db.clientesDao.insertCliente(companion);
  }

  Future<bool> update(ClienteEntity cliente) async {
    if (cliente.id == null) return false;
    final c = await _db.clientesDao.getById(cliente.id!);
    if (c == null) return false;
    return _db.clientesDao.updateCliente(c.copyWith(
      nombreCliente: cliente.nombreCliente,
      tipoDocumento: cliente.tipoDocumento,
      numeroDocumento: cliente.numeroDocumento,
      identificacionRuc: cliente.identificacionRuc,
      tipoCliente: cliente.tipoCliente,
      emailContacto: Value(cliente.emailContacto),
      telefonoContacto: Value(cliente.telefonoContacto),
      direccionFiscal: Value(cliente.direccionFiscal),
      updatedAt: DateTime.now().toIso8601String(),
    ));
  }

  Future<int> delete(int id) => _db.clientesDao.softDelete(id);

  ClienteEntity _toEntity(Cliente c) => ClienteEntity(
        id: c.id,
        idGlobal: c.idGlobal,
        nombreCliente: c.nombreCliente,
        tipoDocumento: c.tipoDocumento,
        numeroDocumento: c.numeroDocumento,
        identificacionRuc: c.identificacionRuc,
        tipoCliente: c.tipoCliente,
        emailContacto: c.emailContacto,
        telefonoContacto: c.telefonoContacto,
        direccionFiscal: c.direccionFiscal,
        estadoSincronizacion: c.estadoSincronizacion,
        isDeleted: c.isDeleted,
      );
}

final clientesRepositoryProvider = Provider<ClientesRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return ClientesRepository(db);
});