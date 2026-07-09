// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_preferences_dao.dart';

// ignore_for_file: type=lint
mixin _$SyncPreferencesDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $SyncPreferencesTable get syncPreferences => attachedDatabase.syncPreferences;
  SyncPreferencesDaoManager get managers => SyncPreferencesDaoManager(this);
}

class SyncPreferencesDaoManager {
  final _$SyncPreferencesDaoMixin _db;
  SyncPreferencesDaoManager(this._db);
  $$SyncPreferencesTableTableManager get syncPreferences =>
      $$SyncPreferencesTableTableManager(
        _db.attachedDatabase,
        _db.syncPreferences,
      );
}
