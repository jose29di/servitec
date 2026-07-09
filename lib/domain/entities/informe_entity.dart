class InformeEntity {
  final int? id;
  final String codigoInforme;
  final String tecnicoIdGlobal;
  final int clienteId;
  final int sucursalId;
  final DateTime fechaVisita;
  final DateTime fechaInforme;
  final String tipoInforme;
  final String tipoPlantilla;
  final String datosEspecificosJson;
  final String? pdfRutaLocal;
  final int version;
  final String? motivoRevision;
  final String? atendidoPor;
  final bool estadoSincronizacion;
  final bool isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  InformeEntity({
    this.id,
    required this.codigoInforme,
    required this.tecnicoIdGlobal,
    required this.clienteId,
    required this.sucursalId,
    required this.fechaVisita,
    required this.fechaInforme,
    required this.tipoInforme,
    this.tipoPlantilla = 'Levantamiento',
    this.datosEspecificosJson = '{}',
    this.pdfRutaLocal,
    this.version = 1,
    this.motivoRevision,
    this.atendidoPor,
    this.estadoSincronizacion = false,
    this.isDeleted = false,
    this.createdAt,
    this.updatedAt,
  });

  bool get isResidencial => tipoInforme == 'Residencial';
  bool get isComercial => tipoInforme == 'Comercial';
  bool get isIndustrial => tipoInforme == 'Industrial';
  bool get isLevantamiento => tipoPlantilla == 'Levantamiento';
  bool get isInspeccionSfv => tipoPlantilla == 'InspeccionSFV';

  InformeEntity copyWith({
    int? id,
    String? codigoInforme,
    String? tecnicoIdGlobal,
    int? clienteId,
    int? sucursalId,
    DateTime? fechaVisita,
    DateTime? fechaInforme,
    String? tipoInforme,
    String? tipoPlantilla,
    String? datosEspecificosJson,
    String? pdfRutaLocal,
    int? version,
    String? motivoRevision,
    String? atendidoPor,
    bool? estadoSincronizacion,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      InformeEntity(
        id: id ?? this.id,
        codigoInforme: codigoInforme ?? this.codigoInforme,
        tecnicoIdGlobal: tecnicoIdGlobal ?? this.tecnicoIdGlobal,
        clienteId: clienteId ?? this.clienteId,
        sucursalId: sucursalId ?? this.sucursalId,
        fechaVisita: fechaVisita ?? this.fechaVisita,
        fechaInforme: fechaInforme ?? this.fechaInforme,
        tipoInforme: tipoInforme ?? this.tipoInforme,
        tipoPlantilla: tipoPlantilla ?? this.tipoPlantilla,
        datosEspecificosJson: datosEspecificosJson ?? this.datosEspecificosJson,
        pdfRutaLocal: pdfRutaLocal ?? this.pdfRutaLocal,
        version: version ?? this.version,
        motivoRevision: motivoRevision ?? this.motivoRevision,
        atendidoPor: atendidoPor ?? this.atendidoPor,
        estadoSincronizacion: estadoSincronizacion ?? this.estadoSincronizacion,
        isDeleted: isDeleted ?? this.isDeleted,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
