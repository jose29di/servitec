import 'package:drift/drift.dart';

@DataClassName('BancoPregunta')
class BancoPreguntas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get categoria => text().withLength(min: 1, max: 100)();
  TextColumn get subcategoria => text().nullable().withLength(max: 100)();
  TextColumn get descripcionPregunta => text().withLength(min: 1, max: 1000)();
  TextColumn get tipoRespuesta => text()();
  TextColumn get opcionesSeleccion => text().nullable()();
  TextColumn get unidadMedida => text().nullable().withLength(max: 50)();
  RealColumn get valorMinimo => real().nullable()();
  RealColumn get valorMaximo => real().nullable()();
  TextColumn get normaReferencia => text().nullable().withLength(max: 200)();
  BoolColumn get esObligatoria => boolean().withDefault(const Constant(true))();
  IntColumn get ordenDisplay => integer().withDefault(const Constant(0))();
  TextColumn get aplicableTiposInforme => text().withDefault(const Constant('[]'))();
  BoolColumn get isGlobal => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
  TextColumn get updatedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
