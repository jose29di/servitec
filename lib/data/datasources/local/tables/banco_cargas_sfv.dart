import 'package:drift/drift.dart';

@DataClassName('BancoCargaSfv')
class BancoCargasSfv extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get nombre => text().withLength(min: 1, max: 200)();
  RealColumn get picoDefault => real().nullable()();
  RealColumn get nominalDefault => real().nullable()();
  BoolColumn get isGlobal => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
