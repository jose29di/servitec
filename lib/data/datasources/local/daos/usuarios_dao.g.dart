// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuarios_dao.dart';

// ignore_for_file: type=lint
mixin _$UsuariosDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $UsuariosTecnicosTable get usuariosTecnicos =>
      attachedDatabase.usuariosTecnicos;
  UsuariosDaoManager get managers => UsuariosDaoManager(this);
}

class UsuariosDaoManager {
  final _$UsuariosDaoMixin _db;
  UsuariosDaoManager(this._db);
  $$UsuariosTecnicosTableTableManager get usuariosTecnicos =>
      $$UsuariosTecnicosTableTableManager(
        _db.attachedDatabase,
        _db.usuariosTecnicos,
      );
}
