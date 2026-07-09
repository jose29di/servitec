import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'package:dio/dio.dart';

import '../data/datasources/local/servitec_database.dart';
import '../services/sync_service.dart';
import '../services/turso_service.dart';
import '../services/email_service.dart';

/// Provider de la base de datos local Drift.
final databaseProvider = Provider<ServiTecDatabase>((ref) {
  final db = ServiTecDatabase();
  ref.onDispose(() => db.close());
  return db;
});

/// Provider de FlutterSecureStorage.
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

/// Provider de TursoService.
final tursoServiceProvider = Provider<TursoService>((ref) {
  final secureStorage = ref.watch(secureStorageProvider);
  return TursoService(secureStorage: secureStorage);
});

/// Provider del estado de configuracion inicial.
final isConfiguredProvider = FutureProvider<bool>((ref) async {
  final turso = ref.watch(tursoServiceProvider);
  return await turso.isConfigured();
});

/// Provider del servicio de sincronizacion.
final syncServiceProvider = Provider<SyncService>((ref) {
  final db = ref.watch(databaseProvider);
  final turso = ref.watch(tursoServiceProvider);
  final storage = ref.watch(secureStorageProvider);
  return SyncService(db, turso, storage);
});

/// Provider del servicio de email.
final emailServiceProvider = Provider<EmailService>((ref) {
  final dio = Dio();
  final storage = ref.watch(secureStorageProvider);
  return EmailService(dio, storage);
});

/// Provider del contador de items pendientes de sincronizacion.
final pendingSyncCountProvider = FutureProvider<int>((ref) async {
  final db = ref.watch(databaseProvider);
  return db.colaSincronizacionDao.countPending();
});
