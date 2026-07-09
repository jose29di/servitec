import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/local/servitec_database.dart';
import '../../injection/dependency_injection.dart';
import '../../domain/entities/entities.dart';

class ActividadesRepository {
  final ServiTecDatabase _db;
  ActividadesRepository(this._db);

  Future<List<ActividadEntity>> getAll() async {
    final actividades = await _db.bancoActividadesDao.getAll();
    return actividades.map(_toEntity).toList();
  }

  Future<int> create(ActividadEntity actividad) async {
    final companion = BancoActividadesCompanion.insert(
      descripcionActividad: actividad.descripcionActividad,
      isGlobal: Value(actividad.isGlobal),
    );
    return _db.bancoActividadesDao.insertActividad(companion);
  }

  Future<int> delete(int id) => _db.bancoActividadesDao.softDelete(id);

  ActividadEntity _toEntity(BancoActividad a) => ActividadEntity(
        id: a.id,
        idGlobal: a.idGlobal,
        descripcionActividad: a.descripcionActividad,
        isGlobal: a.isGlobal,
      );
}

final actividadesRepositoryProvider = Provider<ActividadesRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return ActividadesRepository(db);
});