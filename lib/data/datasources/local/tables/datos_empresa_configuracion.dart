import 'package:drift/drift.dart';

@DataClassName('DatoEmpresaConfiguracion')
class DatosEmpresaConfiguracion extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get idGlobal => text().nullable().unique()();
  TextColumn get razonSocial => text().withLength(min: 1, max: 300)();
  TextColumn get rucEmpresa => text().withLength(min: 10, max: 13)();
  TextColumn get direccionFiscal => text().withLength(min: 1, max: 500)();
  TextColumn get telefonoPrincipal => text().nullable().withLength(max: 50)();
  TextColumn get telefonoSecundario => text().nullable().withLength(max: 50)();
  TextColumn get emailCorporativo => text().nullable().withLength(max: 200)();
  TextColumn get sitioWeb => text().nullable().withLength(max: 300)();
  TextColumn get logoUrl => text().nullable()();
  TextColumn get logoLocalPath => text().nullable()();
  TextColumn get representanteLegal => text().nullable().withLength(max: 200)();
  TextColumn get firmaAutorizadaNombre => text().nullable().withLength(max: 200)();
  TextColumn get firmaAutorizadaCargo => text().nullable().withLength(max: 100)();
  TextColumn get emailSalidaReportes => text().nullable().withLength(max: 200)();
  TextColumn get firmaDigitalPath => text().nullable()();
  TextColumn get colorPrimario => text().nullable()();
  TextColumn get colorSecundario => text().nullable()();
  TextColumn get footerTexto => text().nullable()();
  TextColumn get footerImagenPath => text().nullable()();
  BoolColumn get textoSuave => boolean().withDefault(const Constant(true))();
  BoolColumn get validarDocumentos => boolean().withDefault(const Constant(true))();
  BoolColumn get footerActivo => boolean().withDefault(const Constant(true))();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  TextColumn get updatedAt => text().clientDefault(() => DateTime.now().toIso8601String())();
}
