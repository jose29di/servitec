class ActividadEntity {
  final int? id;
  final String? idGlobal;
  final String descripcionActividad;
  final bool isGlobal;
  final bool isDeleted;
  final DateTime? createdAt;

  ActividadEntity({
    this.id,
    this.idGlobal,
    required this.descripcionActividad,
    this.isGlobal = false,
    this.isDeleted = false,
    this.createdAt,
  });

  ActividadEntity copyWith({
    int? id,
    String? idGlobal,
    String? descripcionActividad,
    bool? isGlobal,
    bool? isDeleted,
    DateTime? createdAt,
  }) =>
      ActividadEntity(
        id: id ?? this.id,
        idGlobal: idGlobal ?? this.idGlobal,
        descripcionActividad: descripcionActividad ?? this.descripcionActividad,
        isGlobal: isGlobal ?? this.isGlobal,
        isDeleted: isDeleted ?? this.isDeleted,
        createdAt: createdAt ?? this.createdAt,
      );
}