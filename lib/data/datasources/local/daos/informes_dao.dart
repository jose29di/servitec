import 'package:drift/drift.dart';

import '../servitec_database.dart';
import '../tables/informes_tecnicos.dart';

part 'informes_dao.g.dart';

@DriftAccessor(tables: [InformesTecnicos])
class InformesDao extends DatabaseAccessor<ServiTecDatabase>
    with _$InformesDaoMixin {
  InformesDao(super.db);

  Future<List<InformeTecnico>> getAll() =>
      (select(informesTecnicos)
            ..where((t) => t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<List<InformeTecnico>> getByTecnico(String tecnicoIdGlobal) =>
      (select(informesTecnicos)
            ..where((t) => t.tecnicoIdGlobal.equals(tecnicoIdGlobal) & t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<List<InformeTecnico>> getByCliente(int clienteId) =>
      (select(informesTecnicos)
            ..where((t) => t.clienteId.equals(clienteId) & t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.fechaVisita)]))
          .get();

  Future<List<InformeTecnico>> getByTipo(String tipoInforme) =>
      (select(informesTecnicos)
            ..where((t) => t.tipoInforme.equals(tipoInforme) & t.isDeleted.equals(false))
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<InformeTecnico?> getById(int id) =>
      (select(informesTecnicos)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<InformeTecnico?> getByCodigo(String codigo) =>
      (select(informesTecnicos)..where((t) => t.codigoInforme.equals(codigo)))
          .getSingleOrNull();

  Future<int> insertInforme(InformesTecnicosCompanion informe) =>
      into(informesTecnicos).insert(informe);

  Future<bool> updateInforme(int id, InformesTecnicosCompanion companion) async {
    final rows = await (update(informesTecnicos)..where((t) => t.id.equals(id)))
        .write(companion);
    return rows > 0;
  }

  Future<int> incrementVersion(int id, String motivoRevision) async {
    final current = await (select(informesTecnicos)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (current == null) return 0;
    return (update(informesTecnicos)..where((t) => t.id.equals(id))).write(
      InformesTecnicosCompanion(
        version: Value(current.version + 1),
        motivoRevision: Value(motivoRevision),
        updatedAt: Value(DateTime.now().toIso8601String()),
      ),
    );
  }

  Future<int> softDelete(int id) =>
      (update(informesTecnicos)..where((t) => t.id.equals(id)))
          .write(const InformesTecnicosCompanion(isDeleted: Value(true)));

  Future<int> countAll() async {
    final result = await customSelect('SELECT COUNT(*) AS c FROM informes_tecnicos').getSingle();
    return result.read<int>('c');
  }

  Future<List<InformeTecnico>> getUnsynced() =>
      (select(informesTecnicos)
            ..where((t) => t.estadoSincronizacion.equals(false) & t.isDeleted.equals(false)))
          .get();
}
