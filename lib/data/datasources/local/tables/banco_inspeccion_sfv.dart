import 'package:drift/drift.dart';

@DataClassName('BancoInspeccionSfvData')
class BancoInspeccionSfv extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get etiqueta => text().withLength(min: 1, max: 200)();
  TextColumn get clave => text().withLength(min: 1, max: 100)();
  TextColumn get tipoInput => text().withDefault(const Constant('text'))();
  TextColumn get opciones => text().nullable()();
  IntColumn get ordenDisplay => integer().withDefault(const Constant(0))();
  BoolColumn get isGlobal => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
