import 'package:drift/drift.dart';

import 'clientes.dart';
import 'sucursales.dart';

@DataClassName('InformeTecnico')
class InformesTecnicos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get codigoInforme => text().unique()();
  TextColumn get tecnicoIdGlobal => text()();
  IntColumn get clienteId => integer().references(Clientes, #id, onDelete: KeyAction.cascade)();
  IntColumn get sucursalId => integer().references(SucursalesUbicaciones, #id, onDelete: KeyAction.cascade)();
  TextColumn get fechaVisita => text()();
  TextColumn get fechaInforme => text()();
  TextColumn get tipoInforme => text()();
  TextColumn get datosEspecificosJson => text().withDefault(const Constant('{}'))();
  TextColumn get pdfRutaLocal => text().nullable()();

  IntColumn get version => integer().withDefault(const Constant(1))();
  TextColumn get motivoRevision => text().nullable()();
  TextColumn get atendidoPor => text().nullable()();
  TextColumn get tipoPlantilla => text().withDefault(const Constant('Levantamiento'))();

  BoolColumn get estadoSincronizacion => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
  TextColumn get updatedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
