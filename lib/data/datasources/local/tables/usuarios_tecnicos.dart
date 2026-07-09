import 'package:drift/drift.dart';

@DataClassName('UsuarioTecnico')
class UsuariosTecnicos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get username => text().withLength(min: 1, max: 50)();
  TextColumn get nombre => text().withLength(min: 1, max: 200)();
  TextColumn get rol => text().withLength(min: 1, max: 50)();
  TextColumn get passwordHash => text().withLength(min: 64, max: 64)();
  TextColumn get tituloProfesional => text().nullable().withLength(max: 100)();
  TextColumn get cedula => text().nullable().withLength(max: 20)();
  TextColumn get telefono => text().nullable().withLength(max: 20)();
  TextColumn get email => text().nullable().withLength(max: 100)();
  TextColumn get firmaPath => text().nullable()();
  BoolColumn get syncInformesTexto => boolean().withDefault(const Constant(false))();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
  TextColumn get updatedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
