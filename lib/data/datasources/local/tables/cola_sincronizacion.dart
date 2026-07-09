import 'package:drift/drift.dart';

@DataClassName('ColaSincronizacionItem')
class ColaSincronizacion extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get entidad => text()();
  TextColumn get entidadId => text()();
  TextColumn get operacion => text()();
  TextColumn get payloadJson => text()();
  TextColumn get direccionSync => text()();
  IntColumn get intentos => integer().withDefault(const Constant(0))();
  IntColumn get maxIntentos => integer().withDefault(const Constant(5))();
  BoolColumn get isProcessed => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
  TextColumn get lastAttemptAt => text().nullable()();
}
