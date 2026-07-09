// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'informes_equipo_dao.dart';

// ignore_for_file: type=lint
mixin _$InformesEquipoDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $InformesEquipoCacheTable get informesEquipoCache =>
      attachedDatabase.informesEquipoCache;
  InformesEquipoDaoManager get managers => InformesEquipoDaoManager(this);
}

class InformesEquipoDaoManager {
  final _$InformesEquipoDaoMixin _db;
  InformesEquipoDaoManager(this._db);
  $$InformesEquipoCacheTableTableManager get informesEquipoCache =>
      $$InformesEquipoCacheTableTableManager(
        _db.attachedDatabase,
        _db.informesEquipoCache,
      );
}
