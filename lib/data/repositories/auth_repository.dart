import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/hash_utils.dart';
import '../datasources/local/servitec_database.dart';
import '../../injection/dependency_injection.dart';
import '../../domain/entities/entities.dart';

class AuthRepository {
  final ServiTecDatabase _db;
  final FlutterSecureStorage _secureStorage;

  AuthRepository(this._db, this._secureStorage);

  Future<({UsuarioEntity? user, String? error})> register(
    String username,
    String nombre,
    String password,
  ) async {
    try {
      final existing = await _db.usuariosDao.getByUsername(username);
      if (existing != null) {
        return (user: null, error: 'El usuario ya existe');
      }
      final passwordHash = HashUtils.sha256(password);
      final companion = UsuariosTecnicosCompanion(
        username: Value(username),
        nombre: Value(nombre),
        rol: Value(AppConstants.rolTecnico),
        passwordHash: Value(passwordHash),
        syncInformesTexto: const Value(true),
        isSynced: const Value(false),
        isDeleted: const Value(false),
      );
      final id = await _db.usuariosDao.insertUsuario(companion);
      final usuario = await _db.usuariosDao.getById(id);
      if (usuario == null) {
        return (user: null, error: 'Error al crear el usuario');
      }
      await _secureStorage.write(key: AppConstants.keySessionUserId, value: usuario.id.toString());
      await _secureStorage.write(key: AppConstants.keySessionNombre, value: usuario.nombre);
      await _secureStorage.write(key: AppConstants.keySessionRol, value: usuario.rol);
      await _secureStorage.write(key: AppConstants.keyIsAuthenticated, value: 'true');
      return (user: _toEntity(usuario), error: null);
    } catch (e) {
      return (user: null, error: 'Error: $e');
    }
  }

  Future<bool> hasUsers() async {
    final count = await _db.usuariosDao.countAll();
    return count > 0;
  }

  Future<({UsuarioEntity? user, String? error})> login(
    String username,
    String password,
  ) async {
    try {
      final usuario = await _db.usuariosDao.getByUsername(username);
      if (usuario == null || usuario.isDeleted) {
        return (user: null, error: 'Usuario no encontrado');
      }
      final hash = HashUtils.sha256(password);
      if (hash != usuario.passwordHash) {
        return (user: null, error: 'Contrasena incorrecta');
      }
      await _secureStorage.write(key: AppConstants.keySessionUserId, value: usuario.id.toString());
      await _secureStorage.write(key: AppConstants.keySessionNombre, value: usuario.nombre);
      await _secureStorage.write(key: AppConstants.keySessionRol, value: usuario.rol);
      await _secureStorage.write(key: AppConstants.keyIsAuthenticated, value: 'true');
      return (user: _toEntity(usuario), error: null);
    } catch (e) {
      return (user: null, error: 'Error: $e');
    }
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: AppConstants.keySessionUserId);
    await _secureStorage.delete(key: AppConstants.keySessionNombre);
    await _secureStorage.delete(key: AppConstants.keySessionRol);
    await _secureStorage.write(key: AppConstants.keyIsAuthenticated, value: 'false');
  }

  Future<bool> isAuthenticated() async {
    final val = await _secureStorage.read(key: AppConstants.keyIsAuthenticated);
    return val == 'true';
  }

  Future<UsuarioEntity?> getCurrentUser() async {
    final idStr = await _secureStorage.read(key: AppConstants.keySessionUserId);
    if (idStr == null) return null;
    final id = int.tryParse(idStr);
    if (id == null) return null;
    final usuario = await _db.usuariosDao.getById(id);
    if (usuario == null) return null;
    return _toEntity(usuario);
  }

  Future<void> updatePerfil(UsuarioEntity user) async {
    if (user.id == null) return;
    final current = await _db.usuariosDao.getById(user.id!);
    if (current == null) return;
    await _db.usuariosDao.updateUsuario(current.copyWith(
      nombre: user.nombre,
      tituloProfesional: Value(user.tituloProfesional),
      cedula: Value(user.cedula),
      telefono: Value(user.telefono),
      email: Value(user.email),
      firmaPath: Value(user.firmaPath),
      updatedAt: DateTime.now().toIso8601String(),
    ));
    await _secureStorage.write(key: AppConstants.keySessionNombre, value: user.nombre);
  }

  UsuarioEntity _toEntity(UsuarioTecnico u) => UsuarioEntity(
        id: u.id,
        idGlobal: u.idGlobal,
        username: u.username,
        nombre: u.nombre,
        rol: u.rol,
        passwordHash: u.passwordHash,
        tituloProfesional: u.tituloProfesional,
        cedula: u.cedula,
        telefono: u.telefono,
        email: u.email,
        firmaPath: u.firmaPath,
        syncInformesTexto: u.syncInformesTexto,
        isSynced: u.isSynced,
        isDeleted: u.isDeleted,
      );
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final storage = ref.watch(secureStorageProvider);
  return AuthRepository(db, storage);
});