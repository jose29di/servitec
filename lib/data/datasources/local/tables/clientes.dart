import 'package:drift/drift.dart';

@DataClassName('Cliente')
class Clientes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get nombreCliente => text().withLength(min: 1, max: 200)();

  TextColumn get tipoDocumento => text()();
  TextColumn get numeroDocumento => text().withLength(min: 1, max: 20)();
  TextColumn get identificacionRuc => text().unique()();

  TextColumn get tipoCliente => text().withLength(min: 1, max: 50)();
  TextColumn get emailContacto => text().nullable()();
  TextColumn get telefonoContacto => text().nullable()();
  TextColumn get direccionFiscal => text().nullable()();

  BoolColumn get estadoSincronizacion => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
  TextColumn get updatedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
