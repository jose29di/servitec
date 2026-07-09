import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/constants/app_constants.dart';
import '../../injection/dependency_injection.dart';
import '../../services/turso_service.dart';

class ConfigRepository {
  final FlutterSecureStorage _secureStorage;
  final TursoService _turso;

  ConfigRepository(this._secureStorage, this._turso);

  Future<bool> isConfigured() async => await _turso.isConfigured();

  Future<bool> saveConfig(String url, String token) async {
    await _turso.saveCredentials(url, token);
    final success = await testConnection();
    if (success) {
      await _secureStorage.write(key: AppConstants.keyIsConfigured, value: 'true');
    }
    return success;
  }

  Future<bool> testConnection() async {
    try {
      return await _turso.healthCheck();
    } catch (_) {
      return false;
    }
  }

  Future<void> clearConfig() async {
    await _turso.clearCredentials();
    await _secureStorage.write(key: AppConstants.keyIsConfigured, value: 'false');
  }
}

final configRepositoryProvider = Provider<ConfigRepository>((ref) {
  final storage = ref.watch(secureStorageProvider);
  final turso = ref.watch(tursoServiceProvider);
  return ConfigRepository(storage, turso);
});