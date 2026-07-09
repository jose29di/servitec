// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'servitec_database.dart';

// ignore_for_file: type=lint
class $UsuariosTecnicosTable extends UsuariosTecnicos
    with TableInfo<$UsuariosTecnicosTable, UsuarioTecnico> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsuariosTecnicosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rolMeta = const VerificationMeta('rol');
  @override
  late final GeneratedColumn<String> rol = GeneratedColumn<String>(
    'rol',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 64,
      maxTextLength: 64,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tituloProfesionalMeta = const VerificationMeta(
    'tituloProfesional',
  );
  @override
  late final GeneratedColumn<String> tituloProfesional =
      GeneratedColumn<String>(
        'titulo_profesional',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _cedulaMeta = const VerificationMeta('cedula');
  @override
  late final GeneratedColumn<String> cedula = GeneratedColumn<String>(
    'cedula',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telefonoMeta = const VerificationMeta(
    'telefono',
  );
  @override
  late final GeneratedColumn<String> telefono = GeneratedColumn<String>(
    'telefono',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 20),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _firmaPathMeta = const VerificationMeta(
    'firmaPath',
  );
  @override
  late final GeneratedColumn<String> firmaPath = GeneratedColumn<String>(
    'firma_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncInformesTextoMeta = const VerificationMeta(
    'syncInformesTexto',
  );
  @override
  late final GeneratedColumn<bool> syncInformesTexto = GeneratedColumn<bool>(
    'sync_informes_texto',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_informes_texto" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    username,
    nombre,
    rol,
    passwordHash,
    tituloProfesional,
    cedula,
    telefono,
    email,
    firmaPath,
    syncInformesTexto,
    isSynced,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios_tecnicos';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsuarioTecnico> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('rol')) {
      context.handle(
        _rolMeta,
        rol.isAcceptableOrUnknown(data['rol']!, _rolMeta),
      );
    } else if (isInserting) {
      context.missing(_rolMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('titulo_profesional')) {
      context.handle(
        _tituloProfesionalMeta,
        tituloProfesional.isAcceptableOrUnknown(
          data['titulo_profesional']!,
          _tituloProfesionalMeta,
        ),
      );
    }
    if (data.containsKey('cedula')) {
      context.handle(
        _cedulaMeta,
        cedula.isAcceptableOrUnknown(data['cedula']!, _cedulaMeta),
      );
    }
    if (data.containsKey('telefono')) {
      context.handle(
        _telefonoMeta,
        telefono.isAcceptableOrUnknown(data['telefono']!, _telefonoMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('firma_path')) {
      context.handle(
        _firmaPathMeta,
        firmaPath.isAcceptableOrUnknown(data['firma_path']!, _firmaPathMeta),
      );
    }
    if (data.containsKey('sync_informes_texto')) {
      context.handle(
        _syncInformesTextoMeta,
        syncInformesTexto.isAcceptableOrUnknown(
          data['sync_informes_texto']!,
          _syncInformesTextoMeta,
        ),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UsuarioTecnico map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsuarioTecnico(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      rol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rol'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      tituloProfesional: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo_profesional'],
      ),
      cedula: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cedula'],
      ),
      telefono: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      firmaPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}firma_path'],
      ),
      syncInformesTexto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_informes_texto'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UsuariosTecnicosTable createAlias(String alias) {
    return $UsuariosTecnicosTable(attachedDatabase, alias);
  }
}

class UsuarioTecnico extends DataClass implements Insertable<UsuarioTecnico> {
  final int id;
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
  final String createdAt;
  final String updatedAt;
  const UsuarioTecnico({
    required this.id,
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
    required this.syncInformesTexto,
    required this.isSynced,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['username'] = Variable<String>(username);
    map['nombre'] = Variable<String>(nombre);
    map['rol'] = Variable<String>(rol);
    map['password_hash'] = Variable<String>(passwordHash);
    if (!nullToAbsent || tituloProfesional != null) {
      map['titulo_profesional'] = Variable<String>(tituloProfesional);
    }
    if (!nullToAbsent || cedula != null) {
      map['cedula'] = Variable<String>(cedula);
    }
    if (!nullToAbsent || telefono != null) {
      map['telefono'] = Variable<String>(telefono);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || firmaPath != null) {
      map['firma_path'] = Variable<String>(firmaPath);
    }
    map['sync_informes_texto'] = Variable<bool>(syncInformesTexto);
    map['is_synced'] = Variable<bool>(isSynced);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  UsuariosTecnicosCompanion toCompanion(bool nullToAbsent) {
    return UsuariosTecnicosCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      username: Value(username),
      nombre: Value(nombre),
      rol: Value(rol),
      passwordHash: Value(passwordHash),
      tituloProfesional: tituloProfesional == null && nullToAbsent
          ? const Value.absent()
          : Value(tituloProfesional),
      cedula: cedula == null && nullToAbsent
          ? const Value.absent()
          : Value(cedula),
      telefono: telefono == null && nullToAbsent
          ? const Value.absent()
          : Value(telefono),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      firmaPath: firmaPath == null && nullToAbsent
          ? const Value.absent()
          : Value(firmaPath),
      syncInformesTexto: Value(syncInformesTexto),
      isSynced: Value(isSynced),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UsuarioTecnico.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsuarioTecnico(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      username: serializer.fromJson<String>(json['username']),
      nombre: serializer.fromJson<String>(json['nombre']),
      rol: serializer.fromJson<String>(json['rol']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      tituloProfesional: serializer.fromJson<String?>(
        json['tituloProfesional'],
      ),
      cedula: serializer.fromJson<String?>(json['cedula']),
      telefono: serializer.fromJson<String?>(json['telefono']),
      email: serializer.fromJson<String?>(json['email']),
      firmaPath: serializer.fromJson<String?>(json['firmaPath']),
      syncInformesTexto: serializer.fromJson<bool>(json['syncInformesTexto']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'username': serializer.toJson<String>(username),
      'nombre': serializer.toJson<String>(nombre),
      'rol': serializer.toJson<String>(rol),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'tituloProfesional': serializer.toJson<String?>(tituloProfesional),
      'cedula': serializer.toJson<String?>(cedula),
      'telefono': serializer.toJson<String?>(telefono),
      'email': serializer.toJson<String?>(email),
      'firmaPath': serializer.toJson<String?>(firmaPath),
      'syncInformesTexto': serializer.toJson<bool>(syncInformesTexto),
      'isSynced': serializer.toJson<bool>(isSynced),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  UsuarioTecnico copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? username,
    String? nombre,
    String? rol,
    String? passwordHash,
    Value<String?> tituloProfesional = const Value.absent(),
    Value<String?> cedula = const Value.absent(),
    Value<String?> telefono = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> firmaPath = const Value.absent(),
    bool? syncInformesTexto,
    bool? isSynced,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
  }) => UsuarioTecnico(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    username: username ?? this.username,
    nombre: nombre ?? this.nombre,
    rol: rol ?? this.rol,
    passwordHash: passwordHash ?? this.passwordHash,
    tituloProfesional: tituloProfesional.present
        ? tituloProfesional.value
        : this.tituloProfesional,
    cedula: cedula.present ? cedula.value : this.cedula,
    telefono: telefono.present ? telefono.value : this.telefono,
    email: email.present ? email.value : this.email,
    firmaPath: firmaPath.present ? firmaPath.value : this.firmaPath,
    syncInformesTexto: syncInformesTexto ?? this.syncInformesTexto,
    isSynced: isSynced ?? this.isSynced,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UsuarioTecnico copyWithCompanion(UsuariosTecnicosCompanion data) {
    return UsuarioTecnico(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      username: data.username.present ? data.username.value : this.username,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      rol: data.rol.present ? data.rol.value : this.rol,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      tituloProfesional: data.tituloProfesional.present
          ? data.tituloProfesional.value
          : this.tituloProfesional,
      cedula: data.cedula.present ? data.cedula.value : this.cedula,
      telefono: data.telefono.present ? data.telefono.value : this.telefono,
      email: data.email.present ? data.email.value : this.email,
      firmaPath: data.firmaPath.present ? data.firmaPath.value : this.firmaPath,
      syncInformesTexto: data.syncInformesTexto.present
          ? data.syncInformesTexto.value
          : this.syncInformesTexto,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsuarioTecnico(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('username: $username, ')
          ..write('nombre: $nombre, ')
          ..write('rol: $rol, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('tituloProfesional: $tituloProfesional, ')
          ..write('cedula: $cedula, ')
          ..write('telefono: $telefono, ')
          ..write('email: $email, ')
          ..write('firmaPath: $firmaPath, ')
          ..write('syncInformesTexto: $syncInformesTexto, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    username,
    nombre,
    rol,
    passwordHash,
    tituloProfesional,
    cedula,
    telefono,
    email,
    firmaPath,
    syncInformesTexto,
    isSynced,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsuarioTecnico &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.username == this.username &&
          other.nombre == this.nombre &&
          other.rol == this.rol &&
          other.passwordHash == this.passwordHash &&
          other.tituloProfesional == this.tituloProfesional &&
          other.cedula == this.cedula &&
          other.telefono == this.telefono &&
          other.email == this.email &&
          other.firmaPath == this.firmaPath &&
          other.syncInformesTexto == this.syncInformesTexto &&
          other.isSynced == this.isSynced &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UsuariosTecnicosCompanion extends UpdateCompanion<UsuarioTecnico> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> username;
  final Value<String> nombre;
  final Value<String> rol;
  final Value<String> passwordHash;
  final Value<String?> tituloProfesional;
  final Value<String?> cedula;
  final Value<String?> telefono;
  final Value<String?> email;
  final Value<String?> firmaPath;
  final Value<bool> syncInformesTexto;
  final Value<bool> isSynced;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const UsuariosTecnicosCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.username = const Value.absent(),
    this.nombre = const Value.absent(),
    this.rol = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.tituloProfesional = const Value.absent(),
    this.cedula = const Value.absent(),
    this.telefono = const Value.absent(),
    this.email = const Value.absent(),
    this.firmaPath = const Value.absent(),
    this.syncInformesTexto = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UsuariosTecnicosCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String username,
    required String nombre,
    required String rol,
    required String passwordHash,
    this.tituloProfesional = const Value.absent(),
    this.cedula = const Value.absent(),
    this.telefono = const Value.absent(),
    this.email = const Value.absent(),
    this.firmaPath = const Value.absent(),
    this.syncInformesTexto = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : username = Value(username),
       nombre = Value(nombre),
       rol = Value(rol),
       passwordHash = Value(passwordHash);
  static Insertable<UsuarioTecnico> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? username,
    Expression<String>? nombre,
    Expression<String>? rol,
    Expression<String>? passwordHash,
    Expression<String>? tituloProfesional,
    Expression<String>? cedula,
    Expression<String>? telefono,
    Expression<String>? email,
    Expression<String>? firmaPath,
    Expression<bool>? syncInformesTexto,
    Expression<bool>? isSynced,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (username != null) 'username': username,
      if (nombre != null) 'nombre': nombre,
      if (rol != null) 'rol': rol,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (tituloProfesional != null) 'titulo_profesional': tituloProfesional,
      if (cedula != null) 'cedula': cedula,
      if (telefono != null) 'telefono': telefono,
      if (email != null) 'email': email,
      if (firmaPath != null) 'firma_path': firmaPath,
      if (syncInformesTexto != null) 'sync_informes_texto': syncInformesTexto,
      if (isSynced != null) 'is_synced': isSynced,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UsuariosTecnicosCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? username,
    Value<String>? nombre,
    Value<String>? rol,
    Value<String>? passwordHash,
    Value<String?>? tituloProfesional,
    Value<String?>? cedula,
    Value<String?>? telefono,
    Value<String?>? email,
    Value<String?>? firmaPath,
    Value<bool>? syncInformesTexto,
    Value<bool>? isSynced,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return UsuariosTecnicosCompanion(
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (rol.present) {
      map['rol'] = Variable<String>(rol.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (tituloProfesional.present) {
      map['titulo_profesional'] = Variable<String>(tituloProfesional.value);
    }
    if (cedula.present) {
      map['cedula'] = Variable<String>(cedula.value);
    }
    if (telefono.present) {
      map['telefono'] = Variable<String>(telefono.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (firmaPath.present) {
      map['firma_path'] = Variable<String>(firmaPath.value);
    }
    if (syncInformesTexto.present) {
      map['sync_informes_texto'] = Variable<bool>(syncInformesTexto.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsuariosTecnicosCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('username: $username, ')
          ..write('nombre: $nombre, ')
          ..write('rol: $rol, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('tituloProfesional: $tituloProfesional, ')
          ..write('cedula: $cedula, ')
          ..write('telefono: $telefono, ')
          ..write('email: $email, ')
          ..write('firmaPath: $firmaPath, ')
          ..write('syncInformesTexto: $syncInformesTexto, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ClientesTable extends Clientes with TableInfo<$ClientesTable, Cliente> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nombreClienteMeta = const VerificationMeta(
    'nombreCliente',
  );
  @override
  late final GeneratedColumn<String> nombreCliente = GeneratedColumn<String>(
    'nombre_cliente',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoDocumentoMeta = const VerificationMeta(
    'tipoDocumento',
  );
  @override
  late final GeneratedColumn<String> tipoDocumento = GeneratedColumn<String>(
    'tipo_documento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numeroDocumentoMeta = const VerificationMeta(
    'numeroDocumento',
  );
  @override
  late final GeneratedColumn<String> numeroDocumento = GeneratedColumn<String>(
    'numero_documento',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _identificacionRucMeta = const VerificationMeta(
    'identificacionRuc',
  );
  @override
  late final GeneratedColumn<String> identificacionRuc =
      GeneratedColumn<String>(
        'identificacion_ruc',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
      );
  static const VerificationMeta _tipoClienteMeta = const VerificationMeta(
    'tipoCliente',
  );
  @override
  late final GeneratedColumn<String> tipoCliente = GeneratedColumn<String>(
    'tipo_cliente',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailContactoMeta = const VerificationMeta(
    'emailContacto',
  );
  @override
  late final GeneratedColumn<String> emailContacto = GeneratedColumn<String>(
    'email_contacto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telefonoContactoMeta = const VerificationMeta(
    'telefonoContacto',
  );
  @override
  late final GeneratedColumn<String> telefonoContacto = GeneratedColumn<String>(
    'telefono_contacto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _direccionFiscalMeta = const VerificationMeta(
    'direccionFiscal',
  );
  @override
  late final GeneratedColumn<String> direccionFiscal = GeneratedColumn<String>(
    'direccion_fiscal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoSincronizacionMeta =
      const VerificationMeta('estadoSincronizacion');
  @override
  late final GeneratedColumn<bool> estadoSincronizacion = GeneratedColumn<bool>(
    'estado_sincronizacion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("estado_sincronizacion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    nombreCliente,
    tipoDocumento,
    numeroDocumento,
    identificacionRuc,
    tipoCliente,
    emailContacto,
    telefonoContacto,
    direccionFiscal,
    estadoSincronizacion,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clientes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Cliente> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('nombre_cliente')) {
      context.handle(
        _nombreClienteMeta,
        nombreCliente.isAcceptableOrUnknown(
          data['nombre_cliente']!,
          _nombreClienteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nombreClienteMeta);
    }
    if (data.containsKey('tipo_documento')) {
      context.handle(
        _tipoDocumentoMeta,
        tipoDocumento.isAcceptableOrUnknown(
          data['tipo_documento']!,
          _tipoDocumentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoDocumentoMeta);
    }
    if (data.containsKey('numero_documento')) {
      context.handle(
        _numeroDocumentoMeta,
        numeroDocumento.isAcceptableOrUnknown(
          data['numero_documento']!,
          _numeroDocumentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_numeroDocumentoMeta);
    }
    if (data.containsKey('identificacion_ruc')) {
      context.handle(
        _identificacionRucMeta,
        identificacionRuc.isAcceptableOrUnknown(
          data['identificacion_ruc']!,
          _identificacionRucMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_identificacionRucMeta);
    }
    if (data.containsKey('tipo_cliente')) {
      context.handle(
        _tipoClienteMeta,
        tipoCliente.isAcceptableOrUnknown(
          data['tipo_cliente']!,
          _tipoClienteMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoClienteMeta);
    }
    if (data.containsKey('email_contacto')) {
      context.handle(
        _emailContactoMeta,
        emailContacto.isAcceptableOrUnknown(
          data['email_contacto']!,
          _emailContactoMeta,
        ),
      );
    }
    if (data.containsKey('telefono_contacto')) {
      context.handle(
        _telefonoContactoMeta,
        telefonoContacto.isAcceptableOrUnknown(
          data['telefono_contacto']!,
          _telefonoContactoMeta,
        ),
      );
    }
    if (data.containsKey('direccion_fiscal')) {
      context.handle(
        _direccionFiscalMeta,
        direccionFiscal.isAcceptableOrUnknown(
          data['direccion_fiscal']!,
          _direccionFiscalMeta,
        ),
      );
    }
    if (data.containsKey('estado_sincronizacion')) {
      context.handle(
        _estadoSincronizacionMeta,
        estadoSincronizacion.isAcceptableOrUnknown(
          data['estado_sincronizacion']!,
          _estadoSincronizacionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Cliente map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Cliente(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      nombreCliente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_cliente'],
      )!,
      tipoDocumento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_documento'],
      )!,
      numeroDocumento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero_documento'],
      )!,
      identificacionRuc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}identificacion_ruc'],
      )!,
      tipoCliente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_cliente'],
      )!,
      emailContacto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email_contacto'],
      ),
      telefonoContacto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono_contacto'],
      ),
      direccionFiscal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direccion_fiscal'],
      ),
      estadoSincronizacion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}estado_sincronizacion'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ClientesTable createAlias(String alias) {
    return $ClientesTable(attachedDatabase, alias);
  }
}

class Cliente extends DataClass implements Insertable<Cliente> {
  final int id;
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
  final String createdAt;
  final String updatedAt;
  const Cliente({
    required this.id,
    this.idGlobal,
    required this.nombreCliente,
    required this.tipoDocumento,
    required this.numeroDocumento,
    required this.identificacionRuc,
    required this.tipoCliente,
    this.emailContacto,
    this.telefonoContacto,
    this.direccionFiscal,
    required this.estadoSincronizacion,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['nombre_cliente'] = Variable<String>(nombreCliente);
    map['tipo_documento'] = Variable<String>(tipoDocumento);
    map['numero_documento'] = Variable<String>(numeroDocumento);
    map['identificacion_ruc'] = Variable<String>(identificacionRuc);
    map['tipo_cliente'] = Variable<String>(tipoCliente);
    if (!nullToAbsent || emailContacto != null) {
      map['email_contacto'] = Variable<String>(emailContacto);
    }
    if (!nullToAbsent || telefonoContacto != null) {
      map['telefono_contacto'] = Variable<String>(telefonoContacto);
    }
    if (!nullToAbsent || direccionFiscal != null) {
      map['direccion_fiscal'] = Variable<String>(direccionFiscal);
    }
    map['estado_sincronizacion'] = Variable<bool>(estadoSincronizacion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ClientesCompanion toCompanion(bool nullToAbsent) {
    return ClientesCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      nombreCliente: Value(nombreCliente),
      tipoDocumento: Value(tipoDocumento),
      numeroDocumento: Value(numeroDocumento),
      identificacionRuc: Value(identificacionRuc),
      tipoCliente: Value(tipoCliente),
      emailContacto: emailContacto == null && nullToAbsent
          ? const Value.absent()
          : Value(emailContacto),
      telefonoContacto: telefonoContacto == null && nullToAbsent
          ? const Value.absent()
          : Value(telefonoContacto),
      direccionFiscal: direccionFiscal == null && nullToAbsent
          ? const Value.absent()
          : Value(direccionFiscal),
      estadoSincronizacion: Value(estadoSincronizacion),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Cliente.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Cliente(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      nombreCliente: serializer.fromJson<String>(json['nombreCliente']),
      tipoDocumento: serializer.fromJson<String>(json['tipoDocumento']),
      numeroDocumento: serializer.fromJson<String>(json['numeroDocumento']),
      identificacionRuc: serializer.fromJson<String>(json['identificacionRuc']),
      tipoCliente: serializer.fromJson<String>(json['tipoCliente']),
      emailContacto: serializer.fromJson<String?>(json['emailContacto']),
      telefonoContacto: serializer.fromJson<String?>(json['telefonoContacto']),
      direccionFiscal: serializer.fromJson<String?>(json['direccionFiscal']),
      estadoSincronizacion: serializer.fromJson<bool>(
        json['estadoSincronizacion'],
      ),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'nombreCliente': serializer.toJson<String>(nombreCliente),
      'tipoDocumento': serializer.toJson<String>(tipoDocumento),
      'numeroDocumento': serializer.toJson<String>(numeroDocumento),
      'identificacionRuc': serializer.toJson<String>(identificacionRuc),
      'tipoCliente': serializer.toJson<String>(tipoCliente),
      'emailContacto': serializer.toJson<String?>(emailContacto),
      'telefonoContacto': serializer.toJson<String?>(telefonoContacto),
      'direccionFiscal': serializer.toJson<String?>(direccionFiscal),
      'estadoSincronizacion': serializer.toJson<bool>(estadoSincronizacion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  Cliente copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? nombreCliente,
    String? tipoDocumento,
    String? numeroDocumento,
    String? identificacionRuc,
    String? tipoCliente,
    Value<String?> emailContacto = const Value.absent(),
    Value<String?> telefonoContacto = const Value.absent(),
    Value<String?> direccionFiscal = const Value.absent(),
    bool? estadoSincronizacion,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
  }) => Cliente(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    nombreCliente: nombreCliente ?? this.nombreCliente,
    tipoDocumento: tipoDocumento ?? this.tipoDocumento,
    numeroDocumento: numeroDocumento ?? this.numeroDocumento,
    identificacionRuc: identificacionRuc ?? this.identificacionRuc,
    tipoCliente: tipoCliente ?? this.tipoCliente,
    emailContacto: emailContacto.present
        ? emailContacto.value
        : this.emailContacto,
    telefonoContacto: telefonoContacto.present
        ? telefonoContacto.value
        : this.telefonoContacto,
    direccionFiscal: direccionFiscal.present
        ? direccionFiscal.value
        : this.direccionFiscal,
    estadoSincronizacion: estadoSincronizacion ?? this.estadoSincronizacion,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Cliente copyWithCompanion(ClientesCompanion data) {
    return Cliente(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      nombreCliente: data.nombreCliente.present
          ? data.nombreCliente.value
          : this.nombreCliente,
      tipoDocumento: data.tipoDocumento.present
          ? data.tipoDocumento.value
          : this.tipoDocumento,
      numeroDocumento: data.numeroDocumento.present
          ? data.numeroDocumento.value
          : this.numeroDocumento,
      identificacionRuc: data.identificacionRuc.present
          ? data.identificacionRuc.value
          : this.identificacionRuc,
      tipoCliente: data.tipoCliente.present
          ? data.tipoCliente.value
          : this.tipoCliente,
      emailContacto: data.emailContacto.present
          ? data.emailContacto.value
          : this.emailContacto,
      telefonoContacto: data.telefonoContacto.present
          ? data.telefonoContacto.value
          : this.telefonoContacto,
      direccionFiscal: data.direccionFiscal.present
          ? data.direccionFiscal.value
          : this.direccionFiscal,
      estadoSincronizacion: data.estadoSincronizacion.present
          ? data.estadoSincronizacion.value
          : this.estadoSincronizacion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Cliente(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('nombreCliente: $nombreCliente, ')
          ..write('tipoDocumento: $tipoDocumento, ')
          ..write('numeroDocumento: $numeroDocumento, ')
          ..write('identificacionRuc: $identificacionRuc, ')
          ..write('tipoCliente: $tipoCliente, ')
          ..write('emailContacto: $emailContacto, ')
          ..write('telefonoContacto: $telefonoContacto, ')
          ..write('direccionFiscal: $direccionFiscal, ')
          ..write('estadoSincronizacion: $estadoSincronizacion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    nombreCliente,
    tipoDocumento,
    numeroDocumento,
    identificacionRuc,
    tipoCliente,
    emailContacto,
    telefonoContacto,
    direccionFiscal,
    estadoSincronizacion,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Cliente &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.nombreCliente == this.nombreCliente &&
          other.tipoDocumento == this.tipoDocumento &&
          other.numeroDocumento == this.numeroDocumento &&
          other.identificacionRuc == this.identificacionRuc &&
          other.tipoCliente == this.tipoCliente &&
          other.emailContacto == this.emailContacto &&
          other.telefonoContacto == this.telefonoContacto &&
          other.direccionFiscal == this.direccionFiscal &&
          other.estadoSincronizacion == this.estadoSincronizacion &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ClientesCompanion extends UpdateCompanion<Cliente> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> nombreCliente;
  final Value<String> tipoDocumento;
  final Value<String> numeroDocumento;
  final Value<String> identificacionRuc;
  final Value<String> tipoCliente;
  final Value<String?> emailContacto;
  final Value<String?> telefonoContacto;
  final Value<String?> direccionFiscal;
  final Value<bool> estadoSincronizacion;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const ClientesCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.nombreCliente = const Value.absent(),
    this.tipoDocumento = const Value.absent(),
    this.numeroDocumento = const Value.absent(),
    this.identificacionRuc = const Value.absent(),
    this.tipoCliente = const Value.absent(),
    this.emailContacto = const Value.absent(),
    this.telefonoContacto = const Value.absent(),
    this.direccionFiscal = const Value.absent(),
    this.estadoSincronizacion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ClientesCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String nombreCliente,
    required String tipoDocumento,
    required String numeroDocumento,
    required String identificacionRuc,
    required String tipoCliente,
    this.emailContacto = const Value.absent(),
    this.telefonoContacto = const Value.absent(),
    this.direccionFiscal = const Value.absent(),
    this.estadoSincronizacion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : nombreCliente = Value(nombreCliente),
       tipoDocumento = Value(tipoDocumento),
       numeroDocumento = Value(numeroDocumento),
       identificacionRuc = Value(identificacionRuc),
       tipoCliente = Value(tipoCliente);
  static Insertable<Cliente> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? nombreCliente,
    Expression<String>? tipoDocumento,
    Expression<String>? numeroDocumento,
    Expression<String>? identificacionRuc,
    Expression<String>? tipoCliente,
    Expression<String>? emailContacto,
    Expression<String>? telefonoContacto,
    Expression<String>? direccionFiscal,
    Expression<bool>? estadoSincronizacion,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (nombreCliente != null) 'nombre_cliente': nombreCliente,
      if (tipoDocumento != null) 'tipo_documento': tipoDocumento,
      if (numeroDocumento != null) 'numero_documento': numeroDocumento,
      if (identificacionRuc != null) 'identificacion_ruc': identificacionRuc,
      if (tipoCliente != null) 'tipo_cliente': tipoCliente,
      if (emailContacto != null) 'email_contacto': emailContacto,
      if (telefonoContacto != null) 'telefono_contacto': telefonoContacto,
      if (direccionFiscal != null) 'direccion_fiscal': direccionFiscal,
      if (estadoSincronizacion != null)
        'estado_sincronizacion': estadoSincronizacion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ClientesCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? nombreCliente,
    Value<String>? tipoDocumento,
    Value<String>? numeroDocumento,
    Value<String>? identificacionRuc,
    Value<String>? tipoCliente,
    Value<String?>? emailContacto,
    Value<String?>? telefonoContacto,
    Value<String?>? direccionFiscal,
    Value<bool>? estadoSincronizacion,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return ClientesCompanion(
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (nombreCliente.present) {
      map['nombre_cliente'] = Variable<String>(nombreCliente.value);
    }
    if (tipoDocumento.present) {
      map['tipo_documento'] = Variable<String>(tipoDocumento.value);
    }
    if (numeroDocumento.present) {
      map['numero_documento'] = Variable<String>(numeroDocumento.value);
    }
    if (identificacionRuc.present) {
      map['identificacion_ruc'] = Variable<String>(identificacionRuc.value);
    }
    if (tipoCliente.present) {
      map['tipo_cliente'] = Variable<String>(tipoCliente.value);
    }
    if (emailContacto.present) {
      map['email_contacto'] = Variable<String>(emailContacto.value);
    }
    if (telefonoContacto.present) {
      map['telefono_contacto'] = Variable<String>(telefonoContacto.value);
    }
    if (direccionFiscal.present) {
      map['direccion_fiscal'] = Variable<String>(direccionFiscal.value);
    }
    if (estadoSincronizacion.present) {
      map['estado_sincronizacion'] = Variable<bool>(estadoSincronizacion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientesCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('nombreCliente: $nombreCliente, ')
          ..write('tipoDocumento: $tipoDocumento, ')
          ..write('numeroDocumento: $numeroDocumento, ')
          ..write('identificacionRuc: $identificacionRuc, ')
          ..write('tipoCliente: $tipoCliente, ')
          ..write('emailContacto: $emailContacto, ')
          ..write('telefonoContacto: $telefonoContacto, ')
          ..write('direccionFiscal: $direccionFiscal, ')
          ..write('estadoSincronizacion: $estadoSincronizacion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SucursalesUbicacionesTable extends SucursalesUbicaciones
    with TableInfo<$SucursalesUbicacionesTable, SucursalUbicacion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SucursalesUbicacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _direccionMeta = const VerificationMeta(
    'direccion',
  );
  @override
  late final GeneratedColumn<String> direccion = GeneratedColumn<String>(
    'direccion',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 500,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contactoSitioMeta = const VerificationMeta(
    'contactoSitio',
  );
  @override
  late final GeneratedColumn<String> contactoSitio = GeneratedColumn<String>(
    'contacto_sitio',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    clienteId,
    direccion,
    contactoSitio,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sucursales_ubicaciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<SucursalUbicacion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('direccion')) {
      context.handle(
        _direccionMeta,
        direccion.isAcceptableOrUnknown(data['direccion']!, _direccionMeta),
      );
    } else if (isInserting) {
      context.missing(_direccionMeta);
    }
    if (data.containsKey('contacto_sitio')) {
      context.handle(
        _contactoSitioMeta,
        contactoSitio.isAcceptableOrUnknown(
          data['contacto_sitio']!,
          _contactoSitioMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SucursalUbicacion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SucursalUbicacion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cliente_id'],
      )!,
      direccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direccion'],
      )!,
      contactoSitio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}contacto_sitio'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SucursalesUbicacionesTable createAlias(String alias) {
    return $SucursalesUbicacionesTable(attachedDatabase, alias);
  }
}

class SucursalUbicacion extends DataClass
    implements Insertable<SucursalUbicacion> {
  final int id;
  final String? idGlobal;
  final int clienteId;
  final String direccion;
  final String? contactoSitio;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;
  const SucursalUbicacion({
    required this.id,
    this.idGlobal,
    required this.clienteId,
    required this.direccion,
    this.contactoSitio,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['cliente_id'] = Variable<int>(clienteId);
    map['direccion'] = Variable<String>(direccion);
    if (!nullToAbsent || contactoSitio != null) {
      map['contacto_sitio'] = Variable<String>(contactoSitio);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SucursalesUbicacionesCompanion toCompanion(bool nullToAbsent) {
    return SucursalesUbicacionesCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      clienteId: Value(clienteId),
      direccion: Value(direccion),
      contactoSitio: contactoSitio == null && nullToAbsent
          ? const Value.absent()
          : Value(contactoSitio),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SucursalUbicacion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SucursalUbicacion(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      clienteId: serializer.fromJson<int>(json['clienteId']),
      direccion: serializer.fromJson<String>(json['direccion']),
      contactoSitio: serializer.fromJson<String?>(json['contactoSitio']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'clienteId': serializer.toJson<int>(clienteId),
      'direccion': serializer.toJson<String>(direccion),
      'contactoSitio': serializer.toJson<String?>(contactoSitio),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SucursalUbicacion copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    int? clienteId,
    String? direccion,
    Value<String?> contactoSitio = const Value.absent(),
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
  }) => SucursalUbicacion(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    clienteId: clienteId ?? this.clienteId,
    direccion: direccion ?? this.direccion,
    contactoSitio: contactoSitio.present
        ? contactoSitio.value
        : this.contactoSitio,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SucursalUbicacion copyWithCompanion(SucursalesUbicacionesCompanion data) {
    return SucursalUbicacion(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      direccion: data.direccion.present ? data.direccion.value : this.direccion,
      contactoSitio: data.contactoSitio.present
          ? data.contactoSitio.value
          : this.contactoSitio,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SucursalUbicacion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('clienteId: $clienteId, ')
          ..write('direccion: $direccion, ')
          ..write('contactoSitio: $contactoSitio, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    clienteId,
    direccion,
    contactoSitio,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SucursalUbicacion &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.clienteId == this.clienteId &&
          other.direccion == this.direccion &&
          other.contactoSitio == this.contactoSitio &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SucursalesUbicacionesCompanion
    extends UpdateCompanion<SucursalUbicacion> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<int> clienteId;
  final Value<String> direccion;
  final Value<String?> contactoSitio;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const SucursalesUbicacionesCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.direccion = const Value.absent(),
    this.contactoSitio = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SucursalesUbicacionesCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required int clienteId,
    required String direccion,
    this.contactoSitio = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : clienteId = Value(clienteId),
       direccion = Value(direccion);
  static Insertable<SucursalUbicacion> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<int>? clienteId,
    Expression<String>? direccion,
    Expression<String>? contactoSitio,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (clienteId != null) 'cliente_id': clienteId,
      if (direccion != null) 'direccion': direccion,
      if (contactoSitio != null) 'contacto_sitio': contactoSitio,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SucursalesUbicacionesCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<int>? clienteId,
    Value<String>? direccion,
    Value<String?>? contactoSitio,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return SucursalesUbicacionesCompanion(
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (direccion.present) {
      map['direccion'] = Variable<String>(direccion.value);
    }
    if (contactoSitio.present) {
      map['contacto_sitio'] = Variable<String>(contactoSitio.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SucursalesUbicacionesCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('clienteId: $clienteId, ')
          ..write('direccion: $direccion, ')
          ..write('contactoSitio: $contactoSitio, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BancoActividadesTable extends BancoActividades
    with TableInfo<$BancoActividadesTable, BancoActividad> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BancoActividadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _descripcionActividadMeta =
      const VerificationMeta('descripcionActividad');
  @override
  late final GeneratedColumn<String> descripcionActividad =
      GeneratedColumn<String>(
        'descripcion_actividad',
        aliasedName,
        false,
        additionalChecks: GeneratedColumn.checkTextLength(
          minTextLength: 1,
          maxTextLength: 500,
        ),
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _isGlobalMeta = const VerificationMeta(
    'isGlobal',
  );
  @override
  late final GeneratedColumn<bool> isGlobal = GeneratedColumn<bool>(
    'is_global',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_global" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    descripcionActividad,
    isGlobal,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'banco_actividades';
  @override
  VerificationContext validateIntegrity(
    Insertable<BancoActividad> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('descripcion_actividad')) {
      context.handle(
        _descripcionActividadMeta,
        descripcionActividad.isAcceptableOrUnknown(
          data['descripcion_actividad']!,
          _descripcionActividadMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descripcionActividadMeta);
    }
    if (data.containsKey('is_global')) {
      context.handle(
        _isGlobalMeta,
        isGlobal.isAcceptableOrUnknown(data['is_global']!, _isGlobalMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BancoActividad map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BancoActividad(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      descripcionActividad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion_actividad'],
      )!,
      isGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_global'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BancoActividadesTable createAlias(String alias) {
    return $BancoActividadesTable(attachedDatabase, alias);
  }
}

class BancoActividad extends DataClass implements Insertable<BancoActividad> {
  final int id;
  final String? idGlobal;
  final String descripcionActividad;
  final bool isGlobal;
  final bool isDeleted;
  final String createdAt;
  const BancoActividad({
    required this.id,
    this.idGlobal,
    required this.descripcionActividad,
    required this.isGlobal,
    required this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['descripcion_actividad'] = Variable<String>(descripcionActividad);
    map['is_global'] = Variable<bool>(isGlobal);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  BancoActividadesCompanion toCompanion(bool nullToAbsent) {
    return BancoActividadesCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      descripcionActividad: Value(descripcionActividad),
      isGlobal: Value(isGlobal),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory BancoActividad.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BancoActividad(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      descripcionActividad: serializer.fromJson<String>(
        json['descripcionActividad'],
      ),
      isGlobal: serializer.fromJson<bool>(json['isGlobal']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'descripcionActividad': serializer.toJson<String>(descripcionActividad),
      'isGlobal': serializer.toJson<bool>(isGlobal),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  BancoActividad copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? descripcionActividad,
    bool? isGlobal,
    bool? isDeleted,
    String? createdAt,
  }) => BancoActividad(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    descripcionActividad: descripcionActividad ?? this.descripcionActividad,
    isGlobal: isGlobal ?? this.isGlobal,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  BancoActividad copyWithCompanion(BancoActividadesCompanion data) {
    return BancoActividad(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      descripcionActividad: data.descripcionActividad.present
          ? data.descripcionActividad.value
          : this.descripcionActividad,
      isGlobal: data.isGlobal.present ? data.isGlobal.value : this.isGlobal,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BancoActividad(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('descripcionActividad: $descripcionActividad, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    descripcionActividad,
    isGlobal,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BancoActividad &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.descripcionActividad == this.descripcionActividad &&
          other.isGlobal == this.isGlobal &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class BancoActividadesCompanion extends UpdateCompanion<BancoActividad> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> descripcionActividad;
  final Value<bool> isGlobal;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  const BancoActividadesCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.descripcionActividad = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BancoActividadesCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String descripcionActividad,
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : descripcionActividad = Value(descripcionActividad);
  static Insertable<BancoActividad> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? descripcionActividad,
    Expression<bool>? isGlobal,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (descripcionActividad != null)
        'descripcion_actividad': descripcionActividad,
      if (isGlobal != null) 'is_global': isGlobal,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BancoActividadesCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? descripcionActividad,
    Value<bool>? isGlobal,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
  }) {
    return BancoActividadesCompanion(
      id: id ?? this.id,
      idGlobal: idGlobal ?? this.idGlobal,
      descripcionActividad: descripcionActividad ?? this.descripcionActividad,
      isGlobal: isGlobal ?? this.isGlobal,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (descripcionActividad.present) {
      map['descripcion_actividad'] = Variable<String>(
        descripcionActividad.value,
      );
    }
    if (isGlobal.present) {
      map['is_global'] = Variable<bool>(isGlobal.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BancoActividadesCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('descripcionActividad: $descripcionActividad, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BancoPreguntasTable extends BancoPreguntas
    with TableInfo<$BancoPreguntasTable, BancoPregunta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BancoPreguntasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _categoriaMeta = const VerificationMeta(
    'categoria',
  );
  @override
  late final GeneratedColumn<String> categoria = GeneratedColumn<String>(
    'categoria',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subcategoriaMeta = const VerificationMeta(
    'subcategoria',
  );
  @override
  late final GeneratedColumn<String> subcategoria = GeneratedColumn<String>(
    'subcategoria',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descripcionPreguntaMeta =
      const VerificationMeta('descripcionPregunta');
  @override
  late final GeneratedColumn<String> descripcionPregunta =
      GeneratedColumn<String>(
        'descripcion_pregunta',
        aliasedName,
        false,
        additionalChecks: GeneratedColumn.checkTextLength(
          minTextLength: 1,
          maxTextLength: 1000,
        ),
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _tipoRespuestaMeta = const VerificationMeta(
    'tipoRespuesta',
  );
  @override
  late final GeneratedColumn<String> tipoRespuesta = GeneratedColumn<String>(
    'tipo_respuesta',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opcionesSeleccionMeta = const VerificationMeta(
    'opcionesSeleccion',
  );
  @override
  late final GeneratedColumn<String> opcionesSeleccion =
      GeneratedColumn<String>(
        'opciones_seleccion',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _unidadMedidaMeta = const VerificationMeta(
    'unidadMedida',
  );
  @override
  late final GeneratedColumn<String> unidadMedida = GeneratedColumn<String>(
    'unidad_medida',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 50),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorMinimoMeta = const VerificationMeta(
    'valorMinimo',
  );
  @override
  late final GeneratedColumn<double> valorMinimo = GeneratedColumn<double>(
    'valor_minimo',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valorMaximoMeta = const VerificationMeta(
    'valorMaximo',
  );
  @override
  late final GeneratedColumn<double> valorMaximo = GeneratedColumn<double>(
    'valor_maximo',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _normaReferenciaMeta = const VerificationMeta(
    'normaReferencia',
  );
  @override
  late final GeneratedColumn<String> normaReferencia = GeneratedColumn<String>(
    'norma_referencia',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _esObligatoriaMeta = const VerificationMeta(
    'esObligatoria',
  );
  @override
  late final GeneratedColumn<bool> esObligatoria = GeneratedColumn<bool>(
    'es_obligatoria',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("es_obligatoria" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _ordenDisplayMeta = const VerificationMeta(
    'ordenDisplay',
  );
  @override
  late final GeneratedColumn<int> ordenDisplay = GeneratedColumn<int>(
    'orden_display',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _aplicableTiposInformeMeta =
      const VerificationMeta('aplicableTiposInforme');
  @override
  late final GeneratedColumn<String> aplicableTiposInforme =
      GeneratedColumn<String>(
        'aplicable_tipos_informe',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _isGlobalMeta = const VerificationMeta(
    'isGlobal',
  );
  @override
  late final GeneratedColumn<bool> isGlobal = GeneratedColumn<bool>(
    'is_global',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_global" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    categoria,
    subcategoria,
    descripcionPregunta,
    tipoRespuesta,
    opcionesSeleccion,
    unidadMedida,
    valorMinimo,
    valorMaximo,
    normaReferencia,
    esObligatoria,
    ordenDisplay,
    aplicableTiposInforme,
    isGlobal,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'banco_preguntas';
  @override
  VerificationContext validateIntegrity(
    Insertable<BancoPregunta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('categoria')) {
      context.handle(
        _categoriaMeta,
        categoria.isAcceptableOrUnknown(data['categoria']!, _categoriaMeta),
      );
    } else if (isInserting) {
      context.missing(_categoriaMeta);
    }
    if (data.containsKey('subcategoria')) {
      context.handle(
        _subcategoriaMeta,
        subcategoria.isAcceptableOrUnknown(
          data['subcategoria']!,
          _subcategoriaMeta,
        ),
      );
    }
    if (data.containsKey('descripcion_pregunta')) {
      context.handle(
        _descripcionPreguntaMeta,
        descripcionPregunta.isAcceptableOrUnknown(
          data['descripcion_pregunta']!,
          _descripcionPreguntaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descripcionPreguntaMeta);
    }
    if (data.containsKey('tipo_respuesta')) {
      context.handle(
        _tipoRespuestaMeta,
        tipoRespuesta.isAcceptableOrUnknown(
          data['tipo_respuesta']!,
          _tipoRespuestaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoRespuestaMeta);
    }
    if (data.containsKey('opciones_seleccion')) {
      context.handle(
        _opcionesSeleccionMeta,
        opcionesSeleccion.isAcceptableOrUnknown(
          data['opciones_seleccion']!,
          _opcionesSeleccionMeta,
        ),
      );
    }
    if (data.containsKey('unidad_medida')) {
      context.handle(
        _unidadMedidaMeta,
        unidadMedida.isAcceptableOrUnknown(
          data['unidad_medida']!,
          _unidadMedidaMeta,
        ),
      );
    }
    if (data.containsKey('valor_minimo')) {
      context.handle(
        _valorMinimoMeta,
        valorMinimo.isAcceptableOrUnknown(
          data['valor_minimo']!,
          _valorMinimoMeta,
        ),
      );
    }
    if (data.containsKey('valor_maximo')) {
      context.handle(
        _valorMaximoMeta,
        valorMaximo.isAcceptableOrUnknown(
          data['valor_maximo']!,
          _valorMaximoMeta,
        ),
      );
    }
    if (data.containsKey('norma_referencia')) {
      context.handle(
        _normaReferenciaMeta,
        normaReferencia.isAcceptableOrUnknown(
          data['norma_referencia']!,
          _normaReferenciaMeta,
        ),
      );
    }
    if (data.containsKey('es_obligatoria')) {
      context.handle(
        _esObligatoriaMeta,
        esObligatoria.isAcceptableOrUnknown(
          data['es_obligatoria']!,
          _esObligatoriaMeta,
        ),
      );
    }
    if (data.containsKey('orden_display')) {
      context.handle(
        _ordenDisplayMeta,
        ordenDisplay.isAcceptableOrUnknown(
          data['orden_display']!,
          _ordenDisplayMeta,
        ),
      );
    }
    if (data.containsKey('aplicable_tipos_informe')) {
      context.handle(
        _aplicableTiposInformeMeta,
        aplicableTiposInforme.isAcceptableOrUnknown(
          data['aplicable_tipos_informe']!,
          _aplicableTiposInformeMeta,
        ),
      );
    }
    if (data.containsKey('is_global')) {
      context.handle(
        _isGlobalMeta,
        isGlobal.isAcceptableOrUnknown(data['is_global']!, _isGlobalMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BancoPregunta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BancoPregunta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      categoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}categoria'],
      )!,
      subcategoria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subcategoria'],
      ),
      descripcionPregunta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion_pregunta'],
      )!,
      tipoRespuesta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_respuesta'],
      )!,
      opcionesSeleccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opciones_seleccion'],
      ),
      unidadMedida: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unidad_medida'],
      ),
      valorMinimo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor_minimo'],
      ),
      valorMaximo: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}valor_maximo'],
      ),
      normaReferencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}norma_referencia'],
      ),
      esObligatoria: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}es_obligatoria'],
      )!,
      ordenDisplay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden_display'],
      )!,
      aplicableTiposInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aplicable_tipos_informe'],
      )!,
      isGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_global'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BancoPreguntasTable createAlias(String alias) {
    return $BancoPreguntasTable(attachedDatabase, alias);
  }
}

class BancoPregunta extends DataClass implements Insertable<BancoPregunta> {
  final int id;
  final String? idGlobal;
  final String categoria;
  final String? subcategoria;
  final String descripcionPregunta;
  final String tipoRespuesta;
  final String? opcionesSeleccion;
  final String? unidadMedida;
  final double? valorMinimo;
  final double? valorMaximo;
  final String? normaReferencia;
  final bool esObligatoria;
  final int ordenDisplay;
  final String aplicableTiposInforme;
  final bool isGlobal;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;
  const BancoPregunta({
    required this.id,
    this.idGlobal,
    required this.categoria,
    this.subcategoria,
    required this.descripcionPregunta,
    required this.tipoRespuesta,
    this.opcionesSeleccion,
    this.unidadMedida,
    this.valorMinimo,
    this.valorMaximo,
    this.normaReferencia,
    required this.esObligatoria,
    required this.ordenDisplay,
    required this.aplicableTiposInforme,
    required this.isGlobal,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['categoria'] = Variable<String>(categoria);
    if (!nullToAbsent || subcategoria != null) {
      map['subcategoria'] = Variable<String>(subcategoria);
    }
    map['descripcion_pregunta'] = Variable<String>(descripcionPregunta);
    map['tipo_respuesta'] = Variable<String>(tipoRespuesta);
    if (!nullToAbsent || opcionesSeleccion != null) {
      map['opciones_seleccion'] = Variable<String>(opcionesSeleccion);
    }
    if (!nullToAbsent || unidadMedida != null) {
      map['unidad_medida'] = Variable<String>(unidadMedida);
    }
    if (!nullToAbsent || valorMinimo != null) {
      map['valor_minimo'] = Variable<double>(valorMinimo);
    }
    if (!nullToAbsent || valorMaximo != null) {
      map['valor_maximo'] = Variable<double>(valorMaximo);
    }
    if (!nullToAbsent || normaReferencia != null) {
      map['norma_referencia'] = Variable<String>(normaReferencia);
    }
    map['es_obligatoria'] = Variable<bool>(esObligatoria);
    map['orden_display'] = Variable<int>(ordenDisplay);
    map['aplicable_tipos_informe'] = Variable<String>(aplicableTiposInforme);
    map['is_global'] = Variable<bool>(isGlobal);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  BancoPreguntasCompanion toCompanion(bool nullToAbsent) {
    return BancoPreguntasCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      categoria: Value(categoria),
      subcategoria: subcategoria == null && nullToAbsent
          ? const Value.absent()
          : Value(subcategoria),
      descripcionPregunta: Value(descripcionPregunta),
      tipoRespuesta: Value(tipoRespuesta),
      opcionesSeleccion: opcionesSeleccion == null && nullToAbsent
          ? const Value.absent()
          : Value(opcionesSeleccion),
      unidadMedida: unidadMedida == null && nullToAbsent
          ? const Value.absent()
          : Value(unidadMedida),
      valorMinimo: valorMinimo == null && nullToAbsent
          ? const Value.absent()
          : Value(valorMinimo),
      valorMaximo: valorMaximo == null && nullToAbsent
          ? const Value.absent()
          : Value(valorMaximo),
      normaReferencia: normaReferencia == null && nullToAbsent
          ? const Value.absent()
          : Value(normaReferencia),
      esObligatoria: Value(esObligatoria),
      ordenDisplay: Value(ordenDisplay),
      aplicableTiposInforme: Value(aplicableTiposInforme),
      isGlobal: Value(isGlobal),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BancoPregunta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BancoPregunta(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      categoria: serializer.fromJson<String>(json['categoria']),
      subcategoria: serializer.fromJson<String?>(json['subcategoria']),
      descripcionPregunta: serializer.fromJson<String>(
        json['descripcionPregunta'],
      ),
      tipoRespuesta: serializer.fromJson<String>(json['tipoRespuesta']),
      opcionesSeleccion: serializer.fromJson<String?>(
        json['opcionesSeleccion'],
      ),
      unidadMedida: serializer.fromJson<String?>(json['unidadMedida']),
      valorMinimo: serializer.fromJson<double?>(json['valorMinimo']),
      valorMaximo: serializer.fromJson<double?>(json['valorMaximo']),
      normaReferencia: serializer.fromJson<String?>(json['normaReferencia']),
      esObligatoria: serializer.fromJson<bool>(json['esObligatoria']),
      ordenDisplay: serializer.fromJson<int>(json['ordenDisplay']),
      aplicableTiposInforme: serializer.fromJson<String>(
        json['aplicableTiposInforme'],
      ),
      isGlobal: serializer.fromJson<bool>(json['isGlobal']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'categoria': serializer.toJson<String>(categoria),
      'subcategoria': serializer.toJson<String?>(subcategoria),
      'descripcionPregunta': serializer.toJson<String>(descripcionPregunta),
      'tipoRespuesta': serializer.toJson<String>(tipoRespuesta),
      'opcionesSeleccion': serializer.toJson<String?>(opcionesSeleccion),
      'unidadMedida': serializer.toJson<String?>(unidadMedida),
      'valorMinimo': serializer.toJson<double?>(valorMinimo),
      'valorMaximo': serializer.toJson<double?>(valorMaximo),
      'normaReferencia': serializer.toJson<String?>(normaReferencia),
      'esObligatoria': serializer.toJson<bool>(esObligatoria),
      'ordenDisplay': serializer.toJson<int>(ordenDisplay),
      'aplicableTiposInforme': serializer.toJson<String>(aplicableTiposInforme),
      'isGlobal': serializer.toJson<bool>(isGlobal),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  BancoPregunta copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? categoria,
    Value<String?> subcategoria = const Value.absent(),
    String? descripcionPregunta,
    String? tipoRespuesta,
    Value<String?> opcionesSeleccion = const Value.absent(),
    Value<String?> unidadMedida = const Value.absent(),
    Value<double?> valorMinimo = const Value.absent(),
    Value<double?> valorMaximo = const Value.absent(),
    Value<String?> normaReferencia = const Value.absent(),
    bool? esObligatoria,
    int? ordenDisplay,
    String? aplicableTiposInforme,
    bool? isGlobal,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
  }) => BancoPregunta(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    categoria: categoria ?? this.categoria,
    subcategoria: subcategoria.present ? subcategoria.value : this.subcategoria,
    descripcionPregunta: descripcionPregunta ?? this.descripcionPregunta,
    tipoRespuesta: tipoRespuesta ?? this.tipoRespuesta,
    opcionesSeleccion: opcionesSeleccion.present
        ? opcionesSeleccion.value
        : this.opcionesSeleccion,
    unidadMedida: unidadMedida.present ? unidadMedida.value : this.unidadMedida,
    valorMinimo: valorMinimo.present ? valorMinimo.value : this.valorMinimo,
    valorMaximo: valorMaximo.present ? valorMaximo.value : this.valorMaximo,
    normaReferencia: normaReferencia.present
        ? normaReferencia.value
        : this.normaReferencia,
    esObligatoria: esObligatoria ?? this.esObligatoria,
    ordenDisplay: ordenDisplay ?? this.ordenDisplay,
    aplicableTiposInforme: aplicableTiposInforme ?? this.aplicableTiposInforme,
    isGlobal: isGlobal ?? this.isGlobal,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BancoPregunta copyWithCompanion(BancoPreguntasCompanion data) {
    return BancoPregunta(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      categoria: data.categoria.present ? data.categoria.value : this.categoria,
      subcategoria: data.subcategoria.present
          ? data.subcategoria.value
          : this.subcategoria,
      descripcionPregunta: data.descripcionPregunta.present
          ? data.descripcionPregunta.value
          : this.descripcionPregunta,
      tipoRespuesta: data.tipoRespuesta.present
          ? data.tipoRespuesta.value
          : this.tipoRespuesta,
      opcionesSeleccion: data.opcionesSeleccion.present
          ? data.opcionesSeleccion.value
          : this.opcionesSeleccion,
      unidadMedida: data.unidadMedida.present
          ? data.unidadMedida.value
          : this.unidadMedida,
      valorMinimo: data.valorMinimo.present
          ? data.valorMinimo.value
          : this.valorMinimo,
      valorMaximo: data.valorMaximo.present
          ? data.valorMaximo.value
          : this.valorMaximo,
      normaReferencia: data.normaReferencia.present
          ? data.normaReferencia.value
          : this.normaReferencia,
      esObligatoria: data.esObligatoria.present
          ? data.esObligatoria.value
          : this.esObligatoria,
      ordenDisplay: data.ordenDisplay.present
          ? data.ordenDisplay.value
          : this.ordenDisplay,
      aplicableTiposInforme: data.aplicableTiposInforme.present
          ? data.aplicableTiposInforme.value
          : this.aplicableTiposInforme,
      isGlobal: data.isGlobal.present ? data.isGlobal.value : this.isGlobal,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BancoPregunta(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('categoria: $categoria, ')
          ..write('subcategoria: $subcategoria, ')
          ..write('descripcionPregunta: $descripcionPregunta, ')
          ..write('tipoRespuesta: $tipoRespuesta, ')
          ..write('opcionesSeleccion: $opcionesSeleccion, ')
          ..write('unidadMedida: $unidadMedida, ')
          ..write('valorMinimo: $valorMinimo, ')
          ..write('valorMaximo: $valorMaximo, ')
          ..write('normaReferencia: $normaReferencia, ')
          ..write('esObligatoria: $esObligatoria, ')
          ..write('ordenDisplay: $ordenDisplay, ')
          ..write('aplicableTiposInforme: $aplicableTiposInforme, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    categoria,
    subcategoria,
    descripcionPregunta,
    tipoRespuesta,
    opcionesSeleccion,
    unidadMedida,
    valorMinimo,
    valorMaximo,
    normaReferencia,
    esObligatoria,
    ordenDisplay,
    aplicableTiposInforme,
    isGlobal,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BancoPregunta &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.categoria == this.categoria &&
          other.subcategoria == this.subcategoria &&
          other.descripcionPregunta == this.descripcionPregunta &&
          other.tipoRespuesta == this.tipoRespuesta &&
          other.opcionesSeleccion == this.opcionesSeleccion &&
          other.unidadMedida == this.unidadMedida &&
          other.valorMinimo == this.valorMinimo &&
          other.valorMaximo == this.valorMaximo &&
          other.normaReferencia == this.normaReferencia &&
          other.esObligatoria == this.esObligatoria &&
          other.ordenDisplay == this.ordenDisplay &&
          other.aplicableTiposInforme == this.aplicableTiposInforme &&
          other.isGlobal == this.isGlobal &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BancoPreguntasCompanion extends UpdateCompanion<BancoPregunta> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> categoria;
  final Value<String?> subcategoria;
  final Value<String> descripcionPregunta;
  final Value<String> tipoRespuesta;
  final Value<String?> opcionesSeleccion;
  final Value<String?> unidadMedida;
  final Value<double?> valorMinimo;
  final Value<double?> valorMaximo;
  final Value<String?> normaReferencia;
  final Value<bool> esObligatoria;
  final Value<int> ordenDisplay;
  final Value<String> aplicableTiposInforme;
  final Value<bool> isGlobal;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const BancoPreguntasCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.categoria = const Value.absent(),
    this.subcategoria = const Value.absent(),
    this.descripcionPregunta = const Value.absent(),
    this.tipoRespuesta = const Value.absent(),
    this.opcionesSeleccion = const Value.absent(),
    this.unidadMedida = const Value.absent(),
    this.valorMinimo = const Value.absent(),
    this.valorMaximo = const Value.absent(),
    this.normaReferencia = const Value.absent(),
    this.esObligatoria = const Value.absent(),
    this.ordenDisplay = const Value.absent(),
    this.aplicableTiposInforme = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BancoPreguntasCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String categoria,
    this.subcategoria = const Value.absent(),
    required String descripcionPregunta,
    required String tipoRespuesta,
    this.opcionesSeleccion = const Value.absent(),
    this.unidadMedida = const Value.absent(),
    this.valorMinimo = const Value.absent(),
    this.valorMaximo = const Value.absent(),
    this.normaReferencia = const Value.absent(),
    this.esObligatoria = const Value.absent(),
    this.ordenDisplay = const Value.absent(),
    this.aplicableTiposInforme = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : categoria = Value(categoria),
       descripcionPregunta = Value(descripcionPregunta),
       tipoRespuesta = Value(tipoRespuesta);
  static Insertable<BancoPregunta> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? categoria,
    Expression<String>? subcategoria,
    Expression<String>? descripcionPregunta,
    Expression<String>? tipoRespuesta,
    Expression<String>? opcionesSeleccion,
    Expression<String>? unidadMedida,
    Expression<double>? valorMinimo,
    Expression<double>? valorMaximo,
    Expression<String>? normaReferencia,
    Expression<bool>? esObligatoria,
    Expression<int>? ordenDisplay,
    Expression<String>? aplicableTiposInforme,
    Expression<bool>? isGlobal,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (categoria != null) 'categoria': categoria,
      if (subcategoria != null) 'subcategoria': subcategoria,
      if (descripcionPregunta != null)
        'descripcion_pregunta': descripcionPregunta,
      if (tipoRespuesta != null) 'tipo_respuesta': tipoRespuesta,
      if (opcionesSeleccion != null) 'opciones_seleccion': opcionesSeleccion,
      if (unidadMedida != null) 'unidad_medida': unidadMedida,
      if (valorMinimo != null) 'valor_minimo': valorMinimo,
      if (valorMaximo != null) 'valor_maximo': valorMaximo,
      if (normaReferencia != null) 'norma_referencia': normaReferencia,
      if (esObligatoria != null) 'es_obligatoria': esObligatoria,
      if (ordenDisplay != null) 'orden_display': ordenDisplay,
      if (aplicableTiposInforme != null)
        'aplicable_tipos_informe': aplicableTiposInforme,
      if (isGlobal != null) 'is_global': isGlobal,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BancoPreguntasCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? categoria,
    Value<String?>? subcategoria,
    Value<String>? descripcionPregunta,
    Value<String>? tipoRespuesta,
    Value<String?>? opcionesSeleccion,
    Value<String?>? unidadMedida,
    Value<double?>? valorMinimo,
    Value<double?>? valorMaximo,
    Value<String?>? normaReferencia,
    Value<bool>? esObligatoria,
    Value<int>? ordenDisplay,
    Value<String>? aplicableTiposInforme,
    Value<bool>? isGlobal,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return BancoPreguntasCompanion(
      id: id ?? this.id,
      idGlobal: idGlobal ?? this.idGlobal,
      categoria: categoria ?? this.categoria,
      subcategoria: subcategoria ?? this.subcategoria,
      descripcionPregunta: descripcionPregunta ?? this.descripcionPregunta,
      tipoRespuesta: tipoRespuesta ?? this.tipoRespuesta,
      opcionesSeleccion: opcionesSeleccion ?? this.opcionesSeleccion,
      unidadMedida: unidadMedida ?? this.unidadMedida,
      valorMinimo: valorMinimo ?? this.valorMinimo,
      valorMaximo: valorMaximo ?? this.valorMaximo,
      normaReferencia: normaReferencia ?? this.normaReferencia,
      esObligatoria: esObligatoria ?? this.esObligatoria,
      ordenDisplay: ordenDisplay ?? this.ordenDisplay,
      aplicableTiposInforme:
          aplicableTiposInforme ?? this.aplicableTiposInforme,
      isGlobal: isGlobal ?? this.isGlobal,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (categoria.present) {
      map['categoria'] = Variable<String>(categoria.value);
    }
    if (subcategoria.present) {
      map['subcategoria'] = Variable<String>(subcategoria.value);
    }
    if (descripcionPregunta.present) {
      map['descripcion_pregunta'] = Variable<String>(descripcionPregunta.value);
    }
    if (tipoRespuesta.present) {
      map['tipo_respuesta'] = Variable<String>(tipoRespuesta.value);
    }
    if (opcionesSeleccion.present) {
      map['opciones_seleccion'] = Variable<String>(opcionesSeleccion.value);
    }
    if (unidadMedida.present) {
      map['unidad_medida'] = Variable<String>(unidadMedida.value);
    }
    if (valorMinimo.present) {
      map['valor_minimo'] = Variable<double>(valorMinimo.value);
    }
    if (valorMaximo.present) {
      map['valor_maximo'] = Variable<double>(valorMaximo.value);
    }
    if (normaReferencia.present) {
      map['norma_referencia'] = Variable<String>(normaReferencia.value);
    }
    if (esObligatoria.present) {
      map['es_obligatoria'] = Variable<bool>(esObligatoria.value);
    }
    if (ordenDisplay.present) {
      map['orden_display'] = Variable<int>(ordenDisplay.value);
    }
    if (aplicableTiposInforme.present) {
      map['aplicable_tipos_informe'] = Variable<String>(
        aplicableTiposInforme.value,
      );
    }
    if (isGlobal.present) {
      map['is_global'] = Variable<bool>(isGlobal.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BancoPreguntasCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('categoria: $categoria, ')
          ..write('subcategoria: $subcategoria, ')
          ..write('descripcionPregunta: $descripcionPregunta, ')
          ..write('tipoRespuesta: $tipoRespuesta, ')
          ..write('opcionesSeleccion: $opcionesSeleccion, ')
          ..write('unidadMedida: $unidadMedida, ')
          ..write('valorMinimo: $valorMinimo, ')
          ..write('valorMaximo: $valorMaximo, ')
          ..write('normaReferencia: $normaReferencia, ')
          ..write('esObligatoria: $esObligatoria, ')
          ..write('ordenDisplay: $ordenDisplay, ')
          ..write('aplicableTiposInforme: $aplicableTiposInforme, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BancoEvidenciasSfvTable extends BancoEvidenciasSfv
    with TableInfo<$BancoEvidenciasSfvTable, BancoEvidenciaSfv> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BancoEvidenciasSfvTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionDefaultMeta =
      const VerificationMeta('descripcionDefault');
  @override
  late final GeneratedColumn<String> descripcionDefault =
      GeneratedColumn<String>(
        'descripcion_default',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 500),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ordenDisplayMeta = const VerificationMeta(
    'ordenDisplay',
  );
  @override
  late final GeneratedColumn<int> ordenDisplay = GeneratedColumn<int>(
    'orden_display',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isGlobalMeta = const VerificationMeta(
    'isGlobal',
  );
  @override
  late final GeneratedColumn<bool> isGlobal = GeneratedColumn<bool>(
    'is_global',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_global" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    titulo,
    descripcionDefault,
    ordenDisplay,
    isGlobal,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'banco_evidencias_sfv';
  @override
  VerificationContext validateIntegrity(
    Insertable<BancoEvidenciaSfv> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('descripcion_default')) {
      context.handle(
        _descripcionDefaultMeta,
        descripcionDefault.isAcceptableOrUnknown(
          data['descripcion_default']!,
          _descripcionDefaultMeta,
        ),
      );
    }
    if (data.containsKey('orden_display')) {
      context.handle(
        _ordenDisplayMeta,
        ordenDisplay.isAcceptableOrUnknown(
          data['orden_display']!,
          _ordenDisplayMeta,
        ),
      );
    }
    if (data.containsKey('is_global')) {
      context.handle(
        _isGlobalMeta,
        isGlobal.isAcceptableOrUnknown(data['is_global']!, _isGlobalMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BancoEvidenciaSfv map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BancoEvidenciaSfv(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      descripcionDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion_default'],
      ),
      ordenDisplay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden_display'],
      )!,
      isGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_global'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BancoEvidenciasSfvTable createAlias(String alias) {
    return $BancoEvidenciasSfvTable(attachedDatabase, alias);
  }
}

class BancoEvidenciaSfv extends DataClass
    implements Insertable<BancoEvidenciaSfv> {
  final int id;
  final String? idGlobal;
  final String titulo;
  final String? descripcionDefault;
  final int ordenDisplay;
  final bool isGlobal;
  final bool isDeleted;
  final String createdAt;
  const BancoEvidenciaSfv({
    required this.id,
    this.idGlobal,
    required this.titulo,
    this.descripcionDefault,
    required this.ordenDisplay,
    required this.isGlobal,
    required this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['titulo'] = Variable<String>(titulo);
    if (!nullToAbsent || descripcionDefault != null) {
      map['descripcion_default'] = Variable<String>(descripcionDefault);
    }
    map['orden_display'] = Variable<int>(ordenDisplay);
    map['is_global'] = Variable<bool>(isGlobal);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  BancoEvidenciasSfvCompanion toCompanion(bool nullToAbsent) {
    return BancoEvidenciasSfvCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      titulo: Value(titulo),
      descripcionDefault: descripcionDefault == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcionDefault),
      ordenDisplay: Value(ordenDisplay),
      isGlobal: Value(isGlobal),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory BancoEvidenciaSfv.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BancoEvidenciaSfv(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      titulo: serializer.fromJson<String>(json['titulo']),
      descripcionDefault: serializer.fromJson<String?>(
        json['descripcionDefault'],
      ),
      ordenDisplay: serializer.fromJson<int>(json['ordenDisplay']),
      isGlobal: serializer.fromJson<bool>(json['isGlobal']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'titulo': serializer.toJson<String>(titulo),
      'descripcionDefault': serializer.toJson<String?>(descripcionDefault),
      'ordenDisplay': serializer.toJson<int>(ordenDisplay),
      'isGlobal': serializer.toJson<bool>(isGlobal),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  BancoEvidenciaSfv copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? titulo,
    Value<String?> descripcionDefault = const Value.absent(),
    int? ordenDisplay,
    bool? isGlobal,
    bool? isDeleted,
    String? createdAt,
  }) => BancoEvidenciaSfv(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    titulo: titulo ?? this.titulo,
    descripcionDefault: descripcionDefault.present
        ? descripcionDefault.value
        : this.descripcionDefault,
    ordenDisplay: ordenDisplay ?? this.ordenDisplay,
    isGlobal: isGlobal ?? this.isGlobal,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  BancoEvidenciaSfv copyWithCompanion(BancoEvidenciasSfvCompanion data) {
    return BancoEvidenciaSfv(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      descripcionDefault: data.descripcionDefault.present
          ? data.descripcionDefault.value
          : this.descripcionDefault,
      ordenDisplay: data.ordenDisplay.present
          ? data.ordenDisplay.value
          : this.ordenDisplay,
      isGlobal: data.isGlobal.present ? data.isGlobal.value : this.isGlobal,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BancoEvidenciaSfv(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('titulo: $titulo, ')
          ..write('descripcionDefault: $descripcionDefault, ')
          ..write('ordenDisplay: $ordenDisplay, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    titulo,
    descripcionDefault,
    ordenDisplay,
    isGlobal,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BancoEvidenciaSfv &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.titulo == this.titulo &&
          other.descripcionDefault == this.descripcionDefault &&
          other.ordenDisplay == this.ordenDisplay &&
          other.isGlobal == this.isGlobal &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class BancoEvidenciasSfvCompanion extends UpdateCompanion<BancoEvidenciaSfv> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> titulo;
  final Value<String?> descripcionDefault;
  final Value<int> ordenDisplay;
  final Value<bool> isGlobal;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  const BancoEvidenciasSfvCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.titulo = const Value.absent(),
    this.descripcionDefault = const Value.absent(),
    this.ordenDisplay = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BancoEvidenciasSfvCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String titulo,
    this.descripcionDefault = const Value.absent(),
    this.ordenDisplay = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : titulo = Value(titulo);
  static Insertable<BancoEvidenciaSfv> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? titulo,
    Expression<String>? descripcionDefault,
    Expression<int>? ordenDisplay,
    Expression<bool>? isGlobal,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (titulo != null) 'titulo': titulo,
      if (descripcionDefault != null) 'descripcion_default': descripcionDefault,
      if (ordenDisplay != null) 'orden_display': ordenDisplay,
      if (isGlobal != null) 'is_global': isGlobal,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BancoEvidenciasSfvCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? titulo,
    Value<String?>? descripcionDefault,
    Value<int>? ordenDisplay,
    Value<bool>? isGlobal,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
  }) {
    return BancoEvidenciasSfvCompanion(
      id: id ?? this.id,
      idGlobal: idGlobal ?? this.idGlobal,
      titulo: titulo ?? this.titulo,
      descripcionDefault: descripcionDefault ?? this.descripcionDefault,
      ordenDisplay: ordenDisplay ?? this.ordenDisplay,
      isGlobal: isGlobal ?? this.isGlobal,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (descripcionDefault.present) {
      map['descripcion_default'] = Variable<String>(descripcionDefault.value);
    }
    if (ordenDisplay.present) {
      map['orden_display'] = Variable<int>(ordenDisplay.value);
    }
    if (isGlobal.present) {
      map['is_global'] = Variable<bool>(isGlobal.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BancoEvidenciasSfvCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('titulo: $titulo, ')
          ..write('descripcionDefault: $descripcionDefault, ')
          ..write('ordenDisplay: $ordenDisplay, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BancoCargasSfvTable extends BancoCargasSfv
    with TableInfo<$BancoCargasSfvTable, BancoCargaSfv> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BancoCargasSfvTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _picoDefaultMeta = const VerificationMeta(
    'picoDefault',
  );
  @override
  late final GeneratedColumn<double> picoDefault = GeneratedColumn<double>(
    'pico_default',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nominalDefaultMeta = const VerificationMeta(
    'nominalDefault',
  );
  @override
  late final GeneratedColumn<double> nominalDefault = GeneratedColumn<double>(
    'nominal_default',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isGlobalMeta = const VerificationMeta(
    'isGlobal',
  );
  @override
  late final GeneratedColumn<bool> isGlobal = GeneratedColumn<bool>(
    'is_global',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_global" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    nombre,
    picoDefault,
    nominalDefault,
    isGlobal,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'banco_cargas_sfv';
  @override
  VerificationContext validateIntegrity(
    Insertable<BancoCargaSfv> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('pico_default')) {
      context.handle(
        _picoDefaultMeta,
        picoDefault.isAcceptableOrUnknown(
          data['pico_default']!,
          _picoDefaultMeta,
        ),
      );
    }
    if (data.containsKey('nominal_default')) {
      context.handle(
        _nominalDefaultMeta,
        nominalDefault.isAcceptableOrUnknown(
          data['nominal_default']!,
          _nominalDefaultMeta,
        ),
      );
    }
    if (data.containsKey('is_global')) {
      context.handle(
        _isGlobalMeta,
        isGlobal.isAcceptableOrUnknown(data['is_global']!, _isGlobalMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BancoCargaSfv map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BancoCargaSfv(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      picoDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pico_default'],
      ),
      nominalDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}nominal_default'],
      ),
      isGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_global'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BancoCargasSfvTable createAlias(String alias) {
    return $BancoCargasSfvTable(attachedDatabase, alias);
  }
}

class BancoCargaSfv extends DataClass implements Insertable<BancoCargaSfv> {
  final int id;
  final String? idGlobal;
  final String nombre;
  final double? picoDefault;
  final double? nominalDefault;
  final bool isGlobal;
  final bool isDeleted;
  final String createdAt;
  const BancoCargaSfv({
    required this.id,
    this.idGlobal,
    required this.nombre,
    this.picoDefault,
    this.nominalDefault,
    required this.isGlobal,
    required this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || picoDefault != null) {
      map['pico_default'] = Variable<double>(picoDefault);
    }
    if (!nullToAbsent || nominalDefault != null) {
      map['nominal_default'] = Variable<double>(nominalDefault);
    }
    map['is_global'] = Variable<bool>(isGlobal);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  BancoCargasSfvCompanion toCompanion(bool nullToAbsent) {
    return BancoCargasSfvCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      nombre: Value(nombre),
      picoDefault: picoDefault == null && nullToAbsent
          ? const Value.absent()
          : Value(picoDefault),
      nominalDefault: nominalDefault == null && nullToAbsent
          ? const Value.absent()
          : Value(nominalDefault),
      isGlobal: Value(isGlobal),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory BancoCargaSfv.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BancoCargaSfv(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      nombre: serializer.fromJson<String>(json['nombre']),
      picoDefault: serializer.fromJson<double?>(json['picoDefault']),
      nominalDefault: serializer.fromJson<double?>(json['nominalDefault']),
      isGlobal: serializer.fromJson<bool>(json['isGlobal']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'nombre': serializer.toJson<String>(nombre),
      'picoDefault': serializer.toJson<double?>(picoDefault),
      'nominalDefault': serializer.toJson<double?>(nominalDefault),
      'isGlobal': serializer.toJson<bool>(isGlobal),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  BancoCargaSfv copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? nombre,
    Value<double?> picoDefault = const Value.absent(),
    Value<double?> nominalDefault = const Value.absent(),
    bool? isGlobal,
    bool? isDeleted,
    String? createdAt,
  }) => BancoCargaSfv(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    nombre: nombre ?? this.nombre,
    picoDefault: picoDefault.present ? picoDefault.value : this.picoDefault,
    nominalDefault: nominalDefault.present
        ? nominalDefault.value
        : this.nominalDefault,
    isGlobal: isGlobal ?? this.isGlobal,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  BancoCargaSfv copyWithCompanion(BancoCargasSfvCompanion data) {
    return BancoCargaSfv(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      picoDefault: data.picoDefault.present
          ? data.picoDefault.value
          : this.picoDefault,
      nominalDefault: data.nominalDefault.present
          ? data.nominalDefault.value
          : this.nominalDefault,
      isGlobal: data.isGlobal.present ? data.isGlobal.value : this.isGlobal,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BancoCargaSfv(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('nombre: $nombre, ')
          ..write('picoDefault: $picoDefault, ')
          ..write('nominalDefault: $nominalDefault, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    nombre,
    picoDefault,
    nominalDefault,
    isGlobal,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BancoCargaSfv &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.nombre == this.nombre &&
          other.picoDefault == this.picoDefault &&
          other.nominalDefault == this.nominalDefault &&
          other.isGlobal == this.isGlobal &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class BancoCargasSfvCompanion extends UpdateCompanion<BancoCargaSfv> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> nombre;
  final Value<double?> picoDefault;
  final Value<double?> nominalDefault;
  final Value<bool> isGlobal;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  const BancoCargasSfvCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.nombre = const Value.absent(),
    this.picoDefault = const Value.absent(),
    this.nominalDefault = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BancoCargasSfvCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String nombre,
    this.picoDefault = const Value.absent(),
    this.nominalDefault = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<BancoCargaSfv> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? nombre,
    Expression<double>? picoDefault,
    Expression<double>? nominalDefault,
    Expression<bool>? isGlobal,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (nombre != null) 'nombre': nombre,
      if (picoDefault != null) 'pico_default': picoDefault,
      if (nominalDefault != null) 'nominal_default': nominalDefault,
      if (isGlobal != null) 'is_global': isGlobal,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BancoCargasSfvCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? nombre,
    Value<double?>? picoDefault,
    Value<double?>? nominalDefault,
    Value<bool>? isGlobal,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
  }) {
    return BancoCargasSfvCompanion(
      id: id ?? this.id,
      idGlobal: idGlobal ?? this.idGlobal,
      nombre: nombre ?? this.nombre,
      picoDefault: picoDefault ?? this.picoDefault,
      nominalDefault: nominalDefault ?? this.nominalDefault,
      isGlobal: isGlobal ?? this.isGlobal,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (picoDefault.present) {
      map['pico_default'] = Variable<double>(picoDefault.value);
    }
    if (nominalDefault.present) {
      map['nominal_default'] = Variable<double>(nominalDefault.value);
    }
    if (isGlobal.present) {
      map['is_global'] = Variable<bool>(isGlobal.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BancoCargasSfvCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('nombre: $nombre, ')
          ..write('picoDefault: $picoDefault, ')
          ..write('nominalDefault: $nominalDefault, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $BancoInspeccionSfvTable extends BancoInspeccionSfv
    with TableInfo<$BancoInspeccionSfvTable, BancoInspeccionSfvData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BancoInspeccionSfvTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _etiquetaMeta = const VerificationMeta(
    'etiqueta',
  );
  @override
  late final GeneratedColumn<String> etiqueta = GeneratedColumn<String>(
    'etiqueta',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _claveMeta = const VerificationMeta('clave');
  @override
  late final GeneratedColumn<String> clave = GeneratedColumn<String>(
    'clave',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoInputMeta = const VerificationMeta(
    'tipoInput',
  );
  @override
  late final GeneratedColumn<String> tipoInput = GeneratedColumn<String>(
    'tipo_input',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('text'),
  );
  static const VerificationMeta _opcionesMeta = const VerificationMeta(
    'opciones',
  );
  @override
  late final GeneratedColumn<String> opciones = GeneratedColumn<String>(
    'opciones',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ordenDisplayMeta = const VerificationMeta(
    'ordenDisplay',
  );
  @override
  late final GeneratedColumn<int> ordenDisplay = GeneratedColumn<int>(
    'orden_display',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isGlobalMeta = const VerificationMeta(
    'isGlobal',
  );
  @override
  late final GeneratedColumn<bool> isGlobal = GeneratedColumn<bool>(
    'is_global',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_global" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    etiqueta,
    clave,
    tipoInput,
    opciones,
    ordenDisplay,
    isGlobal,
    isDeleted,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'banco_inspeccion_sfv';
  @override
  VerificationContext validateIntegrity(
    Insertable<BancoInspeccionSfvData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('etiqueta')) {
      context.handle(
        _etiquetaMeta,
        etiqueta.isAcceptableOrUnknown(data['etiqueta']!, _etiquetaMeta),
      );
    } else if (isInserting) {
      context.missing(_etiquetaMeta);
    }
    if (data.containsKey('clave')) {
      context.handle(
        _claveMeta,
        clave.isAcceptableOrUnknown(data['clave']!, _claveMeta),
      );
    } else if (isInserting) {
      context.missing(_claveMeta);
    }
    if (data.containsKey('tipo_input')) {
      context.handle(
        _tipoInputMeta,
        tipoInput.isAcceptableOrUnknown(data['tipo_input']!, _tipoInputMeta),
      );
    }
    if (data.containsKey('opciones')) {
      context.handle(
        _opcionesMeta,
        opciones.isAcceptableOrUnknown(data['opciones']!, _opcionesMeta),
      );
    }
    if (data.containsKey('orden_display')) {
      context.handle(
        _ordenDisplayMeta,
        ordenDisplay.isAcceptableOrUnknown(
          data['orden_display']!,
          _ordenDisplayMeta,
        ),
      );
    }
    if (data.containsKey('is_global')) {
      context.handle(
        _isGlobalMeta,
        isGlobal.isAcceptableOrUnknown(data['is_global']!, _isGlobalMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BancoInspeccionSfvData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BancoInspeccionSfvData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      etiqueta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etiqueta'],
      )!,
      clave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clave'],
      )!,
      tipoInput: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_input'],
      )!,
      opciones: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opciones'],
      ),
      ordenDisplay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden_display'],
      )!,
      isGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_global'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BancoInspeccionSfvTable createAlias(String alias) {
    return $BancoInspeccionSfvTable(attachedDatabase, alias);
  }
}

class BancoInspeccionSfvData extends DataClass
    implements Insertable<BancoInspeccionSfvData> {
  final int id;
  final String? idGlobal;
  final String etiqueta;
  final String clave;
  final String tipoInput;
  final String? opciones;
  final int ordenDisplay;
  final bool isGlobal;
  final bool isDeleted;
  final String createdAt;
  const BancoInspeccionSfvData({
    required this.id,
    this.idGlobal,
    required this.etiqueta,
    required this.clave,
    required this.tipoInput,
    this.opciones,
    required this.ordenDisplay,
    required this.isGlobal,
    required this.isDeleted,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['etiqueta'] = Variable<String>(etiqueta);
    map['clave'] = Variable<String>(clave);
    map['tipo_input'] = Variable<String>(tipoInput);
    if (!nullToAbsent || opciones != null) {
      map['opciones'] = Variable<String>(opciones);
    }
    map['orden_display'] = Variable<int>(ordenDisplay);
    map['is_global'] = Variable<bool>(isGlobal);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  BancoInspeccionSfvCompanion toCompanion(bool nullToAbsent) {
    return BancoInspeccionSfvCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      etiqueta: Value(etiqueta),
      clave: Value(clave),
      tipoInput: Value(tipoInput),
      opciones: opciones == null && nullToAbsent
          ? const Value.absent()
          : Value(opciones),
      ordenDisplay: Value(ordenDisplay),
      isGlobal: Value(isGlobal),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
    );
  }

  factory BancoInspeccionSfvData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BancoInspeccionSfvData(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      etiqueta: serializer.fromJson<String>(json['etiqueta']),
      clave: serializer.fromJson<String>(json['clave']),
      tipoInput: serializer.fromJson<String>(json['tipoInput']),
      opciones: serializer.fromJson<String?>(json['opciones']),
      ordenDisplay: serializer.fromJson<int>(json['ordenDisplay']),
      isGlobal: serializer.fromJson<bool>(json['isGlobal']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'etiqueta': serializer.toJson<String>(etiqueta),
      'clave': serializer.toJson<String>(clave),
      'tipoInput': serializer.toJson<String>(tipoInput),
      'opciones': serializer.toJson<String?>(opciones),
      'ordenDisplay': serializer.toJson<int>(ordenDisplay),
      'isGlobal': serializer.toJson<bool>(isGlobal),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  BancoInspeccionSfvData copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? etiqueta,
    String? clave,
    String? tipoInput,
    Value<String?> opciones = const Value.absent(),
    int? ordenDisplay,
    bool? isGlobal,
    bool? isDeleted,
    String? createdAt,
  }) => BancoInspeccionSfvData(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    etiqueta: etiqueta ?? this.etiqueta,
    clave: clave ?? this.clave,
    tipoInput: tipoInput ?? this.tipoInput,
    opciones: opciones.present ? opciones.value : this.opciones,
    ordenDisplay: ordenDisplay ?? this.ordenDisplay,
    isGlobal: isGlobal ?? this.isGlobal,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
  );
  BancoInspeccionSfvData copyWithCompanion(BancoInspeccionSfvCompanion data) {
    return BancoInspeccionSfvData(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      etiqueta: data.etiqueta.present ? data.etiqueta.value : this.etiqueta,
      clave: data.clave.present ? data.clave.value : this.clave,
      tipoInput: data.tipoInput.present ? data.tipoInput.value : this.tipoInput,
      opciones: data.opciones.present ? data.opciones.value : this.opciones,
      ordenDisplay: data.ordenDisplay.present
          ? data.ordenDisplay.value
          : this.ordenDisplay,
      isGlobal: data.isGlobal.present ? data.isGlobal.value : this.isGlobal,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BancoInspeccionSfvData(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('etiqueta: $etiqueta, ')
          ..write('clave: $clave, ')
          ..write('tipoInput: $tipoInput, ')
          ..write('opciones: $opciones, ')
          ..write('ordenDisplay: $ordenDisplay, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobal,
    etiqueta,
    clave,
    tipoInput,
    opciones,
    ordenDisplay,
    isGlobal,
    isDeleted,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BancoInspeccionSfvData &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.etiqueta == this.etiqueta &&
          other.clave == this.clave &&
          other.tipoInput == this.tipoInput &&
          other.opciones == this.opciones &&
          other.ordenDisplay == this.ordenDisplay &&
          other.isGlobal == this.isGlobal &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt);
}

class BancoInspeccionSfvCompanion
    extends UpdateCompanion<BancoInspeccionSfvData> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> etiqueta;
  final Value<String> clave;
  final Value<String> tipoInput;
  final Value<String?> opciones;
  final Value<int> ordenDisplay;
  final Value<bool> isGlobal;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  const BancoInspeccionSfvCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.etiqueta = const Value.absent(),
    this.clave = const Value.absent(),
    this.tipoInput = const Value.absent(),
    this.opciones = const Value.absent(),
    this.ordenDisplay = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BancoInspeccionSfvCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String etiqueta,
    required String clave,
    this.tipoInput = const Value.absent(),
    this.opciones = const Value.absent(),
    this.ordenDisplay = const Value.absent(),
    this.isGlobal = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : etiqueta = Value(etiqueta),
       clave = Value(clave);
  static Insertable<BancoInspeccionSfvData> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? etiqueta,
    Expression<String>? clave,
    Expression<String>? tipoInput,
    Expression<String>? opciones,
    Expression<int>? ordenDisplay,
    Expression<bool>? isGlobal,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (etiqueta != null) 'etiqueta': etiqueta,
      if (clave != null) 'clave': clave,
      if (tipoInput != null) 'tipo_input': tipoInput,
      if (opciones != null) 'opciones': opciones,
      if (ordenDisplay != null) 'orden_display': ordenDisplay,
      if (isGlobal != null) 'is_global': isGlobal,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BancoInspeccionSfvCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? etiqueta,
    Value<String>? clave,
    Value<String>? tipoInput,
    Value<String?>? opciones,
    Value<int>? ordenDisplay,
    Value<bool>? isGlobal,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
  }) {
    return BancoInspeccionSfvCompanion(
      id: id ?? this.id,
      idGlobal: idGlobal ?? this.idGlobal,
      etiqueta: etiqueta ?? this.etiqueta,
      clave: clave ?? this.clave,
      tipoInput: tipoInput ?? this.tipoInput,
      opciones: opciones ?? this.opciones,
      ordenDisplay: ordenDisplay ?? this.ordenDisplay,
      isGlobal: isGlobal ?? this.isGlobal,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (etiqueta.present) {
      map['etiqueta'] = Variable<String>(etiqueta.value);
    }
    if (clave.present) {
      map['clave'] = Variable<String>(clave.value);
    }
    if (tipoInput.present) {
      map['tipo_input'] = Variable<String>(tipoInput.value);
    }
    if (opciones.present) {
      map['opciones'] = Variable<String>(opciones.value);
    }
    if (ordenDisplay.present) {
      map['orden_display'] = Variable<int>(ordenDisplay.value);
    }
    if (isGlobal.present) {
      map['is_global'] = Variable<bool>(isGlobal.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BancoInspeccionSfvCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('etiqueta: $etiqueta, ')
          ..write('clave: $clave, ')
          ..write('tipoInput: $tipoInput, ')
          ..write('opciones: $opciones, ')
          ..write('ordenDisplay: $ordenDisplay, ')
          ..write('isGlobal: $isGlobal, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $InformesTecnicosTable extends InformesTecnicos
    with TableInfo<$InformesTecnicosTable, InformeTecnico> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InformesTecnicosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codigoInformeMeta = const VerificationMeta(
    'codigoInforme',
  );
  @override
  late final GeneratedColumn<String> codigoInforme = GeneratedColumn<String>(
    'codigo_informe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _tecnicoIdGlobalMeta = const VerificationMeta(
    'tecnicoIdGlobal',
  );
  @override
  late final GeneratedColumn<String> tecnicoIdGlobal = GeneratedColumn<String>(
    'tecnico_id_global',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clienteIdMeta = const VerificationMeta(
    'clienteId',
  );
  @override
  late final GeneratedColumn<int> clienteId = GeneratedColumn<int>(
    'cliente_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES clientes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sucursalIdMeta = const VerificationMeta(
    'sucursalId',
  );
  @override
  late final GeneratedColumn<int> sucursalId = GeneratedColumn<int>(
    'sucursal_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sucursales_ubicaciones (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fechaVisitaMeta = const VerificationMeta(
    'fechaVisita',
  );
  @override
  late final GeneratedColumn<String> fechaVisita = GeneratedColumn<String>(
    'fecha_visita',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaInformeMeta = const VerificationMeta(
    'fechaInforme',
  );
  @override
  late final GeneratedColumn<String> fechaInforme = GeneratedColumn<String>(
    'fecha_informe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoInformeMeta = const VerificationMeta(
    'tipoInforme',
  );
  @override
  late final GeneratedColumn<String> tipoInforme = GeneratedColumn<String>(
    'tipo_informe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _datosEspecificosJsonMeta =
      const VerificationMeta('datosEspecificosJson');
  @override
  late final GeneratedColumn<String> datosEspecificosJson =
      GeneratedColumn<String>(
        'datos_especificos_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _pdfRutaLocalMeta = const VerificationMeta(
    'pdfRutaLocal',
  );
  @override
  late final GeneratedColumn<String> pdfRutaLocal = GeneratedColumn<String>(
    'pdf_ruta_local',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _motivoRevisionMeta = const VerificationMeta(
    'motivoRevision',
  );
  @override
  late final GeneratedColumn<String> motivoRevision = GeneratedColumn<String>(
    'motivo_revision',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atendidoPorMeta = const VerificationMeta(
    'atendidoPor',
  );
  @override
  late final GeneratedColumn<String> atendidoPor = GeneratedColumn<String>(
    'atendido_por',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoPlantillaMeta = const VerificationMeta(
    'tipoPlantilla',
  );
  @override
  late final GeneratedColumn<String> tipoPlantilla = GeneratedColumn<String>(
    'tipo_plantilla',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Levantamiento'),
  );
  static const VerificationMeta _estadoSincronizacionMeta =
      const VerificationMeta('estadoSincronizacion');
  @override
  late final GeneratedColumn<bool> estadoSincronizacion = GeneratedColumn<bool>(
    'estado_sincronizacion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("estado_sincronizacion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    codigoInforme,
    tecnicoIdGlobal,
    clienteId,
    sucursalId,
    fechaVisita,
    fechaInforme,
    tipoInforme,
    datosEspecificosJson,
    pdfRutaLocal,
    version,
    motivoRevision,
    atendidoPor,
    tipoPlantilla,
    estadoSincronizacion,
    isDeleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'informes_tecnicos';
  @override
  VerificationContext validateIntegrity(
    Insertable<InformeTecnico> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('codigo_informe')) {
      context.handle(
        _codigoInformeMeta,
        codigoInforme.isAcceptableOrUnknown(
          data['codigo_informe']!,
          _codigoInformeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_codigoInformeMeta);
    }
    if (data.containsKey('tecnico_id_global')) {
      context.handle(
        _tecnicoIdGlobalMeta,
        tecnicoIdGlobal.isAcceptableOrUnknown(
          data['tecnico_id_global']!,
          _tecnicoIdGlobalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tecnicoIdGlobalMeta);
    }
    if (data.containsKey('cliente_id')) {
      context.handle(
        _clienteIdMeta,
        clienteId.isAcceptableOrUnknown(data['cliente_id']!, _clienteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clienteIdMeta);
    }
    if (data.containsKey('sucursal_id')) {
      context.handle(
        _sucursalIdMeta,
        sucursalId.isAcceptableOrUnknown(data['sucursal_id']!, _sucursalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sucursalIdMeta);
    }
    if (data.containsKey('fecha_visita')) {
      context.handle(
        _fechaVisitaMeta,
        fechaVisita.isAcceptableOrUnknown(
          data['fecha_visita']!,
          _fechaVisitaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaVisitaMeta);
    }
    if (data.containsKey('fecha_informe')) {
      context.handle(
        _fechaInformeMeta,
        fechaInforme.isAcceptableOrUnknown(
          data['fecha_informe']!,
          _fechaInformeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaInformeMeta);
    }
    if (data.containsKey('tipo_informe')) {
      context.handle(
        _tipoInformeMeta,
        tipoInforme.isAcceptableOrUnknown(
          data['tipo_informe']!,
          _tipoInformeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoInformeMeta);
    }
    if (data.containsKey('datos_especificos_json')) {
      context.handle(
        _datosEspecificosJsonMeta,
        datosEspecificosJson.isAcceptableOrUnknown(
          data['datos_especificos_json']!,
          _datosEspecificosJsonMeta,
        ),
      );
    }
    if (data.containsKey('pdf_ruta_local')) {
      context.handle(
        _pdfRutaLocalMeta,
        pdfRutaLocal.isAcceptableOrUnknown(
          data['pdf_ruta_local']!,
          _pdfRutaLocalMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('motivo_revision')) {
      context.handle(
        _motivoRevisionMeta,
        motivoRevision.isAcceptableOrUnknown(
          data['motivo_revision']!,
          _motivoRevisionMeta,
        ),
      );
    }
    if (data.containsKey('atendido_por')) {
      context.handle(
        _atendidoPorMeta,
        atendidoPor.isAcceptableOrUnknown(
          data['atendido_por']!,
          _atendidoPorMeta,
        ),
      );
    }
    if (data.containsKey('tipo_plantilla')) {
      context.handle(
        _tipoPlantillaMeta,
        tipoPlantilla.isAcceptableOrUnknown(
          data['tipo_plantilla']!,
          _tipoPlantillaMeta,
        ),
      );
    }
    if (data.containsKey('estado_sincronizacion')) {
      context.handle(
        _estadoSincronizacionMeta,
        estadoSincronizacion.isAcceptableOrUnknown(
          data['estado_sincronizacion']!,
          _estadoSincronizacionMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InformeTecnico map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InformeTecnico(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      codigoInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_informe'],
      )!,
      tecnicoIdGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tecnico_id_global'],
      )!,
      clienteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cliente_id'],
      )!,
      sucursalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sucursal_id'],
      )!,
      fechaVisita: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_visita'],
      )!,
      fechaInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_informe'],
      )!,
      tipoInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_informe'],
      )!,
      datosEspecificosJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}datos_especificos_json'],
      )!,
      pdfRutaLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pdf_ruta_local'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      motivoRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}motivo_revision'],
      ),
      atendidoPor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}atendido_por'],
      ),
      tipoPlantilla: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_plantilla'],
      )!,
      estadoSincronizacion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}estado_sincronizacion'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $InformesTecnicosTable createAlias(String alias) {
    return $InformesTecnicosTable(attachedDatabase, alias);
  }
}

class InformeTecnico extends DataClass implements Insertable<InformeTecnico> {
  final int id;
  final String codigoInforme;
  final String tecnicoIdGlobal;
  final int clienteId;
  final int sucursalId;
  final String fechaVisita;
  final String fechaInforme;
  final String tipoInforme;
  final String datosEspecificosJson;
  final String? pdfRutaLocal;
  final int version;
  final String? motivoRevision;
  final String? atendidoPor;
  final String tipoPlantilla;
  final bool estadoSincronizacion;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;
  const InformeTecnico({
    required this.id,
    required this.codigoInforme,
    required this.tecnicoIdGlobal,
    required this.clienteId,
    required this.sucursalId,
    required this.fechaVisita,
    required this.fechaInforme,
    required this.tipoInforme,
    required this.datosEspecificosJson,
    this.pdfRutaLocal,
    required this.version,
    this.motivoRevision,
    this.atendidoPor,
    required this.tipoPlantilla,
    required this.estadoSincronizacion,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['codigo_informe'] = Variable<String>(codigoInforme);
    map['tecnico_id_global'] = Variable<String>(tecnicoIdGlobal);
    map['cliente_id'] = Variable<int>(clienteId);
    map['sucursal_id'] = Variable<int>(sucursalId);
    map['fecha_visita'] = Variable<String>(fechaVisita);
    map['fecha_informe'] = Variable<String>(fechaInforme);
    map['tipo_informe'] = Variable<String>(tipoInforme);
    map['datos_especificos_json'] = Variable<String>(datosEspecificosJson);
    if (!nullToAbsent || pdfRutaLocal != null) {
      map['pdf_ruta_local'] = Variable<String>(pdfRutaLocal);
    }
    map['version'] = Variable<int>(version);
    if (!nullToAbsent || motivoRevision != null) {
      map['motivo_revision'] = Variable<String>(motivoRevision);
    }
    if (!nullToAbsent || atendidoPor != null) {
      map['atendido_por'] = Variable<String>(atendidoPor);
    }
    map['tipo_plantilla'] = Variable<String>(tipoPlantilla);
    map['estado_sincronizacion'] = Variable<bool>(estadoSincronizacion);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  InformesTecnicosCompanion toCompanion(bool nullToAbsent) {
    return InformesTecnicosCompanion(
      id: Value(id),
      codigoInforme: Value(codigoInforme),
      tecnicoIdGlobal: Value(tecnicoIdGlobal),
      clienteId: Value(clienteId),
      sucursalId: Value(sucursalId),
      fechaVisita: Value(fechaVisita),
      fechaInforme: Value(fechaInforme),
      tipoInforme: Value(tipoInforme),
      datosEspecificosJson: Value(datosEspecificosJson),
      pdfRutaLocal: pdfRutaLocal == null && nullToAbsent
          ? const Value.absent()
          : Value(pdfRutaLocal),
      version: Value(version),
      motivoRevision: motivoRevision == null && nullToAbsent
          ? const Value.absent()
          : Value(motivoRevision),
      atendidoPor: atendidoPor == null && nullToAbsent
          ? const Value.absent()
          : Value(atendidoPor),
      tipoPlantilla: Value(tipoPlantilla),
      estadoSincronizacion: Value(estadoSincronizacion),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory InformeTecnico.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InformeTecnico(
      id: serializer.fromJson<int>(json['id']),
      codigoInforme: serializer.fromJson<String>(json['codigoInforme']),
      tecnicoIdGlobal: serializer.fromJson<String>(json['tecnicoIdGlobal']),
      clienteId: serializer.fromJson<int>(json['clienteId']),
      sucursalId: serializer.fromJson<int>(json['sucursalId']),
      fechaVisita: serializer.fromJson<String>(json['fechaVisita']),
      fechaInforme: serializer.fromJson<String>(json['fechaInforme']),
      tipoInforme: serializer.fromJson<String>(json['tipoInforme']),
      datosEspecificosJson: serializer.fromJson<String>(
        json['datosEspecificosJson'],
      ),
      pdfRutaLocal: serializer.fromJson<String?>(json['pdfRutaLocal']),
      version: serializer.fromJson<int>(json['version']),
      motivoRevision: serializer.fromJson<String?>(json['motivoRevision']),
      atendidoPor: serializer.fromJson<String?>(json['atendidoPor']),
      tipoPlantilla: serializer.fromJson<String>(json['tipoPlantilla']),
      estadoSincronizacion: serializer.fromJson<bool>(
        json['estadoSincronizacion'],
      ),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'codigoInforme': serializer.toJson<String>(codigoInforme),
      'tecnicoIdGlobal': serializer.toJson<String>(tecnicoIdGlobal),
      'clienteId': serializer.toJson<int>(clienteId),
      'sucursalId': serializer.toJson<int>(sucursalId),
      'fechaVisita': serializer.toJson<String>(fechaVisita),
      'fechaInforme': serializer.toJson<String>(fechaInforme),
      'tipoInforme': serializer.toJson<String>(tipoInforme),
      'datosEspecificosJson': serializer.toJson<String>(datosEspecificosJson),
      'pdfRutaLocal': serializer.toJson<String?>(pdfRutaLocal),
      'version': serializer.toJson<int>(version),
      'motivoRevision': serializer.toJson<String?>(motivoRevision),
      'atendidoPor': serializer.toJson<String?>(atendidoPor),
      'tipoPlantilla': serializer.toJson<String>(tipoPlantilla),
      'estadoSincronizacion': serializer.toJson<bool>(estadoSincronizacion),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  InformeTecnico copyWith({
    int? id,
    String? codigoInforme,
    String? tecnicoIdGlobal,
    int? clienteId,
    int? sucursalId,
    String? fechaVisita,
    String? fechaInforme,
    String? tipoInforme,
    String? datosEspecificosJson,
    Value<String?> pdfRutaLocal = const Value.absent(),
    int? version,
    Value<String?> motivoRevision = const Value.absent(),
    Value<String?> atendidoPor = const Value.absent(),
    String? tipoPlantilla,
    bool? estadoSincronizacion,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
  }) => InformeTecnico(
    id: id ?? this.id,
    codigoInforme: codigoInforme ?? this.codigoInforme,
    tecnicoIdGlobal: tecnicoIdGlobal ?? this.tecnicoIdGlobal,
    clienteId: clienteId ?? this.clienteId,
    sucursalId: sucursalId ?? this.sucursalId,
    fechaVisita: fechaVisita ?? this.fechaVisita,
    fechaInforme: fechaInforme ?? this.fechaInforme,
    tipoInforme: tipoInforme ?? this.tipoInforme,
    datosEspecificosJson: datosEspecificosJson ?? this.datosEspecificosJson,
    pdfRutaLocal: pdfRutaLocal.present ? pdfRutaLocal.value : this.pdfRutaLocal,
    version: version ?? this.version,
    motivoRevision: motivoRevision.present
        ? motivoRevision.value
        : this.motivoRevision,
    atendidoPor: atendidoPor.present ? atendidoPor.value : this.atendidoPor,
    tipoPlantilla: tipoPlantilla ?? this.tipoPlantilla,
    estadoSincronizacion: estadoSincronizacion ?? this.estadoSincronizacion,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  InformeTecnico copyWithCompanion(InformesTecnicosCompanion data) {
    return InformeTecnico(
      id: data.id.present ? data.id.value : this.id,
      codigoInforme: data.codigoInforme.present
          ? data.codigoInforme.value
          : this.codigoInforme,
      tecnicoIdGlobal: data.tecnicoIdGlobal.present
          ? data.tecnicoIdGlobal.value
          : this.tecnicoIdGlobal,
      clienteId: data.clienteId.present ? data.clienteId.value : this.clienteId,
      sucursalId: data.sucursalId.present
          ? data.sucursalId.value
          : this.sucursalId,
      fechaVisita: data.fechaVisita.present
          ? data.fechaVisita.value
          : this.fechaVisita,
      fechaInforme: data.fechaInforme.present
          ? data.fechaInforme.value
          : this.fechaInforme,
      tipoInforme: data.tipoInforme.present
          ? data.tipoInforme.value
          : this.tipoInforme,
      datosEspecificosJson: data.datosEspecificosJson.present
          ? data.datosEspecificosJson.value
          : this.datosEspecificosJson,
      pdfRutaLocal: data.pdfRutaLocal.present
          ? data.pdfRutaLocal.value
          : this.pdfRutaLocal,
      version: data.version.present ? data.version.value : this.version,
      motivoRevision: data.motivoRevision.present
          ? data.motivoRevision.value
          : this.motivoRevision,
      atendidoPor: data.atendidoPor.present
          ? data.atendidoPor.value
          : this.atendidoPor,
      tipoPlantilla: data.tipoPlantilla.present
          ? data.tipoPlantilla.value
          : this.tipoPlantilla,
      estadoSincronizacion: data.estadoSincronizacion.present
          ? data.estadoSincronizacion.value
          : this.estadoSincronizacion,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InformeTecnico(')
          ..write('id: $id, ')
          ..write('codigoInforme: $codigoInforme, ')
          ..write('tecnicoIdGlobal: $tecnicoIdGlobal, ')
          ..write('clienteId: $clienteId, ')
          ..write('sucursalId: $sucursalId, ')
          ..write('fechaVisita: $fechaVisita, ')
          ..write('fechaInforme: $fechaInforme, ')
          ..write('tipoInforme: $tipoInforme, ')
          ..write('datosEspecificosJson: $datosEspecificosJson, ')
          ..write('pdfRutaLocal: $pdfRutaLocal, ')
          ..write('version: $version, ')
          ..write('motivoRevision: $motivoRevision, ')
          ..write('atendidoPor: $atendidoPor, ')
          ..write('tipoPlantilla: $tipoPlantilla, ')
          ..write('estadoSincronizacion: $estadoSincronizacion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    codigoInforme,
    tecnicoIdGlobal,
    clienteId,
    sucursalId,
    fechaVisita,
    fechaInforme,
    tipoInforme,
    datosEspecificosJson,
    pdfRutaLocal,
    version,
    motivoRevision,
    atendidoPor,
    tipoPlantilla,
    estadoSincronizacion,
    isDeleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InformeTecnico &&
          other.id == this.id &&
          other.codigoInforme == this.codigoInforme &&
          other.tecnicoIdGlobal == this.tecnicoIdGlobal &&
          other.clienteId == this.clienteId &&
          other.sucursalId == this.sucursalId &&
          other.fechaVisita == this.fechaVisita &&
          other.fechaInforme == this.fechaInforme &&
          other.tipoInforme == this.tipoInforme &&
          other.datosEspecificosJson == this.datosEspecificosJson &&
          other.pdfRutaLocal == this.pdfRutaLocal &&
          other.version == this.version &&
          other.motivoRevision == this.motivoRevision &&
          other.atendidoPor == this.atendidoPor &&
          other.tipoPlantilla == this.tipoPlantilla &&
          other.estadoSincronizacion == this.estadoSincronizacion &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class InformesTecnicosCompanion extends UpdateCompanion<InformeTecnico> {
  final Value<int> id;
  final Value<String> codigoInforme;
  final Value<String> tecnicoIdGlobal;
  final Value<int> clienteId;
  final Value<int> sucursalId;
  final Value<String> fechaVisita;
  final Value<String> fechaInforme;
  final Value<String> tipoInforme;
  final Value<String> datosEspecificosJson;
  final Value<String?> pdfRutaLocal;
  final Value<int> version;
  final Value<String?> motivoRevision;
  final Value<String?> atendidoPor;
  final Value<String> tipoPlantilla;
  final Value<bool> estadoSincronizacion;
  final Value<bool> isDeleted;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const InformesTecnicosCompanion({
    this.id = const Value.absent(),
    this.codigoInforme = const Value.absent(),
    this.tecnicoIdGlobal = const Value.absent(),
    this.clienteId = const Value.absent(),
    this.sucursalId = const Value.absent(),
    this.fechaVisita = const Value.absent(),
    this.fechaInforme = const Value.absent(),
    this.tipoInforme = const Value.absent(),
    this.datosEspecificosJson = const Value.absent(),
    this.pdfRutaLocal = const Value.absent(),
    this.version = const Value.absent(),
    this.motivoRevision = const Value.absent(),
    this.atendidoPor = const Value.absent(),
    this.tipoPlantilla = const Value.absent(),
    this.estadoSincronizacion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  InformesTecnicosCompanion.insert({
    this.id = const Value.absent(),
    required String codigoInforme,
    required String tecnicoIdGlobal,
    required int clienteId,
    required int sucursalId,
    required String fechaVisita,
    required String fechaInforme,
    required String tipoInforme,
    this.datosEspecificosJson = const Value.absent(),
    this.pdfRutaLocal = const Value.absent(),
    this.version = const Value.absent(),
    this.motivoRevision = const Value.absent(),
    this.atendidoPor = const Value.absent(),
    this.tipoPlantilla = const Value.absent(),
    this.estadoSincronizacion = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : codigoInforme = Value(codigoInforme),
       tecnicoIdGlobal = Value(tecnicoIdGlobal),
       clienteId = Value(clienteId),
       sucursalId = Value(sucursalId),
       fechaVisita = Value(fechaVisita),
       fechaInforme = Value(fechaInforme),
       tipoInforme = Value(tipoInforme);
  static Insertable<InformeTecnico> custom({
    Expression<int>? id,
    Expression<String>? codigoInforme,
    Expression<String>? tecnicoIdGlobal,
    Expression<int>? clienteId,
    Expression<int>? sucursalId,
    Expression<String>? fechaVisita,
    Expression<String>? fechaInforme,
    Expression<String>? tipoInforme,
    Expression<String>? datosEspecificosJson,
    Expression<String>? pdfRutaLocal,
    Expression<int>? version,
    Expression<String>? motivoRevision,
    Expression<String>? atendidoPor,
    Expression<String>? tipoPlantilla,
    Expression<bool>? estadoSincronizacion,
    Expression<bool>? isDeleted,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (codigoInforme != null) 'codigo_informe': codigoInforme,
      if (tecnicoIdGlobal != null) 'tecnico_id_global': tecnicoIdGlobal,
      if (clienteId != null) 'cliente_id': clienteId,
      if (sucursalId != null) 'sucursal_id': sucursalId,
      if (fechaVisita != null) 'fecha_visita': fechaVisita,
      if (fechaInforme != null) 'fecha_informe': fechaInforme,
      if (tipoInforme != null) 'tipo_informe': tipoInforme,
      if (datosEspecificosJson != null)
        'datos_especificos_json': datosEspecificosJson,
      if (pdfRutaLocal != null) 'pdf_ruta_local': pdfRutaLocal,
      if (version != null) 'version': version,
      if (motivoRevision != null) 'motivo_revision': motivoRevision,
      if (atendidoPor != null) 'atendido_por': atendidoPor,
      if (tipoPlantilla != null) 'tipo_plantilla': tipoPlantilla,
      if (estadoSincronizacion != null)
        'estado_sincronizacion': estadoSincronizacion,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  InformesTecnicosCompanion copyWith({
    Value<int>? id,
    Value<String>? codigoInforme,
    Value<String>? tecnicoIdGlobal,
    Value<int>? clienteId,
    Value<int>? sucursalId,
    Value<String>? fechaVisita,
    Value<String>? fechaInforme,
    Value<String>? tipoInforme,
    Value<String>? datosEspecificosJson,
    Value<String?>? pdfRutaLocal,
    Value<int>? version,
    Value<String?>? motivoRevision,
    Value<String?>? atendidoPor,
    Value<String>? tipoPlantilla,
    Value<bool>? estadoSincronizacion,
    Value<bool>? isDeleted,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return InformesTecnicosCompanion(
      id: id ?? this.id,
      codigoInforme: codigoInforme ?? this.codigoInforme,
      tecnicoIdGlobal: tecnicoIdGlobal ?? this.tecnicoIdGlobal,
      clienteId: clienteId ?? this.clienteId,
      sucursalId: sucursalId ?? this.sucursalId,
      fechaVisita: fechaVisita ?? this.fechaVisita,
      fechaInforme: fechaInforme ?? this.fechaInforme,
      tipoInforme: tipoInforme ?? this.tipoInforme,
      datosEspecificosJson: datosEspecificosJson ?? this.datosEspecificosJson,
      pdfRutaLocal: pdfRutaLocal ?? this.pdfRutaLocal,
      version: version ?? this.version,
      motivoRevision: motivoRevision ?? this.motivoRevision,
      atendidoPor: atendidoPor ?? this.atendidoPor,
      tipoPlantilla: tipoPlantilla ?? this.tipoPlantilla,
      estadoSincronizacion: estadoSincronizacion ?? this.estadoSincronizacion,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (codigoInforme.present) {
      map['codigo_informe'] = Variable<String>(codigoInforme.value);
    }
    if (tecnicoIdGlobal.present) {
      map['tecnico_id_global'] = Variable<String>(tecnicoIdGlobal.value);
    }
    if (clienteId.present) {
      map['cliente_id'] = Variable<int>(clienteId.value);
    }
    if (sucursalId.present) {
      map['sucursal_id'] = Variable<int>(sucursalId.value);
    }
    if (fechaVisita.present) {
      map['fecha_visita'] = Variable<String>(fechaVisita.value);
    }
    if (fechaInforme.present) {
      map['fecha_informe'] = Variable<String>(fechaInforme.value);
    }
    if (tipoInforme.present) {
      map['tipo_informe'] = Variable<String>(tipoInforme.value);
    }
    if (datosEspecificosJson.present) {
      map['datos_especificos_json'] = Variable<String>(
        datosEspecificosJson.value,
      );
    }
    if (pdfRutaLocal.present) {
      map['pdf_ruta_local'] = Variable<String>(pdfRutaLocal.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (motivoRevision.present) {
      map['motivo_revision'] = Variable<String>(motivoRevision.value);
    }
    if (atendidoPor.present) {
      map['atendido_por'] = Variable<String>(atendidoPor.value);
    }
    if (tipoPlantilla.present) {
      map['tipo_plantilla'] = Variable<String>(tipoPlantilla.value);
    }
    if (estadoSincronizacion.present) {
      map['estado_sincronizacion'] = Variable<bool>(estadoSincronizacion.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InformesTecnicosCompanion(')
          ..write('id: $id, ')
          ..write('codigoInforme: $codigoInforme, ')
          ..write('tecnicoIdGlobal: $tecnicoIdGlobal, ')
          ..write('clienteId: $clienteId, ')
          ..write('sucursalId: $sucursalId, ')
          ..write('fechaVisita: $fechaVisita, ')
          ..write('fechaInforme: $fechaInforme, ')
          ..write('tipoInforme: $tipoInforme, ')
          ..write('datosEspecificosJson: $datosEspecificosJson, ')
          ..write('pdfRutaLocal: $pdfRutaLocal, ')
          ..write('version: $version, ')
          ..write('motivoRevision: $motivoRevision, ')
          ..write('atendidoPor: $atendidoPor, ')
          ..write('tipoPlantilla: $tipoPlantilla, ')
          ..write('estadoSincronizacion: $estadoSincronizacion, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $InformeActividadesDetallesTable extends InformeActividadesDetalles
    with TableInfo<$InformeActividadesDetallesTable, InformeActividadDetalle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InformeActividadesDetallesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _informeIdMeta = const VerificationMeta(
    'informeId',
  );
  @override
  late final GeneratedColumn<int> informeId = GeneratedColumn<int>(
    'informe_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES informes_tecnicos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _actividadIdMeta = const VerificationMeta(
    'actividadId',
  );
  @override
  late final GeneratedColumn<int> actividadId = GeneratedColumn<int>(
    'actividad_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES banco_actividades (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _observacionMeta = const VerificationMeta(
    'observacion',
  );
  @override
  late final GeneratedColumn<String> observacion = GeneratedColumn<String>(
    'observacion',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 2000,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    informeId,
    actividadId,
    observacion,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'informe_actividades_detalles';
  @override
  VerificationContext validateIntegrity(
    Insertable<InformeActividadDetalle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('informe_id')) {
      context.handle(
        _informeIdMeta,
        informeId.isAcceptableOrUnknown(data['informe_id']!, _informeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_informeIdMeta);
    }
    if (data.containsKey('actividad_id')) {
      context.handle(
        _actividadIdMeta,
        actividadId.isAcceptableOrUnknown(
          data['actividad_id']!,
          _actividadIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_actividadIdMeta);
    }
    if (data.containsKey('observacion')) {
      context.handle(
        _observacionMeta,
        observacion.isAcceptableOrUnknown(
          data['observacion']!,
          _observacionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_observacionMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InformeActividadDetalle map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InformeActividadDetalle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      informeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}informe_id'],
      )!,
      actividadId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actividad_id'],
      )!,
      observacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacion'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InformeActividadesDetallesTable createAlias(String alias) {
    return $InformeActividadesDetallesTable(attachedDatabase, alias);
  }
}

class InformeActividadDetalle extends DataClass
    implements Insertable<InformeActividadDetalle> {
  final int id;
  final int informeId;
  final int actividadId;
  final String observacion;
  final String createdAt;
  const InformeActividadDetalle({
    required this.id,
    required this.informeId,
    required this.actividadId,
    required this.observacion,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['informe_id'] = Variable<int>(informeId);
    map['actividad_id'] = Variable<int>(actividadId);
    map['observacion'] = Variable<String>(observacion);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  InformeActividadesDetallesCompanion toCompanion(bool nullToAbsent) {
    return InformeActividadesDetallesCompanion(
      id: Value(id),
      informeId: Value(informeId),
      actividadId: Value(actividadId),
      observacion: Value(observacion),
      createdAt: Value(createdAt),
    );
  }

  factory InformeActividadDetalle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InformeActividadDetalle(
      id: serializer.fromJson<int>(json['id']),
      informeId: serializer.fromJson<int>(json['informeId']),
      actividadId: serializer.fromJson<int>(json['actividadId']),
      observacion: serializer.fromJson<String>(json['observacion']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'informeId': serializer.toJson<int>(informeId),
      'actividadId': serializer.toJson<int>(actividadId),
      'observacion': serializer.toJson<String>(observacion),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  InformeActividadDetalle copyWith({
    int? id,
    int? informeId,
    int? actividadId,
    String? observacion,
    String? createdAt,
  }) => InformeActividadDetalle(
    id: id ?? this.id,
    informeId: informeId ?? this.informeId,
    actividadId: actividadId ?? this.actividadId,
    observacion: observacion ?? this.observacion,
    createdAt: createdAt ?? this.createdAt,
  );
  InformeActividadDetalle copyWithCompanion(
    InformeActividadesDetallesCompanion data,
  ) {
    return InformeActividadDetalle(
      id: data.id.present ? data.id.value : this.id,
      informeId: data.informeId.present ? data.informeId.value : this.informeId,
      actividadId: data.actividadId.present
          ? data.actividadId.value
          : this.actividadId,
      observacion: data.observacion.present
          ? data.observacion.value
          : this.observacion,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InformeActividadDetalle(')
          ..write('id: $id, ')
          ..write('informeId: $informeId, ')
          ..write('actividadId: $actividadId, ')
          ..write('observacion: $observacion, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, informeId, actividadId, observacion, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InformeActividadDetalle &&
          other.id == this.id &&
          other.informeId == this.informeId &&
          other.actividadId == this.actividadId &&
          other.observacion == this.observacion &&
          other.createdAt == this.createdAt);
}

class InformeActividadesDetallesCompanion
    extends UpdateCompanion<InformeActividadDetalle> {
  final Value<int> id;
  final Value<int> informeId;
  final Value<int> actividadId;
  final Value<String> observacion;
  final Value<String> createdAt;
  const InformeActividadesDetallesCompanion({
    this.id = const Value.absent(),
    this.informeId = const Value.absent(),
    this.actividadId = const Value.absent(),
    this.observacion = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  InformeActividadesDetallesCompanion.insert({
    this.id = const Value.absent(),
    required int informeId,
    required int actividadId,
    required String observacion,
    this.createdAt = const Value.absent(),
  }) : informeId = Value(informeId),
       actividadId = Value(actividadId),
       observacion = Value(observacion);
  static Insertable<InformeActividadDetalle> custom({
    Expression<int>? id,
    Expression<int>? informeId,
    Expression<int>? actividadId,
    Expression<String>? observacion,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (informeId != null) 'informe_id': informeId,
      if (actividadId != null) 'actividad_id': actividadId,
      if (observacion != null) 'observacion': observacion,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  InformeActividadesDetallesCompanion copyWith({
    Value<int>? id,
    Value<int>? informeId,
    Value<int>? actividadId,
    Value<String>? observacion,
    Value<String>? createdAt,
  }) {
    return InformeActividadesDetallesCompanion(
      id: id ?? this.id,
      informeId: informeId ?? this.informeId,
      actividadId: actividadId ?? this.actividadId,
      observacion: observacion ?? this.observacion,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (informeId.present) {
      map['informe_id'] = Variable<int>(informeId.value);
    }
    if (actividadId.present) {
      map['actividad_id'] = Variable<int>(actividadId.value);
    }
    if (observacion.present) {
      map['observacion'] = Variable<String>(observacion.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InformeActividadesDetallesCompanion(')
          ..write('id: $id, ')
          ..write('informeId: $informeId, ')
          ..write('actividadId: $actividadId, ')
          ..write('observacion: $observacion, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ActividadesEvidenciasFotosTable extends ActividadesEvidenciasFotos
    with TableInfo<$ActividadesEvidenciasFotosTable, ActividadEvidenciaFoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActividadesEvidenciasFotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _informeActividadIdMeta =
      const VerificationMeta('informeActividadId');
  @override
  late final GeneratedColumn<int> informeActividadId = GeneratedColumn<int>(
    'informe_actividad_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES informe_actividades_detalles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _rutaFotoDispositivoMeta =
      const VerificationMeta('rutaFotoDispositivo');
  @override
  late final GeneratedColumn<String> rutaFotoDispositivo =
      GeneratedColumn<String>(
        'ruta_foto_dispositivo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _rutaCloudinaryMeta = const VerificationMeta(
    'rutaCloudinary',
  );
  @override
  late final GeneratedColumn<String> rutaCloudinary = GeneratedColumn<String>(
    'ruta_cloudinary',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    informeActividadId,
    rutaFotoDispositivo,
    rutaCloudinary,
    isSynced,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'actividades_evidencias_fotos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActividadEvidenciaFoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('informe_actividad_id')) {
      context.handle(
        _informeActividadIdMeta,
        informeActividadId.isAcceptableOrUnknown(
          data['informe_actividad_id']!,
          _informeActividadIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_informeActividadIdMeta);
    }
    if (data.containsKey('ruta_foto_dispositivo')) {
      context.handle(
        _rutaFotoDispositivoMeta,
        rutaFotoDispositivo.isAcceptableOrUnknown(
          data['ruta_foto_dispositivo']!,
          _rutaFotoDispositivoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rutaFotoDispositivoMeta);
    }
    if (data.containsKey('ruta_cloudinary')) {
      context.handle(
        _rutaCloudinaryMeta,
        rutaCloudinary.isAcceptableOrUnknown(
          data['ruta_cloudinary']!,
          _rutaCloudinaryMeta,
        ),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActividadEvidenciaFoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActividadEvidenciaFoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      informeActividadId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}informe_actividad_id'],
      )!,
      rutaFotoDispositivo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruta_foto_dispositivo'],
      )!,
      rutaCloudinary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruta_cloudinary'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ActividadesEvidenciasFotosTable createAlias(String alias) {
    return $ActividadesEvidenciasFotosTable(attachedDatabase, alias);
  }
}

class ActividadEvidenciaFoto extends DataClass
    implements Insertable<ActividadEvidenciaFoto> {
  final int id;
  final int informeActividadId;
  final String rutaFotoDispositivo;
  final String? rutaCloudinary;
  final bool isSynced;
  final String createdAt;
  const ActividadEvidenciaFoto({
    required this.id,
    required this.informeActividadId,
    required this.rutaFotoDispositivo,
    this.rutaCloudinary,
    required this.isSynced,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['informe_actividad_id'] = Variable<int>(informeActividadId);
    map['ruta_foto_dispositivo'] = Variable<String>(rutaFotoDispositivo);
    if (!nullToAbsent || rutaCloudinary != null) {
      map['ruta_cloudinary'] = Variable<String>(rutaCloudinary);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  ActividadesEvidenciasFotosCompanion toCompanion(bool nullToAbsent) {
    return ActividadesEvidenciasFotosCompanion(
      id: Value(id),
      informeActividadId: Value(informeActividadId),
      rutaFotoDispositivo: Value(rutaFotoDispositivo),
      rutaCloudinary: rutaCloudinary == null && nullToAbsent
          ? const Value.absent()
          : Value(rutaCloudinary),
      isSynced: Value(isSynced),
      createdAt: Value(createdAt),
    );
  }

  factory ActividadEvidenciaFoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActividadEvidenciaFoto(
      id: serializer.fromJson<int>(json['id']),
      informeActividadId: serializer.fromJson<int>(json['informeActividadId']),
      rutaFotoDispositivo: serializer.fromJson<String>(
        json['rutaFotoDispositivo'],
      ),
      rutaCloudinary: serializer.fromJson<String?>(json['rutaCloudinary']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'informeActividadId': serializer.toJson<int>(informeActividadId),
      'rutaFotoDispositivo': serializer.toJson<String>(rutaFotoDispositivo),
      'rutaCloudinary': serializer.toJson<String?>(rutaCloudinary),
      'isSynced': serializer.toJson<bool>(isSynced),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  ActividadEvidenciaFoto copyWith({
    int? id,
    int? informeActividadId,
    String? rutaFotoDispositivo,
    Value<String?> rutaCloudinary = const Value.absent(),
    bool? isSynced,
    String? createdAt,
  }) => ActividadEvidenciaFoto(
    id: id ?? this.id,
    informeActividadId: informeActividadId ?? this.informeActividadId,
    rutaFotoDispositivo: rutaFotoDispositivo ?? this.rutaFotoDispositivo,
    rutaCloudinary: rutaCloudinary.present
        ? rutaCloudinary.value
        : this.rutaCloudinary,
    isSynced: isSynced ?? this.isSynced,
    createdAt: createdAt ?? this.createdAt,
  );
  ActividadEvidenciaFoto copyWithCompanion(
    ActividadesEvidenciasFotosCompanion data,
  ) {
    return ActividadEvidenciaFoto(
      id: data.id.present ? data.id.value : this.id,
      informeActividadId: data.informeActividadId.present
          ? data.informeActividadId.value
          : this.informeActividadId,
      rutaFotoDispositivo: data.rutaFotoDispositivo.present
          ? data.rutaFotoDispositivo.value
          : this.rutaFotoDispositivo,
      rutaCloudinary: data.rutaCloudinary.present
          ? data.rutaCloudinary.value
          : this.rutaCloudinary,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActividadEvidenciaFoto(')
          ..write('id: $id, ')
          ..write('informeActividadId: $informeActividadId, ')
          ..write('rutaFotoDispositivo: $rutaFotoDispositivo, ')
          ..write('rutaCloudinary: $rutaCloudinary, ')
          ..write('isSynced: $isSynced, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    informeActividadId,
    rutaFotoDispositivo,
    rutaCloudinary,
    isSynced,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActividadEvidenciaFoto &&
          other.id == this.id &&
          other.informeActividadId == this.informeActividadId &&
          other.rutaFotoDispositivo == this.rutaFotoDispositivo &&
          other.rutaCloudinary == this.rutaCloudinary &&
          other.isSynced == this.isSynced &&
          other.createdAt == this.createdAt);
}

class ActividadesEvidenciasFotosCompanion
    extends UpdateCompanion<ActividadEvidenciaFoto> {
  final Value<int> id;
  final Value<int> informeActividadId;
  final Value<String> rutaFotoDispositivo;
  final Value<String?> rutaCloudinary;
  final Value<bool> isSynced;
  final Value<String> createdAt;
  const ActividadesEvidenciasFotosCompanion({
    this.id = const Value.absent(),
    this.informeActividadId = const Value.absent(),
    this.rutaFotoDispositivo = const Value.absent(),
    this.rutaCloudinary = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ActividadesEvidenciasFotosCompanion.insert({
    this.id = const Value.absent(),
    required int informeActividadId,
    required String rutaFotoDispositivo,
    this.rutaCloudinary = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : informeActividadId = Value(informeActividadId),
       rutaFotoDispositivo = Value(rutaFotoDispositivo);
  static Insertable<ActividadEvidenciaFoto> custom({
    Expression<int>? id,
    Expression<int>? informeActividadId,
    Expression<String>? rutaFotoDispositivo,
    Expression<String>? rutaCloudinary,
    Expression<bool>? isSynced,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (informeActividadId != null)
        'informe_actividad_id': informeActividadId,
      if (rutaFotoDispositivo != null)
        'ruta_foto_dispositivo': rutaFotoDispositivo,
      if (rutaCloudinary != null) 'ruta_cloudinary': rutaCloudinary,
      if (isSynced != null) 'is_synced': isSynced,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ActividadesEvidenciasFotosCompanion copyWith({
    Value<int>? id,
    Value<int>? informeActividadId,
    Value<String>? rutaFotoDispositivo,
    Value<String?>? rutaCloudinary,
    Value<bool>? isSynced,
    Value<String>? createdAt,
  }) {
    return ActividadesEvidenciasFotosCompanion(
      id: id ?? this.id,
      informeActividadId: informeActividadId ?? this.informeActividadId,
      rutaFotoDispositivo: rutaFotoDispositivo ?? this.rutaFotoDispositivo,
      rutaCloudinary: rutaCloudinary ?? this.rutaCloudinary,
      isSynced: isSynced ?? this.isSynced,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (informeActividadId.present) {
      map['informe_actividad_id'] = Variable<int>(informeActividadId.value);
    }
    if (rutaFotoDispositivo.present) {
      map['ruta_foto_dispositivo'] = Variable<String>(
        rutaFotoDispositivo.value,
      );
    }
    if (rutaCloudinary.present) {
      map['ruta_cloudinary'] = Variable<String>(rutaCloudinary.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActividadesEvidenciasFotosCompanion(')
          ..write('id: $id, ')
          ..write('informeActividadId: $informeActividadId, ')
          ..write('rutaFotoDispositivo: $rutaFotoDispositivo, ')
          ..write('rutaCloudinary: $rutaCloudinary, ')
          ..write('isSynced: $isSynced, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $InformePreguntasRespuestasTable extends InformePreguntasRespuestas
    with TableInfo<$InformePreguntasRespuestasTable, InformePreguntaRespuesta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InformePreguntasRespuestasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _informeIdMeta = const VerificationMeta(
    'informeId',
  );
  @override
  late final GeneratedColumn<int> informeId = GeneratedColumn<int>(
    'informe_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES informes_tecnicos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _preguntaIdMeta = const VerificationMeta(
    'preguntaId',
  );
  @override
  late final GeneratedColumn<int> preguntaId = GeneratedColumn<int>(
    'pregunta_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES banco_preguntas (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _respuestaTextoMeta = const VerificationMeta(
    'respuestaTexto',
  );
  @override
  late final GeneratedColumn<String> respuestaTexto = GeneratedColumn<String>(
    'respuesta_texto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _respuestaNumericaMeta = const VerificationMeta(
    'respuestaNumerica',
  );
  @override
  late final GeneratedColumn<double> respuestaNumerica =
      GeneratedColumn<double>(
        'respuesta_numerica',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _respuestaSeleccionMeta =
      const VerificationMeta('respuestaSeleccion');
  @override
  late final GeneratedColumn<String> respuestaSeleccion =
      GeneratedColumn<String>(
        'respuesta_seleccion',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _evidenciaFotoPathMeta = const VerificationMeta(
    'evidenciaFotoPath',
  );
  @override
  late final GeneratedColumn<String> evidenciaFotoPath =
      GeneratedColumn<String>(
        'evidencia_foto_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isCumpleMeta = const VerificationMeta(
    'isCumple',
  );
  @override
  late final GeneratedColumn<bool> isCumple = GeneratedColumn<bool>(
    'is_cumple',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_cumple" IN (0, 1))',
    ),
  );
  static const VerificationMeta _observacionMeta = const VerificationMeta(
    'observacion',
  );
  @override
  late final GeneratedColumn<String> observacion = GeneratedColumn<String>(
    'observacion',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 1000),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    informeId,
    preguntaId,
    respuestaTexto,
    respuestaNumerica,
    respuestaSeleccion,
    evidenciaFotoPath,
    isCumple,
    observacion,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'informe_preguntas_respuestas';
  @override
  VerificationContext validateIntegrity(
    Insertable<InformePreguntaRespuesta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('informe_id')) {
      context.handle(
        _informeIdMeta,
        informeId.isAcceptableOrUnknown(data['informe_id']!, _informeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_informeIdMeta);
    }
    if (data.containsKey('pregunta_id')) {
      context.handle(
        _preguntaIdMeta,
        preguntaId.isAcceptableOrUnknown(data['pregunta_id']!, _preguntaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_preguntaIdMeta);
    }
    if (data.containsKey('respuesta_texto')) {
      context.handle(
        _respuestaTextoMeta,
        respuestaTexto.isAcceptableOrUnknown(
          data['respuesta_texto']!,
          _respuestaTextoMeta,
        ),
      );
    }
    if (data.containsKey('respuesta_numerica')) {
      context.handle(
        _respuestaNumericaMeta,
        respuestaNumerica.isAcceptableOrUnknown(
          data['respuesta_numerica']!,
          _respuestaNumericaMeta,
        ),
      );
    }
    if (data.containsKey('respuesta_seleccion')) {
      context.handle(
        _respuestaSeleccionMeta,
        respuestaSeleccion.isAcceptableOrUnknown(
          data['respuesta_seleccion']!,
          _respuestaSeleccionMeta,
        ),
      );
    }
    if (data.containsKey('evidencia_foto_path')) {
      context.handle(
        _evidenciaFotoPathMeta,
        evidenciaFotoPath.isAcceptableOrUnknown(
          data['evidencia_foto_path']!,
          _evidenciaFotoPathMeta,
        ),
      );
    }
    if (data.containsKey('is_cumple')) {
      context.handle(
        _isCumpleMeta,
        isCumple.isAcceptableOrUnknown(data['is_cumple']!, _isCumpleMeta),
      );
    }
    if (data.containsKey('observacion')) {
      context.handle(
        _observacionMeta,
        observacion.isAcceptableOrUnknown(
          data['observacion']!,
          _observacionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InformePreguntaRespuesta map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InformePreguntaRespuesta(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      informeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}informe_id'],
      )!,
      preguntaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pregunta_id'],
      )!,
      respuestaTexto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}respuesta_texto'],
      ),
      respuestaNumerica: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}respuesta_numerica'],
      ),
      respuestaSeleccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}respuesta_seleccion'],
      ),
      evidenciaFotoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evidencia_foto_path'],
      ),
      isCumple: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_cumple'],
      ),
      observacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacion'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $InformePreguntasRespuestasTable createAlias(String alias) {
    return $InformePreguntasRespuestasTable(attachedDatabase, alias);
  }
}

class InformePreguntaRespuesta extends DataClass
    implements Insertable<InformePreguntaRespuesta> {
  final int id;
  final int informeId;
  final int preguntaId;
  final String? respuestaTexto;
  final double? respuestaNumerica;
  final String? respuestaSeleccion;
  final String? evidenciaFotoPath;
  final bool? isCumple;
  final String? observacion;
  final String createdAt;
  const InformePreguntaRespuesta({
    required this.id,
    required this.informeId,
    required this.preguntaId,
    this.respuestaTexto,
    this.respuestaNumerica,
    this.respuestaSeleccion,
    this.evidenciaFotoPath,
    this.isCumple,
    this.observacion,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['informe_id'] = Variable<int>(informeId);
    map['pregunta_id'] = Variable<int>(preguntaId);
    if (!nullToAbsent || respuestaTexto != null) {
      map['respuesta_texto'] = Variable<String>(respuestaTexto);
    }
    if (!nullToAbsent || respuestaNumerica != null) {
      map['respuesta_numerica'] = Variable<double>(respuestaNumerica);
    }
    if (!nullToAbsent || respuestaSeleccion != null) {
      map['respuesta_seleccion'] = Variable<String>(respuestaSeleccion);
    }
    if (!nullToAbsent || evidenciaFotoPath != null) {
      map['evidencia_foto_path'] = Variable<String>(evidenciaFotoPath);
    }
    if (!nullToAbsent || isCumple != null) {
      map['is_cumple'] = Variable<bool>(isCumple);
    }
    if (!nullToAbsent || observacion != null) {
      map['observacion'] = Variable<String>(observacion);
    }
    map['created_at'] = Variable<String>(createdAt);
    return map;
  }

  InformePreguntasRespuestasCompanion toCompanion(bool nullToAbsent) {
    return InformePreguntasRespuestasCompanion(
      id: Value(id),
      informeId: Value(informeId),
      preguntaId: Value(preguntaId),
      respuestaTexto: respuestaTexto == null && nullToAbsent
          ? const Value.absent()
          : Value(respuestaTexto),
      respuestaNumerica: respuestaNumerica == null && nullToAbsent
          ? const Value.absent()
          : Value(respuestaNumerica),
      respuestaSeleccion: respuestaSeleccion == null && nullToAbsent
          ? const Value.absent()
          : Value(respuestaSeleccion),
      evidenciaFotoPath: evidenciaFotoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(evidenciaFotoPath),
      isCumple: isCumple == null && nullToAbsent
          ? const Value.absent()
          : Value(isCumple),
      observacion: observacion == null && nullToAbsent
          ? const Value.absent()
          : Value(observacion),
      createdAt: Value(createdAt),
    );
  }

  factory InformePreguntaRespuesta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InformePreguntaRespuesta(
      id: serializer.fromJson<int>(json['id']),
      informeId: serializer.fromJson<int>(json['informeId']),
      preguntaId: serializer.fromJson<int>(json['preguntaId']),
      respuestaTexto: serializer.fromJson<String?>(json['respuestaTexto']),
      respuestaNumerica: serializer.fromJson<double?>(
        json['respuestaNumerica'],
      ),
      respuestaSeleccion: serializer.fromJson<String?>(
        json['respuestaSeleccion'],
      ),
      evidenciaFotoPath: serializer.fromJson<String?>(
        json['evidenciaFotoPath'],
      ),
      isCumple: serializer.fromJson<bool?>(json['isCumple']),
      observacion: serializer.fromJson<String?>(json['observacion']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'informeId': serializer.toJson<int>(informeId),
      'preguntaId': serializer.toJson<int>(preguntaId),
      'respuestaTexto': serializer.toJson<String?>(respuestaTexto),
      'respuestaNumerica': serializer.toJson<double?>(respuestaNumerica),
      'respuestaSeleccion': serializer.toJson<String?>(respuestaSeleccion),
      'evidenciaFotoPath': serializer.toJson<String?>(evidenciaFotoPath),
      'isCumple': serializer.toJson<bool?>(isCumple),
      'observacion': serializer.toJson<String?>(observacion),
      'createdAt': serializer.toJson<String>(createdAt),
    };
  }

  InformePreguntaRespuesta copyWith({
    int? id,
    int? informeId,
    int? preguntaId,
    Value<String?> respuestaTexto = const Value.absent(),
    Value<double?> respuestaNumerica = const Value.absent(),
    Value<String?> respuestaSeleccion = const Value.absent(),
    Value<String?> evidenciaFotoPath = const Value.absent(),
    Value<bool?> isCumple = const Value.absent(),
    Value<String?> observacion = const Value.absent(),
    String? createdAt,
  }) => InformePreguntaRespuesta(
    id: id ?? this.id,
    informeId: informeId ?? this.informeId,
    preguntaId: preguntaId ?? this.preguntaId,
    respuestaTexto: respuestaTexto.present
        ? respuestaTexto.value
        : this.respuestaTexto,
    respuestaNumerica: respuestaNumerica.present
        ? respuestaNumerica.value
        : this.respuestaNumerica,
    respuestaSeleccion: respuestaSeleccion.present
        ? respuestaSeleccion.value
        : this.respuestaSeleccion,
    evidenciaFotoPath: evidenciaFotoPath.present
        ? evidenciaFotoPath.value
        : this.evidenciaFotoPath,
    isCumple: isCumple.present ? isCumple.value : this.isCumple,
    observacion: observacion.present ? observacion.value : this.observacion,
    createdAt: createdAt ?? this.createdAt,
  );
  InformePreguntaRespuesta copyWithCompanion(
    InformePreguntasRespuestasCompanion data,
  ) {
    return InformePreguntaRespuesta(
      id: data.id.present ? data.id.value : this.id,
      informeId: data.informeId.present ? data.informeId.value : this.informeId,
      preguntaId: data.preguntaId.present
          ? data.preguntaId.value
          : this.preguntaId,
      respuestaTexto: data.respuestaTexto.present
          ? data.respuestaTexto.value
          : this.respuestaTexto,
      respuestaNumerica: data.respuestaNumerica.present
          ? data.respuestaNumerica.value
          : this.respuestaNumerica,
      respuestaSeleccion: data.respuestaSeleccion.present
          ? data.respuestaSeleccion.value
          : this.respuestaSeleccion,
      evidenciaFotoPath: data.evidenciaFotoPath.present
          ? data.evidenciaFotoPath.value
          : this.evidenciaFotoPath,
      isCumple: data.isCumple.present ? data.isCumple.value : this.isCumple,
      observacion: data.observacion.present
          ? data.observacion.value
          : this.observacion,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InformePreguntaRespuesta(')
          ..write('id: $id, ')
          ..write('informeId: $informeId, ')
          ..write('preguntaId: $preguntaId, ')
          ..write('respuestaTexto: $respuestaTexto, ')
          ..write('respuestaNumerica: $respuestaNumerica, ')
          ..write('respuestaSeleccion: $respuestaSeleccion, ')
          ..write('evidenciaFotoPath: $evidenciaFotoPath, ')
          ..write('isCumple: $isCumple, ')
          ..write('observacion: $observacion, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    informeId,
    preguntaId,
    respuestaTexto,
    respuestaNumerica,
    respuestaSeleccion,
    evidenciaFotoPath,
    isCumple,
    observacion,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InformePreguntaRespuesta &&
          other.id == this.id &&
          other.informeId == this.informeId &&
          other.preguntaId == this.preguntaId &&
          other.respuestaTexto == this.respuestaTexto &&
          other.respuestaNumerica == this.respuestaNumerica &&
          other.respuestaSeleccion == this.respuestaSeleccion &&
          other.evidenciaFotoPath == this.evidenciaFotoPath &&
          other.isCumple == this.isCumple &&
          other.observacion == this.observacion &&
          other.createdAt == this.createdAt);
}

class InformePreguntasRespuestasCompanion
    extends UpdateCompanion<InformePreguntaRespuesta> {
  final Value<int> id;
  final Value<int> informeId;
  final Value<int> preguntaId;
  final Value<String?> respuestaTexto;
  final Value<double?> respuestaNumerica;
  final Value<String?> respuestaSeleccion;
  final Value<String?> evidenciaFotoPath;
  final Value<bool?> isCumple;
  final Value<String?> observacion;
  final Value<String> createdAt;
  const InformePreguntasRespuestasCompanion({
    this.id = const Value.absent(),
    this.informeId = const Value.absent(),
    this.preguntaId = const Value.absent(),
    this.respuestaTexto = const Value.absent(),
    this.respuestaNumerica = const Value.absent(),
    this.respuestaSeleccion = const Value.absent(),
    this.evidenciaFotoPath = const Value.absent(),
    this.isCumple = const Value.absent(),
    this.observacion = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  InformePreguntasRespuestasCompanion.insert({
    this.id = const Value.absent(),
    required int informeId,
    required int preguntaId,
    this.respuestaTexto = const Value.absent(),
    this.respuestaNumerica = const Value.absent(),
    this.respuestaSeleccion = const Value.absent(),
    this.evidenciaFotoPath = const Value.absent(),
    this.isCumple = const Value.absent(),
    this.observacion = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : informeId = Value(informeId),
       preguntaId = Value(preguntaId);
  static Insertable<InformePreguntaRespuesta> custom({
    Expression<int>? id,
    Expression<int>? informeId,
    Expression<int>? preguntaId,
    Expression<String>? respuestaTexto,
    Expression<double>? respuestaNumerica,
    Expression<String>? respuestaSeleccion,
    Expression<String>? evidenciaFotoPath,
    Expression<bool>? isCumple,
    Expression<String>? observacion,
    Expression<String>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (informeId != null) 'informe_id': informeId,
      if (preguntaId != null) 'pregunta_id': preguntaId,
      if (respuestaTexto != null) 'respuesta_texto': respuestaTexto,
      if (respuestaNumerica != null) 'respuesta_numerica': respuestaNumerica,
      if (respuestaSeleccion != null) 'respuesta_seleccion': respuestaSeleccion,
      if (evidenciaFotoPath != null) 'evidencia_foto_path': evidenciaFotoPath,
      if (isCumple != null) 'is_cumple': isCumple,
      if (observacion != null) 'observacion': observacion,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  InformePreguntasRespuestasCompanion copyWith({
    Value<int>? id,
    Value<int>? informeId,
    Value<int>? preguntaId,
    Value<String?>? respuestaTexto,
    Value<double?>? respuestaNumerica,
    Value<String?>? respuestaSeleccion,
    Value<String?>? evidenciaFotoPath,
    Value<bool?>? isCumple,
    Value<String?>? observacion,
    Value<String>? createdAt,
  }) {
    return InformePreguntasRespuestasCompanion(
      id: id ?? this.id,
      informeId: informeId ?? this.informeId,
      preguntaId: preguntaId ?? this.preguntaId,
      respuestaTexto: respuestaTexto ?? this.respuestaTexto,
      respuestaNumerica: respuestaNumerica ?? this.respuestaNumerica,
      respuestaSeleccion: respuestaSeleccion ?? this.respuestaSeleccion,
      evidenciaFotoPath: evidenciaFotoPath ?? this.evidenciaFotoPath,
      isCumple: isCumple ?? this.isCumple,
      observacion: observacion ?? this.observacion,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (informeId.present) {
      map['informe_id'] = Variable<int>(informeId.value);
    }
    if (preguntaId.present) {
      map['pregunta_id'] = Variable<int>(preguntaId.value);
    }
    if (respuestaTexto.present) {
      map['respuesta_texto'] = Variable<String>(respuestaTexto.value);
    }
    if (respuestaNumerica.present) {
      map['respuesta_numerica'] = Variable<double>(respuestaNumerica.value);
    }
    if (respuestaSeleccion.present) {
      map['respuesta_seleccion'] = Variable<String>(respuestaSeleccion.value);
    }
    if (evidenciaFotoPath.present) {
      map['evidencia_foto_path'] = Variable<String>(evidenciaFotoPath.value);
    }
    if (isCumple.present) {
      map['is_cumple'] = Variable<bool>(isCumple.value);
    }
    if (observacion.present) {
      map['observacion'] = Variable<String>(observacion.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InformePreguntasRespuestasCompanion(')
          ..write('id: $id, ')
          ..write('informeId: $informeId, ')
          ..write('preguntaId: $preguntaId, ')
          ..write('respuestaTexto: $respuestaTexto, ')
          ..write('respuestaNumerica: $respuestaNumerica, ')
          ..write('respuestaSeleccion: $respuestaSeleccion, ')
          ..write('evidenciaFotoPath: $evidenciaFotoPath, ')
          ..write('isCumple: $isCumple, ')
          ..write('observacion: $observacion, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DatosEmpresaConfiguracionTable extends DatosEmpresaConfiguracion
    with TableInfo<$DatosEmpresaConfiguracionTable, DatoEmpresaConfiguracion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DatosEmpresaConfiguracionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalMeta = const VerificationMeta(
    'idGlobal',
  );
  @override
  late final GeneratedColumn<String> idGlobal = GeneratedColumn<String>(
    'id_global',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _razonSocialMeta = const VerificationMeta(
    'razonSocial',
  );
  @override
  late final GeneratedColumn<String> razonSocial = GeneratedColumn<String>(
    'razon_social',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 300,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rucEmpresaMeta = const VerificationMeta(
    'rucEmpresa',
  );
  @override
  late final GeneratedColumn<String> rucEmpresa = GeneratedColumn<String>(
    'ruc_empresa',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 13,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _direccionFiscalMeta = const VerificationMeta(
    'direccionFiscal',
  );
  @override
  late final GeneratedColumn<String> direccionFiscal = GeneratedColumn<String>(
    'direccion_fiscal',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 500,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _telefonoPrincipalMeta = const VerificationMeta(
    'telefonoPrincipal',
  );
  @override
  late final GeneratedColumn<String> telefonoPrincipal =
      GeneratedColumn<String>(
        'telefono_principal',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 50),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _telefonoSecundarioMeta =
      const VerificationMeta('telefonoSecundario');
  @override
  late final GeneratedColumn<String> telefonoSecundario =
      GeneratedColumn<String>(
        'telefono_secundario',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 50),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _emailCorporativoMeta = const VerificationMeta(
    'emailCorporativo',
  );
  @override
  late final GeneratedColumn<String> emailCorporativo = GeneratedColumn<String>(
    'email_corporativo',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sitioWebMeta = const VerificationMeta(
    'sitioWeb',
  );
  @override
  late final GeneratedColumn<String> sitioWeb = GeneratedColumn<String>(
    'sitio_web',
    aliasedName,
    true,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 300),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoUrlMeta = const VerificationMeta(
    'logoUrl',
  );
  @override
  late final GeneratedColumn<String> logoUrl = GeneratedColumn<String>(
    'logo_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoLocalPathMeta = const VerificationMeta(
    'logoLocalPath',
  );
  @override
  late final GeneratedColumn<String> logoLocalPath = GeneratedColumn<String>(
    'logo_local_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _representanteLegalMeta =
      const VerificationMeta('representanteLegal');
  @override
  late final GeneratedColumn<String> representanteLegal =
      GeneratedColumn<String>(
        'representante_legal',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _firmaAutorizadaNombreMeta =
      const VerificationMeta('firmaAutorizadaNombre');
  @override
  late final GeneratedColumn<String> firmaAutorizadaNombre =
      GeneratedColumn<String>(
        'firma_autorizada_nombre',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _firmaAutorizadaCargoMeta =
      const VerificationMeta('firmaAutorizadaCargo');
  @override
  late final GeneratedColumn<String> firmaAutorizadaCargo =
      GeneratedColumn<String>(
        'firma_autorizada_cargo',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 100),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _emailSalidaReportesMeta =
      const VerificationMeta('emailSalidaReportes');
  @override
  late final GeneratedColumn<String> emailSalidaReportes =
      GeneratedColumn<String>(
        'email_salida_reportes',
        aliasedName,
        true,
        additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _firmaDigitalPathMeta = const VerificationMeta(
    'firmaDigitalPath',
  );
  @override
  late final GeneratedColumn<String> firmaDigitalPath = GeneratedColumn<String>(
    'firma_digital_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorPrimarioMeta = const VerificationMeta(
    'colorPrimario',
  );
  @override
  late final GeneratedColumn<String> colorPrimario = GeneratedColumn<String>(
    'color_primario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorSecundarioMeta = const VerificationMeta(
    'colorSecundario',
  );
  @override
  late final GeneratedColumn<String> colorSecundario = GeneratedColumn<String>(
    'color_secundario',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _footerTextoMeta = const VerificationMeta(
    'footerTexto',
  );
  @override
  late final GeneratedColumn<String> footerTexto = GeneratedColumn<String>(
    'footer_texto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _footerImagenPathMeta = const VerificationMeta(
    'footerImagenPath',
  );
  @override
  late final GeneratedColumn<String> footerImagenPath = GeneratedColumn<String>(
    'footer_imagen_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _textoSuaveMeta = const VerificationMeta(
    'textoSuave',
  );
  @override
  late final GeneratedColumn<bool> textoSuave = GeneratedColumn<bool>(
    'texto_suave',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("texto_suave" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _validarDocumentosMeta = const VerificationMeta(
    'validarDocumentos',
  );
  @override
  late final GeneratedColumn<bool> validarDocumentos = GeneratedColumn<bool>(
    'validar_documentos',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("validar_documentos" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _footerActivoMeta = const VerificationMeta(
    'footerActivo',
  );
  @override
  late final GeneratedColumn<bool> footerActivo = GeneratedColumn<bool>(
    'footer_activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("footer_activo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobal,
    razonSocial,
    rucEmpresa,
    direccionFiscal,
    telefonoPrincipal,
    telefonoSecundario,
    emailCorporativo,
    sitioWeb,
    logoUrl,
    logoLocalPath,
    representanteLegal,
    firmaAutorizadaNombre,
    firmaAutorizadaCargo,
    emailSalidaReportes,
    firmaDigitalPath,
    colorPrimario,
    colorSecundario,
    footerTexto,
    footerImagenPath,
    textoSuave,
    validarDocumentos,
    footerActivo,
    isSynced,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'datos_empresa_configuracion';
  @override
  VerificationContext validateIntegrity(
    Insertable<DatoEmpresaConfiguracion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global')) {
      context.handle(
        _idGlobalMeta,
        idGlobal.isAcceptableOrUnknown(data['id_global']!, _idGlobalMeta),
      );
    }
    if (data.containsKey('razon_social')) {
      context.handle(
        _razonSocialMeta,
        razonSocial.isAcceptableOrUnknown(
          data['razon_social']!,
          _razonSocialMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_razonSocialMeta);
    }
    if (data.containsKey('ruc_empresa')) {
      context.handle(
        _rucEmpresaMeta,
        rucEmpresa.isAcceptableOrUnknown(data['ruc_empresa']!, _rucEmpresaMeta),
      );
    } else if (isInserting) {
      context.missing(_rucEmpresaMeta);
    }
    if (data.containsKey('direccion_fiscal')) {
      context.handle(
        _direccionFiscalMeta,
        direccionFiscal.isAcceptableOrUnknown(
          data['direccion_fiscal']!,
          _direccionFiscalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_direccionFiscalMeta);
    }
    if (data.containsKey('telefono_principal')) {
      context.handle(
        _telefonoPrincipalMeta,
        telefonoPrincipal.isAcceptableOrUnknown(
          data['telefono_principal']!,
          _telefonoPrincipalMeta,
        ),
      );
    }
    if (data.containsKey('telefono_secundario')) {
      context.handle(
        _telefonoSecundarioMeta,
        telefonoSecundario.isAcceptableOrUnknown(
          data['telefono_secundario']!,
          _telefonoSecundarioMeta,
        ),
      );
    }
    if (data.containsKey('email_corporativo')) {
      context.handle(
        _emailCorporativoMeta,
        emailCorporativo.isAcceptableOrUnknown(
          data['email_corporativo']!,
          _emailCorporativoMeta,
        ),
      );
    }
    if (data.containsKey('sitio_web')) {
      context.handle(
        _sitioWebMeta,
        sitioWeb.isAcceptableOrUnknown(data['sitio_web']!, _sitioWebMeta),
      );
    }
    if (data.containsKey('logo_url')) {
      context.handle(
        _logoUrlMeta,
        logoUrl.isAcceptableOrUnknown(data['logo_url']!, _logoUrlMeta),
      );
    }
    if (data.containsKey('logo_local_path')) {
      context.handle(
        _logoLocalPathMeta,
        logoLocalPath.isAcceptableOrUnknown(
          data['logo_local_path']!,
          _logoLocalPathMeta,
        ),
      );
    }
    if (data.containsKey('representante_legal')) {
      context.handle(
        _representanteLegalMeta,
        representanteLegal.isAcceptableOrUnknown(
          data['representante_legal']!,
          _representanteLegalMeta,
        ),
      );
    }
    if (data.containsKey('firma_autorizada_nombre')) {
      context.handle(
        _firmaAutorizadaNombreMeta,
        firmaAutorizadaNombre.isAcceptableOrUnknown(
          data['firma_autorizada_nombre']!,
          _firmaAutorizadaNombreMeta,
        ),
      );
    }
    if (data.containsKey('firma_autorizada_cargo')) {
      context.handle(
        _firmaAutorizadaCargoMeta,
        firmaAutorizadaCargo.isAcceptableOrUnknown(
          data['firma_autorizada_cargo']!,
          _firmaAutorizadaCargoMeta,
        ),
      );
    }
    if (data.containsKey('email_salida_reportes')) {
      context.handle(
        _emailSalidaReportesMeta,
        emailSalidaReportes.isAcceptableOrUnknown(
          data['email_salida_reportes']!,
          _emailSalidaReportesMeta,
        ),
      );
    }
    if (data.containsKey('firma_digital_path')) {
      context.handle(
        _firmaDigitalPathMeta,
        firmaDigitalPath.isAcceptableOrUnknown(
          data['firma_digital_path']!,
          _firmaDigitalPathMeta,
        ),
      );
    }
    if (data.containsKey('color_primario')) {
      context.handle(
        _colorPrimarioMeta,
        colorPrimario.isAcceptableOrUnknown(
          data['color_primario']!,
          _colorPrimarioMeta,
        ),
      );
    }
    if (data.containsKey('color_secundario')) {
      context.handle(
        _colorSecundarioMeta,
        colorSecundario.isAcceptableOrUnknown(
          data['color_secundario']!,
          _colorSecundarioMeta,
        ),
      );
    }
    if (data.containsKey('footer_texto')) {
      context.handle(
        _footerTextoMeta,
        footerTexto.isAcceptableOrUnknown(
          data['footer_texto']!,
          _footerTextoMeta,
        ),
      );
    }
    if (data.containsKey('footer_imagen_path')) {
      context.handle(
        _footerImagenPathMeta,
        footerImagenPath.isAcceptableOrUnknown(
          data['footer_imagen_path']!,
          _footerImagenPathMeta,
        ),
      );
    }
    if (data.containsKey('texto_suave')) {
      context.handle(
        _textoSuaveMeta,
        textoSuave.isAcceptableOrUnknown(data['texto_suave']!, _textoSuaveMeta),
      );
    }
    if (data.containsKey('validar_documentos')) {
      context.handle(
        _validarDocumentosMeta,
        validarDocumentos.isAcceptableOrUnknown(
          data['validar_documentos']!,
          _validarDocumentosMeta,
        ),
      );
    }
    if (data.containsKey('footer_activo')) {
      context.handle(
        _footerActivoMeta,
        footerActivo.isAcceptableOrUnknown(
          data['footer_activo']!,
          _footerActivoMeta,
        ),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DatoEmpresaConfiguracion map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DatoEmpresaConfiguracion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global'],
      ),
      razonSocial: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}razon_social'],
      )!,
      rucEmpresa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruc_empresa'],
      )!,
      direccionFiscal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direccion_fiscal'],
      )!,
      telefonoPrincipal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono_principal'],
      ),
      telefonoSecundario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefono_secundario'],
      ),
      emailCorporativo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email_corporativo'],
      ),
      sitioWeb: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sitio_web'],
      ),
      logoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_url'],
      ),
      logoLocalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_local_path'],
      ),
      representanteLegal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}representante_legal'],
      ),
      firmaAutorizadaNombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}firma_autorizada_nombre'],
      ),
      firmaAutorizadaCargo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}firma_autorizada_cargo'],
      ),
      emailSalidaReportes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email_salida_reportes'],
      ),
      firmaDigitalPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}firma_digital_path'],
      ),
      colorPrimario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_primario'],
      ),
      colorSecundario: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_secundario'],
      ),
      footerTexto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}footer_texto'],
      ),
      footerImagenPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}footer_imagen_path'],
      ),
      textoSuave: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}texto_suave'],
      )!,
      validarDocumentos: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}validar_documentos'],
      )!,
      footerActivo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}footer_activo'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DatosEmpresaConfiguracionTable createAlias(String alias) {
    return $DatosEmpresaConfiguracionTable(attachedDatabase, alias);
  }
}

class DatoEmpresaConfiguracion extends DataClass
    implements Insertable<DatoEmpresaConfiguracion> {
  final int id;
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
  final bool textoSuave;
  final bool validarDocumentos;
  final bool footerActivo;
  final bool isSynced;
  final String updatedAt;
  const DatoEmpresaConfiguracion({
    required this.id,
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
    required this.textoSuave,
    required this.validarDocumentos,
    required this.footerActivo,
    required this.isSynced,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || idGlobal != null) {
      map['id_global'] = Variable<String>(idGlobal);
    }
    map['razon_social'] = Variable<String>(razonSocial);
    map['ruc_empresa'] = Variable<String>(rucEmpresa);
    map['direccion_fiscal'] = Variable<String>(direccionFiscal);
    if (!nullToAbsent || telefonoPrincipal != null) {
      map['telefono_principal'] = Variable<String>(telefonoPrincipal);
    }
    if (!nullToAbsent || telefonoSecundario != null) {
      map['telefono_secundario'] = Variable<String>(telefonoSecundario);
    }
    if (!nullToAbsent || emailCorporativo != null) {
      map['email_corporativo'] = Variable<String>(emailCorporativo);
    }
    if (!nullToAbsent || sitioWeb != null) {
      map['sitio_web'] = Variable<String>(sitioWeb);
    }
    if (!nullToAbsent || logoUrl != null) {
      map['logo_url'] = Variable<String>(logoUrl);
    }
    if (!nullToAbsent || logoLocalPath != null) {
      map['logo_local_path'] = Variable<String>(logoLocalPath);
    }
    if (!nullToAbsent || representanteLegal != null) {
      map['representante_legal'] = Variable<String>(representanteLegal);
    }
    if (!nullToAbsent || firmaAutorizadaNombre != null) {
      map['firma_autorizada_nombre'] = Variable<String>(firmaAutorizadaNombre);
    }
    if (!nullToAbsent || firmaAutorizadaCargo != null) {
      map['firma_autorizada_cargo'] = Variable<String>(firmaAutorizadaCargo);
    }
    if (!nullToAbsent || emailSalidaReportes != null) {
      map['email_salida_reportes'] = Variable<String>(emailSalidaReportes);
    }
    if (!nullToAbsent || firmaDigitalPath != null) {
      map['firma_digital_path'] = Variable<String>(firmaDigitalPath);
    }
    if (!nullToAbsent || colorPrimario != null) {
      map['color_primario'] = Variable<String>(colorPrimario);
    }
    if (!nullToAbsent || colorSecundario != null) {
      map['color_secundario'] = Variable<String>(colorSecundario);
    }
    if (!nullToAbsent || footerTexto != null) {
      map['footer_texto'] = Variable<String>(footerTexto);
    }
    if (!nullToAbsent || footerImagenPath != null) {
      map['footer_imagen_path'] = Variable<String>(footerImagenPath);
    }
    map['texto_suave'] = Variable<bool>(textoSuave);
    map['validar_documentos'] = Variable<bool>(validarDocumentos);
    map['footer_activo'] = Variable<bool>(footerActivo);
    map['is_synced'] = Variable<bool>(isSynced);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  DatosEmpresaConfiguracionCompanion toCompanion(bool nullToAbsent) {
    return DatosEmpresaConfiguracionCompanion(
      id: Value(id),
      idGlobal: idGlobal == null && nullToAbsent
          ? const Value.absent()
          : Value(idGlobal),
      razonSocial: Value(razonSocial),
      rucEmpresa: Value(rucEmpresa),
      direccionFiscal: Value(direccionFiscal),
      telefonoPrincipal: telefonoPrincipal == null && nullToAbsent
          ? const Value.absent()
          : Value(telefonoPrincipal),
      telefonoSecundario: telefonoSecundario == null && nullToAbsent
          ? const Value.absent()
          : Value(telefonoSecundario),
      emailCorporativo: emailCorporativo == null && nullToAbsent
          ? const Value.absent()
          : Value(emailCorporativo),
      sitioWeb: sitioWeb == null && nullToAbsent
          ? const Value.absent()
          : Value(sitioWeb),
      logoUrl: logoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(logoUrl),
      logoLocalPath: logoLocalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoLocalPath),
      representanteLegal: representanteLegal == null && nullToAbsent
          ? const Value.absent()
          : Value(representanteLegal),
      firmaAutorizadaNombre: firmaAutorizadaNombre == null && nullToAbsent
          ? const Value.absent()
          : Value(firmaAutorizadaNombre),
      firmaAutorizadaCargo: firmaAutorizadaCargo == null && nullToAbsent
          ? const Value.absent()
          : Value(firmaAutorizadaCargo),
      emailSalidaReportes: emailSalidaReportes == null && nullToAbsent
          ? const Value.absent()
          : Value(emailSalidaReportes),
      firmaDigitalPath: firmaDigitalPath == null && nullToAbsent
          ? const Value.absent()
          : Value(firmaDigitalPath),
      colorPrimario: colorPrimario == null && nullToAbsent
          ? const Value.absent()
          : Value(colorPrimario),
      colorSecundario: colorSecundario == null && nullToAbsent
          ? const Value.absent()
          : Value(colorSecundario),
      footerTexto: footerTexto == null && nullToAbsent
          ? const Value.absent()
          : Value(footerTexto),
      footerImagenPath: footerImagenPath == null && nullToAbsent
          ? const Value.absent()
          : Value(footerImagenPath),
      textoSuave: Value(textoSuave),
      validarDocumentos: Value(validarDocumentos),
      footerActivo: Value(footerActivo),
      isSynced: Value(isSynced),
      updatedAt: Value(updatedAt),
    );
  }

  factory DatoEmpresaConfiguracion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DatoEmpresaConfiguracion(
      id: serializer.fromJson<int>(json['id']),
      idGlobal: serializer.fromJson<String?>(json['idGlobal']),
      razonSocial: serializer.fromJson<String>(json['razonSocial']),
      rucEmpresa: serializer.fromJson<String>(json['rucEmpresa']),
      direccionFiscal: serializer.fromJson<String>(json['direccionFiscal']),
      telefonoPrincipal: serializer.fromJson<String?>(
        json['telefonoPrincipal'],
      ),
      telefonoSecundario: serializer.fromJson<String?>(
        json['telefonoSecundario'],
      ),
      emailCorporativo: serializer.fromJson<String?>(json['emailCorporativo']),
      sitioWeb: serializer.fromJson<String?>(json['sitioWeb']),
      logoUrl: serializer.fromJson<String?>(json['logoUrl']),
      logoLocalPath: serializer.fromJson<String?>(json['logoLocalPath']),
      representanteLegal: serializer.fromJson<String?>(
        json['representanteLegal'],
      ),
      firmaAutorizadaNombre: serializer.fromJson<String?>(
        json['firmaAutorizadaNombre'],
      ),
      firmaAutorizadaCargo: serializer.fromJson<String?>(
        json['firmaAutorizadaCargo'],
      ),
      emailSalidaReportes: serializer.fromJson<String?>(
        json['emailSalidaReportes'],
      ),
      firmaDigitalPath: serializer.fromJson<String?>(json['firmaDigitalPath']),
      colorPrimario: serializer.fromJson<String?>(json['colorPrimario']),
      colorSecundario: serializer.fromJson<String?>(json['colorSecundario']),
      footerTexto: serializer.fromJson<String?>(json['footerTexto']),
      footerImagenPath: serializer.fromJson<String?>(json['footerImagenPath']),
      textoSuave: serializer.fromJson<bool>(json['textoSuave']),
      validarDocumentos: serializer.fromJson<bool>(json['validarDocumentos']),
      footerActivo: serializer.fromJson<bool>(json['footerActivo']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobal': serializer.toJson<String?>(idGlobal),
      'razonSocial': serializer.toJson<String>(razonSocial),
      'rucEmpresa': serializer.toJson<String>(rucEmpresa),
      'direccionFiscal': serializer.toJson<String>(direccionFiscal),
      'telefonoPrincipal': serializer.toJson<String?>(telefonoPrincipal),
      'telefonoSecundario': serializer.toJson<String?>(telefonoSecundario),
      'emailCorporativo': serializer.toJson<String?>(emailCorporativo),
      'sitioWeb': serializer.toJson<String?>(sitioWeb),
      'logoUrl': serializer.toJson<String?>(logoUrl),
      'logoLocalPath': serializer.toJson<String?>(logoLocalPath),
      'representanteLegal': serializer.toJson<String?>(representanteLegal),
      'firmaAutorizadaNombre': serializer.toJson<String?>(
        firmaAutorizadaNombre,
      ),
      'firmaAutorizadaCargo': serializer.toJson<String?>(firmaAutorizadaCargo),
      'emailSalidaReportes': serializer.toJson<String?>(emailSalidaReportes),
      'firmaDigitalPath': serializer.toJson<String?>(firmaDigitalPath),
      'colorPrimario': serializer.toJson<String?>(colorPrimario),
      'colorSecundario': serializer.toJson<String?>(colorSecundario),
      'footerTexto': serializer.toJson<String?>(footerTexto),
      'footerImagenPath': serializer.toJson<String?>(footerImagenPath),
      'textoSuave': serializer.toJson<bool>(textoSuave),
      'validarDocumentos': serializer.toJson<bool>(validarDocumentos),
      'footerActivo': serializer.toJson<bool>(footerActivo),
      'isSynced': serializer.toJson<bool>(isSynced),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  DatoEmpresaConfiguracion copyWith({
    int? id,
    Value<String?> idGlobal = const Value.absent(),
    String? razonSocial,
    String? rucEmpresa,
    String? direccionFiscal,
    Value<String?> telefonoPrincipal = const Value.absent(),
    Value<String?> telefonoSecundario = const Value.absent(),
    Value<String?> emailCorporativo = const Value.absent(),
    Value<String?> sitioWeb = const Value.absent(),
    Value<String?> logoUrl = const Value.absent(),
    Value<String?> logoLocalPath = const Value.absent(),
    Value<String?> representanteLegal = const Value.absent(),
    Value<String?> firmaAutorizadaNombre = const Value.absent(),
    Value<String?> firmaAutorizadaCargo = const Value.absent(),
    Value<String?> emailSalidaReportes = const Value.absent(),
    Value<String?> firmaDigitalPath = const Value.absent(),
    Value<String?> colorPrimario = const Value.absent(),
    Value<String?> colorSecundario = const Value.absent(),
    Value<String?> footerTexto = const Value.absent(),
    Value<String?> footerImagenPath = const Value.absent(),
    bool? textoSuave,
    bool? validarDocumentos,
    bool? footerActivo,
    bool? isSynced,
    String? updatedAt,
  }) => DatoEmpresaConfiguracion(
    id: id ?? this.id,
    idGlobal: idGlobal.present ? idGlobal.value : this.idGlobal,
    razonSocial: razonSocial ?? this.razonSocial,
    rucEmpresa: rucEmpresa ?? this.rucEmpresa,
    direccionFiscal: direccionFiscal ?? this.direccionFiscal,
    telefonoPrincipal: telefonoPrincipal.present
        ? telefonoPrincipal.value
        : this.telefonoPrincipal,
    telefonoSecundario: telefonoSecundario.present
        ? telefonoSecundario.value
        : this.telefonoSecundario,
    emailCorporativo: emailCorporativo.present
        ? emailCorporativo.value
        : this.emailCorporativo,
    sitioWeb: sitioWeb.present ? sitioWeb.value : this.sitioWeb,
    logoUrl: logoUrl.present ? logoUrl.value : this.logoUrl,
    logoLocalPath: logoLocalPath.present
        ? logoLocalPath.value
        : this.logoLocalPath,
    representanteLegal: representanteLegal.present
        ? representanteLegal.value
        : this.representanteLegal,
    firmaAutorizadaNombre: firmaAutorizadaNombre.present
        ? firmaAutorizadaNombre.value
        : this.firmaAutorizadaNombre,
    firmaAutorizadaCargo: firmaAutorizadaCargo.present
        ? firmaAutorizadaCargo.value
        : this.firmaAutorizadaCargo,
    emailSalidaReportes: emailSalidaReportes.present
        ? emailSalidaReportes.value
        : this.emailSalidaReportes,
    firmaDigitalPath: firmaDigitalPath.present
        ? firmaDigitalPath.value
        : this.firmaDigitalPath,
    colorPrimario: colorPrimario.present
        ? colorPrimario.value
        : this.colorPrimario,
    colorSecundario: colorSecundario.present
        ? colorSecundario.value
        : this.colorSecundario,
    footerTexto: footerTexto.present ? footerTexto.value : this.footerTexto,
    footerImagenPath: footerImagenPath.present
        ? footerImagenPath.value
        : this.footerImagenPath,
    textoSuave: textoSuave ?? this.textoSuave,
    validarDocumentos: validarDocumentos ?? this.validarDocumentos,
    footerActivo: footerActivo ?? this.footerActivo,
    isSynced: isSynced ?? this.isSynced,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DatoEmpresaConfiguracion copyWithCompanion(
    DatosEmpresaConfiguracionCompanion data,
  ) {
    return DatoEmpresaConfiguracion(
      id: data.id.present ? data.id.value : this.id,
      idGlobal: data.idGlobal.present ? data.idGlobal.value : this.idGlobal,
      razonSocial: data.razonSocial.present
          ? data.razonSocial.value
          : this.razonSocial,
      rucEmpresa: data.rucEmpresa.present
          ? data.rucEmpresa.value
          : this.rucEmpresa,
      direccionFiscal: data.direccionFiscal.present
          ? data.direccionFiscal.value
          : this.direccionFiscal,
      telefonoPrincipal: data.telefonoPrincipal.present
          ? data.telefonoPrincipal.value
          : this.telefonoPrincipal,
      telefonoSecundario: data.telefonoSecundario.present
          ? data.telefonoSecundario.value
          : this.telefonoSecundario,
      emailCorporativo: data.emailCorporativo.present
          ? data.emailCorporativo.value
          : this.emailCorporativo,
      sitioWeb: data.sitioWeb.present ? data.sitioWeb.value : this.sitioWeb,
      logoUrl: data.logoUrl.present ? data.logoUrl.value : this.logoUrl,
      logoLocalPath: data.logoLocalPath.present
          ? data.logoLocalPath.value
          : this.logoLocalPath,
      representanteLegal: data.representanteLegal.present
          ? data.representanteLegal.value
          : this.representanteLegal,
      firmaAutorizadaNombre: data.firmaAutorizadaNombre.present
          ? data.firmaAutorizadaNombre.value
          : this.firmaAutorizadaNombre,
      firmaAutorizadaCargo: data.firmaAutorizadaCargo.present
          ? data.firmaAutorizadaCargo.value
          : this.firmaAutorizadaCargo,
      emailSalidaReportes: data.emailSalidaReportes.present
          ? data.emailSalidaReportes.value
          : this.emailSalidaReportes,
      firmaDigitalPath: data.firmaDigitalPath.present
          ? data.firmaDigitalPath.value
          : this.firmaDigitalPath,
      colorPrimario: data.colorPrimario.present
          ? data.colorPrimario.value
          : this.colorPrimario,
      colorSecundario: data.colorSecundario.present
          ? data.colorSecundario.value
          : this.colorSecundario,
      footerTexto: data.footerTexto.present
          ? data.footerTexto.value
          : this.footerTexto,
      footerImagenPath: data.footerImagenPath.present
          ? data.footerImagenPath.value
          : this.footerImagenPath,
      textoSuave: data.textoSuave.present
          ? data.textoSuave.value
          : this.textoSuave,
      validarDocumentos: data.validarDocumentos.present
          ? data.validarDocumentos.value
          : this.validarDocumentos,
      footerActivo: data.footerActivo.present
          ? data.footerActivo.value
          : this.footerActivo,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DatoEmpresaConfiguracion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('razonSocial: $razonSocial, ')
          ..write('rucEmpresa: $rucEmpresa, ')
          ..write('direccionFiscal: $direccionFiscal, ')
          ..write('telefonoPrincipal: $telefonoPrincipal, ')
          ..write('telefonoSecundario: $telefonoSecundario, ')
          ..write('emailCorporativo: $emailCorporativo, ')
          ..write('sitioWeb: $sitioWeb, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('logoLocalPath: $logoLocalPath, ')
          ..write('representanteLegal: $representanteLegal, ')
          ..write('firmaAutorizadaNombre: $firmaAutorizadaNombre, ')
          ..write('firmaAutorizadaCargo: $firmaAutorizadaCargo, ')
          ..write('emailSalidaReportes: $emailSalidaReportes, ')
          ..write('firmaDigitalPath: $firmaDigitalPath, ')
          ..write('colorPrimario: $colorPrimario, ')
          ..write('colorSecundario: $colorSecundario, ')
          ..write('footerTexto: $footerTexto, ')
          ..write('footerImagenPath: $footerImagenPath, ')
          ..write('textoSuave: $textoSuave, ')
          ..write('validarDocumentos: $validarDocumentos, ')
          ..write('footerActivo: $footerActivo, ')
          ..write('isSynced: $isSynced, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    idGlobal,
    razonSocial,
    rucEmpresa,
    direccionFiscal,
    telefonoPrincipal,
    telefonoSecundario,
    emailCorporativo,
    sitioWeb,
    logoUrl,
    logoLocalPath,
    representanteLegal,
    firmaAutorizadaNombre,
    firmaAutorizadaCargo,
    emailSalidaReportes,
    firmaDigitalPath,
    colorPrimario,
    colorSecundario,
    footerTexto,
    footerImagenPath,
    textoSuave,
    validarDocumentos,
    footerActivo,
    isSynced,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DatoEmpresaConfiguracion &&
          other.id == this.id &&
          other.idGlobal == this.idGlobal &&
          other.razonSocial == this.razonSocial &&
          other.rucEmpresa == this.rucEmpresa &&
          other.direccionFiscal == this.direccionFiscal &&
          other.telefonoPrincipal == this.telefonoPrincipal &&
          other.telefonoSecundario == this.telefonoSecundario &&
          other.emailCorporativo == this.emailCorporativo &&
          other.sitioWeb == this.sitioWeb &&
          other.logoUrl == this.logoUrl &&
          other.logoLocalPath == this.logoLocalPath &&
          other.representanteLegal == this.representanteLegal &&
          other.firmaAutorizadaNombre == this.firmaAutorizadaNombre &&
          other.firmaAutorizadaCargo == this.firmaAutorizadaCargo &&
          other.emailSalidaReportes == this.emailSalidaReportes &&
          other.firmaDigitalPath == this.firmaDigitalPath &&
          other.colorPrimario == this.colorPrimario &&
          other.colorSecundario == this.colorSecundario &&
          other.footerTexto == this.footerTexto &&
          other.footerImagenPath == this.footerImagenPath &&
          other.textoSuave == this.textoSuave &&
          other.validarDocumentos == this.validarDocumentos &&
          other.footerActivo == this.footerActivo &&
          other.isSynced == this.isSynced &&
          other.updatedAt == this.updatedAt);
}

class DatosEmpresaConfiguracionCompanion
    extends UpdateCompanion<DatoEmpresaConfiguracion> {
  final Value<int> id;
  final Value<String?> idGlobal;
  final Value<String> razonSocial;
  final Value<String> rucEmpresa;
  final Value<String> direccionFiscal;
  final Value<String?> telefonoPrincipal;
  final Value<String?> telefonoSecundario;
  final Value<String?> emailCorporativo;
  final Value<String?> sitioWeb;
  final Value<String?> logoUrl;
  final Value<String?> logoLocalPath;
  final Value<String?> representanteLegal;
  final Value<String?> firmaAutorizadaNombre;
  final Value<String?> firmaAutorizadaCargo;
  final Value<String?> emailSalidaReportes;
  final Value<String?> firmaDigitalPath;
  final Value<String?> colorPrimario;
  final Value<String?> colorSecundario;
  final Value<String?> footerTexto;
  final Value<String?> footerImagenPath;
  final Value<bool> textoSuave;
  final Value<bool> validarDocumentos;
  final Value<bool> footerActivo;
  final Value<bool> isSynced;
  final Value<String> updatedAt;
  const DatosEmpresaConfiguracionCompanion({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    this.razonSocial = const Value.absent(),
    this.rucEmpresa = const Value.absent(),
    this.direccionFiscal = const Value.absent(),
    this.telefonoPrincipal = const Value.absent(),
    this.telefonoSecundario = const Value.absent(),
    this.emailCorporativo = const Value.absent(),
    this.sitioWeb = const Value.absent(),
    this.logoUrl = const Value.absent(),
    this.logoLocalPath = const Value.absent(),
    this.representanteLegal = const Value.absent(),
    this.firmaAutorizadaNombre = const Value.absent(),
    this.firmaAutorizadaCargo = const Value.absent(),
    this.emailSalidaReportes = const Value.absent(),
    this.firmaDigitalPath = const Value.absent(),
    this.colorPrimario = const Value.absent(),
    this.colorSecundario = const Value.absent(),
    this.footerTexto = const Value.absent(),
    this.footerImagenPath = const Value.absent(),
    this.textoSuave = const Value.absent(),
    this.validarDocumentos = const Value.absent(),
    this.footerActivo = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  DatosEmpresaConfiguracionCompanion.insert({
    this.id = const Value.absent(),
    this.idGlobal = const Value.absent(),
    required String razonSocial,
    required String rucEmpresa,
    required String direccionFiscal,
    this.telefonoPrincipal = const Value.absent(),
    this.telefonoSecundario = const Value.absent(),
    this.emailCorporativo = const Value.absent(),
    this.sitioWeb = const Value.absent(),
    this.logoUrl = const Value.absent(),
    this.logoLocalPath = const Value.absent(),
    this.representanteLegal = const Value.absent(),
    this.firmaAutorizadaNombre = const Value.absent(),
    this.firmaAutorizadaCargo = const Value.absent(),
    this.emailSalidaReportes = const Value.absent(),
    this.firmaDigitalPath = const Value.absent(),
    this.colorPrimario = const Value.absent(),
    this.colorSecundario = const Value.absent(),
    this.footerTexto = const Value.absent(),
    this.footerImagenPath = const Value.absent(),
    this.textoSuave = const Value.absent(),
    this.validarDocumentos = const Value.absent(),
    this.footerActivo = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : razonSocial = Value(razonSocial),
       rucEmpresa = Value(rucEmpresa),
       direccionFiscal = Value(direccionFiscal);
  static Insertable<DatoEmpresaConfiguracion> custom({
    Expression<int>? id,
    Expression<String>? idGlobal,
    Expression<String>? razonSocial,
    Expression<String>? rucEmpresa,
    Expression<String>? direccionFiscal,
    Expression<String>? telefonoPrincipal,
    Expression<String>? telefonoSecundario,
    Expression<String>? emailCorporativo,
    Expression<String>? sitioWeb,
    Expression<String>? logoUrl,
    Expression<String>? logoLocalPath,
    Expression<String>? representanteLegal,
    Expression<String>? firmaAutorizadaNombre,
    Expression<String>? firmaAutorizadaCargo,
    Expression<String>? emailSalidaReportes,
    Expression<String>? firmaDigitalPath,
    Expression<String>? colorPrimario,
    Expression<String>? colorSecundario,
    Expression<String>? footerTexto,
    Expression<String>? footerImagenPath,
    Expression<bool>? textoSuave,
    Expression<bool>? validarDocumentos,
    Expression<bool>? footerActivo,
    Expression<bool>? isSynced,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobal != null) 'id_global': idGlobal,
      if (razonSocial != null) 'razon_social': razonSocial,
      if (rucEmpresa != null) 'ruc_empresa': rucEmpresa,
      if (direccionFiscal != null) 'direccion_fiscal': direccionFiscal,
      if (telefonoPrincipal != null) 'telefono_principal': telefonoPrincipal,
      if (telefonoSecundario != null) 'telefono_secundario': telefonoSecundario,
      if (emailCorporativo != null) 'email_corporativo': emailCorporativo,
      if (sitioWeb != null) 'sitio_web': sitioWeb,
      if (logoUrl != null) 'logo_url': logoUrl,
      if (logoLocalPath != null) 'logo_local_path': logoLocalPath,
      if (representanteLegal != null) 'representante_legal': representanteLegal,
      if (firmaAutorizadaNombre != null)
        'firma_autorizada_nombre': firmaAutorizadaNombre,
      if (firmaAutorizadaCargo != null)
        'firma_autorizada_cargo': firmaAutorizadaCargo,
      if (emailSalidaReportes != null)
        'email_salida_reportes': emailSalidaReportes,
      if (firmaDigitalPath != null) 'firma_digital_path': firmaDigitalPath,
      if (colorPrimario != null) 'color_primario': colorPrimario,
      if (colorSecundario != null) 'color_secundario': colorSecundario,
      if (footerTexto != null) 'footer_texto': footerTexto,
      if (footerImagenPath != null) 'footer_imagen_path': footerImagenPath,
      if (textoSuave != null) 'texto_suave': textoSuave,
      if (validarDocumentos != null) 'validar_documentos': validarDocumentos,
      if (footerActivo != null) 'footer_activo': footerActivo,
      if (isSynced != null) 'is_synced': isSynced,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  DatosEmpresaConfiguracionCompanion copyWith({
    Value<int>? id,
    Value<String?>? idGlobal,
    Value<String>? razonSocial,
    Value<String>? rucEmpresa,
    Value<String>? direccionFiscal,
    Value<String?>? telefonoPrincipal,
    Value<String?>? telefonoSecundario,
    Value<String?>? emailCorporativo,
    Value<String?>? sitioWeb,
    Value<String?>? logoUrl,
    Value<String?>? logoLocalPath,
    Value<String?>? representanteLegal,
    Value<String?>? firmaAutorizadaNombre,
    Value<String?>? firmaAutorizadaCargo,
    Value<String?>? emailSalidaReportes,
    Value<String?>? firmaDigitalPath,
    Value<String?>? colorPrimario,
    Value<String?>? colorSecundario,
    Value<String?>? footerTexto,
    Value<String?>? footerImagenPath,
    Value<bool>? textoSuave,
    Value<bool>? validarDocumentos,
    Value<bool>? footerActivo,
    Value<bool>? isSynced,
    Value<String>? updatedAt,
  }) {
    return DatosEmpresaConfiguracionCompanion(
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
      firmaAutorizadaNombre:
          firmaAutorizadaNombre ?? this.firmaAutorizadaNombre,
      firmaAutorizadaCargo: firmaAutorizadaCargo ?? this.firmaAutorizadaCargo,
      emailSalidaReportes: emailSalidaReportes ?? this.emailSalidaReportes,
      firmaDigitalPath: firmaDigitalPath ?? this.firmaDigitalPath,
      colorPrimario: colorPrimario ?? this.colorPrimario,
      colorSecundario: colorSecundario ?? this.colorSecundario,
      footerTexto: footerTexto ?? this.footerTexto,
      footerImagenPath: footerImagenPath ?? this.footerImagenPath,
      textoSuave: textoSuave ?? this.textoSuave,
      validarDocumentos: validarDocumentos ?? this.validarDocumentos,
      footerActivo: footerActivo ?? this.footerActivo,
      isSynced: isSynced ?? this.isSynced,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobal.present) {
      map['id_global'] = Variable<String>(idGlobal.value);
    }
    if (razonSocial.present) {
      map['razon_social'] = Variable<String>(razonSocial.value);
    }
    if (rucEmpresa.present) {
      map['ruc_empresa'] = Variable<String>(rucEmpresa.value);
    }
    if (direccionFiscal.present) {
      map['direccion_fiscal'] = Variable<String>(direccionFiscal.value);
    }
    if (telefonoPrincipal.present) {
      map['telefono_principal'] = Variable<String>(telefonoPrincipal.value);
    }
    if (telefonoSecundario.present) {
      map['telefono_secundario'] = Variable<String>(telefonoSecundario.value);
    }
    if (emailCorporativo.present) {
      map['email_corporativo'] = Variable<String>(emailCorporativo.value);
    }
    if (sitioWeb.present) {
      map['sitio_web'] = Variable<String>(sitioWeb.value);
    }
    if (logoUrl.present) {
      map['logo_url'] = Variable<String>(logoUrl.value);
    }
    if (logoLocalPath.present) {
      map['logo_local_path'] = Variable<String>(logoLocalPath.value);
    }
    if (representanteLegal.present) {
      map['representante_legal'] = Variable<String>(representanteLegal.value);
    }
    if (firmaAutorizadaNombre.present) {
      map['firma_autorizada_nombre'] = Variable<String>(
        firmaAutorizadaNombre.value,
      );
    }
    if (firmaAutorizadaCargo.present) {
      map['firma_autorizada_cargo'] = Variable<String>(
        firmaAutorizadaCargo.value,
      );
    }
    if (emailSalidaReportes.present) {
      map['email_salida_reportes'] = Variable<String>(
        emailSalidaReportes.value,
      );
    }
    if (firmaDigitalPath.present) {
      map['firma_digital_path'] = Variable<String>(firmaDigitalPath.value);
    }
    if (colorPrimario.present) {
      map['color_primario'] = Variable<String>(colorPrimario.value);
    }
    if (colorSecundario.present) {
      map['color_secundario'] = Variable<String>(colorSecundario.value);
    }
    if (footerTexto.present) {
      map['footer_texto'] = Variable<String>(footerTexto.value);
    }
    if (footerImagenPath.present) {
      map['footer_imagen_path'] = Variable<String>(footerImagenPath.value);
    }
    if (textoSuave.present) {
      map['texto_suave'] = Variable<bool>(textoSuave.value);
    }
    if (validarDocumentos.present) {
      map['validar_documentos'] = Variable<bool>(validarDocumentos.value);
    }
    if (footerActivo.present) {
      map['footer_activo'] = Variable<bool>(footerActivo.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DatosEmpresaConfiguracionCompanion(')
          ..write('id: $id, ')
          ..write('idGlobal: $idGlobal, ')
          ..write('razonSocial: $razonSocial, ')
          ..write('rucEmpresa: $rucEmpresa, ')
          ..write('direccionFiscal: $direccionFiscal, ')
          ..write('telefonoPrincipal: $telefonoPrincipal, ')
          ..write('telefonoSecundario: $telefonoSecundario, ')
          ..write('emailCorporativo: $emailCorporativo, ')
          ..write('sitioWeb: $sitioWeb, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('logoLocalPath: $logoLocalPath, ')
          ..write('representanteLegal: $representanteLegal, ')
          ..write('firmaAutorizadaNombre: $firmaAutorizadaNombre, ')
          ..write('firmaAutorizadaCargo: $firmaAutorizadaCargo, ')
          ..write('emailSalidaReportes: $emailSalidaReportes, ')
          ..write('firmaDigitalPath: $firmaDigitalPath, ')
          ..write('colorPrimario: $colorPrimario, ')
          ..write('colorSecundario: $colorSecundario, ')
          ..write('footerTexto: $footerTexto, ')
          ..write('footerImagenPath: $footerImagenPath, ')
          ..write('textoSuave: $textoSuave, ')
          ..write('validarDocumentos: $validarDocumentos, ')
          ..write('footerActivo: $footerActivo, ')
          ..write('isSynced: $isSynced, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SyncPreferencesTable extends SyncPreferences
    with TableInfo<$SyncPreferencesTable, SyncPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _syncClientesMeta = const VerificationMeta(
    'syncClientes',
  );
  @override
  late final GeneratedColumn<bool> syncClientes = GeneratedColumn<bool>(
    'sync_clientes',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_clientes" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _syncActividadesMeta = const VerificationMeta(
    'syncActividades',
  );
  @override
  late final GeneratedColumn<bool> syncActividades = GeneratedColumn<bool>(
    'sync_actividades',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_actividades" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _syncDatosEmpresaMeta = const VerificationMeta(
    'syncDatosEmpresa',
  );
  @override
  late final GeneratedColumn<bool> syncDatosEmpresa = GeneratedColumn<bool>(
    'sync_datos_empresa',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_datos_empresa" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _syncBancoPreguntasMeta =
      const VerificationMeta('syncBancoPreguntas');
  @override
  late final GeneratedColumn<bool> syncBancoPreguntas = GeneratedColumn<bool>(
    'sync_banco_preguntas',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_banco_preguntas" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _syncInformesTextoMeta = const VerificationMeta(
    'syncInformesTexto',
  );
  @override
  late final GeneratedColumn<bool> syncInformesTexto = GeneratedColumn<bool>(
    'sync_informes_texto',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_informes_texto" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncInformesFotosMeta = const VerificationMeta(
    'syncInformesFotos',
  );
  @override
  late final GeneratedColumn<bool> syncInformesFotos = GeneratedColumn<bool>(
    'sync_informes_fotos',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_informes_fotos" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _intervaloSyncMinutosMeta =
      const VerificationMeta('intervaloSyncMinutos');
  @override
  late final GeneratedColumn<int> intervaloSyncMinutos = GeneratedColumn<int>(
    'intervalo_sync_minutos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(15),
  );
  static const VerificationMeta _syncSoloWifiMeta = const VerificationMeta(
    'syncSoloWifi',
  );
  @override
  late final GeneratedColumn<bool> syncSoloWifi = GeneratedColumn<bool>(
    'sync_solo_wifi',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sync_solo_wifi" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _verInformesEquipoMeta = const VerificationMeta(
    'verInformesEquipo',
  );
  @override
  late final GeneratedColumn<bool> verInformesEquipo = GeneratedColumn<bool>(
    'ver_informes_equipo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ver_informes_equipo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _ultimaSyncCompletaMeta =
      const VerificationMeta('ultimaSyncCompleta');
  @override
  late final GeneratedColumn<String> ultimaSyncCompleta =
      GeneratedColumn<String>(
        'ultima_sync_completa',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceId,
    syncClientes,
    syncActividades,
    syncDatosEmpresa,
    syncBancoPreguntas,
    syncInformesTexto,
    syncInformesFotos,
    intervaloSyncMinutos,
    syncSoloWifi,
    verInformesEquipo,
    ultimaSyncCompleta,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncPreference> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('sync_clientes')) {
      context.handle(
        _syncClientesMeta,
        syncClientes.isAcceptableOrUnknown(
          data['sync_clientes']!,
          _syncClientesMeta,
        ),
      );
    }
    if (data.containsKey('sync_actividades')) {
      context.handle(
        _syncActividadesMeta,
        syncActividades.isAcceptableOrUnknown(
          data['sync_actividades']!,
          _syncActividadesMeta,
        ),
      );
    }
    if (data.containsKey('sync_datos_empresa')) {
      context.handle(
        _syncDatosEmpresaMeta,
        syncDatosEmpresa.isAcceptableOrUnknown(
          data['sync_datos_empresa']!,
          _syncDatosEmpresaMeta,
        ),
      );
    }
    if (data.containsKey('sync_banco_preguntas')) {
      context.handle(
        _syncBancoPreguntasMeta,
        syncBancoPreguntas.isAcceptableOrUnknown(
          data['sync_banco_preguntas']!,
          _syncBancoPreguntasMeta,
        ),
      );
    }
    if (data.containsKey('sync_informes_texto')) {
      context.handle(
        _syncInformesTextoMeta,
        syncInformesTexto.isAcceptableOrUnknown(
          data['sync_informes_texto']!,
          _syncInformesTextoMeta,
        ),
      );
    }
    if (data.containsKey('sync_informes_fotos')) {
      context.handle(
        _syncInformesFotosMeta,
        syncInformesFotos.isAcceptableOrUnknown(
          data['sync_informes_fotos']!,
          _syncInformesFotosMeta,
        ),
      );
    }
    if (data.containsKey('intervalo_sync_minutos')) {
      context.handle(
        _intervaloSyncMinutosMeta,
        intervaloSyncMinutos.isAcceptableOrUnknown(
          data['intervalo_sync_minutos']!,
          _intervaloSyncMinutosMeta,
        ),
      );
    }
    if (data.containsKey('sync_solo_wifi')) {
      context.handle(
        _syncSoloWifiMeta,
        syncSoloWifi.isAcceptableOrUnknown(
          data['sync_solo_wifi']!,
          _syncSoloWifiMeta,
        ),
      );
    }
    if (data.containsKey('ver_informes_equipo')) {
      context.handle(
        _verInformesEquipoMeta,
        verInformesEquipo.isAcceptableOrUnknown(
          data['ver_informes_equipo']!,
          _verInformesEquipoMeta,
        ),
      );
    }
    if (data.containsKey('ultima_sync_completa')) {
      context.handle(
        _ultimaSyncCompletaMeta,
        ultimaSyncCompleta.isAcceptableOrUnknown(
          data['ultima_sync_completa']!,
          _ultimaSyncCompletaMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncPreference(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      syncClientes: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_clientes'],
      )!,
      syncActividades: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_actividades'],
      )!,
      syncDatosEmpresa: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_datos_empresa'],
      )!,
      syncBancoPreguntas: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_banco_preguntas'],
      )!,
      syncInformesTexto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_informes_texto'],
      )!,
      syncInformesFotos: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_informes_fotos'],
      )!,
      intervaloSyncMinutos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intervalo_sync_minutos'],
      )!,
      syncSoloWifi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sync_solo_wifi'],
      )!,
      verInformesEquipo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ver_informes_equipo'],
      )!,
      ultimaSyncCompleta: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ultima_sync_completa'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SyncPreferencesTable createAlias(String alias) {
    return $SyncPreferencesTable(attachedDatabase, alias);
  }
}

class SyncPreference extends DataClass implements Insertable<SyncPreference> {
  final int id;
  final String deviceId;
  final bool syncClientes;
  final bool syncActividades;
  final bool syncDatosEmpresa;
  final bool syncBancoPreguntas;
  final bool syncInformesTexto;
  final bool syncInformesFotos;
  final int intervaloSyncMinutos;
  final bool syncSoloWifi;
  final bool verInformesEquipo;
  final String? ultimaSyncCompleta;
  final String updatedAt;
  const SyncPreference({
    required this.id,
    required this.deviceId,
    required this.syncClientes,
    required this.syncActividades,
    required this.syncDatosEmpresa,
    required this.syncBancoPreguntas,
    required this.syncInformesTexto,
    required this.syncInformesFotos,
    required this.intervaloSyncMinutos,
    required this.syncSoloWifi,
    required this.verInformesEquipo,
    this.ultimaSyncCompleta,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['device_id'] = Variable<String>(deviceId);
    map['sync_clientes'] = Variable<bool>(syncClientes);
    map['sync_actividades'] = Variable<bool>(syncActividades);
    map['sync_datos_empresa'] = Variable<bool>(syncDatosEmpresa);
    map['sync_banco_preguntas'] = Variable<bool>(syncBancoPreguntas);
    map['sync_informes_texto'] = Variable<bool>(syncInformesTexto);
    map['sync_informes_fotos'] = Variable<bool>(syncInformesFotos);
    map['intervalo_sync_minutos'] = Variable<int>(intervaloSyncMinutos);
    map['sync_solo_wifi'] = Variable<bool>(syncSoloWifi);
    map['ver_informes_equipo'] = Variable<bool>(verInformesEquipo);
    if (!nullToAbsent || ultimaSyncCompleta != null) {
      map['ultima_sync_completa'] = Variable<String>(ultimaSyncCompleta);
    }
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SyncPreferencesCompanion toCompanion(bool nullToAbsent) {
    return SyncPreferencesCompanion(
      id: Value(id),
      deviceId: Value(deviceId),
      syncClientes: Value(syncClientes),
      syncActividades: Value(syncActividades),
      syncDatosEmpresa: Value(syncDatosEmpresa),
      syncBancoPreguntas: Value(syncBancoPreguntas),
      syncInformesTexto: Value(syncInformesTexto),
      syncInformesFotos: Value(syncInformesFotos),
      intervaloSyncMinutos: Value(intervaloSyncMinutos),
      syncSoloWifi: Value(syncSoloWifi),
      verInformesEquipo: Value(verInformesEquipo),
      ultimaSyncCompleta: ultimaSyncCompleta == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimaSyncCompleta),
      updatedAt: Value(updatedAt),
    );
  }

  factory SyncPreference.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncPreference(
      id: serializer.fromJson<int>(json['id']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      syncClientes: serializer.fromJson<bool>(json['syncClientes']),
      syncActividades: serializer.fromJson<bool>(json['syncActividades']),
      syncDatosEmpresa: serializer.fromJson<bool>(json['syncDatosEmpresa']),
      syncBancoPreguntas: serializer.fromJson<bool>(json['syncBancoPreguntas']),
      syncInformesTexto: serializer.fromJson<bool>(json['syncInformesTexto']),
      syncInformesFotos: serializer.fromJson<bool>(json['syncInformesFotos']),
      intervaloSyncMinutos: serializer.fromJson<int>(
        json['intervaloSyncMinutos'],
      ),
      syncSoloWifi: serializer.fromJson<bool>(json['syncSoloWifi']),
      verInformesEquipo: serializer.fromJson<bool>(json['verInformesEquipo']),
      ultimaSyncCompleta: serializer.fromJson<String?>(
        json['ultimaSyncCompleta'],
      ),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'deviceId': serializer.toJson<String>(deviceId),
      'syncClientes': serializer.toJson<bool>(syncClientes),
      'syncActividades': serializer.toJson<bool>(syncActividades),
      'syncDatosEmpresa': serializer.toJson<bool>(syncDatosEmpresa),
      'syncBancoPreguntas': serializer.toJson<bool>(syncBancoPreguntas),
      'syncInformesTexto': serializer.toJson<bool>(syncInformesTexto),
      'syncInformesFotos': serializer.toJson<bool>(syncInformesFotos),
      'intervaloSyncMinutos': serializer.toJson<int>(intervaloSyncMinutos),
      'syncSoloWifi': serializer.toJson<bool>(syncSoloWifi),
      'verInformesEquipo': serializer.toJson<bool>(verInformesEquipo),
      'ultimaSyncCompleta': serializer.toJson<String?>(ultimaSyncCompleta),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SyncPreference copyWith({
    int? id,
    String? deviceId,
    bool? syncClientes,
    bool? syncActividades,
    bool? syncDatosEmpresa,
    bool? syncBancoPreguntas,
    bool? syncInformesTexto,
    bool? syncInformesFotos,
    int? intervaloSyncMinutos,
    bool? syncSoloWifi,
    bool? verInformesEquipo,
    Value<String?> ultimaSyncCompleta = const Value.absent(),
    String? updatedAt,
  }) => SyncPreference(
    id: id ?? this.id,
    deviceId: deviceId ?? this.deviceId,
    syncClientes: syncClientes ?? this.syncClientes,
    syncActividades: syncActividades ?? this.syncActividades,
    syncDatosEmpresa: syncDatosEmpresa ?? this.syncDatosEmpresa,
    syncBancoPreguntas: syncBancoPreguntas ?? this.syncBancoPreguntas,
    syncInformesTexto: syncInformesTexto ?? this.syncInformesTexto,
    syncInformesFotos: syncInformesFotos ?? this.syncInformesFotos,
    intervaloSyncMinutos: intervaloSyncMinutos ?? this.intervaloSyncMinutos,
    syncSoloWifi: syncSoloWifi ?? this.syncSoloWifi,
    verInformesEquipo: verInformesEquipo ?? this.verInformesEquipo,
    ultimaSyncCompleta: ultimaSyncCompleta.present
        ? ultimaSyncCompleta.value
        : this.ultimaSyncCompleta,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SyncPreference copyWithCompanion(SyncPreferencesCompanion data) {
    return SyncPreference(
      id: data.id.present ? data.id.value : this.id,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      syncClientes: data.syncClientes.present
          ? data.syncClientes.value
          : this.syncClientes,
      syncActividades: data.syncActividades.present
          ? data.syncActividades.value
          : this.syncActividades,
      syncDatosEmpresa: data.syncDatosEmpresa.present
          ? data.syncDatosEmpresa.value
          : this.syncDatosEmpresa,
      syncBancoPreguntas: data.syncBancoPreguntas.present
          ? data.syncBancoPreguntas.value
          : this.syncBancoPreguntas,
      syncInformesTexto: data.syncInformesTexto.present
          ? data.syncInformesTexto.value
          : this.syncInformesTexto,
      syncInformesFotos: data.syncInformesFotos.present
          ? data.syncInformesFotos.value
          : this.syncInformesFotos,
      intervaloSyncMinutos: data.intervaloSyncMinutos.present
          ? data.intervaloSyncMinutos.value
          : this.intervaloSyncMinutos,
      syncSoloWifi: data.syncSoloWifi.present
          ? data.syncSoloWifi.value
          : this.syncSoloWifi,
      verInformesEquipo: data.verInformesEquipo.present
          ? data.verInformesEquipo.value
          : this.verInformesEquipo,
      ultimaSyncCompleta: data.ultimaSyncCompleta.present
          ? data.ultimaSyncCompleta.value
          : this.ultimaSyncCompleta,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncPreference(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncClientes: $syncClientes, ')
          ..write('syncActividades: $syncActividades, ')
          ..write('syncDatosEmpresa: $syncDatosEmpresa, ')
          ..write('syncBancoPreguntas: $syncBancoPreguntas, ')
          ..write('syncInformesTexto: $syncInformesTexto, ')
          ..write('syncInformesFotos: $syncInformesFotos, ')
          ..write('intervaloSyncMinutos: $intervaloSyncMinutos, ')
          ..write('syncSoloWifi: $syncSoloWifi, ')
          ..write('verInformesEquipo: $verInformesEquipo, ')
          ..write('ultimaSyncCompleta: $ultimaSyncCompleta, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    deviceId,
    syncClientes,
    syncActividades,
    syncDatosEmpresa,
    syncBancoPreguntas,
    syncInformesTexto,
    syncInformesFotos,
    intervaloSyncMinutos,
    syncSoloWifi,
    verInformesEquipo,
    ultimaSyncCompleta,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncPreference &&
          other.id == this.id &&
          other.deviceId == this.deviceId &&
          other.syncClientes == this.syncClientes &&
          other.syncActividades == this.syncActividades &&
          other.syncDatosEmpresa == this.syncDatosEmpresa &&
          other.syncBancoPreguntas == this.syncBancoPreguntas &&
          other.syncInformesTexto == this.syncInformesTexto &&
          other.syncInformesFotos == this.syncInformesFotos &&
          other.intervaloSyncMinutos == this.intervaloSyncMinutos &&
          other.syncSoloWifi == this.syncSoloWifi &&
          other.verInformesEquipo == this.verInformesEquipo &&
          other.ultimaSyncCompleta == this.ultimaSyncCompleta &&
          other.updatedAt == this.updatedAt);
}

class SyncPreferencesCompanion extends UpdateCompanion<SyncPreference> {
  final Value<int> id;
  final Value<String> deviceId;
  final Value<bool> syncClientes;
  final Value<bool> syncActividades;
  final Value<bool> syncDatosEmpresa;
  final Value<bool> syncBancoPreguntas;
  final Value<bool> syncInformesTexto;
  final Value<bool> syncInformesFotos;
  final Value<int> intervaloSyncMinutos;
  final Value<bool> syncSoloWifi;
  final Value<bool> verInformesEquipo;
  final Value<String?> ultimaSyncCompleta;
  final Value<String> updatedAt;
  const SyncPreferencesCompanion({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.syncClientes = const Value.absent(),
    this.syncActividades = const Value.absent(),
    this.syncDatosEmpresa = const Value.absent(),
    this.syncBancoPreguntas = const Value.absent(),
    this.syncInformesTexto = const Value.absent(),
    this.syncInformesFotos = const Value.absent(),
    this.intervaloSyncMinutos = const Value.absent(),
    this.syncSoloWifi = const Value.absent(),
    this.verInformesEquipo = const Value.absent(),
    this.ultimaSyncCompleta = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SyncPreferencesCompanion.insert({
    this.id = const Value.absent(),
    required String deviceId,
    this.syncClientes = const Value.absent(),
    this.syncActividades = const Value.absent(),
    this.syncDatosEmpresa = const Value.absent(),
    this.syncBancoPreguntas = const Value.absent(),
    this.syncInformesTexto = const Value.absent(),
    this.syncInformesFotos = const Value.absent(),
    this.intervaloSyncMinutos = const Value.absent(),
    this.syncSoloWifi = const Value.absent(),
    this.verInformesEquipo = const Value.absent(),
    this.ultimaSyncCompleta = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : deviceId = Value(deviceId);
  static Insertable<SyncPreference> custom({
    Expression<int>? id,
    Expression<String>? deviceId,
    Expression<bool>? syncClientes,
    Expression<bool>? syncActividades,
    Expression<bool>? syncDatosEmpresa,
    Expression<bool>? syncBancoPreguntas,
    Expression<bool>? syncInformesTexto,
    Expression<bool>? syncInformesFotos,
    Expression<int>? intervaloSyncMinutos,
    Expression<bool>? syncSoloWifi,
    Expression<bool>? verInformesEquipo,
    Expression<String>? ultimaSyncCompleta,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceId != null) 'device_id': deviceId,
      if (syncClientes != null) 'sync_clientes': syncClientes,
      if (syncActividades != null) 'sync_actividades': syncActividades,
      if (syncDatosEmpresa != null) 'sync_datos_empresa': syncDatosEmpresa,
      if (syncBancoPreguntas != null)
        'sync_banco_preguntas': syncBancoPreguntas,
      if (syncInformesTexto != null) 'sync_informes_texto': syncInformesTexto,
      if (syncInformesFotos != null) 'sync_informes_fotos': syncInformesFotos,
      if (intervaloSyncMinutos != null)
        'intervalo_sync_minutos': intervaloSyncMinutos,
      if (syncSoloWifi != null) 'sync_solo_wifi': syncSoloWifi,
      if (verInformesEquipo != null) 'ver_informes_equipo': verInformesEquipo,
      if (ultimaSyncCompleta != null)
        'ultima_sync_completa': ultimaSyncCompleta,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SyncPreferencesCompanion copyWith({
    Value<int>? id,
    Value<String>? deviceId,
    Value<bool>? syncClientes,
    Value<bool>? syncActividades,
    Value<bool>? syncDatosEmpresa,
    Value<bool>? syncBancoPreguntas,
    Value<bool>? syncInformesTexto,
    Value<bool>? syncInformesFotos,
    Value<int>? intervaloSyncMinutos,
    Value<bool>? syncSoloWifi,
    Value<bool>? verInformesEquipo,
    Value<String?>? ultimaSyncCompleta,
    Value<String>? updatedAt,
  }) {
    return SyncPreferencesCompanion(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      syncClientes: syncClientes ?? this.syncClientes,
      syncActividades: syncActividades ?? this.syncActividades,
      syncDatosEmpresa: syncDatosEmpresa ?? this.syncDatosEmpresa,
      syncBancoPreguntas: syncBancoPreguntas ?? this.syncBancoPreguntas,
      syncInformesTexto: syncInformesTexto ?? this.syncInformesTexto,
      syncInformesFotos: syncInformesFotos ?? this.syncInformesFotos,
      intervaloSyncMinutos: intervaloSyncMinutos ?? this.intervaloSyncMinutos,
      syncSoloWifi: syncSoloWifi ?? this.syncSoloWifi,
      verInformesEquipo: verInformesEquipo ?? this.verInformesEquipo,
      ultimaSyncCompleta: ultimaSyncCompleta ?? this.ultimaSyncCompleta,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (syncClientes.present) {
      map['sync_clientes'] = Variable<bool>(syncClientes.value);
    }
    if (syncActividades.present) {
      map['sync_actividades'] = Variable<bool>(syncActividades.value);
    }
    if (syncDatosEmpresa.present) {
      map['sync_datos_empresa'] = Variable<bool>(syncDatosEmpresa.value);
    }
    if (syncBancoPreguntas.present) {
      map['sync_banco_preguntas'] = Variable<bool>(syncBancoPreguntas.value);
    }
    if (syncInformesTexto.present) {
      map['sync_informes_texto'] = Variable<bool>(syncInformesTexto.value);
    }
    if (syncInformesFotos.present) {
      map['sync_informes_fotos'] = Variable<bool>(syncInformesFotos.value);
    }
    if (intervaloSyncMinutos.present) {
      map['intervalo_sync_minutos'] = Variable<int>(intervaloSyncMinutos.value);
    }
    if (syncSoloWifi.present) {
      map['sync_solo_wifi'] = Variable<bool>(syncSoloWifi.value);
    }
    if (verInformesEquipo.present) {
      map['ver_informes_equipo'] = Variable<bool>(verInformesEquipo.value);
    }
    if (ultimaSyncCompleta.present) {
      map['ultima_sync_completa'] = Variable<String>(ultimaSyncCompleta.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('syncClientes: $syncClientes, ')
          ..write('syncActividades: $syncActividades, ')
          ..write('syncDatosEmpresa: $syncDatosEmpresa, ')
          ..write('syncBancoPreguntas: $syncBancoPreguntas, ')
          ..write('syncInformesTexto: $syncInformesTexto, ')
          ..write('syncInformesFotos: $syncInformesFotos, ')
          ..write('intervaloSyncMinutos: $intervaloSyncMinutos, ')
          ..write('syncSoloWifi: $syncSoloWifi, ')
          ..write('verInformesEquipo: $verInformesEquipo, ')
          ..write('ultimaSyncCompleta: $ultimaSyncCompleta, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ColaSincronizacionTable extends ColaSincronizacion
    with TableInfo<$ColaSincronizacionTable, ColaSincronizacionItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ColaSincronizacionTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entidadMeta = const VerificationMeta(
    'entidad',
  );
  @override
  late final GeneratedColumn<String> entidad = GeneratedColumn<String>(
    'entidad',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entidadIdMeta = const VerificationMeta(
    'entidadId',
  );
  @override
  late final GeneratedColumn<String> entidadId = GeneratedColumn<String>(
    'entidad_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operacionMeta = const VerificationMeta(
    'operacion',
  );
  @override
  late final GeneratedColumn<String> operacion = GeneratedColumn<String>(
    'operacion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _direccionSyncMeta = const VerificationMeta(
    'direccionSync',
  );
  @override
  late final GeneratedColumn<String> direccionSync = GeneratedColumn<String>(
    'direccion_sync',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intentosMeta = const VerificationMeta(
    'intentos',
  );
  @override
  late final GeneratedColumn<int> intentos = GeneratedColumn<int>(
    'intentos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxIntentosMeta = const VerificationMeta(
    'maxIntentos',
  );
  @override
  late final GeneratedColumn<int> maxIntentos = GeneratedColumn<int>(
    'max_intentos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _isProcessedMeta = const VerificationMeta(
    'isProcessed',
  );
  @override
  late final GeneratedColumn<bool> isProcessed = GeneratedColumn<bool>(
    'is_processed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_processed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  static const VerificationMeta _lastAttemptAtMeta = const VerificationMeta(
    'lastAttemptAt',
  );
  @override
  late final GeneratedColumn<String> lastAttemptAt = GeneratedColumn<String>(
    'last_attempt_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entidad,
    entidadId,
    operacion,
    payloadJson,
    direccionSync,
    intentos,
    maxIntentos,
    isProcessed,
    createdAt,
    lastAttemptAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cola_sincronizacion';
  @override
  VerificationContext validateIntegrity(
    Insertable<ColaSincronizacionItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('entidad')) {
      context.handle(
        _entidadMeta,
        entidad.isAcceptableOrUnknown(data['entidad']!, _entidadMeta),
      );
    } else if (isInserting) {
      context.missing(_entidadMeta);
    }
    if (data.containsKey('entidad_id')) {
      context.handle(
        _entidadIdMeta,
        entidadId.isAcceptableOrUnknown(data['entidad_id']!, _entidadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entidadIdMeta);
    }
    if (data.containsKey('operacion')) {
      context.handle(
        _operacionMeta,
        operacion.isAcceptableOrUnknown(data['operacion']!, _operacionMeta),
      );
    } else if (isInserting) {
      context.missing(_operacionMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('direccion_sync')) {
      context.handle(
        _direccionSyncMeta,
        direccionSync.isAcceptableOrUnknown(
          data['direccion_sync']!,
          _direccionSyncMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_direccionSyncMeta);
    }
    if (data.containsKey('intentos')) {
      context.handle(
        _intentosMeta,
        intentos.isAcceptableOrUnknown(data['intentos']!, _intentosMeta),
      );
    }
    if (data.containsKey('max_intentos')) {
      context.handle(
        _maxIntentosMeta,
        maxIntentos.isAcceptableOrUnknown(
          data['max_intentos']!,
          _maxIntentosMeta,
        ),
      );
    }
    if (data.containsKey('is_processed')) {
      context.handle(
        _isProcessedMeta,
        isProcessed.isAcceptableOrUnknown(
          data['is_processed']!,
          _isProcessedMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('last_attempt_at')) {
      context.handle(
        _lastAttemptAtMeta,
        lastAttemptAt.isAcceptableOrUnknown(
          data['last_attempt_at']!,
          _lastAttemptAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ColaSincronizacionItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ColaSincronizacionItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      entidad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entidad'],
      )!,
      entidadId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entidad_id'],
      )!,
      operacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operacion'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      direccionSync: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direccion_sync'],
      )!,
      intentos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intentos'],
      )!,
      maxIntentos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_intentos'],
      )!,
      isProcessed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_processed'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      lastAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_attempt_at'],
      ),
    );
  }

  @override
  $ColaSincronizacionTable createAlias(String alias) {
    return $ColaSincronizacionTable(attachedDatabase, alias);
  }
}

class ColaSincronizacionItem extends DataClass
    implements Insertable<ColaSincronizacionItem> {
  final int id;
  final String entidad;
  final String entidadId;
  final String operacion;
  final String payloadJson;
  final String direccionSync;
  final int intentos;
  final int maxIntentos;
  final bool isProcessed;
  final String createdAt;
  final String? lastAttemptAt;
  const ColaSincronizacionItem({
    required this.id,
    required this.entidad,
    required this.entidadId,
    required this.operacion,
    required this.payloadJson,
    required this.direccionSync,
    required this.intentos,
    required this.maxIntentos,
    required this.isProcessed,
    required this.createdAt,
    this.lastAttemptAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['entidad'] = Variable<String>(entidad);
    map['entidad_id'] = Variable<String>(entidadId);
    map['operacion'] = Variable<String>(operacion);
    map['payload_json'] = Variable<String>(payloadJson);
    map['direccion_sync'] = Variable<String>(direccionSync);
    map['intentos'] = Variable<int>(intentos);
    map['max_intentos'] = Variable<int>(maxIntentos);
    map['is_processed'] = Variable<bool>(isProcessed);
    map['created_at'] = Variable<String>(createdAt);
    if (!nullToAbsent || lastAttemptAt != null) {
      map['last_attempt_at'] = Variable<String>(lastAttemptAt);
    }
    return map;
  }

  ColaSincronizacionCompanion toCompanion(bool nullToAbsent) {
    return ColaSincronizacionCompanion(
      id: Value(id),
      entidad: Value(entidad),
      entidadId: Value(entidadId),
      operacion: Value(operacion),
      payloadJson: Value(payloadJson),
      direccionSync: Value(direccionSync),
      intentos: Value(intentos),
      maxIntentos: Value(maxIntentos),
      isProcessed: Value(isProcessed),
      createdAt: Value(createdAt),
      lastAttemptAt: lastAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAttemptAt),
    );
  }

  factory ColaSincronizacionItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ColaSincronizacionItem(
      id: serializer.fromJson<int>(json['id']),
      entidad: serializer.fromJson<String>(json['entidad']),
      entidadId: serializer.fromJson<String>(json['entidadId']),
      operacion: serializer.fromJson<String>(json['operacion']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      direccionSync: serializer.fromJson<String>(json['direccionSync']),
      intentos: serializer.fromJson<int>(json['intentos']),
      maxIntentos: serializer.fromJson<int>(json['maxIntentos']),
      isProcessed: serializer.fromJson<bool>(json['isProcessed']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      lastAttemptAt: serializer.fromJson<String?>(json['lastAttemptAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'entidad': serializer.toJson<String>(entidad),
      'entidadId': serializer.toJson<String>(entidadId),
      'operacion': serializer.toJson<String>(operacion),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'direccionSync': serializer.toJson<String>(direccionSync),
      'intentos': serializer.toJson<int>(intentos),
      'maxIntentos': serializer.toJson<int>(maxIntentos),
      'isProcessed': serializer.toJson<bool>(isProcessed),
      'createdAt': serializer.toJson<String>(createdAt),
      'lastAttemptAt': serializer.toJson<String?>(lastAttemptAt),
    };
  }

  ColaSincronizacionItem copyWith({
    int? id,
    String? entidad,
    String? entidadId,
    String? operacion,
    String? payloadJson,
    String? direccionSync,
    int? intentos,
    int? maxIntentos,
    bool? isProcessed,
    String? createdAt,
    Value<String?> lastAttemptAt = const Value.absent(),
  }) => ColaSincronizacionItem(
    id: id ?? this.id,
    entidad: entidad ?? this.entidad,
    entidadId: entidadId ?? this.entidadId,
    operacion: operacion ?? this.operacion,
    payloadJson: payloadJson ?? this.payloadJson,
    direccionSync: direccionSync ?? this.direccionSync,
    intentos: intentos ?? this.intentos,
    maxIntentos: maxIntentos ?? this.maxIntentos,
    isProcessed: isProcessed ?? this.isProcessed,
    createdAt: createdAt ?? this.createdAt,
    lastAttemptAt: lastAttemptAt.present
        ? lastAttemptAt.value
        : this.lastAttemptAt,
  );
  ColaSincronizacionItem copyWithCompanion(ColaSincronizacionCompanion data) {
    return ColaSincronizacionItem(
      id: data.id.present ? data.id.value : this.id,
      entidad: data.entidad.present ? data.entidad.value : this.entidad,
      entidadId: data.entidadId.present ? data.entidadId.value : this.entidadId,
      operacion: data.operacion.present ? data.operacion.value : this.operacion,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      direccionSync: data.direccionSync.present
          ? data.direccionSync.value
          : this.direccionSync,
      intentos: data.intentos.present ? data.intentos.value : this.intentos,
      maxIntentos: data.maxIntentos.present
          ? data.maxIntentos.value
          : this.maxIntentos,
      isProcessed: data.isProcessed.present
          ? data.isProcessed.value
          : this.isProcessed,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastAttemptAt: data.lastAttemptAt.present
          ? data.lastAttemptAt.value
          : this.lastAttemptAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ColaSincronizacionItem(')
          ..write('id: $id, ')
          ..write('entidad: $entidad, ')
          ..write('entidadId: $entidadId, ')
          ..write('operacion: $operacion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('direccionSync: $direccionSync, ')
          ..write('intentos: $intentos, ')
          ..write('maxIntentos: $maxIntentos, ')
          ..write('isProcessed: $isProcessed, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastAttemptAt: $lastAttemptAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entidad,
    entidadId,
    operacion,
    payloadJson,
    direccionSync,
    intentos,
    maxIntentos,
    isProcessed,
    createdAt,
    lastAttemptAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ColaSincronizacionItem &&
          other.id == this.id &&
          other.entidad == this.entidad &&
          other.entidadId == this.entidadId &&
          other.operacion == this.operacion &&
          other.payloadJson == this.payloadJson &&
          other.direccionSync == this.direccionSync &&
          other.intentos == this.intentos &&
          other.maxIntentos == this.maxIntentos &&
          other.isProcessed == this.isProcessed &&
          other.createdAt == this.createdAt &&
          other.lastAttemptAt == this.lastAttemptAt);
}

class ColaSincronizacionCompanion
    extends UpdateCompanion<ColaSincronizacionItem> {
  final Value<int> id;
  final Value<String> entidad;
  final Value<String> entidadId;
  final Value<String> operacion;
  final Value<String> payloadJson;
  final Value<String> direccionSync;
  final Value<int> intentos;
  final Value<int> maxIntentos;
  final Value<bool> isProcessed;
  final Value<String> createdAt;
  final Value<String?> lastAttemptAt;
  const ColaSincronizacionCompanion({
    this.id = const Value.absent(),
    this.entidad = const Value.absent(),
    this.entidadId = const Value.absent(),
    this.operacion = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.direccionSync = const Value.absent(),
    this.intentos = const Value.absent(),
    this.maxIntentos = const Value.absent(),
    this.isProcessed = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
  });
  ColaSincronizacionCompanion.insert({
    this.id = const Value.absent(),
    required String entidad,
    required String entidadId,
    required String operacion,
    required String payloadJson,
    required String direccionSync,
    this.intentos = const Value.absent(),
    this.maxIntentos = const Value.absent(),
    this.isProcessed = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
  }) : entidad = Value(entidad),
       entidadId = Value(entidadId),
       operacion = Value(operacion),
       payloadJson = Value(payloadJson),
       direccionSync = Value(direccionSync);
  static Insertable<ColaSincronizacionItem> custom({
    Expression<int>? id,
    Expression<String>? entidad,
    Expression<String>? entidadId,
    Expression<String>? operacion,
    Expression<String>? payloadJson,
    Expression<String>? direccionSync,
    Expression<int>? intentos,
    Expression<int>? maxIntentos,
    Expression<bool>? isProcessed,
    Expression<String>? createdAt,
    Expression<String>? lastAttemptAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entidad != null) 'entidad': entidad,
      if (entidadId != null) 'entidad_id': entidadId,
      if (operacion != null) 'operacion': operacion,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (direccionSync != null) 'direccion_sync': direccionSync,
      if (intentos != null) 'intentos': intentos,
      if (maxIntentos != null) 'max_intentos': maxIntentos,
      if (isProcessed != null) 'is_processed': isProcessed,
      if (createdAt != null) 'created_at': createdAt,
      if (lastAttemptAt != null) 'last_attempt_at': lastAttemptAt,
    });
  }

  ColaSincronizacionCompanion copyWith({
    Value<int>? id,
    Value<String>? entidad,
    Value<String>? entidadId,
    Value<String>? operacion,
    Value<String>? payloadJson,
    Value<String>? direccionSync,
    Value<int>? intentos,
    Value<int>? maxIntentos,
    Value<bool>? isProcessed,
    Value<String>? createdAt,
    Value<String?>? lastAttemptAt,
  }) {
    return ColaSincronizacionCompanion(
      id: id ?? this.id,
      entidad: entidad ?? this.entidad,
      entidadId: entidadId ?? this.entidadId,
      operacion: operacion ?? this.operacion,
      payloadJson: payloadJson ?? this.payloadJson,
      direccionSync: direccionSync ?? this.direccionSync,
      intentos: intentos ?? this.intentos,
      maxIntentos: maxIntentos ?? this.maxIntentos,
      isProcessed: isProcessed ?? this.isProcessed,
      createdAt: createdAt ?? this.createdAt,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (entidad.present) {
      map['entidad'] = Variable<String>(entidad.value);
    }
    if (entidadId.present) {
      map['entidad_id'] = Variable<String>(entidadId.value);
    }
    if (operacion.present) {
      map['operacion'] = Variable<String>(operacion.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (direccionSync.present) {
      map['direccion_sync'] = Variable<String>(direccionSync.value);
    }
    if (intentos.present) {
      map['intentos'] = Variable<int>(intentos.value);
    }
    if (maxIntentos.present) {
      map['max_intentos'] = Variable<int>(maxIntentos.value);
    }
    if (isProcessed.present) {
      map['is_processed'] = Variable<bool>(isProcessed.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (lastAttemptAt.present) {
      map['last_attempt_at'] = Variable<String>(lastAttemptAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ColaSincronizacionCompanion(')
          ..write('id: $id, ')
          ..write('entidad: $entidad, ')
          ..write('entidadId: $entidadId, ')
          ..write('operacion: $operacion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('direccionSync: $direccionSync, ')
          ..write('intentos: $intentos, ')
          ..write('maxIntentos: $maxIntentos, ')
          ..write('isProcessed: $isProcessed, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastAttemptAt: $lastAttemptAt')
          ..write(')'))
        .toString();
  }
}

class $InformesEquipoCacheTable extends InformesEquipoCache
    with TableInfo<$InformesEquipoCacheTable, InformeEquipoCache> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InformesEquipoCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idGlobalInformeMeta = const VerificationMeta(
    'idGlobalInforme',
  );
  @override
  late final GeneratedColumn<String> idGlobalInforme = GeneratedColumn<String>(
    'id_global_informe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _codigoInformeMeta = const VerificationMeta(
    'codigoInforme',
  );
  @override
  late final GeneratedColumn<String> codigoInforme = GeneratedColumn<String>(
    'codigo_informe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tecnicoIdGlobalMeta = const VerificationMeta(
    'tecnicoIdGlobal',
  );
  @override
  late final GeneratedColumn<String> tecnicoIdGlobal = GeneratedColumn<String>(
    'tecnico_id_global',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tecnicoNombreMeta = const VerificationMeta(
    'tecnicoNombre',
  );
  @override
  late final GeneratedColumn<String> tecnicoNombre = GeneratedColumn<String>(
    'tecnico_nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clienteNombreMeta = const VerificationMeta(
    'clienteNombre',
  );
  @override
  late final GeneratedColumn<String> clienteNombre = GeneratedColumn<String>(
    'cliente_nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clienteRucMeta = const VerificationMeta(
    'clienteRuc',
  );
  @override
  late final GeneratedColumn<String> clienteRuc = GeneratedColumn<String>(
    'cliente_ruc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sucursalDireccionMeta = const VerificationMeta(
    'sucursalDireccion',
  );
  @override
  late final GeneratedColumn<String> sucursalDireccion =
      GeneratedColumn<String>(
        'sucursal_direccion',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fechaVisitaMeta = const VerificationMeta(
    'fechaVisita',
  );
  @override
  late final GeneratedColumn<String> fechaVisita = GeneratedColumn<String>(
    'fecha_visita',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaInformeMeta = const VerificationMeta(
    'fechaInforme',
  );
  @override
  late final GeneratedColumn<String> fechaInforme = GeneratedColumn<String>(
    'fecha_informe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoInformeMeta = const VerificationMeta(
    'tipoInforme',
  );
  @override
  late final GeneratedColumn<String> tipoInforme = GeneratedColumn<String>(
    'tipo_informe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _datosEspecificosJsonMeta =
      const VerificationMeta('datosEspecificosJson');
  @override
  late final GeneratedColumn<String> datosEspecificosJson =
      GeneratedColumn<String>(
        'datos_especificos_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('{}'),
      );
  static const VerificationMeta _actividadesJsonMeta = const VerificationMeta(
    'actividadesJson',
  );
  @override
  late final GeneratedColumn<String> actividadesJson = GeneratedColumn<String>(
    'actividades_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _respuestasPreguntasJsonMeta =
      const VerificationMeta('respuestasPreguntasJson');
  @override
  late final GeneratedColumn<String> respuestasPreguntasJson =
      GeneratedColumn<String>(
        'respuestas_preguntas_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _pdfRutaLocalMeta = const VerificationMeta(
    'pdfRutaLocal',
  );
  @override
  late final GeneratedColumn<String> pdfRutaLocal = GeneratedColumn<String>(
    'pdf_ruta_local',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isLeidoMeta = const VerificationMeta(
    'isLeido',
  );
  @override
  late final GeneratedColumn<bool> isLeido = GeneratedColumn<bool>(
    'is_leido',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_leido" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _downloadedAtMeta = const VerificationMeta(
    'downloadedAt',
  );
  @override
  late final GeneratedColumn<String> downloadedAt = GeneratedColumn<String>(
    'downloaded_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toIso8601String(),
  );
  static const VerificationMeta _createdAtTursoMeta = const VerificationMeta(
    'createdAtTurso',
  );
  @override
  late final GeneratedColumn<String> createdAtTurso = GeneratedColumn<String>(
    'created_at_turso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    idGlobalInforme,
    codigoInforme,
    tecnicoIdGlobal,
    tecnicoNombre,
    clienteNombre,
    clienteRuc,
    sucursalDireccion,
    fechaVisita,
    fechaInforme,
    tipoInforme,
    datosEspecificosJson,
    actividadesJson,
    respuestasPreguntasJson,
    pdfRutaLocal,
    isLeido,
    downloadedAt,
    createdAtTurso,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'informes_equipo_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<InformeEquipoCache> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('id_global_informe')) {
      context.handle(
        _idGlobalInformeMeta,
        idGlobalInforme.isAcceptableOrUnknown(
          data['id_global_informe']!,
          _idGlobalInformeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idGlobalInformeMeta);
    }
    if (data.containsKey('codigo_informe')) {
      context.handle(
        _codigoInformeMeta,
        codigoInforme.isAcceptableOrUnknown(
          data['codigo_informe']!,
          _codigoInformeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_codigoInformeMeta);
    }
    if (data.containsKey('tecnico_id_global')) {
      context.handle(
        _tecnicoIdGlobalMeta,
        tecnicoIdGlobal.isAcceptableOrUnknown(
          data['tecnico_id_global']!,
          _tecnicoIdGlobalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tecnicoIdGlobalMeta);
    }
    if (data.containsKey('tecnico_nombre')) {
      context.handle(
        _tecnicoNombreMeta,
        tecnicoNombre.isAcceptableOrUnknown(
          data['tecnico_nombre']!,
          _tecnicoNombreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tecnicoNombreMeta);
    }
    if (data.containsKey('cliente_nombre')) {
      context.handle(
        _clienteNombreMeta,
        clienteNombre.isAcceptableOrUnknown(
          data['cliente_nombre']!,
          _clienteNombreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clienteNombreMeta);
    }
    if (data.containsKey('cliente_ruc')) {
      context.handle(
        _clienteRucMeta,
        clienteRuc.isAcceptableOrUnknown(data['cliente_ruc']!, _clienteRucMeta),
      );
    } else if (isInserting) {
      context.missing(_clienteRucMeta);
    }
    if (data.containsKey('sucursal_direccion')) {
      context.handle(
        _sucursalDireccionMeta,
        sucursalDireccion.isAcceptableOrUnknown(
          data['sucursal_direccion']!,
          _sucursalDireccionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sucursalDireccionMeta);
    }
    if (data.containsKey('fecha_visita')) {
      context.handle(
        _fechaVisitaMeta,
        fechaVisita.isAcceptableOrUnknown(
          data['fecha_visita']!,
          _fechaVisitaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaVisitaMeta);
    }
    if (data.containsKey('fecha_informe')) {
      context.handle(
        _fechaInformeMeta,
        fechaInforme.isAcceptableOrUnknown(
          data['fecha_informe']!,
          _fechaInformeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaInformeMeta);
    }
    if (data.containsKey('tipo_informe')) {
      context.handle(
        _tipoInformeMeta,
        tipoInforme.isAcceptableOrUnknown(
          data['tipo_informe']!,
          _tipoInformeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoInformeMeta);
    }
    if (data.containsKey('datos_especificos_json')) {
      context.handle(
        _datosEspecificosJsonMeta,
        datosEspecificosJson.isAcceptableOrUnknown(
          data['datos_especificos_json']!,
          _datosEspecificosJsonMeta,
        ),
      );
    }
    if (data.containsKey('actividades_json')) {
      context.handle(
        _actividadesJsonMeta,
        actividadesJson.isAcceptableOrUnknown(
          data['actividades_json']!,
          _actividadesJsonMeta,
        ),
      );
    }
    if (data.containsKey('respuestas_preguntas_json')) {
      context.handle(
        _respuestasPreguntasJsonMeta,
        respuestasPreguntasJson.isAcceptableOrUnknown(
          data['respuestas_preguntas_json']!,
          _respuestasPreguntasJsonMeta,
        ),
      );
    }
    if (data.containsKey('pdf_ruta_local')) {
      context.handle(
        _pdfRutaLocalMeta,
        pdfRutaLocal.isAcceptableOrUnknown(
          data['pdf_ruta_local']!,
          _pdfRutaLocalMeta,
        ),
      );
    }
    if (data.containsKey('is_leido')) {
      context.handle(
        _isLeidoMeta,
        isLeido.isAcceptableOrUnknown(data['is_leido']!, _isLeidoMeta),
      );
    }
    if (data.containsKey('downloaded_at')) {
      context.handle(
        _downloadedAtMeta,
        downloadedAt.isAcceptableOrUnknown(
          data['downloaded_at']!,
          _downloadedAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at_turso')) {
      context.handle(
        _createdAtTursoMeta,
        createdAtTurso.isAcceptableOrUnknown(
          data['created_at_turso']!,
          _createdAtTursoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtTursoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InformeEquipoCache map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InformeEquipoCache(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      idGlobalInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_global_informe'],
      )!,
      codigoInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo_informe'],
      )!,
      tecnicoIdGlobal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tecnico_id_global'],
      )!,
      tecnicoNombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tecnico_nombre'],
      )!,
      clienteNombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cliente_nombre'],
      )!,
      clienteRuc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cliente_ruc'],
      )!,
      sucursalDireccion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sucursal_direccion'],
      )!,
      fechaVisita: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_visita'],
      )!,
      fechaInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha_informe'],
      )!,
      tipoInforme: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_informe'],
      )!,
      datosEspecificosJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}datos_especificos_json'],
      )!,
      actividadesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actividades_json'],
      )!,
      respuestasPreguntasJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}respuestas_preguntas_json'],
      ),
      pdfRutaLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pdf_ruta_local'],
      ),
      isLeido: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_leido'],
      )!,
      downloadedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}downloaded_at'],
      )!,
      createdAtTurso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at_turso'],
      )!,
    );
  }

  @override
  $InformesEquipoCacheTable createAlias(String alias) {
    return $InformesEquipoCacheTable(attachedDatabase, alias);
  }
}

class InformeEquipoCache extends DataClass
    implements Insertable<InformeEquipoCache> {
  final int id;
  final String idGlobalInforme;
  final String codigoInforme;
  final String tecnicoIdGlobal;
  final String tecnicoNombre;
  final String clienteNombre;
  final String clienteRuc;
  final String sucursalDireccion;
  final String fechaVisita;
  final String fechaInforme;
  final String tipoInforme;
  final String datosEspecificosJson;
  final String actividadesJson;
  final String? respuestasPreguntasJson;
  final String? pdfRutaLocal;
  final bool isLeido;
  final String downloadedAt;
  final String createdAtTurso;
  const InformeEquipoCache({
    required this.id,
    required this.idGlobalInforme,
    required this.codigoInforme,
    required this.tecnicoIdGlobal,
    required this.tecnicoNombre,
    required this.clienteNombre,
    required this.clienteRuc,
    required this.sucursalDireccion,
    required this.fechaVisita,
    required this.fechaInforme,
    required this.tipoInforme,
    required this.datosEspecificosJson,
    required this.actividadesJson,
    this.respuestasPreguntasJson,
    this.pdfRutaLocal,
    required this.isLeido,
    required this.downloadedAt,
    required this.createdAtTurso,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['id_global_informe'] = Variable<String>(idGlobalInforme);
    map['codigo_informe'] = Variable<String>(codigoInforme);
    map['tecnico_id_global'] = Variable<String>(tecnicoIdGlobal);
    map['tecnico_nombre'] = Variable<String>(tecnicoNombre);
    map['cliente_nombre'] = Variable<String>(clienteNombre);
    map['cliente_ruc'] = Variable<String>(clienteRuc);
    map['sucursal_direccion'] = Variable<String>(sucursalDireccion);
    map['fecha_visita'] = Variable<String>(fechaVisita);
    map['fecha_informe'] = Variable<String>(fechaInforme);
    map['tipo_informe'] = Variable<String>(tipoInforme);
    map['datos_especificos_json'] = Variable<String>(datosEspecificosJson);
    map['actividades_json'] = Variable<String>(actividadesJson);
    if (!nullToAbsent || respuestasPreguntasJson != null) {
      map['respuestas_preguntas_json'] = Variable<String>(
        respuestasPreguntasJson,
      );
    }
    if (!nullToAbsent || pdfRutaLocal != null) {
      map['pdf_ruta_local'] = Variable<String>(pdfRutaLocal);
    }
    map['is_leido'] = Variable<bool>(isLeido);
    map['downloaded_at'] = Variable<String>(downloadedAt);
    map['created_at_turso'] = Variable<String>(createdAtTurso);
    return map;
  }

  InformesEquipoCacheCompanion toCompanion(bool nullToAbsent) {
    return InformesEquipoCacheCompanion(
      id: Value(id),
      idGlobalInforme: Value(idGlobalInforme),
      codigoInforme: Value(codigoInforme),
      tecnicoIdGlobal: Value(tecnicoIdGlobal),
      tecnicoNombre: Value(tecnicoNombre),
      clienteNombre: Value(clienteNombre),
      clienteRuc: Value(clienteRuc),
      sucursalDireccion: Value(sucursalDireccion),
      fechaVisita: Value(fechaVisita),
      fechaInforme: Value(fechaInforme),
      tipoInforme: Value(tipoInforme),
      datosEspecificosJson: Value(datosEspecificosJson),
      actividadesJson: Value(actividadesJson),
      respuestasPreguntasJson: respuestasPreguntasJson == null && nullToAbsent
          ? const Value.absent()
          : Value(respuestasPreguntasJson),
      pdfRutaLocal: pdfRutaLocal == null && nullToAbsent
          ? const Value.absent()
          : Value(pdfRutaLocal),
      isLeido: Value(isLeido),
      downloadedAt: Value(downloadedAt),
      createdAtTurso: Value(createdAtTurso),
    );
  }

  factory InformeEquipoCache.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InformeEquipoCache(
      id: serializer.fromJson<int>(json['id']),
      idGlobalInforme: serializer.fromJson<String>(json['idGlobalInforme']),
      codigoInforme: serializer.fromJson<String>(json['codigoInforme']),
      tecnicoIdGlobal: serializer.fromJson<String>(json['tecnicoIdGlobal']),
      tecnicoNombre: serializer.fromJson<String>(json['tecnicoNombre']),
      clienteNombre: serializer.fromJson<String>(json['clienteNombre']),
      clienteRuc: serializer.fromJson<String>(json['clienteRuc']),
      sucursalDireccion: serializer.fromJson<String>(json['sucursalDireccion']),
      fechaVisita: serializer.fromJson<String>(json['fechaVisita']),
      fechaInforme: serializer.fromJson<String>(json['fechaInforme']),
      tipoInforme: serializer.fromJson<String>(json['tipoInforme']),
      datosEspecificosJson: serializer.fromJson<String>(
        json['datosEspecificosJson'],
      ),
      actividadesJson: serializer.fromJson<String>(json['actividadesJson']),
      respuestasPreguntasJson: serializer.fromJson<String?>(
        json['respuestasPreguntasJson'],
      ),
      pdfRutaLocal: serializer.fromJson<String?>(json['pdfRutaLocal']),
      isLeido: serializer.fromJson<bool>(json['isLeido']),
      downloadedAt: serializer.fromJson<String>(json['downloadedAt']),
      createdAtTurso: serializer.fromJson<String>(json['createdAtTurso']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'idGlobalInforme': serializer.toJson<String>(idGlobalInforme),
      'codigoInforme': serializer.toJson<String>(codigoInforme),
      'tecnicoIdGlobal': serializer.toJson<String>(tecnicoIdGlobal),
      'tecnicoNombre': serializer.toJson<String>(tecnicoNombre),
      'clienteNombre': serializer.toJson<String>(clienteNombre),
      'clienteRuc': serializer.toJson<String>(clienteRuc),
      'sucursalDireccion': serializer.toJson<String>(sucursalDireccion),
      'fechaVisita': serializer.toJson<String>(fechaVisita),
      'fechaInforme': serializer.toJson<String>(fechaInforme),
      'tipoInforme': serializer.toJson<String>(tipoInforme),
      'datosEspecificosJson': serializer.toJson<String>(datosEspecificosJson),
      'actividadesJson': serializer.toJson<String>(actividadesJson),
      'respuestasPreguntasJson': serializer.toJson<String?>(
        respuestasPreguntasJson,
      ),
      'pdfRutaLocal': serializer.toJson<String?>(pdfRutaLocal),
      'isLeido': serializer.toJson<bool>(isLeido),
      'downloadedAt': serializer.toJson<String>(downloadedAt),
      'createdAtTurso': serializer.toJson<String>(createdAtTurso),
    };
  }

  InformeEquipoCache copyWith({
    int? id,
    String? idGlobalInforme,
    String? codigoInforme,
    String? tecnicoIdGlobal,
    String? tecnicoNombre,
    String? clienteNombre,
    String? clienteRuc,
    String? sucursalDireccion,
    String? fechaVisita,
    String? fechaInforme,
    String? tipoInforme,
    String? datosEspecificosJson,
    String? actividadesJson,
    Value<String?> respuestasPreguntasJson = const Value.absent(),
    Value<String?> pdfRutaLocal = const Value.absent(),
    bool? isLeido,
    String? downloadedAt,
    String? createdAtTurso,
  }) => InformeEquipoCache(
    id: id ?? this.id,
    idGlobalInforme: idGlobalInforme ?? this.idGlobalInforme,
    codigoInforme: codigoInforme ?? this.codigoInforme,
    tecnicoIdGlobal: tecnicoIdGlobal ?? this.tecnicoIdGlobal,
    tecnicoNombre: tecnicoNombre ?? this.tecnicoNombre,
    clienteNombre: clienteNombre ?? this.clienteNombre,
    clienteRuc: clienteRuc ?? this.clienteRuc,
    sucursalDireccion: sucursalDireccion ?? this.sucursalDireccion,
    fechaVisita: fechaVisita ?? this.fechaVisita,
    fechaInforme: fechaInforme ?? this.fechaInforme,
    tipoInforme: tipoInforme ?? this.tipoInforme,
    datosEspecificosJson: datosEspecificosJson ?? this.datosEspecificosJson,
    actividadesJson: actividadesJson ?? this.actividadesJson,
    respuestasPreguntasJson: respuestasPreguntasJson.present
        ? respuestasPreguntasJson.value
        : this.respuestasPreguntasJson,
    pdfRutaLocal: pdfRutaLocal.present ? pdfRutaLocal.value : this.pdfRutaLocal,
    isLeido: isLeido ?? this.isLeido,
    downloadedAt: downloadedAt ?? this.downloadedAt,
    createdAtTurso: createdAtTurso ?? this.createdAtTurso,
  );
  InformeEquipoCache copyWithCompanion(InformesEquipoCacheCompanion data) {
    return InformeEquipoCache(
      id: data.id.present ? data.id.value : this.id,
      idGlobalInforme: data.idGlobalInforme.present
          ? data.idGlobalInforme.value
          : this.idGlobalInforme,
      codigoInforme: data.codigoInforme.present
          ? data.codigoInforme.value
          : this.codigoInforme,
      tecnicoIdGlobal: data.tecnicoIdGlobal.present
          ? data.tecnicoIdGlobal.value
          : this.tecnicoIdGlobal,
      tecnicoNombre: data.tecnicoNombre.present
          ? data.tecnicoNombre.value
          : this.tecnicoNombre,
      clienteNombre: data.clienteNombre.present
          ? data.clienteNombre.value
          : this.clienteNombre,
      clienteRuc: data.clienteRuc.present
          ? data.clienteRuc.value
          : this.clienteRuc,
      sucursalDireccion: data.sucursalDireccion.present
          ? data.sucursalDireccion.value
          : this.sucursalDireccion,
      fechaVisita: data.fechaVisita.present
          ? data.fechaVisita.value
          : this.fechaVisita,
      fechaInforme: data.fechaInforme.present
          ? data.fechaInforme.value
          : this.fechaInforme,
      tipoInforme: data.tipoInforme.present
          ? data.tipoInforme.value
          : this.tipoInforme,
      datosEspecificosJson: data.datosEspecificosJson.present
          ? data.datosEspecificosJson.value
          : this.datosEspecificosJson,
      actividadesJson: data.actividadesJson.present
          ? data.actividadesJson.value
          : this.actividadesJson,
      respuestasPreguntasJson: data.respuestasPreguntasJson.present
          ? data.respuestasPreguntasJson.value
          : this.respuestasPreguntasJson,
      pdfRutaLocal: data.pdfRutaLocal.present
          ? data.pdfRutaLocal.value
          : this.pdfRutaLocal,
      isLeido: data.isLeido.present ? data.isLeido.value : this.isLeido,
      downloadedAt: data.downloadedAt.present
          ? data.downloadedAt.value
          : this.downloadedAt,
      createdAtTurso: data.createdAtTurso.present
          ? data.createdAtTurso.value
          : this.createdAtTurso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InformeEquipoCache(')
          ..write('id: $id, ')
          ..write('idGlobalInforme: $idGlobalInforme, ')
          ..write('codigoInforme: $codigoInforme, ')
          ..write('tecnicoIdGlobal: $tecnicoIdGlobal, ')
          ..write('tecnicoNombre: $tecnicoNombre, ')
          ..write('clienteNombre: $clienteNombre, ')
          ..write('clienteRuc: $clienteRuc, ')
          ..write('sucursalDireccion: $sucursalDireccion, ')
          ..write('fechaVisita: $fechaVisita, ')
          ..write('fechaInforme: $fechaInforme, ')
          ..write('tipoInforme: $tipoInforme, ')
          ..write('datosEspecificosJson: $datosEspecificosJson, ')
          ..write('actividadesJson: $actividadesJson, ')
          ..write('respuestasPreguntasJson: $respuestasPreguntasJson, ')
          ..write('pdfRutaLocal: $pdfRutaLocal, ')
          ..write('isLeido: $isLeido, ')
          ..write('downloadedAt: $downloadedAt, ')
          ..write('createdAtTurso: $createdAtTurso')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    idGlobalInforme,
    codigoInforme,
    tecnicoIdGlobal,
    tecnicoNombre,
    clienteNombre,
    clienteRuc,
    sucursalDireccion,
    fechaVisita,
    fechaInforme,
    tipoInforme,
    datosEspecificosJson,
    actividadesJson,
    respuestasPreguntasJson,
    pdfRutaLocal,
    isLeido,
    downloadedAt,
    createdAtTurso,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InformeEquipoCache &&
          other.id == this.id &&
          other.idGlobalInforme == this.idGlobalInforme &&
          other.codigoInforme == this.codigoInforme &&
          other.tecnicoIdGlobal == this.tecnicoIdGlobal &&
          other.tecnicoNombre == this.tecnicoNombre &&
          other.clienteNombre == this.clienteNombre &&
          other.clienteRuc == this.clienteRuc &&
          other.sucursalDireccion == this.sucursalDireccion &&
          other.fechaVisita == this.fechaVisita &&
          other.fechaInforme == this.fechaInforme &&
          other.tipoInforme == this.tipoInforme &&
          other.datosEspecificosJson == this.datosEspecificosJson &&
          other.actividadesJson == this.actividadesJson &&
          other.respuestasPreguntasJson == this.respuestasPreguntasJson &&
          other.pdfRutaLocal == this.pdfRutaLocal &&
          other.isLeido == this.isLeido &&
          other.downloadedAt == this.downloadedAt &&
          other.createdAtTurso == this.createdAtTurso);
}

class InformesEquipoCacheCompanion extends UpdateCompanion<InformeEquipoCache> {
  final Value<int> id;
  final Value<String> idGlobalInforme;
  final Value<String> codigoInforme;
  final Value<String> tecnicoIdGlobal;
  final Value<String> tecnicoNombre;
  final Value<String> clienteNombre;
  final Value<String> clienteRuc;
  final Value<String> sucursalDireccion;
  final Value<String> fechaVisita;
  final Value<String> fechaInforme;
  final Value<String> tipoInforme;
  final Value<String> datosEspecificosJson;
  final Value<String> actividadesJson;
  final Value<String?> respuestasPreguntasJson;
  final Value<String?> pdfRutaLocal;
  final Value<bool> isLeido;
  final Value<String> downloadedAt;
  final Value<String> createdAtTurso;
  const InformesEquipoCacheCompanion({
    this.id = const Value.absent(),
    this.idGlobalInforme = const Value.absent(),
    this.codigoInforme = const Value.absent(),
    this.tecnicoIdGlobal = const Value.absent(),
    this.tecnicoNombre = const Value.absent(),
    this.clienteNombre = const Value.absent(),
    this.clienteRuc = const Value.absent(),
    this.sucursalDireccion = const Value.absent(),
    this.fechaVisita = const Value.absent(),
    this.fechaInforme = const Value.absent(),
    this.tipoInforme = const Value.absent(),
    this.datosEspecificosJson = const Value.absent(),
    this.actividadesJson = const Value.absent(),
    this.respuestasPreguntasJson = const Value.absent(),
    this.pdfRutaLocal = const Value.absent(),
    this.isLeido = const Value.absent(),
    this.downloadedAt = const Value.absent(),
    this.createdAtTurso = const Value.absent(),
  });
  InformesEquipoCacheCompanion.insert({
    this.id = const Value.absent(),
    required String idGlobalInforme,
    required String codigoInforme,
    required String tecnicoIdGlobal,
    required String tecnicoNombre,
    required String clienteNombre,
    required String clienteRuc,
    required String sucursalDireccion,
    required String fechaVisita,
    required String fechaInforme,
    required String tipoInforme,
    this.datosEspecificosJson = const Value.absent(),
    this.actividadesJson = const Value.absent(),
    this.respuestasPreguntasJson = const Value.absent(),
    this.pdfRutaLocal = const Value.absent(),
    this.isLeido = const Value.absent(),
    this.downloadedAt = const Value.absent(),
    required String createdAtTurso,
  }) : idGlobalInforme = Value(idGlobalInforme),
       codigoInforme = Value(codigoInforme),
       tecnicoIdGlobal = Value(tecnicoIdGlobal),
       tecnicoNombre = Value(tecnicoNombre),
       clienteNombre = Value(clienteNombre),
       clienteRuc = Value(clienteRuc),
       sucursalDireccion = Value(sucursalDireccion),
       fechaVisita = Value(fechaVisita),
       fechaInforme = Value(fechaInforme),
       tipoInforme = Value(tipoInforme),
       createdAtTurso = Value(createdAtTurso);
  static Insertable<InformeEquipoCache> custom({
    Expression<int>? id,
    Expression<String>? idGlobalInforme,
    Expression<String>? codigoInforme,
    Expression<String>? tecnicoIdGlobal,
    Expression<String>? tecnicoNombre,
    Expression<String>? clienteNombre,
    Expression<String>? clienteRuc,
    Expression<String>? sucursalDireccion,
    Expression<String>? fechaVisita,
    Expression<String>? fechaInforme,
    Expression<String>? tipoInforme,
    Expression<String>? datosEspecificosJson,
    Expression<String>? actividadesJson,
    Expression<String>? respuestasPreguntasJson,
    Expression<String>? pdfRutaLocal,
    Expression<bool>? isLeido,
    Expression<String>? downloadedAt,
    Expression<String>? createdAtTurso,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (idGlobalInforme != null) 'id_global_informe': idGlobalInforme,
      if (codigoInforme != null) 'codigo_informe': codigoInforme,
      if (tecnicoIdGlobal != null) 'tecnico_id_global': tecnicoIdGlobal,
      if (tecnicoNombre != null) 'tecnico_nombre': tecnicoNombre,
      if (clienteNombre != null) 'cliente_nombre': clienteNombre,
      if (clienteRuc != null) 'cliente_ruc': clienteRuc,
      if (sucursalDireccion != null) 'sucursal_direccion': sucursalDireccion,
      if (fechaVisita != null) 'fecha_visita': fechaVisita,
      if (fechaInforme != null) 'fecha_informe': fechaInforme,
      if (tipoInforme != null) 'tipo_informe': tipoInforme,
      if (datosEspecificosJson != null)
        'datos_especificos_json': datosEspecificosJson,
      if (actividadesJson != null) 'actividades_json': actividadesJson,
      if (respuestasPreguntasJson != null)
        'respuestas_preguntas_json': respuestasPreguntasJson,
      if (pdfRutaLocal != null) 'pdf_ruta_local': pdfRutaLocal,
      if (isLeido != null) 'is_leido': isLeido,
      if (downloadedAt != null) 'downloaded_at': downloadedAt,
      if (createdAtTurso != null) 'created_at_turso': createdAtTurso,
    });
  }

  InformesEquipoCacheCompanion copyWith({
    Value<int>? id,
    Value<String>? idGlobalInforme,
    Value<String>? codigoInforme,
    Value<String>? tecnicoIdGlobal,
    Value<String>? tecnicoNombre,
    Value<String>? clienteNombre,
    Value<String>? clienteRuc,
    Value<String>? sucursalDireccion,
    Value<String>? fechaVisita,
    Value<String>? fechaInforme,
    Value<String>? tipoInforme,
    Value<String>? datosEspecificosJson,
    Value<String>? actividadesJson,
    Value<String?>? respuestasPreguntasJson,
    Value<String?>? pdfRutaLocal,
    Value<bool>? isLeido,
    Value<String>? downloadedAt,
    Value<String>? createdAtTurso,
  }) {
    return InformesEquipoCacheCompanion(
      id: id ?? this.id,
      idGlobalInforme: idGlobalInforme ?? this.idGlobalInforme,
      codigoInforme: codigoInforme ?? this.codigoInforme,
      tecnicoIdGlobal: tecnicoIdGlobal ?? this.tecnicoIdGlobal,
      tecnicoNombre: tecnicoNombre ?? this.tecnicoNombre,
      clienteNombre: clienteNombre ?? this.clienteNombre,
      clienteRuc: clienteRuc ?? this.clienteRuc,
      sucursalDireccion: sucursalDireccion ?? this.sucursalDireccion,
      fechaVisita: fechaVisita ?? this.fechaVisita,
      fechaInforme: fechaInforme ?? this.fechaInforme,
      tipoInforme: tipoInforme ?? this.tipoInforme,
      datosEspecificosJson: datosEspecificosJson ?? this.datosEspecificosJson,
      actividadesJson: actividadesJson ?? this.actividadesJson,
      respuestasPreguntasJson:
          respuestasPreguntasJson ?? this.respuestasPreguntasJson,
      pdfRutaLocal: pdfRutaLocal ?? this.pdfRutaLocal,
      isLeido: isLeido ?? this.isLeido,
      downloadedAt: downloadedAt ?? this.downloadedAt,
      createdAtTurso: createdAtTurso ?? this.createdAtTurso,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (idGlobalInforme.present) {
      map['id_global_informe'] = Variable<String>(idGlobalInforme.value);
    }
    if (codigoInforme.present) {
      map['codigo_informe'] = Variable<String>(codigoInforme.value);
    }
    if (tecnicoIdGlobal.present) {
      map['tecnico_id_global'] = Variable<String>(tecnicoIdGlobal.value);
    }
    if (tecnicoNombre.present) {
      map['tecnico_nombre'] = Variable<String>(tecnicoNombre.value);
    }
    if (clienteNombre.present) {
      map['cliente_nombre'] = Variable<String>(clienteNombre.value);
    }
    if (clienteRuc.present) {
      map['cliente_ruc'] = Variable<String>(clienteRuc.value);
    }
    if (sucursalDireccion.present) {
      map['sucursal_direccion'] = Variable<String>(sucursalDireccion.value);
    }
    if (fechaVisita.present) {
      map['fecha_visita'] = Variable<String>(fechaVisita.value);
    }
    if (fechaInforme.present) {
      map['fecha_informe'] = Variable<String>(fechaInforme.value);
    }
    if (tipoInforme.present) {
      map['tipo_informe'] = Variable<String>(tipoInforme.value);
    }
    if (datosEspecificosJson.present) {
      map['datos_especificos_json'] = Variable<String>(
        datosEspecificosJson.value,
      );
    }
    if (actividadesJson.present) {
      map['actividades_json'] = Variable<String>(actividadesJson.value);
    }
    if (respuestasPreguntasJson.present) {
      map['respuestas_preguntas_json'] = Variable<String>(
        respuestasPreguntasJson.value,
      );
    }
    if (pdfRutaLocal.present) {
      map['pdf_ruta_local'] = Variable<String>(pdfRutaLocal.value);
    }
    if (isLeido.present) {
      map['is_leido'] = Variable<bool>(isLeido.value);
    }
    if (downloadedAt.present) {
      map['downloaded_at'] = Variable<String>(downloadedAt.value);
    }
    if (createdAtTurso.present) {
      map['created_at_turso'] = Variable<String>(createdAtTurso.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InformesEquipoCacheCompanion(')
          ..write('id: $id, ')
          ..write('idGlobalInforme: $idGlobalInforme, ')
          ..write('codigoInforme: $codigoInforme, ')
          ..write('tecnicoIdGlobal: $tecnicoIdGlobal, ')
          ..write('tecnicoNombre: $tecnicoNombre, ')
          ..write('clienteNombre: $clienteNombre, ')
          ..write('clienteRuc: $clienteRuc, ')
          ..write('sucursalDireccion: $sucursalDireccion, ')
          ..write('fechaVisita: $fechaVisita, ')
          ..write('fechaInforme: $fechaInforme, ')
          ..write('tipoInforme: $tipoInforme, ')
          ..write('datosEspecificosJson: $datosEspecificosJson, ')
          ..write('actividadesJson: $actividadesJson, ')
          ..write('respuestasPreguntasJson: $respuestasPreguntasJson, ')
          ..write('pdfRutaLocal: $pdfRutaLocal, ')
          ..write('isLeido: $isLeido, ')
          ..write('downloadedAt: $downloadedAt, ')
          ..write('createdAtTurso: $createdAtTurso')
          ..write(')'))
        .toString();
  }
}

abstract class _$ServiTecDatabase extends GeneratedDatabase {
  _$ServiTecDatabase(QueryExecutor e) : super(e);
  $ServiTecDatabaseManager get managers => $ServiTecDatabaseManager(this);
  late final $UsuariosTecnicosTable usuariosTecnicos = $UsuariosTecnicosTable(
    this,
  );
  late final $ClientesTable clientes = $ClientesTable(this);
  late final $SucursalesUbicacionesTable sucursalesUbicaciones =
      $SucursalesUbicacionesTable(this);
  late final $BancoActividadesTable bancoActividades = $BancoActividadesTable(
    this,
  );
  late final $BancoPreguntasTable bancoPreguntas = $BancoPreguntasTable(this);
  late final $BancoEvidenciasSfvTable bancoEvidenciasSfv =
      $BancoEvidenciasSfvTable(this);
  late final $BancoCargasSfvTable bancoCargasSfv = $BancoCargasSfvTable(this);
  late final $BancoInspeccionSfvTable bancoInspeccionSfv =
      $BancoInspeccionSfvTable(this);
  late final $InformesTecnicosTable informesTecnicos = $InformesTecnicosTable(
    this,
  );
  late final $InformeActividadesDetallesTable informeActividadesDetalles =
      $InformeActividadesDetallesTable(this);
  late final $ActividadesEvidenciasFotosTable actividadesEvidenciasFotos =
      $ActividadesEvidenciasFotosTable(this);
  late final $InformePreguntasRespuestasTable informePreguntasRespuestas =
      $InformePreguntasRespuestasTable(this);
  late final $DatosEmpresaConfiguracionTable datosEmpresaConfiguracion =
      $DatosEmpresaConfiguracionTable(this);
  late final $SyncPreferencesTable syncPreferences = $SyncPreferencesTable(
    this,
  );
  late final $ColaSincronizacionTable colaSincronizacion =
      $ColaSincronizacionTable(this);
  late final $InformesEquipoCacheTable informesEquipoCache =
      $InformesEquipoCacheTable(this);
  late final UsuariosDao usuariosDao = UsuariosDao(this as ServiTecDatabase);
  late final ClientesDao clientesDao = ClientesDao(this as ServiTecDatabase);
  late final SucursalesDao sucursalesDao = SucursalesDao(
    this as ServiTecDatabase,
  );
  late final BancoActividadesDao bancoActividadesDao = BancoActividadesDao(
    this as ServiTecDatabase,
  );
  late final BancoPreguntasDao bancoPreguntasDao = BancoPreguntasDao(
    this as ServiTecDatabase,
  );
  late final BancoEvidenciasSfvDao bancoEvidenciasSfvDao =
      BancoEvidenciasSfvDao(this as ServiTecDatabase);
  late final BancoCargasSfvDao bancoCargasSfvDao = BancoCargasSfvDao(
    this as ServiTecDatabase,
  );
  late final BancoInspeccionSfvDao bancoInspeccionSfvDao =
      BancoInspeccionSfvDao(this as ServiTecDatabase);
  late final InformesDao informesDao = InformesDao(this as ServiTecDatabase);
  late final EmpresaConfigDao empresaConfigDao = EmpresaConfigDao(
    this as ServiTecDatabase,
  );
  late final SyncPreferencesDao syncPreferencesDao = SyncPreferencesDao(
    this as ServiTecDatabase,
  );
  late final ColaSincronizacionDao colaSincronizacionDao =
      ColaSincronizacionDao(this as ServiTecDatabase);
  late final InformesEquipoDao informesEquipoDao = InformesEquipoDao(
    this as ServiTecDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usuariosTecnicos,
    clientes,
    sucursalesUbicaciones,
    bancoActividades,
    bancoPreguntas,
    bancoEvidenciasSfv,
    bancoCargasSfv,
    bancoInspeccionSfv,
    informesTecnicos,
    informeActividadesDetalles,
    actividadesEvidenciasFotos,
    informePreguntasRespuestas,
    datosEmpresaConfiguracion,
    syncPreferences,
    colaSincronizacion,
    informesEquipoCache,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'clientes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sucursales_ubicaciones', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'clientes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('informes_tecnicos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sucursales_ubicaciones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('informes_tecnicos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'informes_tecnicos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('informe_actividades_detalles', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'banco_actividades',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('informe_actividades_detalles', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'informe_actividades_detalles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('actividades_evidencias_fotos', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'informes_tecnicos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('informe_preguntas_respuestas', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'banco_preguntas',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('informe_preguntas_respuestas', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$UsuariosTecnicosTableCreateCompanionBuilder =
    UsuariosTecnicosCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String username,
      required String nombre,
      required String rol,
      required String passwordHash,
      Value<String?> tituloProfesional,
      Value<String?> cedula,
      Value<String?> telefono,
      Value<String?> email,
      Value<String?> firmaPath,
      Value<bool> syncInformesTexto,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });
typedef $$UsuariosTecnicosTableUpdateCompanionBuilder =
    UsuariosTecnicosCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> username,
      Value<String> nombre,
      Value<String> rol,
      Value<String> passwordHash,
      Value<String?> tituloProfesional,
      Value<String?> cedula,
      Value<String?> telefono,
      Value<String?> email,
      Value<String?> firmaPath,
      Value<bool> syncInformesTexto,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

class $$UsuariosTecnicosTableFilterComposer
    extends Composer<_$ServiTecDatabase, $UsuariosTecnicosTable> {
  $$UsuariosTecnicosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tituloProfesional => $composableBuilder(
    column: $table.tituloProfesional,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cedula => $composableBuilder(
    column: $table.cedula,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firmaPath => $composableBuilder(
    column: $table.firmaPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncInformesTexto => $composableBuilder(
    column: $table.syncInformesTexto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsuariosTecnicosTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $UsuariosTecnicosTable> {
  $$UsuariosTecnicosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rol => $composableBuilder(
    column: $table.rol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tituloProfesional => $composableBuilder(
    column: $table.tituloProfesional,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cedula => $composableBuilder(
    column: $table.cedula,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefono => $composableBuilder(
    column: $table.telefono,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firmaPath => $composableBuilder(
    column: $table.firmaPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncInformesTexto => $composableBuilder(
    column: $table.syncInformesTexto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsuariosTecnicosTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $UsuariosTecnicosTable> {
  $$UsuariosTecnicosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get rol =>
      $composableBuilder(column: $table.rol, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tituloProfesional => $composableBuilder(
    column: $table.tituloProfesional,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cedula =>
      $composableBuilder(column: $table.cedula, builder: (column) => column);

  GeneratedColumn<String> get telefono =>
      $composableBuilder(column: $table.telefono, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get firmaPath =>
      $composableBuilder(column: $table.firmaPath, builder: (column) => column);

  GeneratedColumn<bool> get syncInformesTexto => $composableBuilder(
    column: $table.syncInformesTexto,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UsuariosTecnicosTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $UsuariosTecnicosTable,
          UsuarioTecnico,
          $$UsuariosTecnicosTableFilterComposer,
          $$UsuariosTecnicosTableOrderingComposer,
          $$UsuariosTecnicosTableAnnotationComposer,
          $$UsuariosTecnicosTableCreateCompanionBuilder,
          $$UsuariosTecnicosTableUpdateCompanionBuilder,
          (
            UsuarioTecnico,
            BaseReferences<
              _$ServiTecDatabase,
              $UsuariosTecnicosTable,
              UsuarioTecnico
            >,
          ),
          UsuarioTecnico,
          PrefetchHooks Function()
        > {
  $$UsuariosTecnicosTableTableManager(
    _$ServiTecDatabase db,
    $UsuariosTecnicosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsuariosTecnicosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsuariosTecnicosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsuariosTecnicosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> rol = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String?> tituloProfesional = const Value.absent(),
                Value<String?> cedula = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> firmaPath = const Value.absent(),
                Value<bool> syncInformesTexto = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => UsuariosTecnicosCompanion(
                id: id,
                idGlobal: idGlobal,
                username: username,
                nombre: nombre,
                rol: rol,
                passwordHash: passwordHash,
                tituloProfesional: tituloProfesional,
                cedula: cedula,
                telefono: telefono,
                email: email,
                firmaPath: firmaPath,
                syncInformesTexto: syncInformesTexto,
                isSynced: isSynced,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String username,
                required String nombre,
                required String rol,
                required String passwordHash,
                Value<String?> tituloProfesional = const Value.absent(),
                Value<String?> cedula = const Value.absent(),
                Value<String?> telefono = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> firmaPath = const Value.absent(),
                Value<bool> syncInformesTexto = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => UsuariosTecnicosCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                username: username,
                nombre: nombre,
                rol: rol,
                passwordHash: passwordHash,
                tituloProfesional: tituloProfesional,
                cedula: cedula,
                telefono: telefono,
                email: email,
                firmaPath: firmaPath,
                syncInformesTexto: syncInformesTexto,
                isSynced: isSynced,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsuariosTecnicosTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $UsuariosTecnicosTable,
      UsuarioTecnico,
      $$UsuariosTecnicosTableFilterComposer,
      $$UsuariosTecnicosTableOrderingComposer,
      $$UsuariosTecnicosTableAnnotationComposer,
      $$UsuariosTecnicosTableCreateCompanionBuilder,
      $$UsuariosTecnicosTableUpdateCompanionBuilder,
      (
        UsuarioTecnico,
        BaseReferences<
          _$ServiTecDatabase,
          $UsuariosTecnicosTable,
          UsuarioTecnico
        >,
      ),
      UsuarioTecnico,
      PrefetchHooks Function()
    >;
typedef $$ClientesTableCreateCompanionBuilder =
    ClientesCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String nombreCliente,
      required String tipoDocumento,
      required String numeroDocumento,
      required String identificacionRuc,
      required String tipoCliente,
      Value<String?> emailContacto,
      Value<String?> telefonoContacto,
      Value<String?> direccionFiscal,
      Value<bool> estadoSincronizacion,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });
typedef $$ClientesTableUpdateCompanionBuilder =
    ClientesCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> nombreCliente,
      Value<String> tipoDocumento,
      Value<String> numeroDocumento,
      Value<String> identificacionRuc,
      Value<String> tipoCliente,
      Value<String?> emailContacto,
      Value<String?> telefonoContacto,
      Value<String?> direccionFiscal,
      Value<bool> estadoSincronizacion,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$ClientesTableReferences
    extends BaseReferences<_$ServiTecDatabase, $ClientesTable, Cliente> {
  $$ClientesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $SucursalesUbicacionesTable,
    List<SucursalUbicacion>
  >
  _sucursalesUbicacionesRefsTable(_$ServiTecDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sucursalesUbicaciones,
        aliasName: 'clientes__id__sucursales_ubicaciones__cliente_id',
      );

  $$SucursalesUbicacionesTableProcessedTableManager
  get sucursalesUbicacionesRefs {
    final manager = $$SucursalesUbicacionesTableTableManager(
      $_db,
      $_db.sucursalesUbicaciones,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _sucursalesUbicacionesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$InformesTecnicosTable, List<InformeTecnico>>
  _informesTecnicosRefsTable(_$ServiTecDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.informesTecnicos,
        aliasName: 'clientes__id__informes_tecnicos__cliente_id',
      );

  $$InformesTecnicosTableProcessedTableManager get informesTecnicosRefs {
    final manager = $$InformesTecnicosTableTableManager(
      $_db,
      $_db.informesTecnicos,
    ).filter((f) => f.clienteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _informesTecnicosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ClientesTableFilterComposer
    extends Composer<_$ServiTecDatabase, $ClientesTable> {
  $$ClientesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreCliente => $composableBuilder(
    column: $table.nombreCliente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoDocumento => $composableBuilder(
    column: $table.tipoDocumento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get numeroDocumento => $composableBuilder(
    column: $table.numeroDocumento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get identificacionRuc => $composableBuilder(
    column: $table.identificacionRuc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoCliente => $composableBuilder(
    column: $table.tipoCliente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emailContacto => $composableBuilder(
    column: $table.emailContacto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefonoContacto => $composableBuilder(
    column: $table.telefonoContacto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direccionFiscal => $composableBuilder(
    column: $table.direccionFiscal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get estadoSincronizacion => $composableBuilder(
    column: $table.estadoSincronizacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sucursalesUbicacionesRefs(
    Expression<bool> Function($$SucursalesUbicacionesTableFilterComposer f) f,
  ) {
    final $$SucursalesUbicacionesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.sucursalesUbicaciones,
          getReferencedColumn: (t) => t.clienteId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SucursalesUbicacionesTableFilterComposer(
                $db: $db,
                $table: $db.sucursalesUbicaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> informesTecnicosRefs(
    Expression<bool> Function($$InformesTecnicosTableFilterComposer f) f,
  ) {
    final $$InformesTecnicosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableFilterComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $ClientesTable> {
  $$ClientesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreCliente => $composableBuilder(
    column: $table.nombreCliente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoDocumento => $composableBuilder(
    column: $table.tipoDocumento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numeroDocumento => $composableBuilder(
    column: $table.numeroDocumento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get identificacionRuc => $composableBuilder(
    column: $table.identificacionRuc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoCliente => $composableBuilder(
    column: $table.tipoCliente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emailContacto => $composableBuilder(
    column: $table.emailContacto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefonoContacto => $composableBuilder(
    column: $table.telefonoContacto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direccionFiscal => $composableBuilder(
    column: $table.direccionFiscal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get estadoSincronizacion => $composableBuilder(
    column: $table.estadoSincronizacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientesTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $ClientesTable> {
  $$ClientesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get nombreCliente => $composableBuilder(
    column: $table.nombreCliente,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoDocumento => $composableBuilder(
    column: $table.tipoDocumento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get numeroDocumento => $composableBuilder(
    column: $table.numeroDocumento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get identificacionRuc => $composableBuilder(
    column: $table.identificacionRuc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoCliente => $composableBuilder(
    column: $table.tipoCliente,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emailContacto => $composableBuilder(
    column: $table.emailContacto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get telefonoContacto => $composableBuilder(
    column: $table.telefonoContacto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get direccionFiscal => $composableBuilder(
    column: $table.direccionFiscal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get estadoSincronizacion => $composableBuilder(
    column: $table.estadoSincronizacion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> sucursalesUbicacionesRefs<T extends Object>(
    Expression<T> Function($$SucursalesUbicacionesTableAnnotationComposer a) f,
  ) {
    final $$SucursalesUbicacionesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.sucursalesUbicaciones,
          getReferencedColumn: (t) => t.clienteId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SucursalesUbicacionesTableAnnotationComposer(
                $db: $db,
                $table: $db.sucursalesUbicaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> informesTecnicosRefs<T extends Object>(
    Expression<T> Function($$InformesTecnicosTableAnnotationComposer a) f,
  ) {
    final $$InformesTecnicosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.clienteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableAnnotationComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ClientesTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $ClientesTable,
          Cliente,
          $$ClientesTableFilterComposer,
          $$ClientesTableOrderingComposer,
          $$ClientesTableAnnotationComposer,
          $$ClientesTableCreateCompanionBuilder,
          $$ClientesTableUpdateCompanionBuilder,
          (Cliente, $$ClientesTableReferences),
          Cliente,
          PrefetchHooks Function({
            bool sucursalesUbicacionesRefs,
            bool informesTecnicosRefs,
          })
        > {
  $$ClientesTableTableManager(_$ServiTecDatabase db, $ClientesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> nombreCliente = const Value.absent(),
                Value<String> tipoDocumento = const Value.absent(),
                Value<String> numeroDocumento = const Value.absent(),
                Value<String> identificacionRuc = const Value.absent(),
                Value<String> tipoCliente = const Value.absent(),
                Value<String?> emailContacto = const Value.absent(),
                Value<String?> telefonoContacto = const Value.absent(),
                Value<String?> direccionFiscal = const Value.absent(),
                Value<bool> estadoSincronizacion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => ClientesCompanion(
                id: id,
                idGlobal: idGlobal,
                nombreCliente: nombreCliente,
                tipoDocumento: tipoDocumento,
                numeroDocumento: numeroDocumento,
                identificacionRuc: identificacionRuc,
                tipoCliente: tipoCliente,
                emailContacto: emailContacto,
                telefonoContacto: telefonoContacto,
                direccionFiscal: direccionFiscal,
                estadoSincronizacion: estadoSincronizacion,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String nombreCliente,
                required String tipoDocumento,
                required String numeroDocumento,
                required String identificacionRuc,
                required String tipoCliente,
                Value<String?> emailContacto = const Value.absent(),
                Value<String?> telefonoContacto = const Value.absent(),
                Value<String?> direccionFiscal = const Value.absent(),
                Value<bool> estadoSincronizacion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => ClientesCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                nombreCliente: nombreCliente,
                tipoDocumento: tipoDocumento,
                numeroDocumento: numeroDocumento,
                identificacionRuc: identificacionRuc,
                tipoCliente: tipoCliente,
                emailContacto: emailContacto,
                telefonoContacto: telefonoContacto,
                direccionFiscal: direccionFiscal,
                estadoSincronizacion: estadoSincronizacion,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ClientesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sucursalesUbicacionesRefs = false,
                informesTecnicosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (sucursalesUbicacionesRefs) db.sucursalesUbicaciones,
                    if (informesTecnicosRefs) db.informesTecnicos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (sucursalesUbicacionesRefs)
                        await $_getPrefetchedData<
                          Cliente,
                          $ClientesTable,
                          SucursalUbicacion
                        >(
                          currentTable: table,
                          referencedTable: $$ClientesTableReferences
                              ._sucursalesUbicacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientesTableReferences(
                                db,
                                table,
                                p0,
                              ).sucursalesUbicacionesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (informesTecnicosRefs)
                        await $_getPrefetchedData<
                          Cliente,
                          $ClientesTable,
                          InformeTecnico
                        >(
                          currentTable: table,
                          referencedTable: $$ClientesTableReferences
                              ._informesTecnicosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ClientesTableReferences(
                                db,
                                table,
                                p0,
                              ).informesTecnicosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.clienteId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ClientesTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $ClientesTable,
      Cliente,
      $$ClientesTableFilterComposer,
      $$ClientesTableOrderingComposer,
      $$ClientesTableAnnotationComposer,
      $$ClientesTableCreateCompanionBuilder,
      $$ClientesTableUpdateCompanionBuilder,
      (Cliente, $$ClientesTableReferences),
      Cliente,
      PrefetchHooks Function({
        bool sucursalesUbicacionesRefs,
        bool informesTecnicosRefs,
      })
    >;
typedef $$SucursalesUbicacionesTableCreateCompanionBuilder =
    SucursalesUbicacionesCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required int clienteId,
      required String direccion,
      Value<String?> contactoSitio,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });
typedef $$SucursalesUbicacionesTableUpdateCompanionBuilder =
    SucursalesUbicacionesCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<int> clienteId,
      Value<String> direccion,
      Value<String?> contactoSitio,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$SucursalesUbicacionesTableReferences
    extends
        BaseReferences<
          _$ServiTecDatabase,
          $SucursalesUbicacionesTable,
          SucursalUbicacion
        > {
  $$SucursalesUbicacionesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientesTable _clienteIdTable(_$ServiTecDatabase db) => db.clientes
      .createAlias('sucursales_ubicaciones__cliente_id__clientes__id');

  $$ClientesTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<int>('cliente_id')!;

    final manager = $$ClientesTableTableManager(
      $_db,
      $_db.clientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$InformesTecnicosTable, List<InformeTecnico>>
  _informesTecnicosRefsTable(_$ServiTecDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.informesTecnicos,
        aliasName: 'sucursales_ubicaciones__id__informes_tecnicos__sucursal_id',
      );

  $$InformesTecnicosTableProcessedTableManager get informesTecnicosRefs {
    final manager = $$InformesTecnicosTableTableManager(
      $_db,
      $_db.informesTecnicos,
    ).filter((f) => f.sucursalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _informesTecnicosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SucursalesUbicacionesTableFilterComposer
    extends Composer<_$ServiTecDatabase, $SucursalesUbicacionesTable> {
  $$SucursalesUbicacionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direccion => $composableBuilder(
    column: $table.direccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contactoSitio => $composableBuilder(
    column: $table.contactoSitio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> informesTecnicosRefs(
    Expression<bool> Function($$InformesTecnicosTableFilterComposer f) f,
  ) {
    final $$InformesTecnicosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.sucursalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableFilterComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SucursalesUbicacionesTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $SucursalesUbicacionesTable> {
  $$SucursalesUbicacionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direccion => $composableBuilder(
    column: $table.direccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contactoSitio => $composableBuilder(
    column: $table.contactoSitio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SucursalesUbicacionesTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $SucursalesUbicacionesTable> {
  $$SucursalesUbicacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get direccion =>
      $composableBuilder(column: $table.direccion, builder: (column) => column);

  GeneratedColumn<String> get contactoSitio => $composableBuilder(
    column: $table.contactoSitio,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> informesTecnicosRefs<T extends Object>(
    Expression<T> Function($$InformesTecnicosTableAnnotationComposer a) f,
  ) {
    final $$InformesTecnicosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.sucursalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableAnnotationComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SucursalesUbicacionesTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $SucursalesUbicacionesTable,
          SucursalUbicacion,
          $$SucursalesUbicacionesTableFilterComposer,
          $$SucursalesUbicacionesTableOrderingComposer,
          $$SucursalesUbicacionesTableAnnotationComposer,
          $$SucursalesUbicacionesTableCreateCompanionBuilder,
          $$SucursalesUbicacionesTableUpdateCompanionBuilder,
          (SucursalUbicacion, $$SucursalesUbicacionesTableReferences),
          SucursalUbicacion,
          PrefetchHooks Function({bool clienteId, bool informesTecnicosRefs})
        > {
  $$SucursalesUbicacionesTableTableManager(
    _$ServiTecDatabase db,
    $SucursalesUbicacionesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SucursalesUbicacionesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SucursalesUbicacionesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SucursalesUbicacionesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<int> clienteId = const Value.absent(),
                Value<String> direccion = const Value.absent(),
                Value<String?> contactoSitio = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => SucursalesUbicacionesCompanion(
                id: id,
                idGlobal: idGlobal,
                clienteId: clienteId,
                direccion: direccion,
                contactoSitio: contactoSitio,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required int clienteId,
                required String direccion,
                Value<String?> contactoSitio = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => SucursalesUbicacionesCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                clienteId: clienteId,
                direccion: direccion,
                contactoSitio: contactoSitio,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SucursalesUbicacionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({clienteId = false, informesTecnicosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (informesTecnicosRefs) db.informesTecnicos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (clienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.clienteId,
                                    referencedTable:
                                        $$SucursalesUbicacionesTableReferences
                                            ._clienteIdTable(db),
                                    referencedColumn:
                                        $$SucursalesUbicacionesTableReferences
                                            ._clienteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (informesTecnicosRefs)
                        await $_getPrefetchedData<
                          SucursalUbicacion,
                          $SucursalesUbicacionesTable,
                          InformeTecnico
                        >(
                          currentTable: table,
                          referencedTable:
                              $$SucursalesUbicacionesTableReferences
                                  ._informesTecnicosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SucursalesUbicacionesTableReferences(
                                db,
                                table,
                                p0,
                              ).informesTecnicosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sucursalId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SucursalesUbicacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $SucursalesUbicacionesTable,
      SucursalUbicacion,
      $$SucursalesUbicacionesTableFilterComposer,
      $$SucursalesUbicacionesTableOrderingComposer,
      $$SucursalesUbicacionesTableAnnotationComposer,
      $$SucursalesUbicacionesTableCreateCompanionBuilder,
      $$SucursalesUbicacionesTableUpdateCompanionBuilder,
      (SucursalUbicacion, $$SucursalesUbicacionesTableReferences),
      SucursalUbicacion,
      PrefetchHooks Function({bool clienteId, bool informesTecnicosRefs})
    >;
typedef $$BancoActividadesTableCreateCompanionBuilder =
    BancoActividadesCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String descripcionActividad,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });
typedef $$BancoActividadesTableUpdateCompanionBuilder =
    BancoActividadesCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> descripcionActividad,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });

final class $$BancoActividadesTableReferences
    extends
        BaseReferences<
          _$ServiTecDatabase,
          $BancoActividadesTable,
          BancoActividad
        > {
  $$BancoActividadesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $InformeActividadesDetallesTable,
    List<InformeActividadDetalle>
  >
  _informeActividadesDetallesRefsTable(_$ServiTecDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.informeActividadesDetalles,
        aliasName:
            'banco_actividades__id__informe_actividades_detalles__actividad_id',
      );

  $$InformeActividadesDetallesTableProcessedTableManager
  get informeActividadesDetallesRefs {
    final manager = $$InformeActividadesDetallesTableTableManager(
      $_db,
      $_db.informeActividadesDetalles,
    ).filter((f) => f.actividadId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _informeActividadesDetallesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BancoActividadesTableFilterComposer
    extends Composer<_$ServiTecDatabase, $BancoActividadesTable> {
  $$BancoActividadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcionActividad => $composableBuilder(
    column: $table.descripcionActividad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> informeActividadesDetallesRefs(
    Expression<bool> Function($$InformeActividadesDetallesTableFilterComposer f)
    f,
  ) {
    final $$InformeActividadesDetallesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informeActividadesDetalles,
          getReferencedColumn: (t) => t.actividadId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformeActividadesDetallesTableFilterComposer(
                $db: $db,
                $table: $db.informeActividadesDetalles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BancoActividadesTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $BancoActividadesTable> {
  $$BancoActividadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcionActividad => $composableBuilder(
    column: $table.descripcionActividad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BancoActividadesTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $BancoActividadesTable> {
  $$BancoActividadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get descripcionActividad => $composableBuilder(
    column: $table.descripcionActividad,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGlobal =>
      $composableBuilder(column: $table.isGlobal, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> informeActividadesDetallesRefs<T extends Object>(
    Expression<T> Function(
      $$InformeActividadesDetallesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$InformeActividadesDetallesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informeActividadesDetalles,
          getReferencedColumn: (t) => t.actividadId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformeActividadesDetallesTableAnnotationComposer(
                $db: $db,
                $table: $db.informeActividadesDetalles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BancoActividadesTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $BancoActividadesTable,
          BancoActividad,
          $$BancoActividadesTableFilterComposer,
          $$BancoActividadesTableOrderingComposer,
          $$BancoActividadesTableAnnotationComposer,
          $$BancoActividadesTableCreateCompanionBuilder,
          $$BancoActividadesTableUpdateCompanionBuilder,
          (BancoActividad, $$BancoActividadesTableReferences),
          BancoActividad,
          PrefetchHooks Function({bool informeActividadesDetallesRefs})
        > {
  $$BancoActividadesTableTableManager(
    _$ServiTecDatabase db,
    $BancoActividadesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BancoActividadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BancoActividadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BancoActividadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> descripcionActividad = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoActividadesCompanion(
                id: id,
                idGlobal: idGlobal,
                descripcionActividad: descripcionActividad,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String descripcionActividad,
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoActividadesCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                descripcionActividad: descripcionActividad,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BancoActividadesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({informeActividadesDetallesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (informeActividadesDetallesRefs)
                  db.informeActividadesDetalles,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (informeActividadesDetallesRefs)
                    await $_getPrefetchedData<
                      BancoActividad,
                      $BancoActividadesTable,
                      InformeActividadDetalle
                    >(
                      currentTable: table,
                      referencedTable: $$BancoActividadesTableReferences
                          ._informeActividadesDetallesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$BancoActividadesTableReferences(
                            db,
                            table,
                            p0,
                          ).informeActividadesDetallesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.actividadId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BancoActividadesTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $BancoActividadesTable,
      BancoActividad,
      $$BancoActividadesTableFilterComposer,
      $$BancoActividadesTableOrderingComposer,
      $$BancoActividadesTableAnnotationComposer,
      $$BancoActividadesTableCreateCompanionBuilder,
      $$BancoActividadesTableUpdateCompanionBuilder,
      (BancoActividad, $$BancoActividadesTableReferences),
      BancoActividad,
      PrefetchHooks Function({bool informeActividadesDetallesRefs})
    >;
typedef $$BancoPreguntasTableCreateCompanionBuilder =
    BancoPreguntasCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String categoria,
      Value<String?> subcategoria,
      required String descripcionPregunta,
      required String tipoRespuesta,
      Value<String?> opcionesSeleccion,
      Value<String?> unidadMedida,
      Value<double?> valorMinimo,
      Value<double?> valorMaximo,
      Value<String?> normaReferencia,
      Value<bool> esObligatoria,
      Value<int> ordenDisplay,
      Value<String> aplicableTiposInforme,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });
typedef $$BancoPreguntasTableUpdateCompanionBuilder =
    BancoPreguntasCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> categoria,
      Value<String?> subcategoria,
      Value<String> descripcionPregunta,
      Value<String> tipoRespuesta,
      Value<String?> opcionesSeleccion,
      Value<String?> unidadMedida,
      Value<double?> valorMinimo,
      Value<double?> valorMaximo,
      Value<String?> normaReferencia,
      Value<bool> esObligatoria,
      Value<int> ordenDisplay,
      Value<String> aplicableTiposInforme,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$BancoPreguntasTableReferences
    extends
        BaseReferences<
          _$ServiTecDatabase,
          $BancoPreguntasTable,
          BancoPregunta
        > {
  $$BancoPreguntasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $InformePreguntasRespuestasTable,
    List<InformePreguntaRespuesta>
  >
  _informePreguntasRespuestasRefsTable(_$ServiTecDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.informePreguntasRespuestas,
        aliasName:
            'banco_preguntas__id__informe_preguntas_respuestas__pregunta_id',
      );

  $$InformePreguntasRespuestasTableProcessedTableManager
  get informePreguntasRespuestasRefs {
    final manager = $$InformePreguntasRespuestasTableTableManager(
      $_db,
      $_db.informePreguntasRespuestas,
    ).filter((f) => f.preguntaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _informePreguntasRespuestasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BancoPreguntasTableFilterComposer
    extends Composer<_$ServiTecDatabase, $BancoPreguntasTable> {
  $$BancoPreguntasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subcategoria => $composableBuilder(
    column: $table.subcategoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcionPregunta => $composableBuilder(
    column: $table.descripcionPregunta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoRespuesta => $composableBuilder(
    column: $table.tipoRespuesta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opcionesSeleccion => $composableBuilder(
    column: $table.opcionesSeleccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unidadMedida => $composableBuilder(
    column: $table.unidadMedida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorMinimo => $composableBuilder(
    column: $table.valorMinimo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get valorMaximo => $composableBuilder(
    column: $table.valorMaximo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normaReferencia => $composableBuilder(
    column: $table.normaReferencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get esObligatoria => $composableBuilder(
    column: $table.esObligatoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aplicableTiposInforme => $composableBuilder(
    column: $table.aplicableTiposInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> informePreguntasRespuestasRefs(
    Expression<bool> Function($$InformePreguntasRespuestasTableFilterComposer f)
    f,
  ) {
    final $$InformePreguntasRespuestasTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informePreguntasRespuestas,
          getReferencedColumn: (t) => t.preguntaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformePreguntasRespuestasTableFilterComposer(
                $db: $db,
                $table: $db.informePreguntasRespuestas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BancoPreguntasTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $BancoPreguntasTable> {
  $$BancoPreguntasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get categoria => $composableBuilder(
    column: $table.categoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subcategoria => $composableBuilder(
    column: $table.subcategoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcionPregunta => $composableBuilder(
    column: $table.descripcionPregunta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoRespuesta => $composableBuilder(
    column: $table.tipoRespuesta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opcionesSeleccion => $composableBuilder(
    column: $table.opcionesSeleccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unidadMedida => $composableBuilder(
    column: $table.unidadMedida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorMinimo => $composableBuilder(
    column: $table.valorMinimo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get valorMaximo => $composableBuilder(
    column: $table.valorMaximo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normaReferencia => $composableBuilder(
    column: $table.normaReferencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get esObligatoria => $composableBuilder(
    column: $table.esObligatoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aplicableTiposInforme => $composableBuilder(
    column: $table.aplicableTiposInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BancoPreguntasTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $BancoPreguntasTable> {
  $$BancoPreguntasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get categoria =>
      $composableBuilder(column: $table.categoria, builder: (column) => column);

  GeneratedColumn<String> get subcategoria => $composableBuilder(
    column: $table.subcategoria,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descripcionPregunta => $composableBuilder(
    column: $table.descripcionPregunta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoRespuesta => $composableBuilder(
    column: $table.tipoRespuesta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get opcionesSeleccion => $composableBuilder(
    column: $table.opcionesSeleccion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unidadMedida => $composableBuilder(
    column: $table.unidadMedida,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorMinimo => $composableBuilder(
    column: $table.valorMinimo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get valorMaximo => $composableBuilder(
    column: $table.valorMaximo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normaReferencia => $composableBuilder(
    column: $table.normaReferencia,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get esObligatoria => $composableBuilder(
    column: $table.esObligatoria,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aplicableTiposInforme => $composableBuilder(
    column: $table.aplicableTiposInforme,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGlobal =>
      $composableBuilder(column: $table.isGlobal, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> informePreguntasRespuestasRefs<T extends Object>(
    Expression<T> Function(
      $$InformePreguntasRespuestasTableAnnotationComposer a,
    )
    f,
  ) {
    final $$InformePreguntasRespuestasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informePreguntasRespuestas,
          getReferencedColumn: (t) => t.preguntaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformePreguntasRespuestasTableAnnotationComposer(
                $db: $db,
                $table: $db.informePreguntasRespuestas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$BancoPreguntasTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $BancoPreguntasTable,
          BancoPregunta,
          $$BancoPreguntasTableFilterComposer,
          $$BancoPreguntasTableOrderingComposer,
          $$BancoPreguntasTableAnnotationComposer,
          $$BancoPreguntasTableCreateCompanionBuilder,
          $$BancoPreguntasTableUpdateCompanionBuilder,
          (BancoPregunta, $$BancoPreguntasTableReferences),
          BancoPregunta,
          PrefetchHooks Function({bool informePreguntasRespuestasRefs})
        > {
  $$BancoPreguntasTableTableManager(
    _$ServiTecDatabase db,
    $BancoPreguntasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BancoPreguntasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BancoPreguntasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BancoPreguntasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> categoria = const Value.absent(),
                Value<String?> subcategoria = const Value.absent(),
                Value<String> descripcionPregunta = const Value.absent(),
                Value<String> tipoRespuesta = const Value.absent(),
                Value<String?> opcionesSeleccion = const Value.absent(),
                Value<String?> unidadMedida = const Value.absent(),
                Value<double?> valorMinimo = const Value.absent(),
                Value<double?> valorMaximo = const Value.absent(),
                Value<String?> normaReferencia = const Value.absent(),
                Value<bool> esObligatoria = const Value.absent(),
                Value<int> ordenDisplay = const Value.absent(),
                Value<String> aplicableTiposInforme = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => BancoPreguntasCompanion(
                id: id,
                idGlobal: idGlobal,
                categoria: categoria,
                subcategoria: subcategoria,
                descripcionPregunta: descripcionPregunta,
                tipoRespuesta: tipoRespuesta,
                opcionesSeleccion: opcionesSeleccion,
                unidadMedida: unidadMedida,
                valorMinimo: valorMinimo,
                valorMaximo: valorMaximo,
                normaReferencia: normaReferencia,
                esObligatoria: esObligatoria,
                ordenDisplay: ordenDisplay,
                aplicableTiposInforme: aplicableTiposInforme,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String categoria,
                Value<String?> subcategoria = const Value.absent(),
                required String descripcionPregunta,
                required String tipoRespuesta,
                Value<String?> opcionesSeleccion = const Value.absent(),
                Value<String?> unidadMedida = const Value.absent(),
                Value<double?> valorMinimo = const Value.absent(),
                Value<double?> valorMaximo = const Value.absent(),
                Value<String?> normaReferencia = const Value.absent(),
                Value<bool> esObligatoria = const Value.absent(),
                Value<int> ordenDisplay = const Value.absent(),
                Value<String> aplicableTiposInforme = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => BancoPreguntasCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                categoria: categoria,
                subcategoria: subcategoria,
                descripcionPregunta: descripcionPregunta,
                tipoRespuesta: tipoRespuesta,
                opcionesSeleccion: opcionesSeleccion,
                unidadMedida: unidadMedida,
                valorMinimo: valorMinimo,
                valorMaximo: valorMaximo,
                normaReferencia: normaReferencia,
                esObligatoria: esObligatoria,
                ordenDisplay: ordenDisplay,
                aplicableTiposInforme: aplicableTiposInforme,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BancoPreguntasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({informePreguntasRespuestasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (informePreguntasRespuestasRefs)
                  db.informePreguntasRespuestas,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (informePreguntasRespuestasRefs)
                    await $_getPrefetchedData<
                      BancoPregunta,
                      $BancoPreguntasTable,
                      InformePreguntaRespuesta
                    >(
                      currentTable: table,
                      referencedTable: $$BancoPreguntasTableReferences
                          ._informePreguntasRespuestasRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$BancoPreguntasTableReferences(
                            db,
                            table,
                            p0,
                          ).informePreguntasRespuestasRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.preguntaId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BancoPreguntasTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $BancoPreguntasTable,
      BancoPregunta,
      $$BancoPreguntasTableFilterComposer,
      $$BancoPreguntasTableOrderingComposer,
      $$BancoPreguntasTableAnnotationComposer,
      $$BancoPreguntasTableCreateCompanionBuilder,
      $$BancoPreguntasTableUpdateCompanionBuilder,
      (BancoPregunta, $$BancoPreguntasTableReferences),
      BancoPregunta,
      PrefetchHooks Function({bool informePreguntasRespuestasRefs})
    >;
typedef $$BancoEvidenciasSfvTableCreateCompanionBuilder =
    BancoEvidenciasSfvCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String titulo,
      Value<String?> descripcionDefault,
      Value<int> ordenDisplay,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });
typedef $$BancoEvidenciasSfvTableUpdateCompanionBuilder =
    BancoEvidenciasSfvCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> titulo,
      Value<String?> descripcionDefault,
      Value<int> ordenDisplay,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });

class $$BancoEvidenciasSfvTableFilterComposer
    extends Composer<_$ServiTecDatabase, $BancoEvidenciasSfvTable> {
  $$BancoEvidenciasSfvTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcionDefault => $composableBuilder(
    column: $table.descripcionDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BancoEvidenciasSfvTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $BancoEvidenciasSfvTable> {
  $$BancoEvidenciasSfvTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcionDefault => $composableBuilder(
    column: $table.descripcionDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BancoEvidenciasSfvTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $BancoEvidenciasSfvTable> {
  $$BancoEvidenciasSfvTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get descripcionDefault => $composableBuilder(
    column: $table.descripcionDefault,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGlobal =>
      $composableBuilder(column: $table.isGlobal, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BancoEvidenciasSfvTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $BancoEvidenciasSfvTable,
          BancoEvidenciaSfv,
          $$BancoEvidenciasSfvTableFilterComposer,
          $$BancoEvidenciasSfvTableOrderingComposer,
          $$BancoEvidenciasSfvTableAnnotationComposer,
          $$BancoEvidenciasSfvTableCreateCompanionBuilder,
          $$BancoEvidenciasSfvTableUpdateCompanionBuilder,
          (
            BancoEvidenciaSfv,
            BaseReferences<
              _$ServiTecDatabase,
              $BancoEvidenciasSfvTable,
              BancoEvidenciaSfv
            >,
          ),
          BancoEvidenciaSfv,
          PrefetchHooks Function()
        > {
  $$BancoEvidenciasSfvTableTableManager(
    _$ServiTecDatabase db,
    $BancoEvidenciasSfvTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BancoEvidenciasSfvTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BancoEvidenciasSfvTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BancoEvidenciasSfvTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<String?> descripcionDefault = const Value.absent(),
                Value<int> ordenDisplay = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoEvidenciasSfvCompanion(
                id: id,
                idGlobal: idGlobal,
                titulo: titulo,
                descripcionDefault: descripcionDefault,
                ordenDisplay: ordenDisplay,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String titulo,
                Value<String?> descripcionDefault = const Value.absent(),
                Value<int> ordenDisplay = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoEvidenciasSfvCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                titulo: titulo,
                descripcionDefault: descripcionDefault,
                ordenDisplay: ordenDisplay,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BancoEvidenciasSfvTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $BancoEvidenciasSfvTable,
      BancoEvidenciaSfv,
      $$BancoEvidenciasSfvTableFilterComposer,
      $$BancoEvidenciasSfvTableOrderingComposer,
      $$BancoEvidenciasSfvTableAnnotationComposer,
      $$BancoEvidenciasSfvTableCreateCompanionBuilder,
      $$BancoEvidenciasSfvTableUpdateCompanionBuilder,
      (
        BancoEvidenciaSfv,
        BaseReferences<
          _$ServiTecDatabase,
          $BancoEvidenciasSfvTable,
          BancoEvidenciaSfv
        >,
      ),
      BancoEvidenciaSfv,
      PrefetchHooks Function()
    >;
typedef $$BancoCargasSfvTableCreateCompanionBuilder =
    BancoCargasSfvCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String nombre,
      Value<double?> picoDefault,
      Value<double?> nominalDefault,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });
typedef $$BancoCargasSfvTableUpdateCompanionBuilder =
    BancoCargasSfvCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> nombre,
      Value<double?> picoDefault,
      Value<double?> nominalDefault,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });

class $$BancoCargasSfvTableFilterComposer
    extends Composer<_$ServiTecDatabase, $BancoCargasSfvTable> {
  $$BancoCargasSfvTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get picoDefault => $composableBuilder(
    column: $table.picoDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get nominalDefault => $composableBuilder(
    column: $table.nominalDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BancoCargasSfvTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $BancoCargasSfvTable> {
  $$BancoCargasSfvTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get picoDefault => $composableBuilder(
    column: $table.picoDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get nominalDefault => $composableBuilder(
    column: $table.nominalDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BancoCargasSfvTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $BancoCargasSfvTable> {
  $$BancoCargasSfvTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<double> get picoDefault => $composableBuilder(
    column: $table.picoDefault,
    builder: (column) => column,
  );

  GeneratedColumn<double> get nominalDefault => $composableBuilder(
    column: $table.nominalDefault,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGlobal =>
      $composableBuilder(column: $table.isGlobal, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BancoCargasSfvTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $BancoCargasSfvTable,
          BancoCargaSfv,
          $$BancoCargasSfvTableFilterComposer,
          $$BancoCargasSfvTableOrderingComposer,
          $$BancoCargasSfvTableAnnotationComposer,
          $$BancoCargasSfvTableCreateCompanionBuilder,
          $$BancoCargasSfvTableUpdateCompanionBuilder,
          (
            BancoCargaSfv,
            BaseReferences<
              _$ServiTecDatabase,
              $BancoCargasSfvTable,
              BancoCargaSfv
            >,
          ),
          BancoCargaSfv,
          PrefetchHooks Function()
        > {
  $$BancoCargasSfvTableTableManager(
    _$ServiTecDatabase db,
    $BancoCargasSfvTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BancoCargasSfvTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BancoCargasSfvTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BancoCargasSfvTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<double?> picoDefault = const Value.absent(),
                Value<double?> nominalDefault = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoCargasSfvCompanion(
                id: id,
                idGlobal: idGlobal,
                nombre: nombre,
                picoDefault: picoDefault,
                nominalDefault: nominalDefault,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String nombre,
                Value<double?> picoDefault = const Value.absent(),
                Value<double?> nominalDefault = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoCargasSfvCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                nombre: nombre,
                picoDefault: picoDefault,
                nominalDefault: nominalDefault,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BancoCargasSfvTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $BancoCargasSfvTable,
      BancoCargaSfv,
      $$BancoCargasSfvTableFilterComposer,
      $$BancoCargasSfvTableOrderingComposer,
      $$BancoCargasSfvTableAnnotationComposer,
      $$BancoCargasSfvTableCreateCompanionBuilder,
      $$BancoCargasSfvTableUpdateCompanionBuilder,
      (
        BancoCargaSfv,
        BaseReferences<_$ServiTecDatabase, $BancoCargasSfvTable, BancoCargaSfv>,
      ),
      BancoCargaSfv,
      PrefetchHooks Function()
    >;
typedef $$BancoInspeccionSfvTableCreateCompanionBuilder =
    BancoInspeccionSfvCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String etiqueta,
      required String clave,
      Value<String> tipoInput,
      Value<String?> opciones,
      Value<int> ordenDisplay,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });
typedef $$BancoInspeccionSfvTableUpdateCompanionBuilder =
    BancoInspeccionSfvCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> etiqueta,
      Value<String> clave,
      Value<String> tipoInput,
      Value<String?> opciones,
      Value<int> ordenDisplay,
      Value<bool> isGlobal,
      Value<bool> isDeleted,
      Value<String> createdAt,
    });

class $$BancoInspeccionSfvTableFilterComposer
    extends Composer<_$ServiTecDatabase, $BancoInspeccionSfvTable> {
  $$BancoInspeccionSfvTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etiqueta => $composableBuilder(
    column: $table.etiqueta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoInput => $composableBuilder(
    column: $table.tipoInput,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opciones => $composableBuilder(
    column: $table.opciones,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BancoInspeccionSfvTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $BancoInspeccionSfvTable> {
  $$BancoInspeccionSfvTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etiqueta => $composableBuilder(
    column: $table.etiqueta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoInput => $composableBuilder(
    column: $table.tipoInput,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opciones => $composableBuilder(
    column: $table.opciones,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isGlobal => $composableBuilder(
    column: $table.isGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BancoInspeccionSfvTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $BancoInspeccionSfvTable> {
  $$BancoInspeccionSfvTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get etiqueta =>
      $composableBuilder(column: $table.etiqueta, builder: (column) => column);

  GeneratedColumn<String> get clave =>
      $composableBuilder(column: $table.clave, builder: (column) => column);

  GeneratedColumn<String> get tipoInput =>
      $composableBuilder(column: $table.tipoInput, builder: (column) => column);

  GeneratedColumn<String> get opciones =>
      $composableBuilder(column: $table.opciones, builder: (column) => column);

  GeneratedColumn<int> get ordenDisplay => $composableBuilder(
    column: $table.ordenDisplay,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isGlobal =>
      $composableBuilder(column: $table.isGlobal, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BancoInspeccionSfvTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $BancoInspeccionSfvTable,
          BancoInspeccionSfvData,
          $$BancoInspeccionSfvTableFilterComposer,
          $$BancoInspeccionSfvTableOrderingComposer,
          $$BancoInspeccionSfvTableAnnotationComposer,
          $$BancoInspeccionSfvTableCreateCompanionBuilder,
          $$BancoInspeccionSfvTableUpdateCompanionBuilder,
          (
            BancoInspeccionSfvData,
            BaseReferences<
              _$ServiTecDatabase,
              $BancoInspeccionSfvTable,
              BancoInspeccionSfvData
            >,
          ),
          BancoInspeccionSfvData,
          PrefetchHooks Function()
        > {
  $$BancoInspeccionSfvTableTableManager(
    _$ServiTecDatabase db,
    $BancoInspeccionSfvTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BancoInspeccionSfvTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BancoInspeccionSfvTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BancoInspeccionSfvTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> etiqueta = const Value.absent(),
                Value<String> clave = const Value.absent(),
                Value<String> tipoInput = const Value.absent(),
                Value<String?> opciones = const Value.absent(),
                Value<int> ordenDisplay = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoInspeccionSfvCompanion(
                id: id,
                idGlobal: idGlobal,
                etiqueta: etiqueta,
                clave: clave,
                tipoInput: tipoInput,
                opciones: opciones,
                ordenDisplay: ordenDisplay,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String etiqueta,
                required String clave,
                Value<String> tipoInput = const Value.absent(),
                Value<String?> opciones = const Value.absent(),
                Value<int> ordenDisplay = const Value.absent(),
                Value<bool> isGlobal = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => BancoInspeccionSfvCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                etiqueta: etiqueta,
                clave: clave,
                tipoInput: tipoInput,
                opciones: opciones,
                ordenDisplay: ordenDisplay,
                isGlobal: isGlobal,
                isDeleted: isDeleted,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BancoInspeccionSfvTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $BancoInspeccionSfvTable,
      BancoInspeccionSfvData,
      $$BancoInspeccionSfvTableFilterComposer,
      $$BancoInspeccionSfvTableOrderingComposer,
      $$BancoInspeccionSfvTableAnnotationComposer,
      $$BancoInspeccionSfvTableCreateCompanionBuilder,
      $$BancoInspeccionSfvTableUpdateCompanionBuilder,
      (
        BancoInspeccionSfvData,
        BaseReferences<
          _$ServiTecDatabase,
          $BancoInspeccionSfvTable,
          BancoInspeccionSfvData
        >,
      ),
      BancoInspeccionSfvData,
      PrefetchHooks Function()
    >;
typedef $$InformesTecnicosTableCreateCompanionBuilder =
    InformesTecnicosCompanion Function({
      Value<int> id,
      required String codigoInforme,
      required String tecnicoIdGlobal,
      required int clienteId,
      required int sucursalId,
      required String fechaVisita,
      required String fechaInforme,
      required String tipoInforme,
      Value<String> datosEspecificosJson,
      Value<String?> pdfRutaLocal,
      Value<int> version,
      Value<String?> motivoRevision,
      Value<String?> atendidoPor,
      Value<String> tipoPlantilla,
      Value<bool> estadoSincronizacion,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });
typedef $$InformesTecnicosTableUpdateCompanionBuilder =
    InformesTecnicosCompanion Function({
      Value<int> id,
      Value<String> codigoInforme,
      Value<String> tecnicoIdGlobal,
      Value<int> clienteId,
      Value<int> sucursalId,
      Value<String> fechaVisita,
      Value<String> fechaInforme,
      Value<String> tipoInforme,
      Value<String> datosEspecificosJson,
      Value<String?> pdfRutaLocal,
      Value<int> version,
      Value<String?> motivoRevision,
      Value<String?> atendidoPor,
      Value<String> tipoPlantilla,
      Value<bool> estadoSincronizacion,
      Value<bool> isDeleted,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$InformesTecnicosTableReferences
    extends
        BaseReferences<
          _$ServiTecDatabase,
          $InformesTecnicosTable,
          InformeTecnico
        > {
  $$InformesTecnicosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ClientesTable _clienteIdTable(_$ServiTecDatabase db) =>
      db.clientes.createAlias('informes_tecnicos__cliente_id__clientes__id');

  $$ClientesTableProcessedTableManager get clienteId {
    final $_column = $_itemColumn<int>('cliente_id')!;

    final manager = $$ClientesTableTableManager(
      $_db,
      $_db.clientes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_clienteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SucursalesUbicacionesTable _sucursalIdTable(_$ServiTecDatabase db) =>
      db.sucursalesUbicaciones.createAlias(
        'informes_tecnicos__sucursal_id__sucursales_ubicaciones__id',
      );

  $$SucursalesUbicacionesTableProcessedTableManager get sucursalId {
    final $_column = $_itemColumn<int>('sucursal_id')!;

    final manager = $$SucursalesUbicacionesTableTableManager(
      $_db,
      $_db.sucursalesUbicaciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sucursalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $InformeActividadesDetallesTable,
    List<InformeActividadDetalle>
  >
  _informeActividadesDetallesRefsTable(_$ServiTecDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.informeActividadesDetalles,
        aliasName:
            'informes_tecnicos__id__informe_actividades_detalles__informe_id',
      );

  $$InformeActividadesDetallesTableProcessedTableManager
  get informeActividadesDetallesRefs {
    final manager = $$InformeActividadesDetallesTableTableManager(
      $_db,
      $_db.informeActividadesDetalles,
    ).filter((f) => f.informeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _informeActividadesDetallesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InformePreguntasRespuestasTable,
    List<InformePreguntaRespuesta>
  >
  _informePreguntasRespuestasRefsTable(_$ServiTecDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.informePreguntasRespuestas,
        aliasName:
            'informes_tecnicos__id__informe_preguntas_respuestas__informe_id',
      );

  $$InformePreguntasRespuestasTableProcessedTableManager
  get informePreguntasRespuestasRefs {
    final manager = $$InformePreguntasRespuestasTableTableManager(
      $_db,
      $_db.informePreguntasRespuestas,
    ).filter((f) => f.informeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _informePreguntasRespuestasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InformesTecnicosTableFilterComposer
    extends Composer<_$ServiTecDatabase, $InformesTecnicosTable> {
  $$InformesTecnicosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoInforme => $composableBuilder(
    column: $table.codigoInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tecnicoIdGlobal => $composableBuilder(
    column: $table.tecnicoIdGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaVisita => $composableBuilder(
    column: $table.fechaVisita,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaInforme => $composableBuilder(
    column: $table.fechaInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoInforme => $composableBuilder(
    column: $table.tipoInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get datosEspecificosJson => $composableBuilder(
    column: $table.datosEspecificosJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pdfRutaLocal => $composableBuilder(
    column: $table.pdfRutaLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get motivoRevision => $composableBuilder(
    column: $table.motivoRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get atendidoPor => $composableBuilder(
    column: $table.atendidoPor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoPlantilla => $composableBuilder(
    column: $table.tipoPlantilla,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get estadoSincronizacion => $composableBuilder(
    column: $table.estadoSincronizacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ClientesTableFilterComposer get clienteId {
    final $$ClientesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableFilterComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SucursalesUbicacionesTableFilterComposer get sucursalId {
    final $$SucursalesUbicacionesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sucursalId,
          referencedTable: $db.sucursalesUbicaciones,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SucursalesUbicacionesTableFilterComposer(
                $db: $db,
                $table: $db.sucursalesUbicaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<bool> informeActividadesDetallesRefs(
    Expression<bool> Function($$InformeActividadesDetallesTableFilterComposer f)
    f,
  ) {
    final $$InformeActividadesDetallesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informeActividadesDetalles,
          getReferencedColumn: (t) => t.informeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformeActividadesDetallesTableFilterComposer(
                $db: $db,
                $table: $db.informeActividadesDetalles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> informePreguntasRespuestasRefs(
    Expression<bool> Function($$InformePreguntasRespuestasTableFilterComposer f)
    f,
  ) {
    final $$InformePreguntasRespuestasTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informePreguntasRespuestas,
          getReferencedColumn: (t) => t.informeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformePreguntasRespuestasTableFilterComposer(
                $db: $db,
                $table: $db.informePreguntasRespuestas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InformesTecnicosTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $InformesTecnicosTable> {
  $$InformesTecnicosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoInforme => $composableBuilder(
    column: $table.codigoInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tecnicoIdGlobal => $composableBuilder(
    column: $table.tecnicoIdGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaVisita => $composableBuilder(
    column: $table.fechaVisita,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaInforme => $composableBuilder(
    column: $table.fechaInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoInforme => $composableBuilder(
    column: $table.tipoInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get datosEspecificosJson => $composableBuilder(
    column: $table.datosEspecificosJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pdfRutaLocal => $composableBuilder(
    column: $table.pdfRutaLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get motivoRevision => $composableBuilder(
    column: $table.motivoRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get atendidoPor => $composableBuilder(
    column: $table.atendidoPor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoPlantilla => $composableBuilder(
    column: $table.tipoPlantilla,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get estadoSincronizacion => $composableBuilder(
    column: $table.estadoSincronizacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ClientesTableOrderingComposer get clienteId {
    final $$ClientesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableOrderingComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SucursalesUbicacionesTableOrderingComposer get sucursalId {
    final $$SucursalesUbicacionesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sucursalId,
          referencedTable: $db.sucursalesUbicaciones,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SucursalesUbicacionesTableOrderingComposer(
                $db: $db,
                $table: $db.sucursalesUbicaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$InformesTecnicosTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $InformesTecnicosTable> {
  $$InformesTecnicosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get codigoInforme => $composableBuilder(
    column: $table.codigoInforme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tecnicoIdGlobal => $composableBuilder(
    column: $table.tecnicoIdGlobal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaVisita => $composableBuilder(
    column: $table.fechaVisita,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaInforme => $composableBuilder(
    column: $table.fechaInforme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoInforme => $composableBuilder(
    column: $table.tipoInforme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get datosEspecificosJson => $composableBuilder(
    column: $table.datosEspecificosJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pdfRutaLocal => $composableBuilder(
    column: $table.pdfRutaLocal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get motivoRevision => $composableBuilder(
    column: $table.motivoRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get atendidoPor => $composableBuilder(
    column: $table.atendidoPor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoPlantilla => $composableBuilder(
    column: $table.tipoPlantilla,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get estadoSincronizacion => $composableBuilder(
    column: $table.estadoSincronizacion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ClientesTableAnnotationComposer get clienteId {
    final $$ClientesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.clienteId,
      referencedTable: $db.clientes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ClientesTableAnnotationComposer(
            $db: $db,
            $table: $db.clientes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SucursalesUbicacionesTableAnnotationComposer get sucursalId {
    final $$SucursalesUbicacionesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sucursalId,
          referencedTable: $db.sucursalesUbicaciones,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SucursalesUbicacionesTableAnnotationComposer(
                $db: $db,
                $table: $db.sucursalesUbicaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> informeActividadesDetallesRefs<T extends Object>(
    Expression<T> Function(
      $$InformeActividadesDetallesTableAnnotationComposer a,
    )
    f,
  ) {
    final $$InformeActividadesDetallesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informeActividadesDetalles,
          getReferencedColumn: (t) => t.informeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformeActividadesDetallesTableAnnotationComposer(
                $db: $db,
                $table: $db.informeActividadesDetalles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> informePreguntasRespuestasRefs<T extends Object>(
    Expression<T> Function(
      $$InformePreguntasRespuestasTableAnnotationComposer a,
    )
    f,
  ) {
    final $$InformePreguntasRespuestasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.informePreguntasRespuestas,
          getReferencedColumn: (t) => t.informeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformePreguntasRespuestasTableAnnotationComposer(
                $db: $db,
                $table: $db.informePreguntasRespuestas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InformesTecnicosTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $InformesTecnicosTable,
          InformeTecnico,
          $$InformesTecnicosTableFilterComposer,
          $$InformesTecnicosTableOrderingComposer,
          $$InformesTecnicosTableAnnotationComposer,
          $$InformesTecnicosTableCreateCompanionBuilder,
          $$InformesTecnicosTableUpdateCompanionBuilder,
          (InformeTecnico, $$InformesTecnicosTableReferences),
          InformeTecnico,
          PrefetchHooks Function({
            bool clienteId,
            bool sucursalId,
            bool informeActividadesDetallesRefs,
            bool informePreguntasRespuestasRefs,
          })
        > {
  $$InformesTecnicosTableTableManager(
    _$ServiTecDatabase db,
    $InformesTecnicosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InformesTecnicosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InformesTecnicosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InformesTecnicosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> codigoInforme = const Value.absent(),
                Value<String> tecnicoIdGlobal = const Value.absent(),
                Value<int> clienteId = const Value.absent(),
                Value<int> sucursalId = const Value.absent(),
                Value<String> fechaVisita = const Value.absent(),
                Value<String> fechaInforme = const Value.absent(),
                Value<String> tipoInforme = const Value.absent(),
                Value<String> datosEspecificosJson = const Value.absent(),
                Value<String?> pdfRutaLocal = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String?> motivoRevision = const Value.absent(),
                Value<String?> atendidoPor = const Value.absent(),
                Value<String> tipoPlantilla = const Value.absent(),
                Value<bool> estadoSincronizacion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => InformesTecnicosCompanion(
                id: id,
                codigoInforme: codigoInforme,
                tecnicoIdGlobal: tecnicoIdGlobal,
                clienteId: clienteId,
                sucursalId: sucursalId,
                fechaVisita: fechaVisita,
                fechaInforme: fechaInforme,
                tipoInforme: tipoInforme,
                datosEspecificosJson: datosEspecificosJson,
                pdfRutaLocal: pdfRutaLocal,
                version: version,
                motivoRevision: motivoRevision,
                atendidoPor: atendidoPor,
                tipoPlantilla: tipoPlantilla,
                estadoSincronizacion: estadoSincronizacion,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String codigoInforme,
                required String tecnicoIdGlobal,
                required int clienteId,
                required int sucursalId,
                required String fechaVisita,
                required String fechaInforme,
                required String tipoInforme,
                Value<String> datosEspecificosJson = const Value.absent(),
                Value<String?> pdfRutaLocal = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String?> motivoRevision = const Value.absent(),
                Value<String?> atendidoPor = const Value.absent(),
                Value<String> tipoPlantilla = const Value.absent(),
                Value<bool> estadoSincronizacion = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => InformesTecnicosCompanion.insert(
                id: id,
                codigoInforme: codigoInforme,
                tecnicoIdGlobal: tecnicoIdGlobal,
                clienteId: clienteId,
                sucursalId: sucursalId,
                fechaVisita: fechaVisita,
                fechaInforme: fechaInforme,
                tipoInforme: tipoInforme,
                datosEspecificosJson: datosEspecificosJson,
                pdfRutaLocal: pdfRutaLocal,
                version: version,
                motivoRevision: motivoRevision,
                atendidoPor: atendidoPor,
                tipoPlantilla: tipoPlantilla,
                estadoSincronizacion: estadoSincronizacion,
                isDeleted: isDeleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InformesTecnicosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                clienteId = false,
                sucursalId = false,
                informeActividadesDetallesRefs = false,
                informePreguntasRespuestasRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (informeActividadesDetallesRefs)
                      db.informeActividadesDetalles,
                    if (informePreguntasRespuestasRefs)
                      db.informePreguntasRespuestas,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (clienteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.clienteId,
                                    referencedTable:
                                        $$InformesTecnicosTableReferences
                                            ._clienteIdTable(db),
                                    referencedColumn:
                                        $$InformesTecnicosTableReferences
                                            ._clienteIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (sucursalId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sucursalId,
                                    referencedTable:
                                        $$InformesTecnicosTableReferences
                                            ._sucursalIdTable(db),
                                    referencedColumn:
                                        $$InformesTecnicosTableReferences
                                            ._sucursalIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (informeActividadesDetallesRefs)
                        await $_getPrefetchedData<
                          InformeTecnico,
                          $InformesTecnicosTable,
                          InformeActividadDetalle
                        >(
                          currentTable: table,
                          referencedTable: $$InformesTecnicosTableReferences
                              ._informeActividadesDetallesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InformesTecnicosTableReferences(
                                db,
                                table,
                                p0,
                              ).informeActividadesDetallesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.informeId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (informePreguntasRespuestasRefs)
                        await $_getPrefetchedData<
                          InformeTecnico,
                          $InformesTecnicosTable,
                          InformePreguntaRespuesta
                        >(
                          currentTable: table,
                          referencedTable: $$InformesTecnicosTableReferences
                              ._informePreguntasRespuestasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InformesTecnicosTableReferences(
                                db,
                                table,
                                p0,
                              ).informePreguntasRespuestasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.informeId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InformesTecnicosTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $InformesTecnicosTable,
      InformeTecnico,
      $$InformesTecnicosTableFilterComposer,
      $$InformesTecnicosTableOrderingComposer,
      $$InformesTecnicosTableAnnotationComposer,
      $$InformesTecnicosTableCreateCompanionBuilder,
      $$InformesTecnicosTableUpdateCompanionBuilder,
      (InformeTecnico, $$InformesTecnicosTableReferences),
      InformeTecnico,
      PrefetchHooks Function({
        bool clienteId,
        bool sucursalId,
        bool informeActividadesDetallesRefs,
        bool informePreguntasRespuestasRefs,
      })
    >;
typedef $$InformeActividadesDetallesTableCreateCompanionBuilder =
    InformeActividadesDetallesCompanion Function({
      Value<int> id,
      required int informeId,
      required int actividadId,
      required String observacion,
      Value<String> createdAt,
    });
typedef $$InformeActividadesDetallesTableUpdateCompanionBuilder =
    InformeActividadesDetallesCompanion Function({
      Value<int> id,
      Value<int> informeId,
      Value<int> actividadId,
      Value<String> observacion,
      Value<String> createdAt,
    });

final class $$InformeActividadesDetallesTableReferences
    extends
        BaseReferences<
          _$ServiTecDatabase,
          $InformeActividadesDetallesTable,
          InformeActividadDetalle
        > {
  $$InformeActividadesDetallesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InformesTecnicosTable _informeIdTable(_$ServiTecDatabase db) =>
      db.informesTecnicos.createAlias(
        'informe_actividades_detalles__informe_id__informes_tecnicos__id',
      );

  $$InformesTecnicosTableProcessedTableManager get informeId {
    final $_column = $_itemColumn<int>('informe_id')!;

    final manager = $$InformesTecnicosTableTableManager(
      $_db,
      $_db.informesTecnicos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_informeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BancoActividadesTable _actividadIdTable(_$ServiTecDatabase db) =>
      db.bancoActividades.createAlias(
        'informe_actividades_detalles__actividad_id__banco_actividades__id',
      );

  $$BancoActividadesTableProcessedTableManager get actividadId {
    final $_column = $_itemColumn<int>('actividad_id')!;

    final manager = $$BancoActividadesTableTableManager(
      $_db,
      $_db.bancoActividades,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_actividadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ActividadesEvidenciasFotosTable,
    List<ActividadEvidenciaFoto>
  >
  _actividadesEvidenciasFotosRefsTable(
    _$ServiTecDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.actividadesEvidenciasFotos,
    aliasName:
        'informe_actividades_detalles__id__actividades_evidencias_fotos__informe_actividad_id',
  );

  $$ActividadesEvidenciasFotosTableProcessedTableManager
  get actividadesEvidenciasFotosRefs {
    final manager =
        $$ActividadesEvidenciasFotosTableTableManager(
          $_db,
          $_db.actividadesEvidenciasFotos,
        ).filter(
          (f) => f.informeActividadId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _actividadesEvidenciasFotosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InformeActividadesDetallesTableFilterComposer
    extends Composer<_$ServiTecDatabase, $InformeActividadesDetallesTable> {
  $$InformeActividadesDetallesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacion => $composableBuilder(
    column: $table.observacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InformesTecnicosTableFilterComposer get informeId {
    final $$InformesTecnicosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.informeId,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableFilterComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BancoActividadesTableFilterComposer get actividadId {
    final $$BancoActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actividadId,
      referencedTable: $db.bancoActividades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BancoActividadesTableFilterComposer(
            $db: $db,
            $table: $db.bancoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> actividadesEvidenciasFotosRefs(
    Expression<bool> Function($$ActividadesEvidenciasFotosTableFilterComposer f)
    f,
  ) {
    final $$ActividadesEvidenciasFotosTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.actividadesEvidenciasFotos,
          getReferencedColumn: (t) => t.informeActividadId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActividadesEvidenciasFotosTableFilterComposer(
                $db: $db,
                $table: $db.actividadesEvidenciasFotos,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InformeActividadesDetallesTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $InformeActividadesDetallesTable> {
  $$InformeActividadesDetallesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacion => $composableBuilder(
    column: $table.observacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InformesTecnicosTableOrderingComposer get informeId {
    final $$InformesTecnicosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.informeId,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableOrderingComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BancoActividadesTableOrderingComposer get actividadId {
    final $$BancoActividadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actividadId,
      referencedTable: $db.bancoActividades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BancoActividadesTableOrderingComposer(
            $db: $db,
            $table: $db.bancoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InformeActividadesDetallesTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $InformeActividadesDetallesTable> {
  $$InformeActividadesDetallesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get observacion => $composableBuilder(
    column: $table.observacion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$InformesTecnicosTableAnnotationComposer get informeId {
    final $$InformesTecnicosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.informeId,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableAnnotationComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BancoActividadesTableAnnotationComposer get actividadId {
    final $$BancoActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.actividadId,
      referencedTable: $db.bancoActividades,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BancoActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.bancoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> actividadesEvidenciasFotosRefs<T extends Object>(
    Expression<T> Function(
      $$ActividadesEvidenciasFotosTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ActividadesEvidenciasFotosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.actividadesEvidenciasFotos,
          getReferencedColumn: (t) => t.informeActividadId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ActividadesEvidenciasFotosTableAnnotationComposer(
                $db: $db,
                $table: $db.actividadesEvidenciasFotos,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$InformeActividadesDetallesTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $InformeActividadesDetallesTable,
          InformeActividadDetalle,
          $$InformeActividadesDetallesTableFilterComposer,
          $$InformeActividadesDetallesTableOrderingComposer,
          $$InformeActividadesDetallesTableAnnotationComposer,
          $$InformeActividadesDetallesTableCreateCompanionBuilder,
          $$InformeActividadesDetallesTableUpdateCompanionBuilder,
          (
            InformeActividadDetalle,
            $$InformeActividadesDetallesTableReferences,
          ),
          InformeActividadDetalle,
          PrefetchHooks Function({
            bool informeId,
            bool actividadId,
            bool actividadesEvidenciasFotosRefs,
          })
        > {
  $$InformeActividadesDetallesTableTableManager(
    _$ServiTecDatabase db,
    $InformeActividadesDetallesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InformeActividadesDetallesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InformeActividadesDetallesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InformeActividadesDetallesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> informeId = const Value.absent(),
                Value<int> actividadId = const Value.absent(),
                Value<String> observacion = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => InformeActividadesDetallesCompanion(
                id: id,
                informeId: informeId,
                actividadId: actividadId,
                observacion: observacion,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int informeId,
                required int actividadId,
                required String observacion,
                Value<String> createdAt = const Value.absent(),
              }) => InformeActividadesDetallesCompanion.insert(
                id: id,
                informeId: informeId,
                actividadId: actividadId,
                observacion: observacion,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InformeActividadesDetallesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                informeId = false,
                actividadId = false,
                actividadesEvidenciasFotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (actividadesEvidenciasFotosRefs)
                      db.actividadesEvidenciasFotos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (informeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.informeId,
                                    referencedTable:
                                        $$InformeActividadesDetallesTableReferences
                                            ._informeIdTable(db),
                                    referencedColumn:
                                        $$InformeActividadesDetallesTableReferences
                                            ._informeIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (actividadId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.actividadId,
                                    referencedTable:
                                        $$InformeActividadesDetallesTableReferences
                                            ._actividadIdTable(db),
                                    referencedColumn:
                                        $$InformeActividadesDetallesTableReferences
                                            ._actividadIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (actividadesEvidenciasFotosRefs)
                        await $_getPrefetchedData<
                          InformeActividadDetalle,
                          $InformeActividadesDetallesTable,
                          ActividadEvidenciaFoto
                        >(
                          currentTable: table,
                          referencedTable:
                              $$InformeActividadesDetallesTableReferences
                                  ._actividadesEvidenciasFotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InformeActividadesDetallesTableReferences(
                                db,
                                table,
                                p0,
                              ).actividadesEvidenciasFotosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.informeActividadId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InformeActividadesDetallesTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $InformeActividadesDetallesTable,
      InformeActividadDetalle,
      $$InformeActividadesDetallesTableFilterComposer,
      $$InformeActividadesDetallesTableOrderingComposer,
      $$InformeActividadesDetallesTableAnnotationComposer,
      $$InformeActividadesDetallesTableCreateCompanionBuilder,
      $$InformeActividadesDetallesTableUpdateCompanionBuilder,
      (InformeActividadDetalle, $$InformeActividadesDetallesTableReferences),
      InformeActividadDetalle,
      PrefetchHooks Function({
        bool informeId,
        bool actividadId,
        bool actividadesEvidenciasFotosRefs,
      })
    >;
typedef $$ActividadesEvidenciasFotosTableCreateCompanionBuilder =
    ActividadesEvidenciasFotosCompanion Function({
      Value<int> id,
      required int informeActividadId,
      required String rutaFotoDispositivo,
      Value<String?> rutaCloudinary,
      Value<bool> isSynced,
      Value<String> createdAt,
    });
typedef $$ActividadesEvidenciasFotosTableUpdateCompanionBuilder =
    ActividadesEvidenciasFotosCompanion Function({
      Value<int> id,
      Value<int> informeActividadId,
      Value<String> rutaFotoDispositivo,
      Value<String?> rutaCloudinary,
      Value<bool> isSynced,
      Value<String> createdAt,
    });

final class $$ActividadesEvidenciasFotosTableReferences
    extends
        BaseReferences<
          _$ServiTecDatabase,
          $ActividadesEvidenciasFotosTable,
          ActividadEvidenciaFoto
        > {
  $$ActividadesEvidenciasFotosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InformeActividadesDetallesTable _informeActividadIdTable(
    _$ServiTecDatabase db,
  ) => db.informeActividadesDetalles.createAlias(
    'actividades_evidencias_fotos__informe_actividad_id__informe_actividades_detalles__id',
  );

  $$InformeActividadesDetallesTableProcessedTableManager
  get informeActividadId {
    final $_column = $_itemColumn<int>('informe_actividad_id')!;

    final manager = $$InformeActividadesDetallesTableTableManager(
      $_db,
      $_db.informeActividadesDetalles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_informeActividadIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ActividadesEvidenciasFotosTableFilterComposer
    extends Composer<_$ServiTecDatabase, $ActividadesEvidenciasFotosTable> {
  $$ActividadesEvidenciasFotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rutaFotoDispositivo => $composableBuilder(
    column: $table.rutaFotoDispositivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rutaCloudinary => $composableBuilder(
    column: $table.rutaCloudinary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InformeActividadesDetallesTableFilterComposer get informeActividadId {
    final $$InformeActividadesDetallesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.informeActividadId,
          referencedTable: $db.informeActividadesDetalles,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformeActividadesDetallesTableFilterComposer(
                $db: $db,
                $table: $db.informeActividadesDetalles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ActividadesEvidenciasFotosTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $ActividadesEvidenciasFotosTable> {
  $$ActividadesEvidenciasFotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rutaFotoDispositivo => $composableBuilder(
    column: $table.rutaFotoDispositivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rutaCloudinary => $composableBuilder(
    column: $table.rutaCloudinary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InformeActividadesDetallesTableOrderingComposer get informeActividadId {
    final $$InformeActividadesDetallesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.informeActividadId,
          referencedTable: $db.informeActividadesDetalles,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformeActividadesDetallesTableOrderingComposer(
                $db: $db,
                $table: $db.informeActividadesDetalles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ActividadesEvidenciasFotosTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $ActividadesEvidenciasFotosTable> {
  $$ActividadesEvidenciasFotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get rutaFotoDispositivo => $composableBuilder(
    column: $table.rutaFotoDispositivo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rutaCloudinary => $composableBuilder(
    column: $table.rutaCloudinary,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$InformeActividadesDetallesTableAnnotationComposer get informeActividadId {
    final $$InformeActividadesDetallesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.informeActividadId,
          referencedTable: $db.informeActividadesDetalles,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InformeActividadesDetallesTableAnnotationComposer(
                $db: $db,
                $table: $db.informeActividadesDetalles,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ActividadesEvidenciasFotosTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $ActividadesEvidenciasFotosTable,
          ActividadEvidenciaFoto,
          $$ActividadesEvidenciasFotosTableFilterComposer,
          $$ActividadesEvidenciasFotosTableOrderingComposer,
          $$ActividadesEvidenciasFotosTableAnnotationComposer,
          $$ActividadesEvidenciasFotosTableCreateCompanionBuilder,
          $$ActividadesEvidenciasFotosTableUpdateCompanionBuilder,
          (ActividadEvidenciaFoto, $$ActividadesEvidenciasFotosTableReferences),
          ActividadEvidenciaFoto,
          PrefetchHooks Function({bool informeActividadId})
        > {
  $$ActividadesEvidenciasFotosTableTableManager(
    _$ServiTecDatabase db,
    $ActividadesEvidenciasFotosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActividadesEvidenciasFotosTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ActividadesEvidenciasFotosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ActividadesEvidenciasFotosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> informeActividadId = const Value.absent(),
                Value<String> rutaFotoDispositivo = const Value.absent(),
                Value<String?> rutaCloudinary = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => ActividadesEvidenciasFotosCompanion(
                id: id,
                informeActividadId: informeActividadId,
                rutaFotoDispositivo: rutaFotoDispositivo,
                rutaCloudinary: rutaCloudinary,
                isSynced: isSynced,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int informeActividadId,
                required String rutaFotoDispositivo,
                Value<String?> rutaCloudinary = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => ActividadesEvidenciasFotosCompanion.insert(
                id: id,
                informeActividadId: informeActividadId,
                rutaFotoDispositivo: rutaFotoDispositivo,
                rutaCloudinary: rutaCloudinary,
                isSynced: isSynced,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ActividadesEvidenciasFotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({informeActividadId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (informeActividadId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.informeActividadId,
                                referencedTable:
                                    $$ActividadesEvidenciasFotosTableReferences
                                        ._informeActividadIdTable(db),
                                referencedColumn:
                                    $$ActividadesEvidenciasFotosTableReferences
                                        ._informeActividadIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ActividadesEvidenciasFotosTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $ActividadesEvidenciasFotosTable,
      ActividadEvidenciaFoto,
      $$ActividadesEvidenciasFotosTableFilterComposer,
      $$ActividadesEvidenciasFotosTableOrderingComposer,
      $$ActividadesEvidenciasFotosTableAnnotationComposer,
      $$ActividadesEvidenciasFotosTableCreateCompanionBuilder,
      $$ActividadesEvidenciasFotosTableUpdateCompanionBuilder,
      (ActividadEvidenciaFoto, $$ActividadesEvidenciasFotosTableReferences),
      ActividadEvidenciaFoto,
      PrefetchHooks Function({bool informeActividadId})
    >;
typedef $$InformePreguntasRespuestasTableCreateCompanionBuilder =
    InformePreguntasRespuestasCompanion Function({
      Value<int> id,
      required int informeId,
      required int preguntaId,
      Value<String?> respuestaTexto,
      Value<double?> respuestaNumerica,
      Value<String?> respuestaSeleccion,
      Value<String?> evidenciaFotoPath,
      Value<bool?> isCumple,
      Value<String?> observacion,
      Value<String> createdAt,
    });
typedef $$InformePreguntasRespuestasTableUpdateCompanionBuilder =
    InformePreguntasRespuestasCompanion Function({
      Value<int> id,
      Value<int> informeId,
      Value<int> preguntaId,
      Value<String?> respuestaTexto,
      Value<double?> respuestaNumerica,
      Value<String?> respuestaSeleccion,
      Value<String?> evidenciaFotoPath,
      Value<bool?> isCumple,
      Value<String?> observacion,
      Value<String> createdAt,
    });

final class $$InformePreguntasRespuestasTableReferences
    extends
        BaseReferences<
          _$ServiTecDatabase,
          $InformePreguntasRespuestasTable,
          InformePreguntaRespuesta
        > {
  $$InformePreguntasRespuestasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $InformesTecnicosTable _informeIdTable(_$ServiTecDatabase db) =>
      db.informesTecnicos.createAlias(
        'informe_preguntas_respuestas__informe_id__informes_tecnicos__id',
      );

  $$InformesTecnicosTableProcessedTableManager get informeId {
    final $_column = $_itemColumn<int>('informe_id')!;

    final manager = $$InformesTecnicosTableTableManager(
      $_db,
      $_db.informesTecnicos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_informeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BancoPreguntasTable _preguntaIdTable(_$ServiTecDatabase db) =>
      db.bancoPreguntas.createAlias(
        'informe_preguntas_respuestas__pregunta_id__banco_preguntas__id',
      );

  $$BancoPreguntasTableProcessedTableManager get preguntaId {
    final $_column = $_itemColumn<int>('pregunta_id')!;

    final manager = $$BancoPreguntasTableTableManager(
      $_db,
      $_db.bancoPreguntas,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_preguntaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InformePreguntasRespuestasTableFilterComposer
    extends Composer<_$ServiTecDatabase, $InformePreguntasRespuestasTable> {
  $$InformePreguntasRespuestasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get respuestaTexto => $composableBuilder(
    column: $table.respuestaTexto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get respuestaNumerica => $composableBuilder(
    column: $table.respuestaNumerica,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get respuestaSeleccion => $composableBuilder(
    column: $table.respuestaSeleccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evidenciaFotoPath => $composableBuilder(
    column: $table.evidenciaFotoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCumple => $composableBuilder(
    column: $table.isCumple,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacion => $composableBuilder(
    column: $table.observacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$InformesTecnicosTableFilterComposer get informeId {
    final $$InformesTecnicosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.informeId,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableFilterComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BancoPreguntasTableFilterComposer get preguntaId {
    final $$BancoPreguntasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.bancoPreguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BancoPreguntasTableFilterComposer(
            $db: $db,
            $table: $db.bancoPreguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InformePreguntasRespuestasTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $InformePreguntasRespuestasTable> {
  $$InformePreguntasRespuestasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get respuestaTexto => $composableBuilder(
    column: $table.respuestaTexto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get respuestaNumerica => $composableBuilder(
    column: $table.respuestaNumerica,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get respuestaSeleccion => $composableBuilder(
    column: $table.respuestaSeleccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evidenciaFotoPath => $composableBuilder(
    column: $table.evidenciaFotoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCumple => $composableBuilder(
    column: $table.isCumple,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacion => $composableBuilder(
    column: $table.observacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$InformesTecnicosTableOrderingComposer get informeId {
    final $$InformesTecnicosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.informeId,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableOrderingComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BancoPreguntasTableOrderingComposer get preguntaId {
    final $$BancoPreguntasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.bancoPreguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BancoPreguntasTableOrderingComposer(
            $db: $db,
            $table: $db.bancoPreguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InformePreguntasRespuestasTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $InformePreguntasRespuestasTable> {
  $$InformePreguntasRespuestasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get respuestaTexto => $composableBuilder(
    column: $table.respuestaTexto,
    builder: (column) => column,
  );

  GeneratedColumn<double> get respuestaNumerica => $composableBuilder(
    column: $table.respuestaNumerica,
    builder: (column) => column,
  );

  GeneratedColumn<String> get respuestaSeleccion => $composableBuilder(
    column: $table.respuestaSeleccion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get evidenciaFotoPath => $composableBuilder(
    column: $table.evidenciaFotoPath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCumple =>
      $composableBuilder(column: $table.isCumple, builder: (column) => column);

  GeneratedColumn<String> get observacion => $composableBuilder(
    column: $table.observacion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$InformesTecnicosTableAnnotationComposer get informeId {
    final $$InformesTecnicosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.informeId,
      referencedTable: $db.informesTecnicos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InformesTecnicosTableAnnotationComposer(
            $db: $db,
            $table: $db.informesTecnicos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BancoPreguntasTableAnnotationComposer get preguntaId {
    final $$BancoPreguntasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.preguntaId,
      referencedTable: $db.bancoPreguntas,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BancoPreguntasTableAnnotationComposer(
            $db: $db,
            $table: $db.bancoPreguntas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InformePreguntasRespuestasTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $InformePreguntasRespuestasTable,
          InformePreguntaRespuesta,
          $$InformePreguntasRespuestasTableFilterComposer,
          $$InformePreguntasRespuestasTableOrderingComposer,
          $$InformePreguntasRespuestasTableAnnotationComposer,
          $$InformePreguntasRespuestasTableCreateCompanionBuilder,
          $$InformePreguntasRespuestasTableUpdateCompanionBuilder,
          (
            InformePreguntaRespuesta,
            $$InformePreguntasRespuestasTableReferences,
          ),
          InformePreguntaRespuesta,
          PrefetchHooks Function({bool informeId, bool preguntaId})
        > {
  $$InformePreguntasRespuestasTableTableManager(
    _$ServiTecDatabase db,
    $InformePreguntasRespuestasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InformePreguntasRespuestasTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InformePreguntasRespuestasTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InformePreguntasRespuestasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> informeId = const Value.absent(),
                Value<int> preguntaId = const Value.absent(),
                Value<String?> respuestaTexto = const Value.absent(),
                Value<double?> respuestaNumerica = const Value.absent(),
                Value<String?> respuestaSeleccion = const Value.absent(),
                Value<String?> evidenciaFotoPath = const Value.absent(),
                Value<bool?> isCumple = const Value.absent(),
                Value<String?> observacion = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => InformePreguntasRespuestasCompanion(
                id: id,
                informeId: informeId,
                preguntaId: preguntaId,
                respuestaTexto: respuestaTexto,
                respuestaNumerica: respuestaNumerica,
                respuestaSeleccion: respuestaSeleccion,
                evidenciaFotoPath: evidenciaFotoPath,
                isCumple: isCumple,
                observacion: observacion,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int informeId,
                required int preguntaId,
                Value<String?> respuestaTexto = const Value.absent(),
                Value<double?> respuestaNumerica = const Value.absent(),
                Value<String?> respuestaSeleccion = const Value.absent(),
                Value<String?> evidenciaFotoPath = const Value.absent(),
                Value<bool?> isCumple = const Value.absent(),
                Value<String?> observacion = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
              }) => InformePreguntasRespuestasCompanion.insert(
                id: id,
                informeId: informeId,
                preguntaId: preguntaId,
                respuestaTexto: respuestaTexto,
                respuestaNumerica: respuestaNumerica,
                respuestaSeleccion: respuestaSeleccion,
                evidenciaFotoPath: evidenciaFotoPath,
                isCumple: isCumple,
                observacion: observacion,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InformePreguntasRespuestasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({informeId = false, preguntaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (informeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.informeId,
                                referencedTable:
                                    $$InformePreguntasRespuestasTableReferences
                                        ._informeIdTable(db),
                                referencedColumn:
                                    $$InformePreguntasRespuestasTableReferences
                                        ._informeIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (preguntaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.preguntaId,
                                referencedTable:
                                    $$InformePreguntasRespuestasTableReferences
                                        ._preguntaIdTable(db),
                                referencedColumn:
                                    $$InformePreguntasRespuestasTableReferences
                                        ._preguntaIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$InformePreguntasRespuestasTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $InformePreguntasRespuestasTable,
      InformePreguntaRespuesta,
      $$InformePreguntasRespuestasTableFilterComposer,
      $$InformePreguntasRespuestasTableOrderingComposer,
      $$InformePreguntasRespuestasTableAnnotationComposer,
      $$InformePreguntasRespuestasTableCreateCompanionBuilder,
      $$InformePreguntasRespuestasTableUpdateCompanionBuilder,
      (InformePreguntaRespuesta, $$InformePreguntasRespuestasTableReferences),
      InformePreguntaRespuesta,
      PrefetchHooks Function({bool informeId, bool preguntaId})
    >;
typedef $$DatosEmpresaConfiguracionTableCreateCompanionBuilder =
    DatosEmpresaConfiguracionCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      required String razonSocial,
      required String rucEmpresa,
      required String direccionFiscal,
      Value<String?> telefonoPrincipal,
      Value<String?> telefonoSecundario,
      Value<String?> emailCorporativo,
      Value<String?> sitioWeb,
      Value<String?> logoUrl,
      Value<String?> logoLocalPath,
      Value<String?> representanteLegal,
      Value<String?> firmaAutorizadaNombre,
      Value<String?> firmaAutorizadaCargo,
      Value<String?> emailSalidaReportes,
      Value<String?> firmaDigitalPath,
      Value<String?> colorPrimario,
      Value<String?> colorSecundario,
      Value<String?> footerTexto,
      Value<String?> footerImagenPath,
      Value<bool> textoSuave,
      Value<bool> validarDocumentos,
      Value<bool> footerActivo,
      Value<bool> isSynced,
      Value<String> updatedAt,
    });
typedef $$DatosEmpresaConfiguracionTableUpdateCompanionBuilder =
    DatosEmpresaConfiguracionCompanion Function({
      Value<int> id,
      Value<String?> idGlobal,
      Value<String> razonSocial,
      Value<String> rucEmpresa,
      Value<String> direccionFiscal,
      Value<String?> telefonoPrincipal,
      Value<String?> telefonoSecundario,
      Value<String?> emailCorporativo,
      Value<String?> sitioWeb,
      Value<String?> logoUrl,
      Value<String?> logoLocalPath,
      Value<String?> representanteLegal,
      Value<String?> firmaAutorizadaNombre,
      Value<String?> firmaAutorizadaCargo,
      Value<String?> emailSalidaReportes,
      Value<String?> firmaDigitalPath,
      Value<String?> colorPrimario,
      Value<String?> colorSecundario,
      Value<String?> footerTexto,
      Value<String?> footerImagenPath,
      Value<bool> textoSuave,
      Value<bool> validarDocumentos,
      Value<bool> footerActivo,
      Value<bool> isSynced,
      Value<String> updatedAt,
    });

class $$DatosEmpresaConfiguracionTableFilterComposer
    extends Composer<_$ServiTecDatabase, $DatosEmpresaConfiguracionTable> {
  $$DatosEmpresaConfiguracionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get razonSocial => $composableBuilder(
    column: $table.razonSocial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rucEmpresa => $composableBuilder(
    column: $table.rucEmpresa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direccionFiscal => $composableBuilder(
    column: $table.direccionFiscal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefonoPrincipal => $composableBuilder(
    column: $table.telefonoPrincipal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefonoSecundario => $composableBuilder(
    column: $table.telefonoSecundario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emailCorporativo => $composableBuilder(
    column: $table.emailCorporativo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sitioWeb => $composableBuilder(
    column: $table.sitioWeb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoUrl => $composableBuilder(
    column: $table.logoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoLocalPath => $composableBuilder(
    column: $table.logoLocalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get representanteLegal => $composableBuilder(
    column: $table.representanteLegal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firmaAutorizadaNombre => $composableBuilder(
    column: $table.firmaAutorizadaNombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firmaAutorizadaCargo => $composableBuilder(
    column: $table.firmaAutorizadaCargo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emailSalidaReportes => $composableBuilder(
    column: $table.emailSalidaReportes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firmaDigitalPath => $composableBuilder(
    column: $table.firmaDigitalPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorPrimario => $composableBuilder(
    column: $table.colorPrimario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorSecundario => $composableBuilder(
    column: $table.colorSecundario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get footerTexto => $composableBuilder(
    column: $table.footerTexto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get footerImagenPath => $composableBuilder(
    column: $table.footerImagenPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get textoSuave => $composableBuilder(
    column: $table.textoSuave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get validarDocumentos => $composableBuilder(
    column: $table.validarDocumentos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get footerActivo => $composableBuilder(
    column: $table.footerActivo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DatosEmpresaConfiguracionTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $DatosEmpresaConfiguracionTable> {
  $$DatosEmpresaConfiguracionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobal => $composableBuilder(
    column: $table.idGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get razonSocial => $composableBuilder(
    column: $table.razonSocial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rucEmpresa => $composableBuilder(
    column: $table.rucEmpresa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direccionFiscal => $composableBuilder(
    column: $table.direccionFiscal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefonoPrincipal => $composableBuilder(
    column: $table.telefonoPrincipal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefonoSecundario => $composableBuilder(
    column: $table.telefonoSecundario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emailCorporativo => $composableBuilder(
    column: $table.emailCorporativo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sitioWeb => $composableBuilder(
    column: $table.sitioWeb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoUrl => $composableBuilder(
    column: $table.logoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoLocalPath => $composableBuilder(
    column: $table.logoLocalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get representanteLegal => $composableBuilder(
    column: $table.representanteLegal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firmaAutorizadaNombre => $composableBuilder(
    column: $table.firmaAutorizadaNombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firmaAutorizadaCargo => $composableBuilder(
    column: $table.firmaAutorizadaCargo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emailSalidaReportes => $composableBuilder(
    column: $table.emailSalidaReportes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firmaDigitalPath => $composableBuilder(
    column: $table.firmaDigitalPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorPrimario => $composableBuilder(
    column: $table.colorPrimario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorSecundario => $composableBuilder(
    column: $table.colorSecundario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get footerTexto => $composableBuilder(
    column: $table.footerTexto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get footerImagenPath => $composableBuilder(
    column: $table.footerImagenPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get textoSuave => $composableBuilder(
    column: $table.textoSuave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get validarDocumentos => $composableBuilder(
    column: $table.validarDocumentos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get footerActivo => $composableBuilder(
    column: $table.footerActivo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DatosEmpresaConfiguracionTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $DatosEmpresaConfiguracionTable> {
  $$DatosEmpresaConfiguracionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobal =>
      $composableBuilder(column: $table.idGlobal, builder: (column) => column);

  GeneratedColumn<String> get razonSocial => $composableBuilder(
    column: $table.razonSocial,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rucEmpresa => $composableBuilder(
    column: $table.rucEmpresa,
    builder: (column) => column,
  );

  GeneratedColumn<String> get direccionFiscal => $composableBuilder(
    column: $table.direccionFiscal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get telefonoPrincipal => $composableBuilder(
    column: $table.telefonoPrincipal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get telefonoSecundario => $composableBuilder(
    column: $table.telefonoSecundario,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emailCorporativo => $composableBuilder(
    column: $table.emailCorporativo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sitioWeb =>
      $composableBuilder(column: $table.sitioWeb, builder: (column) => column);

  GeneratedColumn<String> get logoUrl =>
      $composableBuilder(column: $table.logoUrl, builder: (column) => column);

  GeneratedColumn<String> get logoLocalPath => $composableBuilder(
    column: $table.logoLocalPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get representanteLegal => $composableBuilder(
    column: $table.representanteLegal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get firmaAutorizadaNombre => $composableBuilder(
    column: $table.firmaAutorizadaNombre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get firmaAutorizadaCargo => $composableBuilder(
    column: $table.firmaAutorizadaCargo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emailSalidaReportes => $composableBuilder(
    column: $table.emailSalidaReportes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get firmaDigitalPath => $composableBuilder(
    column: $table.firmaDigitalPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorPrimario => $composableBuilder(
    column: $table.colorPrimario,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorSecundario => $composableBuilder(
    column: $table.colorSecundario,
    builder: (column) => column,
  );

  GeneratedColumn<String> get footerTexto => $composableBuilder(
    column: $table.footerTexto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get footerImagenPath => $composableBuilder(
    column: $table.footerImagenPath,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get textoSuave => $composableBuilder(
    column: $table.textoSuave,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get validarDocumentos => $composableBuilder(
    column: $table.validarDocumentos,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get footerActivo => $composableBuilder(
    column: $table.footerActivo,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$DatosEmpresaConfiguracionTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $DatosEmpresaConfiguracionTable,
          DatoEmpresaConfiguracion,
          $$DatosEmpresaConfiguracionTableFilterComposer,
          $$DatosEmpresaConfiguracionTableOrderingComposer,
          $$DatosEmpresaConfiguracionTableAnnotationComposer,
          $$DatosEmpresaConfiguracionTableCreateCompanionBuilder,
          $$DatosEmpresaConfiguracionTableUpdateCompanionBuilder,
          (
            DatoEmpresaConfiguracion,
            BaseReferences<
              _$ServiTecDatabase,
              $DatosEmpresaConfiguracionTable,
              DatoEmpresaConfiguracion
            >,
          ),
          DatoEmpresaConfiguracion,
          PrefetchHooks Function()
        > {
  $$DatosEmpresaConfiguracionTableTableManager(
    _$ServiTecDatabase db,
    $DatosEmpresaConfiguracionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DatosEmpresaConfiguracionTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DatosEmpresaConfiguracionTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DatosEmpresaConfiguracionTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                Value<String> razonSocial = const Value.absent(),
                Value<String> rucEmpresa = const Value.absent(),
                Value<String> direccionFiscal = const Value.absent(),
                Value<String?> telefonoPrincipal = const Value.absent(),
                Value<String?> telefonoSecundario = const Value.absent(),
                Value<String?> emailCorporativo = const Value.absent(),
                Value<String?> sitioWeb = const Value.absent(),
                Value<String?> logoUrl = const Value.absent(),
                Value<String?> logoLocalPath = const Value.absent(),
                Value<String?> representanteLegal = const Value.absent(),
                Value<String?> firmaAutorizadaNombre = const Value.absent(),
                Value<String?> firmaAutorizadaCargo = const Value.absent(),
                Value<String?> emailSalidaReportes = const Value.absent(),
                Value<String?> firmaDigitalPath = const Value.absent(),
                Value<String?> colorPrimario = const Value.absent(),
                Value<String?> colorSecundario = const Value.absent(),
                Value<String?> footerTexto = const Value.absent(),
                Value<String?> footerImagenPath = const Value.absent(),
                Value<bool> textoSuave = const Value.absent(),
                Value<bool> validarDocumentos = const Value.absent(),
                Value<bool> footerActivo = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => DatosEmpresaConfiguracionCompanion(
                id: id,
                idGlobal: idGlobal,
                razonSocial: razonSocial,
                rucEmpresa: rucEmpresa,
                direccionFiscal: direccionFiscal,
                telefonoPrincipal: telefonoPrincipal,
                telefonoSecundario: telefonoSecundario,
                emailCorporativo: emailCorporativo,
                sitioWeb: sitioWeb,
                logoUrl: logoUrl,
                logoLocalPath: logoLocalPath,
                representanteLegal: representanteLegal,
                firmaAutorizadaNombre: firmaAutorizadaNombre,
                firmaAutorizadaCargo: firmaAutorizadaCargo,
                emailSalidaReportes: emailSalidaReportes,
                firmaDigitalPath: firmaDigitalPath,
                colorPrimario: colorPrimario,
                colorSecundario: colorSecundario,
                footerTexto: footerTexto,
                footerImagenPath: footerImagenPath,
                textoSuave: textoSuave,
                validarDocumentos: validarDocumentos,
                footerActivo: footerActivo,
                isSynced: isSynced,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> idGlobal = const Value.absent(),
                required String razonSocial,
                required String rucEmpresa,
                required String direccionFiscal,
                Value<String?> telefonoPrincipal = const Value.absent(),
                Value<String?> telefonoSecundario = const Value.absent(),
                Value<String?> emailCorporativo = const Value.absent(),
                Value<String?> sitioWeb = const Value.absent(),
                Value<String?> logoUrl = const Value.absent(),
                Value<String?> logoLocalPath = const Value.absent(),
                Value<String?> representanteLegal = const Value.absent(),
                Value<String?> firmaAutorizadaNombre = const Value.absent(),
                Value<String?> firmaAutorizadaCargo = const Value.absent(),
                Value<String?> emailSalidaReportes = const Value.absent(),
                Value<String?> firmaDigitalPath = const Value.absent(),
                Value<String?> colorPrimario = const Value.absent(),
                Value<String?> colorSecundario = const Value.absent(),
                Value<String?> footerTexto = const Value.absent(),
                Value<String?> footerImagenPath = const Value.absent(),
                Value<bool> textoSuave = const Value.absent(),
                Value<bool> validarDocumentos = const Value.absent(),
                Value<bool> footerActivo = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => DatosEmpresaConfiguracionCompanion.insert(
                id: id,
                idGlobal: idGlobal,
                razonSocial: razonSocial,
                rucEmpresa: rucEmpresa,
                direccionFiscal: direccionFiscal,
                telefonoPrincipal: telefonoPrincipal,
                telefonoSecundario: telefonoSecundario,
                emailCorporativo: emailCorporativo,
                sitioWeb: sitioWeb,
                logoUrl: logoUrl,
                logoLocalPath: logoLocalPath,
                representanteLegal: representanteLegal,
                firmaAutorizadaNombre: firmaAutorizadaNombre,
                firmaAutorizadaCargo: firmaAutorizadaCargo,
                emailSalidaReportes: emailSalidaReportes,
                firmaDigitalPath: firmaDigitalPath,
                colorPrimario: colorPrimario,
                colorSecundario: colorSecundario,
                footerTexto: footerTexto,
                footerImagenPath: footerImagenPath,
                textoSuave: textoSuave,
                validarDocumentos: validarDocumentos,
                footerActivo: footerActivo,
                isSynced: isSynced,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DatosEmpresaConfiguracionTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $DatosEmpresaConfiguracionTable,
      DatoEmpresaConfiguracion,
      $$DatosEmpresaConfiguracionTableFilterComposer,
      $$DatosEmpresaConfiguracionTableOrderingComposer,
      $$DatosEmpresaConfiguracionTableAnnotationComposer,
      $$DatosEmpresaConfiguracionTableCreateCompanionBuilder,
      $$DatosEmpresaConfiguracionTableUpdateCompanionBuilder,
      (
        DatoEmpresaConfiguracion,
        BaseReferences<
          _$ServiTecDatabase,
          $DatosEmpresaConfiguracionTable,
          DatoEmpresaConfiguracion
        >,
      ),
      DatoEmpresaConfiguracion,
      PrefetchHooks Function()
    >;
typedef $$SyncPreferencesTableCreateCompanionBuilder =
    SyncPreferencesCompanion Function({
      Value<int> id,
      required String deviceId,
      Value<bool> syncClientes,
      Value<bool> syncActividades,
      Value<bool> syncDatosEmpresa,
      Value<bool> syncBancoPreguntas,
      Value<bool> syncInformesTexto,
      Value<bool> syncInformesFotos,
      Value<int> intervaloSyncMinutos,
      Value<bool> syncSoloWifi,
      Value<bool> verInformesEquipo,
      Value<String?> ultimaSyncCompleta,
      Value<String> updatedAt,
    });
typedef $$SyncPreferencesTableUpdateCompanionBuilder =
    SyncPreferencesCompanion Function({
      Value<int> id,
      Value<String> deviceId,
      Value<bool> syncClientes,
      Value<bool> syncActividades,
      Value<bool> syncDatosEmpresa,
      Value<bool> syncBancoPreguntas,
      Value<bool> syncInformesTexto,
      Value<bool> syncInformesFotos,
      Value<int> intervaloSyncMinutos,
      Value<bool> syncSoloWifi,
      Value<bool> verInformesEquipo,
      Value<String?> ultimaSyncCompleta,
      Value<String> updatedAt,
    });

class $$SyncPreferencesTableFilterComposer
    extends Composer<_$ServiTecDatabase, $SyncPreferencesTable> {
  $$SyncPreferencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncClientes => $composableBuilder(
    column: $table.syncClientes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncActividades => $composableBuilder(
    column: $table.syncActividades,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncDatosEmpresa => $composableBuilder(
    column: $table.syncDatosEmpresa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncBancoPreguntas => $composableBuilder(
    column: $table.syncBancoPreguntas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncInformesTexto => $composableBuilder(
    column: $table.syncInformesTexto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncInformesFotos => $composableBuilder(
    column: $table.syncInformesFotos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervaloSyncMinutos => $composableBuilder(
    column: $table.intervaloSyncMinutos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get syncSoloWifi => $composableBuilder(
    column: $table.syncSoloWifi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get verInformesEquipo => $composableBuilder(
    column: $table.verInformesEquipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ultimaSyncCompleta => $composableBuilder(
    column: $table.ultimaSyncCompleta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncPreferencesTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $SyncPreferencesTable> {
  $$SyncPreferencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncClientes => $composableBuilder(
    column: $table.syncClientes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncActividades => $composableBuilder(
    column: $table.syncActividades,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncDatosEmpresa => $composableBuilder(
    column: $table.syncDatosEmpresa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncBancoPreguntas => $composableBuilder(
    column: $table.syncBancoPreguntas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncInformesTexto => $composableBuilder(
    column: $table.syncInformesTexto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncInformesFotos => $composableBuilder(
    column: $table.syncInformesFotos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervaloSyncMinutos => $composableBuilder(
    column: $table.intervaloSyncMinutos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get syncSoloWifi => $composableBuilder(
    column: $table.syncSoloWifi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get verInformesEquipo => $composableBuilder(
    column: $table.verInformesEquipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ultimaSyncCompleta => $composableBuilder(
    column: $table.ultimaSyncCompleta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncPreferencesTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $SyncPreferencesTable> {
  $$SyncPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<bool> get syncClientes => $composableBuilder(
    column: $table.syncClientes,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get syncActividades => $composableBuilder(
    column: $table.syncActividades,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get syncDatosEmpresa => $composableBuilder(
    column: $table.syncDatosEmpresa,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get syncBancoPreguntas => $composableBuilder(
    column: $table.syncBancoPreguntas,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get syncInformesTexto => $composableBuilder(
    column: $table.syncInformesTexto,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get syncInformesFotos => $composableBuilder(
    column: $table.syncInformesFotos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervaloSyncMinutos => $composableBuilder(
    column: $table.intervaloSyncMinutos,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get syncSoloWifi => $composableBuilder(
    column: $table.syncSoloWifi,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get verInformesEquipo => $composableBuilder(
    column: $table.verInformesEquipo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ultimaSyncCompleta => $composableBuilder(
    column: $table.ultimaSyncCompleta,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SyncPreferencesTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $SyncPreferencesTable,
          SyncPreference,
          $$SyncPreferencesTableFilterComposer,
          $$SyncPreferencesTableOrderingComposer,
          $$SyncPreferencesTableAnnotationComposer,
          $$SyncPreferencesTableCreateCompanionBuilder,
          $$SyncPreferencesTableUpdateCompanionBuilder,
          (
            SyncPreference,
            BaseReferences<
              _$ServiTecDatabase,
              $SyncPreferencesTable,
              SyncPreference
            >,
          ),
          SyncPreference,
          PrefetchHooks Function()
        > {
  $$SyncPreferencesTableTableManager(
    _$ServiTecDatabase db,
    $SyncPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<bool> syncClientes = const Value.absent(),
                Value<bool> syncActividades = const Value.absent(),
                Value<bool> syncDatosEmpresa = const Value.absent(),
                Value<bool> syncBancoPreguntas = const Value.absent(),
                Value<bool> syncInformesTexto = const Value.absent(),
                Value<bool> syncInformesFotos = const Value.absent(),
                Value<int> intervaloSyncMinutos = const Value.absent(),
                Value<bool> syncSoloWifi = const Value.absent(),
                Value<bool> verInformesEquipo = const Value.absent(),
                Value<String?> ultimaSyncCompleta = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => SyncPreferencesCompanion(
                id: id,
                deviceId: deviceId,
                syncClientes: syncClientes,
                syncActividades: syncActividades,
                syncDatosEmpresa: syncDatosEmpresa,
                syncBancoPreguntas: syncBancoPreguntas,
                syncInformesTexto: syncInformesTexto,
                syncInformesFotos: syncInformesFotos,
                intervaloSyncMinutos: intervaloSyncMinutos,
                syncSoloWifi: syncSoloWifi,
                verInformesEquipo: verInformesEquipo,
                ultimaSyncCompleta: ultimaSyncCompleta,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String deviceId,
                Value<bool> syncClientes = const Value.absent(),
                Value<bool> syncActividades = const Value.absent(),
                Value<bool> syncDatosEmpresa = const Value.absent(),
                Value<bool> syncBancoPreguntas = const Value.absent(),
                Value<bool> syncInformesTexto = const Value.absent(),
                Value<bool> syncInformesFotos = const Value.absent(),
                Value<int> intervaloSyncMinutos = const Value.absent(),
                Value<bool> syncSoloWifi = const Value.absent(),
                Value<bool> verInformesEquipo = const Value.absent(),
                Value<String?> ultimaSyncCompleta = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => SyncPreferencesCompanion.insert(
                id: id,
                deviceId: deviceId,
                syncClientes: syncClientes,
                syncActividades: syncActividades,
                syncDatosEmpresa: syncDatosEmpresa,
                syncBancoPreguntas: syncBancoPreguntas,
                syncInformesTexto: syncInformesTexto,
                syncInformesFotos: syncInformesFotos,
                intervaloSyncMinutos: intervaloSyncMinutos,
                syncSoloWifi: syncSoloWifi,
                verInformesEquipo: verInformesEquipo,
                ultimaSyncCompleta: ultimaSyncCompleta,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $SyncPreferencesTable,
      SyncPreference,
      $$SyncPreferencesTableFilterComposer,
      $$SyncPreferencesTableOrderingComposer,
      $$SyncPreferencesTableAnnotationComposer,
      $$SyncPreferencesTableCreateCompanionBuilder,
      $$SyncPreferencesTableUpdateCompanionBuilder,
      (
        SyncPreference,
        BaseReferences<
          _$ServiTecDatabase,
          $SyncPreferencesTable,
          SyncPreference
        >,
      ),
      SyncPreference,
      PrefetchHooks Function()
    >;
typedef $$ColaSincronizacionTableCreateCompanionBuilder =
    ColaSincronizacionCompanion Function({
      Value<int> id,
      required String entidad,
      required String entidadId,
      required String operacion,
      required String payloadJson,
      required String direccionSync,
      Value<int> intentos,
      Value<int> maxIntentos,
      Value<bool> isProcessed,
      Value<String> createdAt,
      Value<String?> lastAttemptAt,
    });
typedef $$ColaSincronizacionTableUpdateCompanionBuilder =
    ColaSincronizacionCompanion Function({
      Value<int> id,
      Value<String> entidad,
      Value<String> entidadId,
      Value<String> operacion,
      Value<String> payloadJson,
      Value<String> direccionSync,
      Value<int> intentos,
      Value<int> maxIntentos,
      Value<bool> isProcessed,
      Value<String> createdAt,
      Value<String?> lastAttemptAt,
    });

class $$ColaSincronizacionTableFilterComposer
    extends Composer<_$ServiTecDatabase, $ColaSincronizacionTable> {
  $$ColaSincronizacionTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entidad => $composableBuilder(
    column: $table.entidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entidadId => $composableBuilder(
    column: $table.entidadId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get direccionSync => $composableBuilder(
    column: $table.direccionSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intentos => $composableBuilder(
    column: $table.intentos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxIntentos => $composableBuilder(
    column: $table.maxIntentos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isProcessed => $composableBuilder(
    column: $table.isProcessed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ColaSincronizacionTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $ColaSincronizacionTable> {
  $$ColaSincronizacionTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entidad => $composableBuilder(
    column: $table.entidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entidadId => $composableBuilder(
    column: $table.entidadId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get direccionSync => $composableBuilder(
    column: $table.direccionSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intentos => $composableBuilder(
    column: $table.intentos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxIntentos => $composableBuilder(
    column: $table.maxIntentos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isProcessed => $composableBuilder(
    column: $table.isProcessed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ColaSincronizacionTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $ColaSincronizacionTable> {
  $$ColaSincronizacionTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entidad =>
      $composableBuilder(column: $table.entidad, builder: (column) => column);

  GeneratedColumn<String> get entidadId =>
      $composableBuilder(column: $table.entidadId, builder: (column) => column);

  GeneratedColumn<String> get operacion =>
      $composableBuilder(column: $table.operacion, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get direccionSync => $composableBuilder(
    column: $table.direccionSync,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intentos =>
      $composableBuilder(column: $table.intentos, builder: (column) => column);

  GeneratedColumn<int> get maxIntentos => $composableBuilder(
    column: $table.maxIntentos,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isProcessed => $composableBuilder(
    column: $table.isProcessed,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => column,
  );
}

class $$ColaSincronizacionTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $ColaSincronizacionTable,
          ColaSincronizacionItem,
          $$ColaSincronizacionTableFilterComposer,
          $$ColaSincronizacionTableOrderingComposer,
          $$ColaSincronizacionTableAnnotationComposer,
          $$ColaSincronizacionTableCreateCompanionBuilder,
          $$ColaSincronizacionTableUpdateCompanionBuilder,
          (
            ColaSincronizacionItem,
            BaseReferences<
              _$ServiTecDatabase,
              $ColaSincronizacionTable,
              ColaSincronizacionItem
            >,
          ),
          ColaSincronizacionItem,
          PrefetchHooks Function()
        > {
  $$ColaSincronizacionTableTableManager(
    _$ServiTecDatabase db,
    $ColaSincronizacionTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ColaSincronizacionTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ColaSincronizacionTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ColaSincronizacionTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> entidad = const Value.absent(),
                Value<String> entidadId = const Value.absent(),
                Value<String> operacion = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> direccionSync = const Value.absent(),
                Value<int> intentos = const Value.absent(),
                Value<int> maxIntentos = const Value.absent(),
                Value<bool> isProcessed = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> lastAttemptAt = const Value.absent(),
              }) => ColaSincronizacionCompanion(
                id: id,
                entidad: entidad,
                entidadId: entidadId,
                operacion: operacion,
                payloadJson: payloadJson,
                direccionSync: direccionSync,
                intentos: intentos,
                maxIntentos: maxIntentos,
                isProcessed: isProcessed,
                createdAt: createdAt,
                lastAttemptAt: lastAttemptAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String entidad,
                required String entidadId,
                required String operacion,
                required String payloadJson,
                required String direccionSync,
                Value<int> intentos = const Value.absent(),
                Value<int> maxIntentos = const Value.absent(),
                Value<bool> isProcessed = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> lastAttemptAt = const Value.absent(),
              }) => ColaSincronizacionCompanion.insert(
                id: id,
                entidad: entidad,
                entidadId: entidadId,
                operacion: operacion,
                payloadJson: payloadJson,
                direccionSync: direccionSync,
                intentos: intentos,
                maxIntentos: maxIntentos,
                isProcessed: isProcessed,
                createdAt: createdAt,
                lastAttemptAt: lastAttemptAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ColaSincronizacionTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $ColaSincronizacionTable,
      ColaSincronizacionItem,
      $$ColaSincronizacionTableFilterComposer,
      $$ColaSincronizacionTableOrderingComposer,
      $$ColaSincronizacionTableAnnotationComposer,
      $$ColaSincronizacionTableCreateCompanionBuilder,
      $$ColaSincronizacionTableUpdateCompanionBuilder,
      (
        ColaSincronizacionItem,
        BaseReferences<
          _$ServiTecDatabase,
          $ColaSincronizacionTable,
          ColaSincronizacionItem
        >,
      ),
      ColaSincronizacionItem,
      PrefetchHooks Function()
    >;
typedef $$InformesEquipoCacheTableCreateCompanionBuilder =
    InformesEquipoCacheCompanion Function({
      Value<int> id,
      required String idGlobalInforme,
      required String codigoInforme,
      required String tecnicoIdGlobal,
      required String tecnicoNombre,
      required String clienteNombre,
      required String clienteRuc,
      required String sucursalDireccion,
      required String fechaVisita,
      required String fechaInforme,
      required String tipoInforme,
      Value<String> datosEspecificosJson,
      Value<String> actividadesJson,
      Value<String?> respuestasPreguntasJson,
      Value<String?> pdfRutaLocal,
      Value<bool> isLeido,
      Value<String> downloadedAt,
      required String createdAtTurso,
    });
typedef $$InformesEquipoCacheTableUpdateCompanionBuilder =
    InformesEquipoCacheCompanion Function({
      Value<int> id,
      Value<String> idGlobalInforme,
      Value<String> codigoInforme,
      Value<String> tecnicoIdGlobal,
      Value<String> tecnicoNombre,
      Value<String> clienteNombre,
      Value<String> clienteRuc,
      Value<String> sucursalDireccion,
      Value<String> fechaVisita,
      Value<String> fechaInforme,
      Value<String> tipoInforme,
      Value<String> datosEspecificosJson,
      Value<String> actividadesJson,
      Value<String?> respuestasPreguntasJson,
      Value<String?> pdfRutaLocal,
      Value<bool> isLeido,
      Value<String> downloadedAt,
      Value<String> createdAtTurso,
    });

class $$InformesEquipoCacheTableFilterComposer
    extends Composer<_$ServiTecDatabase, $InformesEquipoCacheTable> {
  $$InformesEquipoCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idGlobalInforme => $composableBuilder(
    column: $table.idGlobalInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigoInforme => $composableBuilder(
    column: $table.codigoInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tecnicoIdGlobal => $composableBuilder(
    column: $table.tecnicoIdGlobal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tecnicoNombre => $composableBuilder(
    column: $table.tecnicoNombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clienteNombre => $composableBuilder(
    column: $table.clienteNombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clienteRuc => $composableBuilder(
    column: $table.clienteRuc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sucursalDireccion => $composableBuilder(
    column: $table.sucursalDireccion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaVisita => $composableBuilder(
    column: $table.fechaVisita,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fechaInforme => $composableBuilder(
    column: $table.fechaInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoInforme => $composableBuilder(
    column: $table.tipoInforme,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get datosEspecificosJson => $composableBuilder(
    column: $table.datosEspecificosJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actividadesJson => $composableBuilder(
    column: $table.actividadesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get respuestasPreguntasJson => $composableBuilder(
    column: $table.respuestasPreguntasJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pdfRutaLocal => $composableBuilder(
    column: $table.pdfRutaLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLeido => $composableBuilder(
    column: $table.isLeido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAtTurso => $composableBuilder(
    column: $table.createdAtTurso,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InformesEquipoCacheTableOrderingComposer
    extends Composer<_$ServiTecDatabase, $InformesEquipoCacheTable> {
  $$InformesEquipoCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idGlobalInforme => $composableBuilder(
    column: $table.idGlobalInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigoInforme => $composableBuilder(
    column: $table.codigoInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tecnicoIdGlobal => $composableBuilder(
    column: $table.tecnicoIdGlobal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tecnicoNombre => $composableBuilder(
    column: $table.tecnicoNombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clienteNombre => $composableBuilder(
    column: $table.clienteNombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clienteRuc => $composableBuilder(
    column: $table.clienteRuc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sucursalDireccion => $composableBuilder(
    column: $table.sucursalDireccion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaVisita => $composableBuilder(
    column: $table.fechaVisita,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fechaInforme => $composableBuilder(
    column: $table.fechaInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoInforme => $composableBuilder(
    column: $table.tipoInforme,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get datosEspecificosJson => $composableBuilder(
    column: $table.datosEspecificosJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actividadesJson => $composableBuilder(
    column: $table.actividadesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get respuestasPreguntasJson => $composableBuilder(
    column: $table.respuestasPreguntasJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pdfRutaLocal => $composableBuilder(
    column: $table.pdfRutaLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLeido => $composableBuilder(
    column: $table.isLeido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAtTurso => $composableBuilder(
    column: $table.createdAtTurso,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InformesEquipoCacheTableAnnotationComposer
    extends Composer<_$ServiTecDatabase, $InformesEquipoCacheTable> {
  $$InformesEquipoCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get idGlobalInforme => $composableBuilder(
    column: $table.idGlobalInforme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get codigoInforme => $composableBuilder(
    column: $table.codigoInforme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tecnicoIdGlobal => $composableBuilder(
    column: $table.tecnicoIdGlobal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tecnicoNombre => $composableBuilder(
    column: $table.tecnicoNombre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clienteNombre => $composableBuilder(
    column: $table.clienteNombre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clienteRuc => $composableBuilder(
    column: $table.clienteRuc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sucursalDireccion => $composableBuilder(
    column: $table.sucursalDireccion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaVisita => $composableBuilder(
    column: $table.fechaVisita,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fechaInforme => $composableBuilder(
    column: $table.fechaInforme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoInforme => $composableBuilder(
    column: $table.tipoInforme,
    builder: (column) => column,
  );

  GeneratedColumn<String> get datosEspecificosJson => $composableBuilder(
    column: $table.datosEspecificosJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get actividadesJson => $composableBuilder(
    column: $table.actividadesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get respuestasPreguntasJson => $composableBuilder(
    column: $table.respuestasPreguntasJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pdfRutaLocal => $composableBuilder(
    column: $table.pdfRutaLocal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLeido =>
      $composableBuilder(column: $table.isLeido, builder: (column) => column);

  GeneratedColumn<String> get downloadedAt => $composableBuilder(
    column: $table.downloadedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAtTurso => $composableBuilder(
    column: $table.createdAtTurso,
    builder: (column) => column,
  );
}

class $$InformesEquipoCacheTableTableManager
    extends
        RootTableManager<
          _$ServiTecDatabase,
          $InformesEquipoCacheTable,
          InformeEquipoCache,
          $$InformesEquipoCacheTableFilterComposer,
          $$InformesEquipoCacheTableOrderingComposer,
          $$InformesEquipoCacheTableAnnotationComposer,
          $$InformesEquipoCacheTableCreateCompanionBuilder,
          $$InformesEquipoCacheTableUpdateCompanionBuilder,
          (
            InformeEquipoCache,
            BaseReferences<
              _$ServiTecDatabase,
              $InformesEquipoCacheTable,
              InformeEquipoCache
            >,
          ),
          InformeEquipoCache,
          PrefetchHooks Function()
        > {
  $$InformesEquipoCacheTableTableManager(
    _$ServiTecDatabase db,
    $InformesEquipoCacheTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InformesEquipoCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InformesEquipoCacheTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InformesEquipoCacheTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> idGlobalInforme = const Value.absent(),
                Value<String> codigoInforme = const Value.absent(),
                Value<String> tecnicoIdGlobal = const Value.absent(),
                Value<String> tecnicoNombre = const Value.absent(),
                Value<String> clienteNombre = const Value.absent(),
                Value<String> clienteRuc = const Value.absent(),
                Value<String> sucursalDireccion = const Value.absent(),
                Value<String> fechaVisita = const Value.absent(),
                Value<String> fechaInforme = const Value.absent(),
                Value<String> tipoInforme = const Value.absent(),
                Value<String> datosEspecificosJson = const Value.absent(),
                Value<String> actividadesJson = const Value.absent(),
                Value<String?> respuestasPreguntasJson = const Value.absent(),
                Value<String?> pdfRutaLocal = const Value.absent(),
                Value<bool> isLeido = const Value.absent(),
                Value<String> downloadedAt = const Value.absent(),
                Value<String> createdAtTurso = const Value.absent(),
              }) => InformesEquipoCacheCompanion(
                id: id,
                idGlobalInforme: idGlobalInforme,
                codigoInforme: codigoInforme,
                tecnicoIdGlobal: tecnicoIdGlobal,
                tecnicoNombre: tecnicoNombre,
                clienteNombre: clienteNombre,
                clienteRuc: clienteRuc,
                sucursalDireccion: sucursalDireccion,
                fechaVisita: fechaVisita,
                fechaInforme: fechaInforme,
                tipoInforme: tipoInforme,
                datosEspecificosJson: datosEspecificosJson,
                actividadesJson: actividadesJson,
                respuestasPreguntasJson: respuestasPreguntasJson,
                pdfRutaLocal: pdfRutaLocal,
                isLeido: isLeido,
                downloadedAt: downloadedAt,
                createdAtTurso: createdAtTurso,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String idGlobalInforme,
                required String codigoInforme,
                required String tecnicoIdGlobal,
                required String tecnicoNombre,
                required String clienteNombre,
                required String clienteRuc,
                required String sucursalDireccion,
                required String fechaVisita,
                required String fechaInforme,
                required String tipoInforme,
                Value<String> datosEspecificosJson = const Value.absent(),
                Value<String> actividadesJson = const Value.absent(),
                Value<String?> respuestasPreguntasJson = const Value.absent(),
                Value<String?> pdfRutaLocal = const Value.absent(),
                Value<bool> isLeido = const Value.absent(),
                Value<String> downloadedAt = const Value.absent(),
                required String createdAtTurso,
              }) => InformesEquipoCacheCompanion.insert(
                id: id,
                idGlobalInforme: idGlobalInforme,
                codigoInforme: codigoInforme,
                tecnicoIdGlobal: tecnicoIdGlobal,
                tecnicoNombre: tecnicoNombre,
                clienteNombre: clienteNombre,
                clienteRuc: clienteRuc,
                sucursalDireccion: sucursalDireccion,
                fechaVisita: fechaVisita,
                fechaInforme: fechaInforme,
                tipoInforme: tipoInforme,
                datosEspecificosJson: datosEspecificosJson,
                actividadesJson: actividadesJson,
                respuestasPreguntasJson: respuestasPreguntasJson,
                pdfRutaLocal: pdfRutaLocal,
                isLeido: isLeido,
                downloadedAt: downloadedAt,
                createdAtTurso: createdAtTurso,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InformesEquipoCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$ServiTecDatabase,
      $InformesEquipoCacheTable,
      InformeEquipoCache,
      $$InformesEquipoCacheTableFilterComposer,
      $$InformesEquipoCacheTableOrderingComposer,
      $$InformesEquipoCacheTableAnnotationComposer,
      $$InformesEquipoCacheTableCreateCompanionBuilder,
      $$InformesEquipoCacheTableUpdateCompanionBuilder,
      (
        InformeEquipoCache,
        BaseReferences<
          _$ServiTecDatabase,
          $InformesEquipoCacheTable,
          InformeEquipoCache
        >,
      ),
      InformeEquipoCache,
      PrefetchHooks Function()
    >;

class $ServiTecDatabaseManager {
  final _$ServiTecDatabase _db;
  $ServiTecDatabaseManager(this._db);
  $$UsuariosTecnicosTableTableManager get usuariosTecnicos =>
      $$UsuariosTecnicosTableTableManager(_db, _db.usuariosTecnicos);
  $$ClientesTableTableManager get clientes =>
      $$ClientesTableTableManager(_db, _db.clientes);
  $$SucursalesUbicacionesTableTableManager get sucursalesUbicaciones =>
      $$SucursalesUbicacionesTableTableManager(_db, _db.sucursalesUbicaciones);
  $$BancoActividadesTableTableManager get bancoActividades =>
      $$BancoActividadesTableTableManager(_db, _db.bancoActividades);
  $$BancoPreguntasTableTableManager get bancoPreguntas =>
      $$BancoPreguntasTableTableManager(_db, _db.bancoPreguntas);
  $$BancoEvidenciasSfvTableTableManager get bancoEvidenciasSfv =>
      $$BancoEvidenciasSfvTableTableManager(_db, _db.bancoEvidenciasSfv);
  $$BancoCargasSfvTableTableManager get bancoCargasSfv =>
      $$BancoCargasSfvTableTableManager(_db, _db.bancoCargasSfv);
  $$BancoInspeccionSfvTableTableManager get bancoInspeccionSfv =>
      $$BancoInspeccionSfvTableTableManager(_db, _db.bancoInspeccionSfv);
  $$InformesTecnicosTableTableManager get informesTecnicos =>
      $$InformesTecnicosTableTableManager(_db, _db.informesTecnicos);
  $$InformeActividadesDetallesTableTableManager
  get informeActividadesDetalles =>
      $$InformeActividadesDetallesTableTableManager(
        _db,
        _db.informeActividadesDetalles,
      );
  $$ActividadesEvidenciasFotosTableTableManager
  get actividadesEvidenciasFotos =>
      $$ActividadesEvidenciasFotosTableTableManager(
        _db,
        _db.actividadesEvidenciasFotos,
      );
  $$InformePreguntasRespuestasTableTableManager
  get informePreguntasRespuestas =>
      $$InformePreguntasRespuestasTableTableManager(
        _db,
        _db.informePreguntasRespuestas,
      );
  $$DatosEmpresaConfiguracionTableTableManager get datosEmpresaConfiguracion =>
      $$DatosEmpresaConfiguracionTableTableManager(
        _db,
        _db.datosEmpresaConfiguracion,
      );
  $$SyncPreferencesTableTableManager get syncPreferences =>
      $$SyncPreferencesTableTableManager(_db, _db.syncPreferences);
  $$ColaSincronizacionTableTableManager get colaSincronizacion =>
      $$ColaSincronizacionTableTableManager(_db, _db.colaSincronizacion);
  $$InformesEquipoCacheTableTableManager get informesEquipoCache =>
      $$InformesEquipoCacheTableTableManager(_db, _db.informesEquipoCache);
}
