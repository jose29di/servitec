import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/usuarios_tecnicos.dart';

part 'usuarios_dao.g.dart';

@DriftAccessor(tables: [UsuariosTecnicos])
class UsuariosDao extends DatabaseAccessor<ServiTecDatabase>
    with _$UsuariosDaoMixin {
  UsuariosDao(super.db);

  Future<List<UsuarioTecnico>> getAll() => select(usuariosTecnicos).get();

  Future<List<UsuarioTecnico>> getActive() =>
      (select(usuariosTecnicos)..where((t) => t.isDeleted.equals(false))).get();

  Future<UsuarioTecnico?> getById(int id) =>
      (select(usuariosTecnicos)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<UsuarioTecnico?> getByIdGlobal(String idGlobal) =>
      (select(usuariosTecnicos)..where((t) => t.idGlobal.equals(idGlobal)))
          .getSingleOrNull();

  Future<UsuarioTecnico?> getByNombre(String nombre) =>
      (select(usuariosTecnicos)..where((t) => t.nombre.equals(nombre)))
          .getSingleOrNull();

  Future<UsuarioTecnico?> getByUsername(String username) =>
      (select(usuariosTecnicos)..where((t) => t.username.equals(username)))
          .getSingleOrNull();

  Future<int> insertUsuario(UsuariosTecnicosCompanion usuario) =>
      into(usuariosTecnicos).insert(usuario);

  Future<bool> updateUsuario(UsuarioTecnico usuario) async {
    final rows = await (update(usuariosTecnicos)..where((t) => t.id.equals(usuario.id)))
        .write(usuario.toCompanion(true).copyWith(id: const Value.absent()));
    return rows > 0;
  }

  Future<int> softDelete(int id) =>
      (update(usuariosTecnicos)..where((t) => t.id.equals(id)))
          .write(const UsuariosTecnicosCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM usuarios_tecnicos').getSingle();
    return result.read<int>('c');
  }
}
