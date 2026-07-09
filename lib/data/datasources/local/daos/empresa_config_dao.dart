import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/datos_empresa_configuracion.dart';

part 'empresa_config_dao.g.dart';

@DriftAccessor(tables: [DatosEmpresaConfiguracion])
class EmpresaConfigDao extends DatabaseAccessor<ServiTecDatabase>
    with _$EmpresaConfigDaoMixin {
  EmpresaConfigDao(super.db);

  Future<DatoEmpresaConfiguracion?> getConfig() =>
      select(datosEmpresaConfiguracion).getSingleOrNull();

  Future<int> insertConfig(DatosEmpresaConfiguracionCompanion config) =>
      into(datosEmpresaConfiguracion).insert(config);

  Future<bool> updateConfig(DatoEmpresaConfiguracion config) async {
    final rows = await (update(datosEmpresaConfiguracion)..where((t) => t.id.equals(config.id)))
        .write(config.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> countAll() async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM datos_empresa_configuracion').getSingle();
    return result.read<int>('c');
  }
}
