// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'informes_dao.dart';

// ignore_for_file: type=lint
mixin _$InformesDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $ClientesTable get clientes => attachedDatabase.clientes;
  $SucursalesUbicacionesTable get sucursalesUbicaciones =>
      attachedDatabase.sucursalesUbicaciones;
  $InformesTecnicosTable get informesTecnicos =>
      attachedDatabase.informesTecnicos;
  InformesDaoManager get managers => InformesDaoManager(this);
}

class InformesDaoManager {
  final _$InformesDaoMixin _db;
  InformesDaoManager(this._db);
  $$ClientesTableTableManager get clientes =>
      $$ClientesTableTableManager(_db.attachedDatabase, _db.clientes);
  $$SucursalesUbicacionesTableTableManager get sucursalesUbicaciones =>
      $$SucursalesUbicacionesTableTableManager(
        _db.attachedDatabase,
        _db.sucursalesUbicaciones,
      );
  $$InformesTecnicosTableTableManager get informesTecnicos =>
      $$InformesTecnicosTableTableManager(
        _db.attachedDatabase,
        _db.informesTecnicos,
      );
}
