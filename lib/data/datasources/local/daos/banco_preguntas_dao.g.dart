// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banco_preguntas_dao.dart';

// ignore_for_file: type=lint
mixin _$BancoPreguntasDaoMixin on DatabaseAccessor<ServiTecDatabase> {
  $BancoPreguntasTable get bancoPreguntas => attachedDatabase.bancoPreguntas;
  BancoPreguntasDaoManager get managers => BancoPreguntasDaoManager(this);
}

class BancoPreguntasDaoManager {
  final _$BancoPreguntasDaoMixin _db;
  BancoPreguntasDaoManager(this._db);
  $$BancoPreguntasTableTableManager get bancoPreguntas =>
      $$BancoPreguntasTableTableManager(
        _db.attachedDatabase,
        _db.bancoPreguntas,
      );
}
