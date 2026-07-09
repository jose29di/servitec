import 'package:drift/drift.dart';

import 'clientes.dart';

@DataClassName('SucursalUbicacion')
class SucursalesUbicaciones extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  IntColumn get clienteId => integer().references(Clientes, #id, onDelete: KeyAction.cascade)();
  TextColumn get direccion => text().withLength(min: 1, max: 500)();
  TextColumn get contactoSitio => text().nullable().withLength(max: 200)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
  TextColumn get updatedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
