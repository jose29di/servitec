class ClienteEntity {
  final int? id;
  final String? idGlobal;
  final String nombreCliente;
  final String tipoDocumento;
  final String numeroDocumento;
  final String identificacionRuc;
  final String tipoCliente;
  final String? emailContacto;
  final String? telefonoContacto;
  final String? direccionFiscal;
  final bool estadoSincronizacion;
  final bool isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ClienteEntity({
    this.id,
    this.idGlobal,
    required this.nombreCliente,
    required this.tipoDocumento,
    required this.numeroDocumento,
    required this.identificacionRuc,
    required this.tipoCliente,
    this.emailContacto,
    this.telefonoContacto,
    this.direccionFiscal,
    this.estadoSincronizacion = false,
    this.isDeleted = false,
    this.createdAt,
    this.updatedAt,
  });

  ClienteEntity copyWith({
    int? id,
    String? idGlobal,
    String? nombreCliente,
    String? tipoDocumento,
    String? numeroDocumento,
    String? identificacionRuc,
    String? tipoCliente,
    String? emailContacto,
    String? telefonoContacto,
    String? direccionFiscal,
    bool? estadoSincronizacion,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      ClienteEntity(
        id: id ?? this.id,
        idGlobal: idGlobal ?? this.idGlobal,
        nombreCliente: nombreCliente ?? this.nombreCliente,
        tipoDocumento: tipoDocumento ?? this.tipoDocumento,
        numeroDocumento: numeroDocumento ?? this.numeroDocumento,
        identificacionRuc: identificacionRuc ?? this.identificacionRuc,
        tipoCliente: tipoCliente ?? this.tipoCliente,
        emailContacto: emailContacto ?? this.emailContacto,
        telefonoContacto: telefonoContacto ?? this.telefonoContacto,
        direccionFiscal: direccionFiscal ?? this.direccionFiscal,
        estadoSincronizacion: estadoSincronizacion ?? this.estadoSincronizacion,
        isDeleted: isDeleted ?? this.isDeleted,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
