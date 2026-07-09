import 'package:drift/drift.dart';

@DataClassName('SyncPreference')
class SyncPreferences extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get deviceId => text().unique()();
  BoolColumn get syncClientes => boolean().withDefault(const Constant(true))();
  BoolColumn get syncActividades => boolean().withDefault(const Constant(true))();
  BoolColumn get syncDatosEmpresa => boolean().withDefault(const Constant(true))();
  BoolColumn get syncBancoPreguntas => boolean().withDefault(const Constant(true))();
  BoolColumn get syncInformesTexto => boolean().withDefault(const Constant(false))();
  BoolColumn get syncInformesFotos => boolean().withDefault(const Constant(false))();
  IntColumn get intervaloSyncMinutos => integer().withDefault(const Constant(15))();
  BoolColumn get syncSoloWifi => boolean().withDefault(const Constant(false))();
  BoolColumn get verInformesEquipo => boolean().withDefault(const Constant(true))();
  TextColumn get ultimaSyncCompleta => text().nullable()();
  TextColumn get updatedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
