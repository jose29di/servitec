import 'package:drift/drift.dart';

import 'banco_actividades.dart';
import 'informes_tecnicos.dart';

@DataClassName('InformeActividadDetalle')
class InformeActividadesDetalles extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get informeId => integer().references(InformesTecnicos, #id, onDelete: KeyAction.cascade)();
  IntColumn get actividadId => integer().references(BancoActividades, #id, onDelete: KeyAction.cascade)();
  TextColumn get observacion => text().withLength(min: 1, max: 2000)();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
