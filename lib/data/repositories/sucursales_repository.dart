import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/local/servitec_database.dart';
import '../../injection/dependency_injection.dart';
import '../../domain/entities/entities.dart';

class SucursalesRepository {
  final ServiTecDatabase _db;
  SucursalesRepository(this._db);

  Future<List<SucursalEntity>> getByCliente(int clienteId) async {
    final sucursales = await _db.sucursalesDao.getByCliente(clienteId);
    return sucursales.map(_toEntity).toList();
  }

  Future<SucursalEntity?> getById(int id) async {
    final s = await _db.sucursalesDao.getById(id);
    return s != null ? _toEntity(s) : null;
  }

  Future<int> create(SucursalEntity sucursal) async {
    return _db.sucursalesDao.insertSucursal(
      SucursalesUbicacionesCompanion.insert(
        clienteId: sucursal.clienteId,
        direccion: sucursal.direccion,
        contactoSitio: Value(sucursal.contactoSitio),
      ),
    );
  }

  Future<int> delete(int id) => _db.sucursalesDao.softDelete(id);

  SucursalEntity _toEntity(SucursalUbicacion s) => SucursalEntity(
        id: s.id,
        idGlobal: s.idGlobal,
        clienteId: s.clienteId,
        direccion: s.direccion,
        contactoSitio: s.contactoSitio,
        isDeleted: s.isDeleted,
      );
}

final sucursalesRepositoryProvider = Provider<SucursalesRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return SucursalesRepository(db);
});