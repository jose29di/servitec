import 'package:drift/drift.dart';

import 'banco_preguntas.dart';
import 'informes_tecnicos.dart';

@DataClassName('InformePreguntaRespuesta')
class InformePreguntasRespuestas extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get informeId => integer().references(InformesTecnicos, #id, onDelete: KeyAction.cascade)();
  IntColumn get preguntaId => integer().references(BancoPreguntas, #id, onDelete: KeyAction.cascade)();
  TextColumn get respuestaTexto => text().nullable()();
  RealColumn get respuestaNumerica => real().nullable()();
  TextColumn get respuestaSeleccion => text().nullable()();
  TextColumn get evidenciaFotoPath => text().nullable()();
  BoolColumn get isCumple => boolean().nullable()();
  TextColumn get observacion => text().nullable().withLength(max: 1000)();
  TextColumn get createdAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
