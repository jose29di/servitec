import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/sync_preferences.dart';

part 'sync_preferences_dao.g.dart';

@DriftAccessor(tables: [SyncPreferences])
class SyncPreferencesDao extends DatabaseAccessor<ServiTecDatabase>
    with _$SyncPreferencesDaoMixin {
  SyncPreferencesDao(super.db);

  Future<SyncPreference?> getByDeviceId(String deviceId) =>
      (select(syncPreferences)..where((t) => t.deviceId.equals(deviceId)))
          .getSingleOrNull();

  Future<int> insertPreferences(SyncPreferencesCompanion prefs) =>
      into(syncPreferences).insert(prefs);

  Future<bool> updatePreferences(SyncPreference prefs) async {
    final rows = await (update(syncPreferences)..where((t) => t.id.equals(prefs.id)))
        .write(prefs.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> upsertByDeviceId(String deviceId, SyncPreferencesCompanion updates) =>
      (update(syncPreferences)..where((t) => t.deviceId.equals(deviceId)))
          .write(updates);
}
