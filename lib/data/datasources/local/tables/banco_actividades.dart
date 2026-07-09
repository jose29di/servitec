import 'package:drift/drift.dart';

@DataClassName('BancoActividad')
class BancoActividades extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get descripcionActividad => text().withLength(min: 1, max: 500)();
  BoolColumn get isGlobal => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
