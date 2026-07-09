class SucursalEntity {
  final int? id;
  final String? idGlobal;
  final int clienteId;
  final String direccion;
  final String? contactoSitio;
  final bool isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  SucursalEntity({
    this.id,
    this.idGlobal,
    required this.clienteId,
    required this.direccion,
    this.contactoSitio,
    this.isDeleted = false,
    this.createdAt,
    this.updatedAt,
  });

  SucursalEntity copyWith({
    int? id,
    String? idGlobal,
    int? clienteId,
    String? direccion,
    String? contactoSitio,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      SucursalEntity(
        id: id ?? this.id,
        idGlobal: idGlobal ?? this.idGlobal,
        clienteId: clienteId ?? this.clienteId,
        direccion: direccion ?? this.direccion,
        contactoSitio: contactoSitio ?? this.contactoSitio,
        isDeleted: isDeleted ?? this.isDeleted,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}