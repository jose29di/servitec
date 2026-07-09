import 'package:drift/drift.dart';

import 'informe_actividades_detalles.dart';

@DataClassName('ActividadEvidenciaFoto')
class ActividadesEvidenciasFotos extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get informeActividadId => integer().references(InformeActividadesDetalles, #id, onDelete: KeyAction.cascade)();
  TextColumn get rutaFotoDispositivo => text()();
  TextColumn get rutaCloudinary => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
