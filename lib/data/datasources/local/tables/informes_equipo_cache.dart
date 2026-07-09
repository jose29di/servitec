import 'package:drift/drift.dart';

@DataClassName('InformeEquipoCache')
class InformesEquipoCache extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobalInforme => text().unique()();
  TextColumn get codigoInforme => text()();
  TextColumn get tecnicoIdGlobal => text()();
  TextColumn get tecnicoNombre => text()();
  TextColumn get clienteNombre => text()();
  TextColumn get clienteRuc => text()();
  TextColumn get sucursalDireccion => text()();
  TextColumn get fechaVisita => text()();
  TextColumn get fechaInforme => text()();
  TextColumn get tipoInforme => text()();
  TextColumn get datosEspecificosJson => text().withDefault(const Constant('{}'))();
  TextColumn get actividadesJson => text().withDefault(const Constant('[]'))();
  TextColumn get respuestasPreguntasJson => text().nullable()();
  TextColumn get pdfRutaLocal => text().nullable()();
  BoolColumn get isLeido => boolean().withDefault(const Constant(false))();
  TextColumn get downloadedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
  TextColumn get createdAtTurso => text()();
}
