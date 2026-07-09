// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banco_actividades_dao.dart';

// ignore_for_file: type=lint
mixin _$BancoActividadesDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $BancoActividadesTable get bancoActividades =>
      attachedDatabase.bancoActividades;
  BancoActividadesDaoManager get managers => BancoActividadesDaoManager(this);
}

class BancoActividadesDaoManager {
  final _$BancoActividadesDaoMixin _db;
  BancoActividadesDaoManager(this._db);
  $$BancoActividadesTableTableManager get bancoActividades =>
      $$BancoActividadesTableTableManager(
        _db.attachedDatabase,
        _db.bancoActividades,
      );
}
