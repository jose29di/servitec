import 'package:drift/drift.dart';

@DataClassName('BancoEvidenciaSfv')
class BancoEvidenciasSfv extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get titulo => text().withLength(min: 1, max: 200)();
  TextColumn get descripcionDefault => text().nullable().withLength(max: 500)();
  IntColumn get ordenDisplay => integer().withDefault(const Constant(0))();
  BoolColumn get isGlobal => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
