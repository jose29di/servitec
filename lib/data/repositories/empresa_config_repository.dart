import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../datasources/local/servitec_database.dart';
import '../../injection/dependency_injection.dart';
import '../../domain/entities/entities.dart';
import '../../core/utils/validators.dart';

class EmpresaConfigRepository {
  final ServiTecDatabase _db;
  EmpresaConfigRepository(this._db);

  Future<EmpresaConfigEntity?> getConfig() async {
    final c = await _db.empresaConfigDao.getConfig();
    if (c == null) return null;
    Validators.validacionActiva = c.validarDocumentos;
    return EmpresaConfigEntity(
      id: c.id,
      idGlobal: c.idGlobal,
      razonSocial: c.razonSocial,
      rucEmpresa: c.rucEmpresa,
      direccionFiscal: c.direccionFiscal,
      telefonoPrincipal: c.telefonoPrincipal,
      telefonoSecundario: c.telefonoSecundario,
      emailCorporativo: c.emailCorporativo,
      sitioWeb: c.sitioWeb,
      logoUrl: c.logoUrl,
      logoLocalPath: c.logoLocalPath,
      representanteLegal: c.representanteLegal,
      firmaAutorizadaNombre: c.firmaAutorizadaNombre,
      firmaAutorizadaCargo: c.firmaAutorizadaCargo,
      emailSalidaReportes: c.emailSalidaReportes,
      firmaDigitalPath: c.firmaDigitalPath,
      colorPrimario: c.colorPrimario,
      colorSecundario: c.colorSecundario,
      footerTexto: c.footerTexto,
      footerImagenPath: c.footerImagenPath,
      footerActivo: c.footerActivo,
      textoSuave: c.textoSuave,
      validarDocumentos: c.validarDocumentos,
      isSynced: c.isSynced,
    );
  }

  Future<int> save(EmpresaConfigEntity config) async {
    final existing = await _db.empresaConfigDao.getConfig();
    if (existing == null) {
      return _db.empresaConfigDao.insertConfig(
        DatosEmpresaConfiguracionCompanion.insert(
          idGlobal: Value(config.idGlobal),
          razonSocial: config.razonSocial,
          rucEmpresa: config.rucEmpresa,
          direccionFiscal: config.direccionFiscal,
          telefonoPrincipal: Value(config.telefonoPrincipal),
          telefonoSecundario: Value(config.telefonoSecundario),
          emailCorporativo: Value(config.emailCorporativo),
          sitioWeb: Value(config.sitioWeb),
          logoUrl: Value(config.logoUrl),
          logoLocalPath: Value(config.logoLocalPath),
          representanteLegal: Value(config.representanteLegal),
          firmaAutorizadaNombre: Value(config.firmaAutorizadaNombre),
          firmaAutorizadaCargo: Value(config.firmaAutorizadaCargo),
          emailSalidaReportes: Value(config.emailSalidaReportes),
          firmaDigitalPath: Value(config.firmaDigitalPath),
          colorPrimario: Value(config.colorPrimario),
          colorSecundario: Value(config.colorSecundario),
          footerTexto: Value(config.footerTexto),
          footerImagenPath: Value(config.footerImagenPath),
          footerActivo: Value(config.footerActivo),
          textoSuave: Value(config.textoSuave),
          validarDocumentos: Value(config.validarDocumentos),
        ),
      );
    } else {
      await _db.empresaConfigDao.updateConfig(existing.copyWith(
        razonSocial: config.razonSocial,
        rucEmpresa: config.rucEmpresa,
        direccionFiscal: config.direccionFiscal,
        telefonoPrincipal: Value(config.telefonoPrincipal),
        telefonoSecundario: Value(config.telefonoSecundario),
        emailCorporativo: Value(config.emailCorporativo),
        sitioWeb: Value(config.sitioWeb),
        logoUrl: Value(config.logoUrl),
        logoLocalPath: Value(config.logoLocalPath),
        representanteLegal: Value(config.representanteLegal),
        firmaAutorizadaNombre: Value(config.firmaAutorizadaNombre),
        firmaAutorizadaCargo: Value(config.firmaAutorizadaCargo),
        emailSalidaReportes: Value(config.emailSalidaReportes),
        firmaDigitalPath: Value(config.firmaDigitalPath),
        colorPrimario: Value(config.colorPrimario),
        colorSecundario: Value(config.colorSecundario),
        footerTexto: Value(config.footerTexto),
        footerImagenPath: Value(config.footerImagenPath),
        footerActivo: config.footerActivo,
        textoSuave: config.textoSuave,
        validarDocumentos: config.validarDocumentos,
        updatedAt: DateTime.now().toIso8601String(),
      ));
      return existing.id;
    }
  }
}

final empresaConfigRepositoryProvider = Provider<EmpresaConfigRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return EmpresaConfigRepository(db);
});