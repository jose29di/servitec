// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sucursales_dao.dart';

// ignore_for_file: type=lint
mixin _$SucursalesDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $ClientesTable get clientes => attachedDatabase.clientes;
  $SucursalesUbicacionesTable get sucursalesUbicaciones =>
      attachedDatabase.sucursalesUbicaciones;
  SucursalesDaoManager get managers => SucursalesDaoManager(this);
}

class SucursalesDaoManager {
  final _$SucursalesDaoMixin _db;
  SucursalesDaoManager(this._db);
  $$ClientesTableTableManager get clientes =>
      $$ClientesTableTableManager(_db.attachedDatabase, _db.clientes);
  $$SucursalesUbicacionesTableTableManager get sucursalesUbicaciones =>
      $$SucursalesUbicacionesTableTableManager(
        _db.attachedDatabase,
        _db.sucursalesUbicaciones,
      );
}
