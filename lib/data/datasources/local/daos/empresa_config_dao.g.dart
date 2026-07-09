// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'empresa_config_dao.dart';

// ignore_for_file: type=lint
mixin _$EmpresaConfigDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $DatosEmpresaConfiguracionTable get datosEmpresaConfiguracion =>
      attachedDatabase.datosEmpresaConfiguracion;
  EmpresaConfigDaoManager get managers => EmpresaConfigDaoManager(this);
}

class EmpresaConfigDaoManager {
  final _$EmpresaConfigDaoMixin _db;
  EmpresaConfigDaoManager(this._db);
  $$DatosEmpresaConfiguracionTableTableManager get datosEmpresaConfiguracion =>
      $$DatosEmpresaConfiguracionTableTableManager(
        _db.attachedDatabase,
        _db.datosEmpresaConfiguracion,
      );
}
