class EmpresaConfigEntity {
  final int? id;
  final String? idGlobal;
  final String razonSocial;
  final String rucEmpresa;
  final String direccionFiscal;
  final String? telefonoPrincipal;
  final String? telefonoSecundario;
  final String? emailCorporativo;
  final String? sitioWeb;
  final String? logoUrl;
  final String? logoLocalPath;
  final String? representanteLegal;
  final String? firmaAutorizadaNombre;
  final String? firmaAutorizadaCargo;
  final String? emailSalidaReportes;
  final String? firmaDigitalPath;
  final String? colorPrimario;
  final String? colorSecundario;
  final String? footerTexto;
  final String? footerImagenPath;
  final bool footerActivo;
  final bool textoSuave;
  final bool validarDocumentos;
  final bool isSynced;
  final DateTime? updatedAt;

  EmpresaConfigEntity({
    this.id,
    this.idGlobal,
    required this.razonSocial,
    required this.rucEmpresa,
    required this.direccionFiscal,
    this.telefonoPrincipal,
    this.telefonoSecundario,
    this.emailCorporativo,
    this.sitioWeb,
    this.logoUrl,
    this.logoLocalPath,
    this.representanteLegal,
    this.firmaAutorizadaNombre,
    this.firmaAutorizadaCargo,
    this.emailSalidaReportes,
    this.firmaDigitalPath,
    this.colorPrimario,
    this.colorSecundario,
    this.footerTexto,
    this.footerImagenPath,
    this.footerActivo = true,
    this.textoSuave = true,
    this.validarDocumentos = true,
    this.isSynced = false,
    this.updatedAt,
  });

  EmpresaConfigEntity copyWith({
    int? id,
    String? idGlobal,
    String? razonSocial,
    String? rucEmpresa,
    String? direccionFiscal,
    String? telefonoPrincipal,
    String? telefonoSecundario,
    String? emailCorporativo,
    String? sitioWeb,
    String? logoUrl,
    String? logoLocalPath,
    String? representanteLegal,
    String? firmaAutorizadaNombre,
    String? firmaAutorizadaCargo,
    String? emailSalidaReportes,
    String? firmaDigitalPath,
    String? colorPrimario,
    String? colorSecundario,
    String? footerTexto,
    String? footerImagenPath,
    bool? footerActivo,
    bool? textoSuave,
    bool? validarDocumentos,
    bool? isSynced,
    DateTime? updatedAt,
  }) =>
      EmpresaConfigEntity(
        id: id ?? this.id,
        idGlobal: idGlobal ?? this.idGlobal,
        razonSocial: razonSocial ?? this.razonSocial,
        rucEmpresa: rucEmpresa ?? this.rucEmpresa,
        direccionFiscal: direccionFiscal ?? this.direccionFiscal,
        telefonoPrincipal: telefonoPrincipal ?? this.telefonoPrincipal,
        telefonoSecundario: telefonoSecundario ?? this.telefonoSecundario,
        emailCorporativo: emailCorporativo ?? this.emailCorporativo,
        sitioWeb: sitioWeb ?? this.sitioWeb,
        logoUrl: logoUrl ?? this.logoUrl,
        logoLocalPath: logoLocalPath ?? this.logoLocalPath,
        representanteLegal: representanteLegal ?? this.representanteLegal,
        firmaAutorizadaNombre: firmaAutorizadaNombre ?? this.firmaAutorizadaNombre,
        firmaAutorizadaCargo: firmaAutorizadaCargo ?? this.firmaAutorizadaCargo,
        emailSalidaReportes: emailSalidaReportes ?? this.emailSalidaReportes,
        firmaDigitalPath: firmaDigitalPath ?? this.firmaDigitalPath,
        colorPrimario: colorPrimario ?? this.colorPrimario,
        colorSecundario: colorSecundario ?? this.colorSecundario,
        footerTexto: footerTexto ?? this.footerTexto,
        footerImagenPath: footerImagenPath ?? this.footerImagenPath,
        footerActivo: footerActivo ?? this.footerActivo,
        textoSuave: textoSuave ?? this.textoSuave,
        validarDocumentos: validarDocumentos ?? this.validarDocumentos,
        isSynced: isSynced ?? this.isSynced,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}