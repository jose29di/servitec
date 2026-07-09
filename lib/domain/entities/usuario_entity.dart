class UsuarioEntity {
  final int? id;
  final String? idGlobal;
  final String username;
  final String nombre;
  final String rol;
  final String passwordHash;
  final String? tituloProfesional;
  final String? cedula;
  final String? telefono;
  final String? email;
  final String? firmaPath;
  final bool syncInformesTexto;
  final bool isSynced;
  final bool isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UsuarioEntity({
    this.id,
    this.idGlobal,
    required this.username,
    required this.nombre,
    required this.rol,
    required this.passwordHash,
    this.tituloProfesional,
    this.cedula,
    this.telefono,
    this.email,
    this.firmaPath,
    this.syncInformesTexto = false,
    this.isSynced = false,
    this.isDeleted = false,
    this.createdAt,
    this.updatedAt,
  });

  bool get isAdmin => rol.toUpperCase() == 'ADMINISTRADOR';
  bool get isTecnico => rol.toUpperCase() == 'TECNICO';

  String get nombreCompleto {
    final parts = <String>[];
    if (tituloProfesional != null && tituloProfesional!.isNotEmpty) {
      parts.add(tituloProfesional!);
    }
    parts.add(nombre);
    return parts.join(' ');
  }

  UsuarioEntity copyWith({
    int? id,
    String? idGlobal,
    String? username,
    String? nombre,
    String? rol,
    String? passwordHash,
    String? tituloProfesional,
    String? cedula,
    String? telefono,
    String? email,
    String? firmaPath,
    bool? syncInformesTexto,
    bool? isSynced,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      UsuarioEntity(
        id: id ?? this.id,
        idGlobal: idGlobal ?? this.idGlobal,
        username: username ?? this.username,
        nombre: nombre ?? this.nombre,
        rol: rol ?? this.rol,
        passwordHash: passwordHash ?? this.passwordHash,
        tituloProfesional: tituloProfesional ?? this.tituloProfesional,
        cedula: cedula ?? this.cedula,
        telefono: telefono ?? this.telefono,
        email: email ?? this.email,
        firmaPath: firmaPath ?? this.firmaPath,
        syncInformesTexto: syncInformesTexto ?? this.syncInformesTexto,
        isSynced: isSynced ?? this.isSynced,
        isDeleted: isDeleted ?? this.isDeleted,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
