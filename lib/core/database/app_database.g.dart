// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalPenjualTable extends LocalPenjual
    with TableInfo<$LocalPenjualTable, LocalPenjualData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPenjualTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noTeleponMeta = const VerificationMeta(
    'noTelepon',
  );
  @override
  late final GeneratedColumn<String> noTelepon = GeneratedColumn<String>(
    'no_telepon',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    nama,
    noTelepon,
    alamat,
    catatan,
    isActive,
    createdBy,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_penjual';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPenjualData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('no_telepon')) {
      context.handle(
        _noTeleponMeta,
        noTelepon.isAcceptableOrUnknown(data['no_telepon']!, _noTeleponMeta),
      );
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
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
  LocalPenjualData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPenjualData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      noTelepon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_telepon'],
      ),
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalPenjualTable createAlias(String alias) {
    return $LocalPenjualTable(attachedDatabase, alias);
  }
}

class LocalPenjualData extends DataClass
    implements Insertable<LocalPenjualData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final String id;
  final String nama;
  final String? noTelepon;
  final String? alamat;
  final String? catatan;
  final bool isActive;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalPenjualData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.nama,
    this.noTelepon,
    this.alamat,
    this.catatan,
    required this.isActive,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || noTelepon != null) {
      map['no_telepon'] = Variable<String>(noTelepon);
    }
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalPenjualCompanion toCompanion(bool nullToAbsent) {
    return LocalPenjualCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      nama: Value(nama),
      noTelepon: noTelepon == null && nullToAbsent
          ? const Value.absent()
          : Value(noTelepon),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      isActive: Value(isActive),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalPenjualData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPenjualData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      noTelepon: serializer.fromJson<String?>(json['noTelepon']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'noTelepon': serializer.toJson<String?>(noTelepon),
      'alamat': serializer.toJson<String?>(alamat),
      'catatan': serializer.toJson<String?>(catatan),
      'isActive': serializer.toJson<bool>(isActive),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalPenjualData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? id,
    String? nama,
    Value<String?> noTelepon = const Value.absent(),
    Value<String?> alamat = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    bool? isActive,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalPenjualData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    nama: nama ?? this.nama,
    noTelepon: noTelepon.present ? noTelepon.value : this.noTelepon,
    alamat: alamat.present ? alamat.value : this.alamat,
    catatan: catatan.present ? catatan.value : this.catatan,
    isActive: isActive ?? this.isActive,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalPenjualData copyWithCompanion(LocalPenjualCompanion data) {
    return LocalPenjualData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      noTelepon: data.noTelepon.present ? data.noTelepon.value : this.noTelepon,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPenjualData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('noTelepon: $noTelepon, ')
          ..write('alamat: $alamat, ')
          ..write('catatan: $catatan, ')
          ..write('isActive: $isActive, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    nama,
    noTelepon,
    alamat,
    catatan,
    isActive,
    createdBy,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPenjualData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.noTelepon == this.noTelepon &&
          other.alamat == this.alamat &&
          other.catatan == this.catatan &&
          other.isActive == this.isActive &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalPenjualCompanion extends UpdateCompanion<LocalPenjualData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> id;
  final Value<String> nama;
  final Value<String?> noTelepon;
  final Value<String?> alamat;
  final Value<String?> catatan;
  final Value<bool> isActive;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalPenjualCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.noTelepon = const Value.absent(),
    this.alamat = const Value.absent(),
    this.catatan = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPenjualCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String nama,
    this.noTelepon = const Value.absent(),
    this.alamat = const Value.absent(),
    this.catatan = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nama = Value(nama);
  static Insertable<LocalPenjualData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? id,
    Expression<String>? nama,
    Expression<String>? noTelepon,
    Expression<String>? alamat,
    Expression<String>? catatan,
    Expression<bool>? isActive,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (noTelepon != null) 'no_telepon': noTelepon,
      if (alamat != null) 'alamat': alamat,
      if (catatan != null) 'catatan': catatan,
      if (isActive != null) 'is_active': isActive,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPenjualCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? id,
    Value<String>? nama,
    Value<String?>? noTelepon,
    Value<String?>? alamat,
    Value<String?>? catatan,
    Value<bool>? isActive,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalPenjualCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      nama: nama ?? this.nama,
      noTelepon: noTelepon ?? this.noTelepon,
      alamat: alamat ?? this.alamat,
      catatan: catatan ?? this.catatan,
      isActive: isActive ?? this.isActive,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (noTelepon.present) {
      map['no_telepon'] = Variable<String>(noTelepon.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPenjualCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('noTelepon: $noTelepon, ')
          ..write('alamat: $alamat, ')
          ..write('catatan: $catatan, ')
          ..write('isActive: $isActive, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalJenisBuahTable extends LocalJenisBuah
    with TableInfo<$LocalJenisBuahTable, LocalJenisBuahData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalJenisBuahTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kodeMeta = const VerificationMeta('kode');
  @override
  late final GeneratedColumn<String> kode = GeneratedColumn<String>(
    'kode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    kode,
    nama,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_jenis_buah';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalJenisBuahData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kode')) {
      context.handle(
        _kodeMeta,
        kode.isAcceptableOrUnknown(data['kode']!, _kodeMeta),
      );
    } else if (isInserting) {
      context.missing(_kodeMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalJenisBuahData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalJenisBuahData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $LocalJenisBuahTable createAlias(String alias) {
    return $LocalJenisBuahTable(attachedDatabase, alias);
  }
}

class LocalJenisBuahData extends DataClass
    implements Insertable<LocalJenisBuahData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final int id;
  final String kode;
  final String nama;
  final bool isActive;
  const LocalJenisBuahData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.kode,
    required this.nama,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<int>(id);
    map['kode'] = Variable<String>(kode);
    map['nama'] = Variable<String>(nama);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  LocalJenisBuahCompanion toCompanion(bool nullToAbsent) {
    return LocalJenisBuahCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      kode: Value(kode),
      nama: Value(nama),
      isActive: Value(isActive),
    );
  }

  factory LocalJenisBuahData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalJenisBuahData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<int>(json['id']),
      kode: serializer.fromJson<String>(json['kode']),
      nama: serializer.fromJson<String>(json['nama']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<int>(id),
      'kode': serializer.toJson<String>(kode),
      'nama': serializer.toJson<String>(nama),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  LocalJenisBuahData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? id,
    String? kode,
    String? nama,
    bool? isActive,
  }) => LocalJenisBuahData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    kode: kode ?? this.kode,
    nama: nama ?? this.nama,
    isActive: isActive ?? this.isActive,
  );
  LocalJenisBuahData copyWithCompanion(LocalJenisBuahCompanion data) {
    return LocalJenisBuahData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      kode: data.kode.present ? data.kode.value : this.kode,
      nama: data.nama.present ? data.nama.value : this.nama,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalJenisBuahData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('nama: $nama, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    kode,
    nama,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalJenisBuahData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.kode == this.kode &&
          other.nama == this.nama &&
          other.isActive == this.isActive);
}

class LocalJenisBuahCompanion extends UpdateCompanion<LocalJenisBuahData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> id;
  final Value<String> kode;
  final Value<String> nama;
  final Value<bool> isActive;
  const LocalJenisBuahCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.kode = const Value.absent(),
    this.nama = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  LocalJenisBuahCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String kode,
    required String nama,
    this.isActive = const Value.absent(),
  }) : kode = Value(kode),
       nama = Value(nama);
  static Insertable<LocalJenisBuahData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? id,
    Expression<String>? kode,
    Expression<String>? nama,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (kode != null) 'kode': kode,
      if (nama != null) 'nama': nama,
      if (isActive != null) 'is_active': isActive,
    });
  }

  LocalJenisBuahCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? id,
    Value<String>? kode,
    Value<String>? nama,
    Value<bool>? isActive,
  }) {
    return LocalJenisBuahCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      kode: kode ?? this.kode,
      nama: nama ?? this.nama,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kode.present) {
      map['kode'] = Variable<String>(kode.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalJenisBuahCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('nama: $nama, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $LocalTransaksiTable extends LocalTransaksi
    with TableInfo<$LocalTransaksiTable, LocalTransaksiData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalTransaksiTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kodeTransaksiMeta = const VerificationMeta(
    'kodeTransaksi',
  );
  @override
  late final GeneratedColumn<String> kodeTransaksi = GeneratedColumn<String>(
    'kode_transaksi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _penjualIdMeta = const VerificationMeta(
    'penjualId',
  );
  @override
  late final GeneratedColumn<String> penjualId = GeneratedColumn<String>(
    'penjual_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalTransaksiMeta = const VerificationMeta(
    'tanggalTransaksi',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalTransaksi =
      GeneratedColumn<DateTime>(
        'tanggal_transaksi',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('selesai'),
  );
  static const VerificationMeta _jenisPembayaranMeta = const VerificationMeta(
    'jenisPembayaran',
  );
  @override
  late final GeneratedColumn<String> jenisPembayaran = GeneratedColumn<String>(
    'jenis_pembayaran',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('tunai'),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alasanPembatalanMeta = const VerificationMeta(
    'alasanPembatalan',
  );
  @override
  late final GeneratedColumn<String> alasanPembatalan = GeneratedColumn<String>(
    'alasan_pembatalan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    kodeTransaksi,
    penjualId,
    tanggalTransaksi,
    status,
    jenisPembayaran,
    catatan,
    alasanPembatalan,
    createdBy,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_transaksi';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalTransaksiData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kode_transaksi')) {
      context.handle(
        _kodeTransaksiMeta,
        kodeTransaksi.isAcceptableOrUnknown(
          data['kode_transaksi']!,
          _kodeTransaksiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kodeTransaksiMeta);
    }
    if (data.containsKey('penjual_id')) {
      context.handle(
        _penjualIdMeta,
        penjualId.isAcceptableOrUnknown(data['penjual_id']!, _penjualIdMeta),
      );
    } else if (isInserting) {
      context.missing(_penjualIdMeta);
    }
    if (data.containsKey('tanggal_transaksi')) {
      context.handle(
        _tanggalTransaksiMeta,
        tanggalTransaksi.isAcceptableOrUnknown(
          data['tanggal_transaksi']!,
          _tanggalTransaksiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalTransaksiMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('jenis_pembayaran')) {
      context.handle(
        _jenisPembayaranMeta,
        jenisPembayaran.isAcceptableOrUnknown(
          data['jenis_pembayaran']!,
          _jenisPembayaranMeta,
        ),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('alasan_pembatalan')) {
      context.handle(
        _alasanPembatalanMeta,
        alasanPembatalan.isAcceptableOrUnknown(
          data['alasan_pembatalan']!,
          _alasanPembatalanMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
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
  LocalTransaksiData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalTransaksiData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kodeTransaksi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode_transaksi'],
      )!,
      penjualId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penjual_id'],
      )!,
      tanggalTransaksi: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_transaksi'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      jenisPembayaran: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis_pembayaran'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      alasanPembatalan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan_pembatalan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalTransaksiTable createAlias(String alias) {
    return $LocalTransaksiTable(attachedDatabase, alias);
  }
}

class LocalTransaksiData extends DataClass
    implements Insertable<LocalTransaksiData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final String id;
  final String kodeTransaksi;
  final String penjualId;
  final DateTime tanggalTransaksi;
  final String status;
  final String jenisPembayaran;
  final String? catatan;
  final String? alasanPembatalan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalTransaksiData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.kodeTransaksi,
    required this.penjualId,
    required this.tanggalTransaksi,
    required this.status,
    required this.jenisPembayaran,
    this.catatan,
    this.alasanPembatalan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['kode_transaksi'] = Variable<String>(kodeTransaksi);
    map['penjual_id'] = Variable<String>(penjualId);
    map['tanggal_transaksi'] = Variable<DateTime>(tanggalTransaksi);
    map['status'] = Variable<String>(status);
    map['jenis_pembayaran'] = Variable<String>(jenisPembayaran);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || alasanPembatalan != null) {
      map['alasan_pembatalan'] = Variable<String>(alasanPembatalan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalTransaksiCompanion toCompanion(bool nullToAbsent) {
    return LocalTransaksiCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      kodeTransaksi: Value(kodeTransaksi),
      penjualId: Value(penjualId),
      tanggalTransaksi: Value(tanggalTransaksi),
      status: Value(status),
      jenisPembayaran: Value(jenisPembayaran),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      alasanPembatalan: alasanPembatalan == null && nullToAbsent
          ? const Value.absent()
          : Value(alasanPembatalan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalTransaksiData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalTransaksiData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      kodeTransaksi: serializer.fromJson<String>(json['kodeTransaksi']),
      penjualId: serializer.fromJson<String>(json['penjualId']),
      tanggalTransaksi: serializer.fromJson<DateTime>(json['tanggalTransaksi']),
      status: serializer.fromJson<String>(json['status']),
      jenisPembayaran: serializer.fromJson<String>(json['jenisPembayaran']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      alasanPembatalan: serializer.fromJson<String?>(json['alasanPembatalan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'kodeTransaksi': serializer.toJson<String>(kodeTransaksi),
      'penjualId': serializer.toJson<String>(penjualId),
      'tanggalTransaksi': serializer.toJson<DateTime>(tanggalTransaksi),
      'status': serializer.toJson<String>(status),
      'jenisPembayaran': serializer.toJson<String>(jenisPembayaran),
      'catatan': serializer.toJson<String?>(catatan),
      'alasanPembatalan': serializer.toJson<String?>(alasanPembatalan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalTransaksiData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? id,
    String? kodeTransaksi,
    String? penjualId,
    DateTime? tanggalTransaksi,
    String? status,
    String? jenisPembayaran,
    Value<String?> catatan = const Value.absent(),
    Value<String?> alasanPembatalan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalTransaksiData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    kodeTransaksi: kodeTransaksi ?? this.kodeTransaksi,
    penjualId: penjualId ?? this.penjualId,
    tanggalTransaksi: tanggalTransaksi ?? this.tanggalTransaksi,
    status: status ?? this.status,
    jenisPembayaran: jenisPembayaran ?? this.jenisPembayaran,
    catatan: catatan.present ? catatan.value : this.catatan,
    alasanPembatalan: alasanPembatalan.present
        ? alasanPembatalan.value
        : this.alasanPembatalan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalTransaksiData copyWithCompanion(LocalTransaksiCompanion data) {
    return LocalTransaksiData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      kodeTransaksi: data.kodeTransaksi.present
          ? data.kodeTransaksi.value
          : this.kodeTransaksi,
      penjualId: data.penjualId.present ? data.penjualId.value : this.penjualId,
      tanggalTransaksi: data.tanggalTransaksi.present
          ? data.tanggalTransaksi.value
          : this.tanggalTransaksi,
      status: data.status.present ? data.status.value : this.status,
      jenisPembayaran: data.jenisPembayaran.present
          ? data.jenisPembayaran.value
          : this.jenisPembayaran,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      alasanPembatalan: data.alasanPembatalan.present
          ? data.alasanPembatalan.value
          : this.alasanPembatalan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalTransaksiData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('kodeTransaksi: $kodeTransaksi, ')
          ..write('penjualId: $penjualId, ')
          ..write('tanggalTransaksi: $tanggalTransaksi, ')
          ..write('status: $status, ')
          ..write('jenisPembayaran: $jenisPembayaran, ')
          ..write('catatan: $catatan, ')
          ..write('alasanPembatalan: $alasanPembatalan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    kodeTransaksi,
    penjualId,
    tanggalTransaksi,
    status,
    jenisPembayaran,
    catatan,
    alasanPembatalan,
    createdBy,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalTransaksiData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.kodeTransaksi == this.kodeTransaksi &&
          other.penjualId == this.penjualId &&
          other.tanggalTransaksi == this.tanggalTransaksi &&
          other.status == this.status &&
          other.jenisPembayaran == this.jenisPembayaran &&
          other.catatan == this.catatan &&
          other.alasanPembatalan == this.alasanPembatalan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalTransaksiCompanion extends UpdateCompanion<LocalTransaksiData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> id;
  final Value<String> kodeTransaksi;
  final Value<String> penjualId;
  final Value<DateTime> tanggalTransaksi;
  final Value<String> status;
  final Value<String> jenisPembayaran;
  final Value<String?> catatan;
  final Value<String?> alasanPembatalan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalTransaksiCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.kodeTransaksi = const Value.absent(),
    this.penjualId = const Value.absent(),
    this.tanggalTransaksi = const Value.absent(),
    this.status = const Value.absent(),
    this.jenisPembayaran = const Value.absent(),
    this.catatan = const Value.absent(),
    this.alasanPembatalan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalTransaksiCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String kodeTransaksi,
    required String penjualId,
    required DateTime tanggalTransaksi,
    this.status = const Value.absent(),
    this.jenisPembayaran = const Value.absent(),
    this.catatan = const Value.absent(),
    this.alasanPembatalan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kodeTransaksi = Value(kodeTransaksi),
       penjualId = Value(penjualId),
       tanggalTransaksi = Value(tanggalTransaksi);
  static Insertable<LocalTransaksiData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? id,
    Expression<String>? kodeTransaksi,
    Expression<String>? penjualId,
    Expression<DateTime>? tanggalTransaksi,
    Expression<String>? status,
    Expression<String>? jenisPembayaran,
    Expression<String>? catatan,
    Expression<String>? alasanPembatalan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (kodeTransaksi != null) 'kode_transaksi': kodeTransaksi,
      if (penjualId != null) 'penjual_id': penjualId,
      if (tanggalTransaksi != null) 'tanggal_transaksi': tanggalTransaksi,
      if (status != null) 'status': status,
      if (jenisPembayaran != null) 'jenis_pembayaran': jenisPembayaran,
      if (catatan != null) 'catatan': catatan,
      if (alasanPembatalan != null) 'alasan_pembatalan': alasanPembatalan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalTransaksiCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? id,
    Value<String>? kodeTransaksi,
    Value<String>? penjualId,
    Value<DateTime>? tanggalTransaksi,
    Value<String>? status,
    Value<String>? jenisPembayaran,
    Value<String?>? catatan,
    Value<String?>? alasanPembatalan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalTransaksiCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      kodeTransaksi: kodeTransaksi ?? this.kodeTransaksi,
      penjualId: penjualId ?? this.penjualId,
      tanggalTransaksi: tanggalTransaksi ?? this.tanggalTransaksi,
      status: status ?? this.status,
      jenisPembayaran: jenisPembayaran ?? this.jenisPembayaran,
      catatan: catatan ?? this.catatan,
      alasanPembatalan: alasanPembatalan ?? this.alasanPembatalan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kodeTransaksi.present) {
      map['kode_transaksi'] = Variable<String>(kodeTransaksi.value);
    }
    if (penjualId.present) {
      map['penjual_id'] = Variable<String>(penjualId.value);
    }
    if (tanggalTransaksi.present) {
      map['tanggal_transaksi'] = Variable<DateTime>(tanggalTransaksi.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (jenisPembayaran.present) {
      map['jenis_pembayaran'] = Variable<String>(jenisPembayaran.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (alasanPembatalan.present) {
      map['alasan_pembatalan'] = Variable<String>(alasanPembatalan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalTransaksiCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('kodeTransaksi: $kodeTransaksi, ')
          ..write('penjualId: $penjualId, ')
          ..write('tanggalTransaksi: $tanggalTransaksi, ')
          ..write('status: $status, ')
          ..write('jenisPembayaran: $jenisPembayaran, ')
          ..write('catatan: $catatan, ')
          ..write('alasanPembatalan: $alasanPembatalan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalTransaksiItemTable extends LocalTransaksiItem
    with TableInfo<$LocalTransaksiItemTable, LocalTransaksiItemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalTransaksiItemTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transaksiIdMeta = const VerificationMeta(
    'transaksiId',
  );
  @override
  late final GeneratedColumn<String> transaksiId = GeneratedColumn<String>(
    'transaksi_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisBuahIdMeta = const VerificationMeta(
    'jenisBuahId',
  );
  @override
  late final GeneratedColumn<int> jenisBuahId = GeneratedColumn<int>(
    'jenis_buah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaPerKgMeta = const VerificationMeta(
    'hargaPerKg',
  );
  @override
  late final GeneratedColumn<String> hargaPerKg = GeneratedColumn<String>(
    'harga_per_kg',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratKotorKgMeta = const VerificationMeta(
    'beratKotorKg',
  );
  @override
  late final GeneratedColumn<String> beratKotorKg = GeneratedColumn<String>(
    'berat_kotor_kg',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _persentasePotonganMeta =
      const VerificationMeta('persentasePotongan');
  @override
  late final GeneratedColumn<String> persentasePotongan =
      GeneratedColumn<String>(
        'persentase_potongan',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('0'),
      );
  static const VerificationMeta _beratBersihKgMeta = const VerificationMeta(
    'beratBersihKg',
  );
  @override
  late final GeneratedColumn<String> beratBersihKg = GeneratedColumn<String>(
    'berat_bersih_kg',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nilaiPotonganRpMeta = const VerificationMeta(
    'nilaiPotonganRp',
  );
  @override
  late final GeneratedColumn<String> nilaiPotonganRp = GeneratedColumn<String>(
    'nilai_potongan_rp',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('0'),
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<String> subtotal = GeneratedColumn<String>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    transaksiId,
    jenisBuahId,
    hargaPerKg,
    beratKotorKg,
    persentasePotongan,
    beratBersihKg,
    nilaiPotonganRp,
    subtotal,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_transaksi_item';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalTransaksiItemData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('transaksi_id')) {
      context.handle(
        _transaksiIdMeta,
        transaksiId.isAcceptableOrUnknown(
          data['transaksi_id']!,
          _transaksiIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transaksiIdMeta);
    }
    if (data.containsKey('jenis_buah_id')) {
      context.handle(
        _jenisBuahIdMeta,
        jenisBuahId.isAcceptableOrUnknown(
          data['jenis_buah_id']!,
          _jenisBuahIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jenisBuahIdMeta);
    }
    if (data.containsKey('harga_per_kg')) {
      context.handle(
        _hargaPerKgMeta,
        hargaPerKg.isAcceptableOrUnknown(
          data['harga_per_kg']!,
          _hargaPerKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaPerKgMeta);
    }
    if (data.containsKey('berat_kotor_kg')) {
      context.handle(
        _beratKotorKgMeta,
        beratKotorKg.isAcceptableOrUnknown(
          data['berat_kotor_kg']!,
          _beratKotorKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratKotorKgMeta);
    }
    if (data.containsKey('persentase_potongan')) {
      context.handle(
        _persentasePotonganMeta,
        persentasePotongan.isAcceptableOrUnknown(
          data['persentase_potongan']!,
          _persentasePotonganMeta,
        ),
      );
    }
    if (data.containsKey('berat_bersih_kg')) {
      context.handle(
        _beratBersihKgMeta,
        beratBersihKg.isAcceptableOrUnknown(
          data['berat_bersih_kg']!,
          _beratBersihKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratBersihKgMeta);
    }
    if (data.containsKey('nilai_potongan_rp')) {
      context.handle(
        _nilaiPotonganRpMeta,
        nilaiPotonganRp.isAcceptableOrUnknown(
          data['nilai_potongan_rp']!,
          _nilaiPotonganRpMeta,
        ),
      );
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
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
  LocalTransaksiItemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalTransaksiItemData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      transaksiId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transaksi_id'],
      )!,
      jenisBuahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jenis_buah_id'],
      )!,
      hargaPerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}harga_per_kg'],
      )!,
      beratKotorKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berat_kotor_kg'],
      )!,
      persentasePotongan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}persentase_potongan'],
      )!,
      beratBersihKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berat_bersih_kg'],
      )!,
      nilaiPotonganRp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_potongan_rp'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subtotal'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalTransaksiItemTable createAlias(String alias) {
    return $LocalTransaksiItemTable(attachedDatabase, alias);
  }
}

class LocalTransaksiItemData extends DataClass
    implements Insertable<LocalTransaksiItemData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final String id;
  final String transaksiId;
  final int jenisBuahId;
  final String hargaPerKg;
  final String beratKotorKg;
  final String persentasePotongan;
  final String beratBersihKg;
  final String nilaiPotonganRp;
  final String subtotal;
  final DateTime createdAt;
  const LocalTransaksiItemData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.transaksiId,
    required this.jenisBuahId,
    required this.hargaPerKg,
    required this.beratKotorKg,
    required this.persentasePotongan,
    required this.beratBersihKg,
    required this.nilaiPotonganRp,
    required this.subtotal,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['transaksi_id'] = Variable<String>(transaksiId);
    map['jenis_buah_id'] = Variable<int>(jenisBuahId);
    map['harga_per_kg'] = Variable<String>(hargaPerKg);
    map['berat_kotor_kg'] = Variable<String>(beratKotorKg);
    map['persentase_potongan'] = Variable<String>(persentasePotongan);
    map['berat_bersih_kg'] = Variable<String>(beratBersihKg);
    map['nilai_potongan_rp'] = Variable<String>(nilaiPotonganRp);
    map['subtotal'] = Variable<String>(subtotal);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalTransaksiItemCompanion toCompanion(bool nullToAbsent) {
    return LocalTransaksiItemCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      transaksiId: Value(transaksiId),
      jenisBuahId: Value(jenisBuahId),
      hargaPerKg: Value(hargaPerKg),
      beratKotorKg: Value(beratKotorKg),
      persentasePotongan: Value(persentasePotongan),
      beratBersihKg: Value(beratBersihKg),
      nilaiPotonganRp: Value(nilaiPotonganRp),
      subtotal: Value(subtotal),
      createdAt: Value(createdAt),
    );
  }

  factory LocalTransaksiItemData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalTransaksiItemData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      transaksiId: serializer.fromJson<String>(json['transaksiId']),
      jenisBuahId: serializer.fromJson<int>(json['jenisBuahId']),
      hargaPerKg: serializer.fromJson<String>(json['hargaPerKg']),
      beratKotorKg: serializer.fromJson<String>(json['beratKotorKg']),
      persentasePotongan: serializer.fromJson<String>(
        json['persentasePotongan'],
      ),
      beratBersihKg: serializer.fromJson<String>(json['beratBersihKg']),
      nilaiPotonganRp: serializer.fromJson<String>(json['nilaiPotonganRp']),
      subtotal: serializer.fromJson<String>(json['subtotal']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'transaksiId': serializer.toJson<String>(transaksiId),
      'jenisBuahId': serializer.toJson<int>(jenisBuahId),
      'hargaPerKg': serializer.toJson<String>(hargaPerKg),
      'beratKotorKg': serializer.toJson<String>(beratKotorKg),
      'persentasePotongan': serializer.toJson<String>(persentasePotongan),
      'beratBersihKg': serializer.toJson<String>(beratBersihKg),
      'nilaiPotonganRp': serializer.toJson<String>(nilaiPotonganRp),
      'subtotal': serializer.toJson<String>(subtotal),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalTransaksiItemData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? id,
    String? transaksiId,
    int? jenisBuahId,
    String? hargaPerKg,
    String? beratKotorKg,
    String? persentasePotongan,
    String? beratBersihKg,
    String? nilaiPotonganRp,
    String? subtotal,
    DateTime? createdAt,
  }) => LocalTransaksiItemData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    transaksiId: transaksiId ?? this.transaksiId,
    jenisBuahId: jenisBuahId ?? this.jenisBuahId,
    hargaPerKg: hargaPerKg ?? this.hargaPerKg,
    beratKotorKg: beratKotorKg ?? this.beratKotorKg,
    persentasePotongan: persentasePotongan ?? this.persentasePotongan,
    beratBersihKg: beratBersihKg ?? this.beratBersihKg,
    nilaiPotonganRp: nilaiPotonganRp ?? this.nilaiPotonganRp,
    subtotal: subtotal ?? this.subtotal,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalTransaksiItemData copyWithCompanion(LocalTransaksiItemCompanion data) {
    return LocalTransaksiItemData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      transaksiId: data.transaksiId.present
          ? data.transaksiId.value
          : this.transaksiId,
      jenisBuahId: data.jenisBuahId.present
          ? data.jenisBuahId.value
          : this.jenisBuahId,
      hargaPerKg: data.hargaPerKg.present
          ? data.hargaPerKg.value
          : this.hargaPerKg,
      beratKotorKg: data.beratKotorKg.present
          ? data.beratKotorKg.value
          : this.beratKotorKg,
      persentasePotongan: data.persentasePotongan.present
          ? data.persentasePotongan.value
          : this.persentasePotongan,
      beratBersihKg: data.beratBersihKg.present
          ? data.beratBersihKg.value
          : this.beratBersihKg,
      nilaiPotonganRp: data.nilaiPotonganRp.present
          ? data.nilaiPotonganRp.value
          : this.nilaiPotonganRp,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalTransaksiItemData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('transaksiId: $transaksiId, ')
          ..write('jenisBuahId: $jenisBuahId, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('beratKotorKg: $beratKotorKg, ')
          ..write('persentasePotongan: $persentasePotongan, ')
          ..write('beratBersihKg: $beratBersihKg, ')
          ..write('nilaiPotonganRp: $nilaiPotonganRp, ')
          ..write('subtotal: $subtotal, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    transaksiId,
    jenisBuahId,
    hargaPerKg,
    beratKotorKg,
    persentasePotongan,
    beratBersihKg,
    nilaiPotonganRp,
    subtotal,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalTransaksiItemData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.transaksiId == this.transaksiId &&
          other.jenisBuahId == this.jenisBuahId &&
          other.hargaPerKg == this.hargaPerKg &&
          other.beratKotorKg == this.beratKotorKg &&
          other.persentasePotongan == this.persentasePotongan &&
          other.beratBersihKg == this.beratBersihKg &&
          other.nilaiPotonganRp == this.nilaiPotonganRp &&
          other.subtotal == this.subtotal &&
          other.createdAt == this.createdAt);
}

class LocalTransaksiItemCompanion
    extends UpdateCompanion<LocalTransaksiItemData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> id;
  final Value<String> transaksiId;
  final Value<int> jenisBuahId;
  final Value<String> hargaPerKg;
  final Value<String> beratKotorKg;
  final Value<String> persentasePotongan;
  final Value<String> beratBersihKg;
  final Value<String> nilaiPotonganRp;
  final Value<String> subtotal;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LocalTransaksiItemCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.transaksiId = const Value.absent(),
    this.jenisBuahId = const Value.absent(),
    this.hargaPerKg = const Value.absent(),
    this.beratKotorKg = const Value.absent(),
    this.persentasePotongan = const Value.absent(),
    this.beratBersihKg = const Value.absent(),
    this.nilaiPotonganRp = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalTransaksiItemCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String transaksiId,
    required int jenisBuahId,
    required String hargaPerKg,
    required String beratKotorKg,
    this.persentasePotongan = const Value.absent(),
    required String beratBersihKg,
    this.nilaiPotonganRp = const Value.absent(),
    required String subtotal,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       transaksiId = Value(transaksiId),
       jenisBuahId = Value(jenisBuahId),
       hargaPerKg = Value(hargaPerKg),
       beratKotorKg = Value(beratKotorKg),
       beratBersihKg = Value(beratBersihKg),
       subtotal = Value(subtotal);
  static Insertable<LocalTransaksiItemData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? id,
    Expression<String>? transaksiId,
    Expression<int>? jenisBuahId,
    Expression<String>? hargaPerKg,
    Expression<String>? beratKotorKg,
    Expression<String>? persentasePotongan,
    Expression<String>? beratBersihKg,
    Expression<String>? nilaiPotonganRp,
    Expression<String>? subtotal,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (transaksiId != null) 'transaksi_id': transaksiId,
      if (jenisBuahId != null) 'jenis_buah_id': jenisBuahId,
      if (hargaPerKg != null) 'harga_per_kg': hargaPerKg,
      if (beratKotorKg != null) 'berat_kotor_kg': beratKotorKg,
      if (persentasePotongan != null) 'persentase_potongan': persentasePotongan,
      if (beratBersihKg != null) 'berat_bersih_kg': beratBersihKg,
      if (nilaiPotonganRp != null) 'nilai_potongan_rp': nilaiPotonganRp,
      if (subtotal != null) 'subtotal': subtotal,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalTransaksiItemCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? id,
    Value<String>? transaksiId,
    Value<int>? jenisBuahId,
    Value<String>? hargaPerKg,
    Value<String>? beratKotorKg,
    Value<String>? persentasePotongan,
    Value<String>? beratBersihKg,
    Value<String>? nilaiPotonganRp,
    Value<String>? subtotal,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalTransaksiItemCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      transaksiId: transaksiId ?? this.transaksiId,
      jenisBuahId: jenisBuahId ?? this.jenisBuahId,
      hargaPerKg: hargaPerKg ?? this.hargaPerKg,
      beratKotorKg: beratKotorKg ?? this.beratKotorKg,
      persentasePotongan: persentasePotongan ?? this.persentasePotongan,
      beratBersihKg: beratBersihKg ?? this.beratBersihKg,
      nilaiPotonganRp: nilaiPotonganRp ?? this.nilaiPotonganRp,
      subtotal: subtotal ?? this.subtotal,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (transaksiId.present) {
      map['transaksi_id'] = Variable<String>(transaksiId.value);
    }
    if (jenisBuahId.present) {
      map['jenis_buah_id'] = Variable<int>(jenisBuahId.value);
    }
    if (hargaPerKg.present) {
      map['harga_per_kg'] = Variable<String>(hargaPerKg.value);
    }
    if (beratKotorKg.present) {
      map['berat_kotor_kg'] = Variable<String>(beratKotorKg.value);
    }
    if (persentasePotongan.present) {
      map['persentase_potongan'] = Variable<String>(persentasePotongan.value);
    }
    if (beratBersihKg.present) {
      map['berat_bersih_kg'] = Variable<String>(beratBersihKg.value);
    }
    if (nilaiPotonganRp.present) {
      map['nilai_potongan_rp'] = Variable<String>(nilaiPotonganRp.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<String>(subtotal.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalTransaksiItemCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('transaksiId: $transaksiId, ')
          ..write('jenisBuahId: $jenisBuahId, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('beratKotorKg: $beratKotorKg, ')
          ..write('persentasePotongan: $persentasePotongan, ')
          ..write('beratBersihKg: $beratBersihKg, ')
          ..write('nilaiPotonganRp: $nilaiPotonganRp, ')
          ..write('subtotal: $subtotal, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalPabrikTable extends LocalPabrik
    with TableInfo<$LocalPabrikTable, LocalPabrikData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPabrikTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kontakMeta = const VerificationMeta('kontak');
  @override
  late final GeneratedColumn<String> kontak = GeneratedColumn<String>(
    'kontak',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    nama,
    alamat,
    kontak,
    isActive,
    createdBy,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_pabrik';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPabrikData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('kontak')) {
      context.handle(
        _kontakMeta,
        kontak.isAcceptableOrUnknown(data['kontak']!, _kontakMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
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
  LocalPabrikData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPabrikData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      kontak: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kontak'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalPabrikTable createAlias(String alias) {
    return $LocalPabrikTable(attachedDatabase, alias);
  }
}

class LocalPabrikData extends DataClass implements Insertable<LocalPabrikData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final String id;
  final String nama;
  final String? alamat;
  final String? kontak;
  final bool isActive;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalPabrikData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.nama,
    this.alamat,
    this.kontak,
    required this.isActive,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    if (!nullToAbsent || kontak != null) {
      map['kontak'] = Variable<String>(kontak);
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalPabrikCompanion toCompanion(bool nullToAbsent) {
    return LocalPabrikCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      nama: Value(nama),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      kontak: kontak == null && nullToAbsent
          ? const Value.absent()
          : Value(kontak),
      isActive: Value(isActive),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalPabrikData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPabrikData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      kontak: serializer.fromJson<String?>(json['kontak']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'alamat': serializer.toJson<String?>(alamat),
      'kontak': serializer.toJson<String?>(kontak),
      'isActive': serializer.toJson<bool>(isActive),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalPabrikData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? id,
    String? nama,
    Value<String?> alamat = const Value.absent(),
    Value<String?> kontak = const Value.absent(),
    bool? isActive,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalPabrikData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    nama: nama ?? this.nama,
    alamat: alamat.present ? alamat.value : this.alamat,
    kontak: kontak.present ? kontak.value : this.kontak,
    isActive: isActive ?? this.isActive,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalPabrikData copyWithCompanion(LocalPabrikCompanion data) {
    return LocalPabrikData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      kontak: data.kontak.present ? data.kontak.value : this.kontak,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPabrikData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamat: $alamat, ')
          ..write('kontak: $kontak, ')
          ..write('isActive: $isActive, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    nama,
    alamat,
    kontak,
    isActive,
    createdBy,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPabrikData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.alamat == this.alamat &&
          other.kontak == this.kontak &&
          other.isActive == this.isActive &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalPabrikCompanion extends UpdateCompanion<LocalPabrikData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> id;
  final Value<String> nama;
  final Value<String?> alamat;
  final Value<String?> kontak;
  final Value<bool> isActive;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalPabrikCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.alamat = const Value.absent(),
    this.kontak = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPabrikCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String nama,
    this.alamat = const Value.absent(),
    this.kontak = const Value.absent(),
    this.isActive = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nama = Value(nama);
  static Insertable<LocalPabrikData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? id,
    Expression<String>? nama,
    Expression<String>? alamat,
    Expression<String>? kontak,
    Expression<bool>? isActive,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (alamat != null) 'alamat': alamat,
      if (kontak != null) 'kontak': kontak,
      if (isActive != null) 'is_active': isActive,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPabrikCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? id,
    Value<String>? nama,
    Value<String?>? alamat,
    Value<String?>? kontak,
    Value<bool>? isActive,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalPabrikCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      nama: nama ?? this.nama,
      alamat: alamat ?? this.alamat,
      kontak: kontak ?? this.kontak,
      isActive: isActive ?? this.isActive,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (kontak.present) {
      map['kontak'] = Variable<String>(kontak.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPabrikCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamat: $alamat, ')
          ..write('kontak: $kontak, ')
          ..write('isActive: $isActive, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalPengirimanPabrikTable extends LocalPengirimanPabrik
    with TableInfo<$LocalPengirimanPabrikTable, LocalPengirimanPabrikData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPengirimanPabrikTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kodePengirimanMeta = const VerificationMeta(
    'kodePengiriman',
  );
  @override
  late final GeneratedColumn<String> kodePengiriman = GeneratedColumn<String>(
    'kode_pengiriman',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _pabrikIdMeta = const VerificationMeta(
    'pabrikId',
  );
  @override
  late final GeneratedColumn<String> pabrikId = GeneratedColumn<String>(
    'pabrik_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platNomorMeta = const VerificationMeta(
    'platNomor',
  );
  @override
  late final GeneratedColumn<String> platNomor = GeneratedColumn<String>(
    'plat_nomor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaSopirMeta = const VerificationMeta(
    'namaSopir',
  );
  @override
  late final GeneratedColumn<String> namaSopir = GeneratedColumn<String>(
    'nama_sopir',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalKirimMeta = const VerificationMeta(
    'tanggalKirim',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalKirim = GeneratedColumn<DateTime>(
    'tanggal_kirim',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratDikirimKgMeta = const VerificationMeta(
    'beratDikirimKg',
  );
  @override
  late final GeneratedColumn<String> beratDikirimKg = GeneratedColumn<String>(
    'berat_dikirim_kg',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratSampaiKgMeta = const VerificationMeta(
    'beratSampaiKg',
  );
  @override
  late final GeneratedColumn<String> beratSampaiKg = GeneratedColumn<String>(
    'berat_sampai_kg',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _beratDitolakKgMeta = const VerificationMeta(
    'beratDitolakKg',
  );
  @override
  late final GeneratedColumn<String> beratDitolakKg = GeneratedColumn<String>(
    'berat_ditolak_kg',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _persentasePotonganPabrikMeta =
      const VerificationMeta('persentasePotonganPabrik');
  @override
  late final GeneratedColumn<String> persentasePotonganPabrik =
      GeneratedColumn<String>(
        'persentase_potongan_pabrik',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hargaJualPerKgMeta = const VerificationMeta(
    'hargaJualPerKg',
  );
  @override
  late final GeneratedColumn<String> hargaJualPerKg = GeneratedColumn<String>(
    'harga_jual_per_kg',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _potonganLainnyaRpMeta = const VerificationMeta(
    'potonganLainnyaRp',
  );
  @override
  late final GeneratedColumn<String> potonganLainnyaRp =
      GeneratedColumn<String>(
        'potongan_lainnya_rp',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _potonganSortasiPerKgMeta =
      const VerificationMeta('potonganSortasiPerKg');
  @override
  late final GeneratedColumn<String> potonganSortasiPerKg =
      GeneratedColumn<String>(
        'potongan_sortasi_per_kg',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _beratDiterimaKgMeta = const VerificationMeta(
    'beratDiterimaKg',
  );
  @override
  late final GeneratedColumn<String> beratDiterimaKg = GeneratedColumn<String>(
    'berat_diterima_kg',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _beratBersihKgMeta = const VerificationMeta(
    'beratBersihKg',
  );
  @override
  late final GeneratedColumn<String> beratBersihKg = GeneratedColumn<String>(
    'berat_bersih_kg',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _susutBuahKgMeta = const VerificationMeta(
    'susutBuahKg',
  );
  @override
  late final GeneratedColumn<String> susutBuahKg = GeneratedColumn<String>(
    'susut_buah_kg',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiPotonganRpMeta = const VerificationMeta(
    'nilaiPotonganRp',
  );
  @override
  late final GeneratedColumn<String> nilaiPotonganRp = GeneratedColumn<String>(
    'nilai_potongan_rp',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nilaiPotonganSortasiRpMeta =
      const VerificationMeta('nilaiPotonganSortasiRp');
  @override
  late final GeneratedColumn<String> nilaiPotonganSortasiRp =
      GeneratedColumn<String>(
        'nilai_potongan_sortasi_rp',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _totalNilaiJualMeta = const VerificationMeta(
    'totalNilaiJual',
  );
  @override
  late final GeneratedColumn<String> totalNilaiJual = GeneratedColumn<String>(
    'total_nilai_jual',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('berangkat'),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    kodePengiriman,
    pabrikId,
    platNomor,
    namaSopir,
    tanggalKirim,
    beratDikirimKg,
    beratSampaiKg,
    beratDitolakKg,
    persentasePotonganPabrik,
    hargaJualPerKg,
    potonganLainnyaRp,
    potonganSortasiPerKg,
    beratDiterimaKg,
    beratBersihKg,
    susutBuahKg,
    nilaiPotonganRp,
    nilaiPotonganSortasiRp,
    totalNilaiJual,
    status,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_pengiriman_pabrik';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPengirimanPabrikData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kode_pengiriman')) {
      context.handle(
        _kodePengirimanMeta,
        kodePengiriman.isAcceptableOrUnknown(
          data['kode_pengiriman']!,
          _kodePengirimanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kodePengirimanMeta);
    }
    if (data.containsKey('pabrik_id')) {
      context.handle(
        _pabrikIdMeta,
        pabrikId.isAcceptableOrUnknown(data['pabrik_id']!, _pabrikIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pabrikIdMeta);
    }
    if (data.containsKey('plat_nomor')) {
      context.handle(
        _platNomorMeta,
        platNomor.isAcceptableOrUnknown(data['plat_nomor']!, _platNomorMeta),
      );
    } else if (isInserting) {
      context.missing(_platNomorMeta);
    }
    if (data.containsKey('nama_sopir')) {
      context.handle(
        _namaSopirMeta,
        namaSopir.isAcceptableOrUnknown(data['nama_sopir']!, _namaSopirMeta),
      );
    } else if (isInserting) {
      context.missing(_namaSopirMeta);
    }
    if (data.containsKey('tanggal_kirim')) {
      context.handle(
        _tanggalKirimMeta,
        tanggalKirim.isAcceptableOrUnknown(
          data['tanggal_kirim']!,
          _tanggalKirimMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalKirimMeta);
    }
    if (data.containsKey('berat_dikirim_kg')) {
      context.handle(
        _beratDikirimKgMeta,
        beratDikirimKg.isAcceptableOrUnknown(
          data['berat_dikirim_kg']!,
          _beratDikirimKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratDikirimKgMeta);
    }
    if (data.containsKey('berat_sampai_kg')) {
      context.handle(
        _beratSampaiKgMeta,
        beratSampaiKg.isAcceptableOrUnknown(
          data['berat_sampai_kg']!,
          _beratSampaiKgMeta,
        ),
      );
    }
    if (data.containsKey('berat_ditolak_kg')) {
      context.handle(
        _beratDitolakKgMeta,
        beratDitolakKg.isAcceptableOrUnknown(
          data['berat_ditolak_kg']!,
          _beratDitolakKgMeta,
        ),
      );
    }
    if (data.containsKey('persentase_potongan_pabrik')) {
      context.handle(
        _persentasePotonganPabrikMeta,
        persentasePotonganPabrik.isAcceptableOrUnknown(
          data['persentase_potongan_pabrik']!,
          _persentasePotonganPabrikMeta,
        ),
      );
    }
    if (data.containsKey('harga_jual_per_kg')) {
      context.handle(
        _hargaJualPerKgMeta,
        hargaJualPerKg.isAcceptableOrUnknown(
          data['harga_jual_per_kg']!,
          _hargaJualPerKgMeta,
        ),
      );
    }
    if (data.containsKey('potongan_lainnya_rp')) {
      context.handle(
        _potonganLainnyaRpMeta,
        potonganLainnyaRp.isAcceptableOrUnknown(
          data['potongan_lainnya_rp']!,
          _potonganLainnyaRpMeta,
        ),
      );
    }
    if (data.containsKey('potongan_sortasi_per_kg')) {
      context.handle(
        _potonganSortasiPerKgMeta,
        potonganSortasiPerKg.isAcceptableOrUnknown(
          data['potongan_sortasi_per_kg']!,
          _potonganSortasiPerKgMeta,
        ),
      );
    }
    if (data.containsKey('berat_diterima_kg')) {
      context.handle(
        _beratDiterimaKgMeta,
        beratDiterimaKg.isAcceptableOrUnknown(
          data['berat_diterima_kg']!,
          _beratDiterimaKgMeta,
        ),
      );
    }
    if (data.containsKey('berat_bersih_kg')) {
      context.handle(
        _beratBersihKgMeta,
        beratBersihKg.isAcceptableOrUnknown(
          data['berat_bersih_kg']!,
          _beratBersihKgMeta,
        ),
      );
    }
    if (data.containsKey('susut_buah_kg')) {
      context.handle(
        _susutBuahKgMeta,
        susutBuahKg.isAcceptableOrUnknown(
          data['susut_buah_kg']!,
          _susutBuahKgMeta,
        ),
      );
    }
    if (data.containsKey('nilai_potongan_rp')) {
      context.handle(
        _nilaiPotonganRpMeta,
        nilaiPotonganRp.isAcceptableOrUnknown(
          data['nilai_potongan_rp']!,
          _nilaiPotonganRpMeta,
        ),
      );
    }
    if (data.containsKey('nilai_potongan_sortasi_rp')) {
      context.handle(
        _nilaiPotonganSortasiRpMeta,
        nilaiPotonganSortasiRp.isAcceptableOrUnknown(
          data['nilai_potongan_sortasi_rp']!,
          _nilaiPotonganSortasiRpMeta,
        ),
      );
    }
    if (data.containsKey('total_nilai_jual')) {
      context.handle(
        _totalNilaiJualMeta,
        totalNilaiJual.isAcceptableOrUnknown(
          data['total_nilai_jual']!,
          _totalNilaiJualMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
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
  LocalPengirimanPabrikData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPengirimanPabrikData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kodePengiriman: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode_pengiriman'],
      )!,
      pabrikId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pabrik_id'],
      )!,
      platNomor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plat_nomor'],
      )!,
      namaSopir: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_sopir'],
      )!,
      tanggalKirim: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_kirim'],
      )!,
      beratDikirimKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berat_dikirim_kg'],
      )!,
      beratSampaiKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berat_sampai_kg'],
      ),
      beratDitolakKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berat_ditolak_kg'],
      ),
      persentasePotonganPabrik: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}persentase_potongan_pabrik'],
      ),
      hargaJualPerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}harga_jual_per_kg'],
      ),
      potonganLainnyaRp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}potongan_lainnya_rp'],
      ),
      potonganSortasiPerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}potongan_sortasi_per_kg'],
      ),
      beratDiterimaKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berat_diterima_kg'],
      ),
      beratBersihKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}berat_bersih_kg'],
      ),
      susutBuahKg: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}susut_buah_kg'],
      ),
      nilaiPotonganRp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_potongan_rp'],
      ),
      nilaiPotonganSortasiRp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai_potongan_sortasi_rp'],
      ),
      totalNilaiJual: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}total_nilai_jual'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalPengirimanPabrikTable createAlias(String alias) {
    return $LocalPengirimanPabrikTable(attachedDatabase, alias);
  }
}

class LocalPengirimanPabrikData extends DataClass
    implements Insertable<LocalPengirimanPabrikData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final String id;
  final String kodePengiriman;
  final String pabrikId;
  final String platNomor;
  final String namaSopir;
  final DateTime tanggalKirim;
  final String beratDikirimKg;
  final String? beratSampaiKg;
  final String? beratDitolakKg;
  final String? persentasePotonganPabrik;
  final String? hargaJualPerKg;
  final String? potonganLainnyaRp;
  final String? potonganSortasiPerKg;
  final String? beratDiterimaKg;
  final String? beratBersihKg;
  final String? susutBuahKg;
  final String? nilaiPotonganRp;
  final String? nilaiPotonganSortasiRp;
  final String? totalNilaiJual;
  final String status;
  final String? catatan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalPengirimanPabrikData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.kodePengiriman,
    required this.pabrikId,
    required this.platNomor,
    required this.namaSopir,
    required this.tanggalKirim,
    required this.beratDikirimKg,
    this.beratSampaiKg,
    this.beratDitolakKg,
    this.persentasePotonganPabrik,
    this.hargaJualPerKg,
    this.potonganLainnyaRp,
    this.potonganSortasiPerKg,
    this.beratDiterimaKg,
    this.beratBersihKg,
    this.susutBuahKg,
    this.nilaiPotonganRp,
    this.nilaiPotonganSortasiRp,
    this.totalNilaiJual,
    required this.status,
    this.catatan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['kode_pengiriman'] = Variable<String>(kodePengiriman);
    map['pabrik_id'] = Variable<String>(pabrikId);
    map['plat_nomor'] = Variable<String>(platNomor);
    map['nama_sopir'] = Variable<String>(namaSopir);
    map['tanggal_kirim'] = Variable<DateTime>(tanggalKirim);
    map['berat_dikirim_kg'] = Variable<String>(beratDikirimKg);
    if (!nullToAbsent || beratSampaiKg != null) {
      map['berat_sampai_kg'] = Variable<String>(beratSampaiKg);
    }
    if (!nullToAbsent || beratDitolakKg != null) {
      map['berat_ditolak_kg'] = Variable<String>(beratDitolakKg);
    }
    if (!nullToAbsent || persentasePotonganPabrik != null) {
      map['persentase_potongan_pabrik'] = Variable<String>(
        persentasePotonganPabrik,
      );
    }
    if (!nullToAbsent || hargaJualPerKg != null) {
      map['harga_jual_per_kg'] = Variable<String>(hargaJualPerKg);
    }
    if (!nullToAbsent || potonganLainnyaRp != null) {
      map['potongan_lainnya_rp'] = Variable<String>(potonganLainnyaRp);
    }
    if (!nullToAbsent || potonganSortasiPerKg != null) {
      map['potongan_sortasi_per_kg'] = Variable<String>(potonganSortasiPerKg);
    }
    if (!nullToAbsent || beratDiterimaKg != null) {
      map['berat_diterima_kg'] = Variable<String>(beratDiterimaKg);
    }
    if (!nullToAbsent || beratBersihKg != null) {
      map['berat_bersih_kg'] = Variable<String>(beratBersihKg);
    }
    if (!nullToAbsent || susutBuahKg != null) {
      map['susut_buah_kg'] = Variable<String>(susutBuahKg);
    }
    if (!nullToAbsent || nilaiPotonganRp != null) {
      map['nilai_potongan_rp'] = Variable<String>(nilaiPotonganRp);
    }
    if (!nullToAbsent || nilaiPotonganSortasiRp != null) {
      map['nilai_potongan_sortasi_rp'] = Variable<String>(
        nilaiPotonganSortasiRp,
      );
    }
    if (!nullToAbsent || totalNilaiJual != null) {
      map['total_nilai_jual'] = Variable<String>(totalNilaiJual);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalPengirimanPabrikCompanion toCompanion(bool nullToAbsent) {
    return LocalPengirimanPabrikCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      kodePengiriman: Value(kodePengiriman),
      pabrikId: Value(pabrikId),
      platNomor: Value(platNomor),
      namaSopir: Value(namaSopir),
      tanggalKirim: Value(tanggalKirim),
      beratDikirimKg: Value(beratDikirimKg),
      beratSampaiKg: beratSampaiKg == null && nullToAbsent
          ? const Value.absent()
          : Value(beratSampaiKg),
      beratDitolakKg: beratDitolakKg == null && nullToAbsent
          ? const Value.absent()
          : Value(beratDitolakKg),
      persentasePotonganPabrik: persentasePotonganPabrik == null && nullToAbsent
          ? const Value.absent()
          : Value(persentasePotonganPabrik),
      hargaJualPerKg: hargaJualPerKg == null && nullToAbsent
          ? const Value.absent()
          : Value(hargaJualPerKg),
      potonganLainnyaRp: potonganLainnyaRp == null && nullToAbsent
          ? const Value.absent()
          : Value(potonganLainnyaRp),
      potonganSortasiPerKg: potonganSortasiPerKg == null && nullToAbsent
          ? const Value.absent()
          : Value(potonganSortasiPerKg),
      beratDiterimaKg: beratDiterimaKg == null && nullToAbsent
          ? const Value.absent()
          : Value(beratDiterimaKg),
      beratBersihKg: beratBersihKg == null && nullToAbsent
          ? const Value.absent()
          : Value(beratBersihKg),
      susutBuahKg: susutBuahKg == null && nullToAbsent
          ? const Value.absent()
          : Value(susutBuahKg),
      nilaiPotonganRp: nilaiPotonganRp == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiPotonganRp),
      nilaiPotonganSortasiRp: nilaiPotonganSortasiRp == null && nullToAbsent
          ? const Value.absent()
          : Value(nilaiPotonganSortasiRp),
      totalNilaiJual: totalNilaiJual == null && nullToAbsent
          ? const Value.absent()
          : Value(totalNilaiJual),
      status: Value(status),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalPengirimanPabrikData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPengirimanPabrikData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      kodePengiriman: serializer.fromJson<String>(json['kodePengiriman']),
      pabrikId: serializer.fromJson<String>(json['pabrikId']),
      platNomor: serializer.fromJson<String>(json['platNomor']),
      namaSopir: serializer.fromJson<String>(json['namaSopir']),
      tanggalKirim: serializer.fromJson<DateTime>(json['tanggalKirim']),
      beratDikirimKg: serializer.fromJson<String>(json['beratDikirimKg']),
      beratSampaiKg: serializer.fromJson<String?>(json['beratSampaiKg']),
      beratDitolakKg: serializer.fromJson<String?>(json['beratDitolakKg']),
      persentasePotonganPabrik: serializer.fromJson<String?>(
        json['persentasePotonganPabrik'],
      ),
      hargaJualPerKg: serializer.fromJson<String?>(json['hargaJualPerKg']),
      potonganLainnyaRp: serializer.fromJson<String?>(
        json['potonganLainnyaRp'],
      ),
      potonganSortasiPerKg: serializer.fromJson<String?>(
        json['potonganSortasiPerKg'],
      ),
      beratDiterimaKg: serializer.fromJson<String?>(json['beratDiterimaKg']),
      beratBersihKg: serializer.fromJson<String?>(json['beratBersihKg']),
      susutBuahKg: serializer.fromJson<String?>(json['susutBuahKg']),
      nilaiPotonganRp: serializer.fromJson<String?>(json['nilaiPotonganRp']),
      nilaiPotonganSortasiRp: serializer.fromJson<String?>(
        json['nilaiPotonganSortasiRp'],
      ),
      totalNilaiJual: serializer.fromJson<String?>(json['totalNilaiJual']),
      status: serializer.fromJson<String>(json['status']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'kodePengiriman': serializer.toJson<String>(kodePengiriman),
      'pabrikId': serializer.toJson<String>(pabrikId),
      'platNomor': serializer.toJson<String>(platNomor),
      'namaSopir': serializer.toJson<String>(namaSopir),
      'tanggalKirim': serializer.toJson<DateTime>(tanggalKirim),
      'beratDikirimKg': serializer.toJson<String>(beratDikirimKg),
      'beratSampaiKg': serializer.toJson<String?>(beratSampaiKg),
      'beratDitolakKg': serializer.toJson<String?>(beratDitolakKg),
      'persentasePotonganPabrik': serializer.toJson<String?>(
        persentasePotonganPabrik,
      ),
      'hargaJualPerKg': serializer.toJson<String?>(hargaJualPerKg),
      'potonganLainnyaRp': serializer.toJson<String?>(potonganLainnyaRp),
      'potonganSortasiPerKg': serializer.toJson<String?>(potonganSortasiPerKg),
      'beratDiterimaKg': serializer.toJson<String?>(beratDiterimaKg),
      'beratBersihKg': serializer.toJson<String?>(beratBersihKg),
      'susutBuahKg': serializer.toJson<String?>(susutBuahKg),
      'nilaiPotonganRp': serializer.toJson<String?>(nilaiPotonganRp),
      'nilaiPotonganSortasiRp': serializer.toJson<String?>(
        nilaiPotonganSortasiRp,
      ),
      'totalNilaiJual': serializer.toJson<String?>(totalNilaiJual),
      'status': serializer.toJson<String>(status),
      'catatan': serializer.toJson<String?>(catatan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalPengirimanPabrikData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? id,
    String? kodePengiriman,
    String? pabrikId,
    String? platNomor,
    String? namaSopir,
    DateTime? tanggalKirim,
    String? beratDikirimKg,
    Value<String?> beratSampaiKg = const Value.absent(),
    Value<String?> beratDitolakKg = const Value.absent(),
    Value<String?> persentasePotonganPabrik = const Value.absent(),
    Value<String?> hargaJualPerKg = const Value.absent(),
    Value<String?> potonganLainnyaRp = const Value.absent(),
    Value<String?> potonganSortasiPerKg = const Value.absent(),
    Value<String?> beratDiterimaKg = const Value.absent(),
    Value<String?> beratBersihKg = const Value.absent(),
    Value<String?> susutBuahKg = const Value.absent(),
    Value<String?> nilaiPotonganRp = const Value.absent(),
    Value<String?> nilaiPotonganSortasiRp = const Value.absent(),
    Value<String?> totalNilaiJual = const Value.absent(),
    String? status,
    Value<String?> catatan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalPengirimanPabrikData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    kodePengiriman: kodePengiriman ?? this.kodePengiriman,
    pabrikId: pabrikId ?? this.pabrikId,
    platNomor: platNomor ?? this.platNomor,
    namaSopir: namaSopir ?? this.namaSopir,
    tanggalKirim: tanggalKirim ?? this.tanggalKirim,
    beratDikirimKg: beratDikirimKg ?? this.beratDikirimKg,
    beratSampaiKg: beratSampaiKg.present
        ? beratSampaiKg.value
        : this.beratSampaiKg,
    beratDitolakKg: beratDitolakKg.present
        ? beratDitolakKg.value
        : this.beratDitolakKg,
    persentasePotonganPabrik: persentasePotonganPabrik.present
        ? persentasePotonganPabrik.value
        : this.persentasePotonganPabrik,
    hargaJualPerKg: hargaJualPerKg.present
        ? hargaJualPerKg.value
        : this.hargaJualPerKg,
    potonganLainnyaRp: potonganLainnyaRp.present
        ? potonganLainnyaRp.value
        : this.potonganLainnyaRp,
    potonganSortasiPerKg: potonganSortasiPerKg.present
        ? potonganSortasiPerKg.value
        : this.potonganSortasiPerKg,
    beratDiterimaKg: beratDiterimaKg.present
        ? beratDiterimaKg.value
        : this.beratDiterimaKg,
    beratBersihKg: beratBersihKg.present
        ? beratBersihKg.value
        : this.beratBersihKg,
    susutBuahKg: susutBuahKg.present ? susutBuahKg.value : this.susutBuahKg,
    nilaiPotonganRp: nilaiPotonganRp.present
        ? nilaiPotonganRp.value
        : this.nilaiPotonganRp,
    nilaiPotonganSortasiRp: nilaiPotonganSortasiRp.present
        ? nilaiPotonganSortasiRp.value
        : this.nilaiPotonganSortasiRp,
    totalNilaiJual: totalNilaiJual.present
        ? totalNilaiJual.value
        : this.totalNilaiJual,
    status: status ?? this.status,
    catatan: catatan.present ? catatan.value : this.catatan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalPengirimanPabrikData copyWithCompanion(
    LocalPengirimanPabrikCompanion data,
  ) {
    return LocalPengirimanPabrikData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      kodePengiriman: data.kodePengiriman.present
          ? data.kodePengiriman.value
          : this.kodePengiriman,
      pabrikId: data.pabrikId.present ? data.pabrikId.value : this.pabrikId,
      platNomor: data.platNomor.present ? data.platNomor.value : this.platNomor,
      namaSopir: data.namaSopir.present ? data.namaSopir.value : this.namaSopir,
      tanggalKirim: data.tanggalKirim.present
          ? data.tanggalKirim.value
          : this.tanggalKirim,
      beratDikirimKg: data.beratDikirimKg.present
          ? data.beratDikirimKg.value
          : this.beratDikirimKg,
      beratSampaiKg: data.beratSampaiKg.present
          ? data.beratSampaiKg.value
          : this.beratSampaiKg,
      beratDitolakKg: data.beratDitolakKg.present
          ? data.beratDitolakKg.value
          : this.beratDitolakKg,
      persentasePotonganPabrik: data.persentasePotonganPabrik.present
          ? data.persentasePotonganPabrik.value
          : this.persentasePotonganPabrik,
      hargaJualPerKg: data.hargaJualPerKg.present
          ? data.hargaJualPerKg.value
          : this.hargaJualPerKg,
      potonganLainnyaRp: data.potonganLainnyaRp.present
          ? data.potonganLainnyaRp.value
          : this.potonganLainnyaRp,
      potonganSortasiPerKg: data.potonganSortasiPerKg.present
          ? data.potonganSortasiPerKg.value
          : this.potonganSortasiPerKg,
      beratDiterimaKg: data.beratDiterimaKg.present
          ? data.beratDiterimaKg.value
          : this.beratDiterimaKg,
      beratBersihKg: data.beratBersihKg.present
          ? data.beratBersihKg.value
          : this.beratBersihKg,
      susutBuahKg: data.susutBuahKg.present
          ? data.susutBuahKg.value
          : this.susutBuahKg,
      nilaiPotonganRp: data.nilaiPotonganRp.present
          ? data.nilaiPotonganRp.value
          : this.nilaiPotonganRp,
      nilaiPotonganSortasiRp: data.nilaiPotonganSortasiRp.present
          ? data.nilaiPotonganSortasiRp.value
          : this.nilaiPotonganSortasiRp,
      totalNilaiJual: data.totalNilaiJual.present
          ? data.totalNilaiJual.value
          : this.totalNilaiJual,
      status: data.status.present ? data.status.value : this.status,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPengirimanPabrikData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('kodePengiriman: $kodePengiriman, ')
          ..write('pabrikId: $pabrikId, ')
          ..write('platNomor: $platNomor, ')
          ..write('namaSopir: $namaSopir, ')
          ..write('tanggalKirim: $tanggalKirim, ')
          ..write('beratDikirimKg: $beratDikirimKg, ')
          ..write('beratSampaiKg: $beratSampaiKg, ')
          ..write('beratDitolakKg: $beratDitolakKg, ')
          ..write('persentasePotonganPabrik: $persentasePotonganPabrik, ')
          ..write('hargaJualPerKg: $hargaJualPerKg, ')
          ..write('potonganLainnyaRp: $potonganLainnyaRp, ')
          ..write('potonganSortasiPerKg: $potonganSortasiPerKg, ')
          ..write('beratDiterimaKg: $beratDiterimaKg, ')
          ..write('beratBersihKg: $beratBersihKg, ')
          ..write('susutBuahKg: $susutBuahKg, ')
          ..write('nilaiPotonganRp: $nilaiPotonganRp, ')
          ..write('nilaiPotonganSortasiRp: $nilaiPotonganSortasiRp, ')
          ..write('totalNilaiJual: $totalNilaiJual, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    kodePengiriman,
    pabrikId,
    platNomor,
    namaSopir,
    tanggalKirim,
    beratDikirimKg,
    beratSampaiKg,
    beratDitolakKg,
    persentasePotonganPabrik,
    hargaJualPerKg,
    potonganLainnyaRp,
    potonganSortasiPerKg,
    beratDiterimaKg,
    beratBersihKg,
    susutBuahKg,
    nilaiPotonganRp,
    nilaiPotonganSortasiRp,
    totalNilaiJual,
    status,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPengirimanPabrikData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.kodePengiriman == this.kodePengiriman &&
          other.pabrikId == this.pabrikId &&
          other.platNomor == this.platNomor &&
          other.namaSopir == this.namaSopir &&
          other.tanggalKirim == this.tanggalKirim &&
          other.beratDikirimKg == this.beratDikirimKg &&
          other.beratSampaiKg == this.beratSampaiKg &&
          other.beratDitolakKg == this.beratDitolakKg &&
          other.persentasePotonganPabrik == this.persentasePotonganPabrik &&
          other.hargaJualPerKg == this.hargaJualPerKg &&
          other.potonganLainnyaRp == this.potonganLainnyaRp &&
          other.potonganSortasiPerKg == this.potonganSortasiPerKg &&
          other.beratDiterimaKg == this.beratDiterimaKg &&
          other.beratBersihKg == this.beratBersihKg &&
          other.susutBuahKg == this.susutBuahKg &&
          other.nilaiPotonganRp == this.nilaiPotonganRp &&
          other.nilaiPotonganSortasiRp == this.nilaiPotonganSortasiRp &&
          other.totalNilaiJual == this.totalNilaiJual &&
          other.status == this.status &&
          other.catatan == this.catatan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalPengirimanPabrikCompanion
    extends UpdateCompanion<LocalPengirimanPabrikData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> id;
  final Value<String> kodePengiriman;
  final Value<String> pabrikId;
  final Value<String> platNomor;
  final Value<String> namaSopir;
  final Value<DateTime> tanggalKirim;
  final Value<String> beratDikirimKg;
  final Value<String?> beratSampaiKg;
  final Value<String?> beratDitolakKg;
  final Value<String?> persentasePotonganPabrik;
  final Value<String?> hargaJualPerKg;
  final Value<String?> potonganLainnyaRp;
  final Value<String?> potonganSortasiPerKg;
  final Value<String?> beratDiterimaKg;
  final Value<String?> beratBersihKg;
  final Value<String?> susutBuahKg;
  final Value<String?> nilaiPotonganRp;
  final Value<String?> nilaiPotonganSortasiRp;
  final Value<String?> totalNilaiJual;
  final Value<String> status;
  final Value<String?> catatan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalPengirimanPabrikCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.kodePengiriman = const Value.absent(),
    this.pabrikId = const Value.absent(),
    this.platNomor = const Value.absent(),
    this.namaSopir = const Value.absent(),
    this.tanggalKirim = const Value.absent(),
    this.beratDikirimKg = const Value.absent(),
    this.beratSampaiKg = const Value.absent(),
    this.beratDitolakKg = const Value.absent(),
    this.persentasePotonganPabrik = const Value.absent(),
    this.hargaJualPerKg = const Value.absent(),
    this.potonganLainnyaRp = const Value.absent(),
    this.potonganSortasiPerKg = const Value.absent(),
    this.beratDiterimaKg = const Value.absent(),
    this.beratBersihKg = const Value.absent(),
    this.susutBuahKg = const Value.absent(),
    this.nilaiPotonganRp = const Value.absent(),
    this.nilaiPotonganSortasiRp = const Value.absent(),
    this.totalNilaiJual = const Value.absent(),
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPengirimanPabrikCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required String kodePengiriman,
    required String pabrikId,
    required String platNomor,
    required String namaSopir,
    required DateTime tanggalKirim,
    required String beratDikirimKg,
    this.beratSampaiKg = const Value.absent(),
    this.beratDitolakKg = const Value.absent(),
    this.persentasePotonganPabrik = const Value.absent(),
    this.hargaJualPerKg = const Value.absent(),
    this.potonganLainnyaRp = const Value.absent(),
    this.potonganSortasiPerKg = const Value.absent(),
    this.beratDiterimaKg = const Value.absent(),
    this.beratBersihKg = const Value.absent(),
    this.susutBuahKg = const Value.absent(),
    this.nilaiPotonganRp = const Value.absent(),
    this.nilaiPotonganSortasiRp = const Value.absent(),
    this.totalNilaiJual = const Value.absent(),
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kodePengiriman = Value(kodePengiriman),
       pabrikId = Value(pabrikId),
       platNomor = Value(platNomor),
       namaSopir = Value(namaSopir),
       tanggalKirim = Value(tanggalKirim),
       beratDikirimKg = Value(beratDikirimKg);
  static Insertable<LocalPengirimanPabrikData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? id,
    Expression<String>? kodePengiriman,
    Expression<String>? pabrikId,
    Expression<String>? platNomor,
    Expression<String>? namaSopir,
    Expression<DateTime>? tanggalKirim,
    Expression<String>? beratDikirimKg,
    Expression<String>? beratSampaiKg,
    Expression<String>? beratDitolakKg,
    Expression<String>? persentasePotonganPabrik,
    Expression<String>? hargaJualPerKg,
    Expression<String>? potonganLainnyaRp,
    Expression<String>? potonganSortasiPerKg,
    Expression<String>? beratDiterimaKg,
    Expression<String>? beratBersihKg,
    Expression<String>? susutBuahKg,
    Expression<String>? nilaiPotonganRp,
    Expression<String>? nilaiPotonganSortasiRp,
    Expression<String>? totalNilaiJual,
    Expression<String>? status,
    Expression<String>? catatan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (kodePengiriman != null) 'kode_pengiriman': kodePengiriman,
      if (pabrikId != null) 'pabrik_id': pabrikId,
      if (platNomor != null) 'plat_nomor': platNomor,
      if (namaSopir != null) 'nama_sopir': namaSopir,
      if (tanggalKirim != null) 'tanggal_kirim': tanggalKirim,
      if (beratDikirimKg != null) 'berat_dikirim_kg': beratDikirimKg,
      if (beratSampaiKg != null) 'berat_sampai_kg': beratSampaiKg,
      if (beratDitolakKg != null) 'berat_ditolak_kg': beratDitolakKg,
      if (persentasePotonganPabrik != null)
        'persentase_potongan_pabrik': persentasePotonganPabrik,
      if (hargaJualPerKg != null) 'harga_jual_per_kg': hargaJualPerKg,
      if (potonganLainnyaRp != null) 'potongan_lainnya_rp': potonganLainnyaRp,
      if (potonganSortasiPerKg != null)
        'potongan_sortasi_per_kg': potonganSortasiPerKg,
      if (beratDiterimaKg != null) 'berat_diterima_kg': beratDiterimaKg,
      if (beratBersihKg != null) 'berat_bersih_kg': beratBersihKg,
      if (susutBuahKg != null) 'susut_buah_kg': susutBuahKg,
      if (nilaiPotonganRp != null) 'nilai_potongan_rp': nilaiPotonganRp,
      if (nilaiPotonganSortasiRp != null)
        'nilai_potongan_sortasi_rp': nilaiPotonganSortasiRp,
      if (totalNilaiJual != null) 'total_nilai_jual': totalNilaiJual,
      if (status != null) 'status': status,
      if (catatan != null) 'catatan': catatan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPengirimanPabrikCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? id,
    Value<String>? kodePengiriman,
    Value<String>? pabrikId,
    Value<String>? platNomor,
    Value<String>? namaSopir,
    Value<DateTime>? tanggalKirim,
    Value<String>? beratDikirimKg,
    Value<String?>? beratSampaiKg,
    Value<String?>? beratDitolakKg,
    Value<String?>? persentasePotonganPabrik,
    Value<String?>? hargaJualPerKg,
    Value<String?>? potonganLainnyaRp,
    Value<String?>? potonganSortasiPerKg,
    Value<String?>? beratDiterimaKg,
    Value<String?>? beratBersihKg,
    Value<String?>? susutBuahKg,
    Value<String?>? nilaiPotonganRp,
    Value<String?>? nilaiPotonganSortasiRp,
    Value<String?>? totalNilaiJual,
    Value<String>? status,
    Value<String?>? catatan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalPengirimanPabrikCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      kodePengiriman: kodePengiriman ?? this.kodePengiriman,
      pabrikId: pabrikId ?? this.pabrikId,
      platNomor: platNomor ?? this.platNomor,
      namaSopir: namaSopir ?? this.namaSopir,
      tanggalKirim: tanggalKirim ?? this.tanggalKirim,
      beratDikirimKg: beratDikirimKg ?? this.beratDikirimKg,
      beratSampaiKg: beratSampaiKg ?? this.beratSampaiKg,
      beratDitolakKg: beratDitolakKg ?? this.beratDitolakKg,
      persentasePotonganPabrik:
          persentasePotonganPabrik ?? this.persentasePotonganPabrik,
      hargaJualPerKg: hargaJualPerKg ?? this.hargaJualPerKg,
      potonganLainnyaRp: potonganLainnyaRp ?? this.potonganLainnyaRp,
      potonganSortasiPerKg: potonganSortasiPerKg ?? this.potonganSortasiPerKg,
      beratDiterimaKg: beratDiterimaKg ?? this.beratDiterimaKg,
      beratBersihKg: beratBersihKg ?? this.beratBersihKg,
      susutBuahKg: susutBuahKg ?? this.susutBuahKg,
      nilaiPotonganRp: nilaiPotonganRp ?? this.nilaiPotonganRp,
      nilaiPotonganSortasiRp:
          nilaiPotonganSortasiRp ?? this.nilaiPotonganSortasiRp,
      totalNilaiJual: totalNilaiJual ?? this.totalNilaiJual,
      status: status ?? this.status,
      catatan: catatan ?? this.catatan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kodePengiriman.present) {
      map['kode_pengiriman'] = Variable<String>(kodePengiriman.value);
    }
    if (pabrikId.present) {
      map['pabrik_id'] = Variable<String>(pabrikId.value);
    }
    if (platNomor.present) {
      map['plat_nomor'] = Variable<String>(platNomor.value);
    }
    if (namaSopir.present) {
      map['nama_sopir'] = Variable<String>(namaSopir.value);
    }
    if (tanggalKirim.present) {
      map['tanggal_kirim'] = Variable<DateTime>(tanggalKirim.value);
    }
    if (beratDikirimKg.present) {
      map['berat_dikirim_kg'] = Variable<String>(beratDikirimKg.value);
    }
    if (beratSampaiKg.present) {
      map['berat_sampai_kg'] = Variable<String>(beratSampaiKg.value);
    }
    if (beratDitolakKg.present) {
      map['berat_ditolak_kg'] = Variable<String>(beratDitolakKg.value);
    }
    if (persentasePotonganPabrik.present) {
      map['persentase_potongan_pabrik'] = Variable<String>(
        persentasePotonganPabrik.value,
      );
    }
    if (hargaJualPerKg.present) {
      map['harga_jual_per_kg'] = Variable<String>(hargaJualPerKg.value);
    }
    if (potonganLainnyaRp.present) {
      map['potongan_lainnya_rp'] = Variable<String>(potonganLainnyaRp.value);
    }
    if (potonganSortasiPerKg.present) {
      map['potongan_sortasi_per_kg'] = Variable<String>(
        potonganSortasiPerKg.value,
      );
    }
    if (beratDiterimaKg.present) {
      map['berat_diterima_kg'] = Variable<String>(beratDiterimaKg.value);
    }
    if (beratBersihKg.present) {
      map['berat_bersih_kg'] = Variable<String>(beratBersihKg.value);
    }
    if (susutBuahKg.present) {
      map['susut_buah_kg'] = Variable<String>(susutBuahKg.value);
    }
    if (nilaiPotonganRp.present) {
      map['nilai_potongan_rp'] = Variable<String>(nilaiPotonganRp.value);
    }
    if (nilaiPotonganSortasiRp.present) {
      map['nilai_potongan_sortasi_rp'] = Variable<String>(
        nilaiPotonganSortasiRp.value,
      );
    }
    if (totalNilaiJual.present) {
      map['total_nilai_jual'] = Variable<String>(totalNilaiJual.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPengirimanPabrikCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('kodePengiriman: $kodePengiriman, ')
          ..write('pabrikId: $pabrikId, ')
          ..write('platNomor: $platNomor, ')
          ..write('namaSopir: $namaSopir, ')
          ..write('tanggalKirim: $tanggalKirim, ')
          ..write('beratDikirimKg: $beratDikirimKg, ')
          ..write('beratSampaiKg: $beratSampaiKg, ')
          ..write('beratDitolakKg: $beratDitolakKg, ')
          ..write('persentasePotonganPabrik: $persentasePotonganPabrik, ')
          ..write('hargaJualPerKg: $hargaJualPerKg, ')
          ..write('potonganLainnyaRp: $potonganLainnyaRp, ')
          ..write('potonganSortasiPerKg: $potonganSortasiPerKg, ')
          ..write('beratDiterimaKg: $beratDiterimaKg, ')
          ..write('beratBersihKg: $beratBersihKg, ')
          ..write('susutBuahKg: $susutBuahKg, ')
          ..write('nilaiPotonganRp: $nilaiPotonganRp, ')
          ..write('nilaiPotonganSortasiRp: $nilaiPotonganSortasiRp, ')
          ..write('totalNilaiJual: $totalNilaiJual, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalJenisPengeluaranTable extends LocalJenisPengeluaran
    with TableInfo<$LocalJenisPengeluaranTable, LocalJenisPengeluaranData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalJenisPengeluaranTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    nama,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_jenis_pengeluaran';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalJenisPengeluaranData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalJenisPengeluaranData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalJenisPengeluaranData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $LocalJenisPengeluaranTable createAlias(String alias) {
    return $LocalJenisPengeluaranTable(attachedDatabase, alias);
  }
}

class LocalJenisPengeluaranData extends DataClass
    implements Insertable<LocalJenisPengeluaranData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final int id;
  final String nama;
  final bool isActive;
  const LocalJenisPengeluaranData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.nama,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<int>(id);
    map['nama'] = Variable<String>(nama);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  LocalJenisPengeluaranCompanion toCompanion(bool nullToAbsent) {
    return LocalJenisPengeluaranCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      nama: Value(nama),
      isActive: Value(isActive),
    );
  }

  factory LocalJenisPengeluaranData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalJenisPengeluaranData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<int>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<int>(id),
      'nama': serializer.toJson<String>(nama),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  LocalJenisPengeluaranData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? id,
    String? nama,
    bool? isActive,
  }) => LocalJenisPengeluaranData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    nama: nama ?? this.nama,
    isActive: isActive ?? this.isActive,
  );
  LocalJenisPengeluaranData copyWithCompanion(
    LocalJenisPengeluaranCompanion data,
  ) {
    return LocalJenisPengeluaranData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalJenisPengeluaranData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    nama,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalJenisPengeluaranData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.isActive == this.isActive);
}

class LocalJenisPengeluaranCompanion
    extends UpdateCompanion<LocalJenisPengeluaranData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> id;
  final Value<String> nama;
  final Value<bool> isActive;
  const LocalJenisPengeluaranCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  LocalJenisPengeluaranCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String nama,
    this.isActive = const Value.absent(),
  }) : nama = Value(nama);
  static Insertable<LocalJenisPengeluaranData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? id,
    Expression<String>? nama,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (isActive != null) 'is_active': isActive,
    });
  }

  LocalJenisPengeluaranCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? id,
    Value<String>? nama,
    Value<bool>? isActive,
  }) {
    return LocalJenisPengeluaranCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      nama: nama ?? this.nama,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalJenisPengeluaranCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $LocalPengeluaranTable extends LocalPengeluaran
    with TableInfo<$LocalPengeluaranTable, LocalPengeluaranData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPengeluaranTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalPengeluaranMeta =
      const VerificationMeta('tanggalPengeluaran');
  @override
  late final GeneratedColumn<DateTime> tanggalPengeluaran =
      GeneratedColumn<DateTime>(
        'tanggal_pengeluaran',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _jenisPengeluaranIdMeta =
      const VerificationMeta('jenisPengeluaranId');
  @override
  late final GeneratedColumn<int> jenisPengeluaranId = GeneratedColumn<int>(
    'jenis_pengeluaran_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nominalMeta = const VerificationMeta(
    'nominal',
  );
  @override
  late final GeneratedColumn<String> nominal = GeneratedColumn<String>(
    'nominal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metodePembayaranMeta = const VerificationMeta(
    'metodePembayaran',
  );
  @override
  late final GeneratedColumn<String> metodePembayaran = GeneratedColumn<String>(
    'metode_pembayaran',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('tunai'),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    tanggalPengeluaran,
    jenisPengeluaranId,
    keterangan,
    nominal,
    metodePembayaran,
    createdBy,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_pengeluaran';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalPengeluaranData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tanggal_pengeluaran')) {
      context.handle(
        _tanggalPengeluaranMeta,
        tanggalPengeluaran.isAcceptableOrUnknown(
          data['tanggal_pengeluaran']!,
          _tanggalPengeluaranMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalPengeluaranMeta);
    }
    if (data.containsKey('jenis_pengeluaran_id')) {
      context.handle(
        _jenisPengeluaranIdMeta,
        jenisPengeluaranId.isAcceptableOrUnknown(
          data['jenis_pengeluaran_id']!,
          _jenisPengeluaranIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_jenisPengeluaranIdMeta);
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('nominal')) {
      context.handle(
        _nominalMeta,
        nominal.isAcceptableOrUnknown(data['nominal']!, _nominalMeta),
      );
    } else if (isInserting) {
      context.missing(_nominalMeta);
    }
    if (data.containsKey('metode_pembayaran')) {
      context.handle(
        _metodePembayaranMeta,
        metodePembayaran.isAcceptableOrUnknown(
          data['metode_pembayaran']!,
          _metodePembayaranMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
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
  LocalPengeluaranData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalPengeluaranData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tanggalPengeluaran: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_pengeluaran'],
      )!,
      jenisPengeluaranId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jenis_pengeluaran_id'],
      )!,
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      nominal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nominal'],
      )!,
      metodePembayaran: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metode_pembayaran'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocalPengeluaranTable createAlias(String alias) {
    return $LocalPengeluaranTable(attachedDatabase, alias);
  }
}

class LocalPengeluaranData extends DataClass
    implements Insertable<LocalPengeluaranData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final String id;
  final DateTime tanggalPengeluaran;
  final int jenisPengeluaranId;
  final String? keterangan;
  final String nominal;
  final String metodePembayaran;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  const LocalPengeluaranData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.tanggalPengeluaran,
    required this.jenisPengeluaranId,
    this.keterangan,
    required this.nominal,
    required this.metodePembayaran,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['tanggal_pengeluaran'] = Variable<DateTime>(tanggalPengeluaran);
    map['jenis_pengeluaran_id'] = Variable<int>(jenisPengeluaranId);
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    map['nominal'] = Variable<String>(nominal);
    map['metode_pembayaran'] = Variable<String>(metodePembayaran);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LocalPengeluaranCompanion toCompanion(bool nullToAbsent) {
    return LocalPengeluaranCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      tanggalPengeluaran: Value(tanggalPengeluaran),
      jenisPengeluaranId: Value(jenisPengeluaranId),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      nominal: Value(nominal),
      metodePembayaran: Value(metodePembayaran),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory LocalPengeluaranData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalPengeluaranData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      tanggalPengeluaran: serializer.fromJson<DateTime>(
        json['tanggalPengeluaran'],
      ),
      jenisPengeluaranId: serializer.fromJson<int>(json['jenisPengeluaranId']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      nominal: serializer.fromJson<String>(json['nominal']),
      metodePembayaran: serializer.fromJson<String>(json['metodePembayaran']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'tanggalPengeluaran': serializer.toJson<DateTime>(tanggalPengeluaran),
      'jenisPengeluaranId': serializer.toJson<int>(jenisPengeluaranId),
      'keterangan': serializer.toJson<String?>(keterangan),
      'nominal': serializer.toJson<String>(nominal),
      'metodePembayaran': serializer.toJson<String>(metodePembayaran),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocalPengeluaranData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? id,
    DateTime? tanggalPengeluaran,
    int? jenisPengeluaranId,
    Value<String?> keterangan = const Value.absent(),
    String? nominal,
    String? metodePembayaran,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocalPengeluaranData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    tanggalPengeluaran: tanggalPengeluaran ?? this.tanggalPengeluaran,
    jenisPengeluaranId: jenisPengeluaranId ?? this.jenisPengeluaranId,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    nominal: nominal ?? this.nominal,
    metodePembayaran: metodePembayaran ?? this.metodePembayaran,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocalPengeluaranData copyWithCompanion(LocalPengeluaranCompanion data) {
    return LocalPengeluaranData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      tanggalPengeluaran: data.tanggalPengeluaran.present
          ? data.tanggalPengeluaran.value
          : this.tanggalPengeluaran,
      jenisPengeluaranId: data.jenisPengeluaranId.present
          ? data.jenisPengeluaranId.value
          : this.jenisPengeluaranId,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      nominal: data.nominal.present ? data.nominal.value : this.nominal,
      metodePembayaran: data.metodePembayaran.present
          ? data.metodePembayaran.value
          : this.metodePembayaran,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalPengeluaranData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('tanggalPengeluaran: $tanggalPengeluaran, ')
          ..write('jenisPengeluaranId: $jenisPengeluaranId, ')
          ..write('keterangan: $keterangan, ')
          ..write('nominal: $nominal, ')
          ..write('metodePembayaran: $metodePembayaran, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    tanggalPengeluaran,
    jenisPengeluaranId,
    keterangan,
    nominal,
    metodePembayaran,
    createdBy,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalPengeluaranData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.tanggalPengeluaran == this.tanggalPengeluaran &&
          other.jenisPengeluaranId == this.jenisPengeluaranId &&
          other.keterangan == this.keterangan &&
          other.nominal == this.nominal &&
          other.metodePembayaran == this.metodePembayaran &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocalPengeluaranCompanion extends UpdateCompanion<LocalPengeluaranData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> id;
  final Value<DateTime> tanggalPengeluaran;
  final Value<int> jenisPengeluaranId;
  final Value<String?> keterangan;
  final Value<String> nominal;
  final Value<String> metodePembayaran;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocalPengeluaranCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.tanggalPengeluaran = const Value.absent(),
    this.jenisPengeluaranId = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.nominal = const Value.absent(),
    this.metodePembayaran = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPengeluaranCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required DateTime tanggalPengeluaran,
    required int jenisPengeluaranId,
    this.keterangan = const Value.absent(),
    required String nominal,
    this.metodePembayaran = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tanggalPengeluaran = Value(tanggalPengeluaran),
       jenisPengeluaranId = Value(jenisPengeluaranId),
       nominal = Value(nominal);
  static Insertable<LocalPengeluaranData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? id,
    Expression<DateTime>? tanggalPengeluaran,
    Expression<int>? jenisPengeluaranId,
    Expression<String>? keterangan,
    Expression<String>? nominal,
    Expression<String>? metodePembayaran,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (tanggalPengeluaran != null) 'tanggal_pengeluaran': tanggalPengeluaran,
      if (jenisPengeluaranId != null)
        'jenis_pengeluaran_id': jenisPengeluaranId,
      if (keterangan != null) 'keterangan': keterangan,
      if (nominal != null) 'nominal': nominal,
      if (metodePembayaran != null) 'metode_pembayaran': metodePembayaran,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPengeluaranCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? id,
    Value<DateTime>? tanggalPengeluaran,
    Value<int>? jenisPengeluaranId,
    Value<String?>? keterangan,
    Value<String>? nominal,
    Value<String>? metodePembayaran,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocalPengeluaranCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      tanggalPengeluaran: tanggalPengeluaran ?? this.tanggalPengeluaran,
      jenisPengeluaranId: jenisPengeluaranId ?? this.jenisPengeluaranId,
      keterangan: keterangan ?? this.keterangan,
      nominal: nominal ?? this.nominal,
      metodePembayaran: metodePembayaran ?? this.metodePembayaran,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tanggalPengeluaran.present) {
      map['tanggal_pengeluaran'] = Variable<DateTime>(tanggalPengeluaran.value);
    }
    if (jenisPengeluaranId.present) {
      map['jenis_pengeluaran_id'] = Variable<int>(jenisPengeluaranId.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (nominal.present) {
      map['nominal'] = Variable<String>(nominal.value);
    }
    if (metodePembayaran.present) {
      map['metode_pembayaran'] = Variable<String>(metodePembayaran.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPengeluaranCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('tanggalPengeluaran: $tanggalPengeluaran, ')
          ..write('jenisPengeluaranId: $jenisPengeluaranId, ')
          ..write('keterangan: $keterangan, ')
          ..write('nominal: $nominal, ')
          ..write('metodePembayaran: $metodePembayaran, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalTopupSaldoTable extends LocalTopupSaldo
    with TableInfo<$LocalTopupSaldoTable, LocalTopupSaldoData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalTopupSaldoTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt =
      GeneratedColumn<DateTime>(
        'local_updated_at',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<DateTime> tanggal = GeneratedColumn<DateTime>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nominalMeta = const VerificationMeta(
    'nominal',
  );
  @override
  late final GeneratedColumn<String> nominal = GeneratedColumn<String>(
    'nominal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    tanggal,
    nominal,
    keterangan,
    createdBy,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_topup_saldo';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalTopupSaldoData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('nominal')) {
      context.handle(
        _nominalMeta,
        nominal.isAcceptableOrUnknown(data['nominal']!, _nominalMeta),
      );
    } else if (isInserting) {
      context.missing(_nominalMeta);
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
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
  LocalTopupSaldoData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalTopupSaldoData(
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal'],
      )!,
      nominal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nominal'],
      )!,
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LocalTopupSaldoTable createAlias(String alias) {
    return $LocalTopupSaldoTable(attachedDatabase, alias);
  }
}

class LocalTopupSaldoData extends DataClass
    implements Insertable<LocalTopupSaldoData> {
  /// Whether this record has been synchronized with Supabase cloud.
  final bool isSynced;

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  final String? deviceId;

  /// Timestamp of the latest local modification.
  final DateTime localUpdatedAt;

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  final DateTime? deletedAt;
  final String id;
  final DateTime tanggal;
  final String nominal;
  final String? keterangan;
  final String? createdBy;
  final DateTime createdAt;
  const LocalTopupSaldoData({
    required this.isSynced,
    this.deviceId,
    required this.localUpdatedAt,
    this.deletedAt,
    required this.id,
    required this.tanggal,
    required this.nominal,
    this.keterangan,
    this.createdBy,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['is_synced'] = Variable<bool>(isSynced);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['id'] = Variable<String>(id);
    map['tanggal'] = Variable<DateTime>(tanggal);
    map['nominal'] = Variable<String>(nominal);
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LocalTopupSaldoCompanion toCompanion(bool nullToAbsent) {
    return LocalTopupSaldoCompanion(
      isSynced: Value(isSynced),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      localUpdatedAt: Value(localUpdatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      id: Value(id),
      tanggal: Value(tanggal),
      nominal: Value(nominal),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
    );
  }

  factory LocalTopupSaldoData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalTopupSaldoData(
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      localUpdatedAt: serializer.fromJson<DateTime>(json['localUpdatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      id: serializer.fromJson<String>(json['id']),
      tanggal: serializer.fromJson<DateTime>(json['tanggal']),
      nominal: serializer.fromJson<String>(json['nominal']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'isSynced': serializer.toJson<bool>(isSynced),
      'deviceId': serializer.toJson<String?>(deviceId),
      'localUpdatedAt': serializer.toJson<DateTime>(localUpdatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'id': serializer.toJson<String>(id),
      'tanggal': serializer.toJson<DateTime>(tanggal),
      'nominal': serializer.toJson<String>(nominal),
      'keterangan': serializer.toJson<String?>(keterangan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  LocalTopupSaldoData copyWith({
    bool? isSynced,
    Value<String?> deviceId = const Value.absent(),
    DateTime? localUpdatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? id,
    DateTime? tanggal,
    String? nominal,
    Value<String?> keterangan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
  }) => LocalTopupSaldoData(
    isSynced: isSynced ?? this.isSynced,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    id: id ?? this.id,
    tanggal: tanggal ?? this.tanggal,
    nominal: nominal ?? this.nominal,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );
  LocalTopupSaldoData copyWithCompanion(LocalTopupSaldoCompanion data) {
    return LocalTopupSaldoData(
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      localUpdatedAt: data.localUpdatedAt.present
          ? data.localUpdatedAt.value
          : this.localUpdatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      id: data.id.present ? data.id.value : this.id,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      nominal: data.nominal.present ? data.nominal.value : this.nominal,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalTopupSaldoData(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('tanggal: $tanggal, ')
          ..write('nominal: $nominal, ')
          ..write('keterangan: $keterangan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    isSynced,
    deviceId,
    localUpdatedAt,
    deletedAt,
    id,
    tanggal,
    nominal,
    keterangan,
    createdBy,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalTopupSaldoData &&
          other.isSynced == this.isSynced &&
          other.deviceId == this.deviceId &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.deletedAt == this.deletedAt &&
          other.id == this.id &&
          other.tanggal == this.tanggal &&
          other.nominal == this.nominal &&
          other.keterangan == this.keterangan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt);
}

class LocalTopupSaldoCompanion extends UpdateCompanion<LocalTopupSaldoData> {
  final Value<bool> isSynced;
  final Value<String?> deviceId;
  final Value<DateTime> localUpdatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> id;
  final Value<DateTime> tanggal;
  final Value<String> nominal;
  final Value<String?> keterangan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LocalTopupSaldoCompanion({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.nominal = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalTopupSaldoCompanion.insert({
    this.isSynced = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String id,
    required DateTime tanggal,
    required String nominal,
    this.keterangan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       tanggal = Value(tanggal),
       nominal = Value(nominal);
  static Insertable<LocalTopupSaldoData> custom({
    Expression<bool>? isSynced,
    Expression<String>? deviceId,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? id,
    Expression<DateTime>? tanggal,
    Expression<String>? nominal,
    Expression<String>? keterangan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (isSynced != null) 'is_synced': isSynced,
      if (deviceId != null) 'device_id': deviceId,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (id != null) 'id': id,
      if (tanggal != null) 'tanggal': tanggal,
      if (nominal != null) 'nominal': nominal,
      if (keterangan != null) 'keterangan': keterangan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalTopupSaldoCompanion copyWith({
    Value<bool>? isSynced,
    Value<String?>? deviceId,
    Value<DateTime>? localUpdatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? id,
    Value<DateTime>? tanggal,
    Value<String>? nominal,
    Value<String?>? keterangan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LocalTopupSaldoCompanion(
      isSynced: isSynced ?? this.isSynced,
      deviceId: deviceId ?? this.deviceId,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      id: id ?? this.id,
      tanggal: tanggal ?? this.tanggal,
      nominal: nominal ?? this.nominal,
      keterangan: keterangan ?? this.keterangan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<DateTime>(tanggal.value);
    }
    if (nominal.present) {
      map['nominal'] = Variable<String>(nominal.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalTopupSaldoCompanion(')
          ..write('isSynced: $isSynced, ')
          ..write('deviceId: $deviceId, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('id: $id, ')
          ..write('tanggal: $tanggal, ')
          ..write('nominal: $nominal, ')
          ..write('keterangan: $keterangan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalPenjualTable localPenjual = $LocalPenjualTable(this);
  late final $LocalJenisBuahTable localJenisBuah = $LocalJenisBuahTable(this);
  late final $LocalTransaksiTable localTransaksi = $LocalTransaksiTable(this);
  late final $LocalTransaksiItemTable localTransaksiItem =
      $LocalTransaksiItemTable(this);
  late final $LocalPabrikTable localPabrik = $LocalPabrikTable(this);
  late final $LocalPengirimanPabrikTable localPengirimanPabrik =
      $LocalPengirimanPabrikTable(this);
  late final $LocalJenisPengeluaranTable localJenisPengeluaran =
      $LocalJenisPengeluaranTable(this);
  late final $LocalPengeluaranTable localPengeluaran = $LocalPengeluaranTable(
    this,
  );
  late final $LocalTopupSaldoTable localTopupSaldo = $LocalTopupSaldoTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localPenjual,
    localJenisBuah,
    localTransaksi,
    localTransaksiItem,
    localPabrik,
    localPengirimanPabrik,
    localJenisPengeluaran,
    localPengeluaran,
    localTopupSaldo,
  ];
}

typedef $$LocalPenjualTableCreateCompanionBuilder =
    LocalPenjualCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      required String id,
      required String nama,
      Value<String?> noTelepon,
      Value<String?> alamat,
      Value<String?> catatan,
      Value<bool> isActive,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalPenjualTableUpdateCompanionBuilder =
    LocalPenjualCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<String> id,
      Value<String> nama,
      Value<String?> noTelepon,
      Value<String?> alamat,
      Value<String?> catatan,
      Value<bool> isActive,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalPenjualTableFilterComposer
    extends Composer<_$AppDatabase, $LocalPenjualTable> {
  $$LocalPenjualTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noTelepon => $composableBuilder(
    column: $table.noTelepon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPenjualTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalPenjualTable> {
  $$LocalPenjualTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noTelepon => $composableBuilder(
    column: $table.noTelepon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPenjualTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalPenjualTable> {
  $$LocalPenjualTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get noTelepon =>
      $composableBuilder(column: $table.noTelepon, builder: (column) => column);

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalPenjualTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalPenjualTable,
          LocalPenjualData,
          $$LocalPenjualTableFilterComposer,
          $$LocalPenjualTableOrderingComposer,
          $$LocalPenjualTableAnnotationComposer,
          $$LocalPenjualTableCreateCompanionBuilder,
          $$LocalPenjualTableUpdateCompanionBuilder,
          (
            LocalPenjualData,
            BaseReferences<_$AppDatabase, $LocalPenjualTable, LocalPenjualData>,
          ),
          LocalPenjualData,
          PrefetchHooks Function()
        > {
  $$LocalPenjualTableTableManager(_$AppDatabase db, $LocalPenjualTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPenjualTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPenjualTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalPenjualTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> noTelepon = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPenjualCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                nama: nama,
                noTelepon: noTelepon,
                alamat: alamat,
                catatan: catatan,
                isActive: isActive,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required String id,
                required String nama,
                Value<String?> noTelepon = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPenjualCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                nama: nama,
                noTelepon: noTelepon,
                alamat: alamat,
                catatan: catatan,
                isActive: isActive,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPenjualTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalPenjualTable,
      LocalPenjualData,
      $$LocalPenjualTableFilterComposer,
      $$LocalPenjualTableOrderingComposer,
      $$LocalPenjualTableAnnotationComposer,
      $$LocalPenjualTableCreateCompanionBuilder,
      $$LocalPenjualTableUpdateCompanionBuilder,
      (
        LocalPenjualData,
        BaseReferences<_$AppDatabase, $LocalPenjualTable, LocalPenjualData>,
      ),
      LocalPenjualData,
      PrefetchHooks Function()
    >;
typedef $$LocalJenisBuahTableCreateCompanionBuilder =
    LocalJenisBuahCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> id,
      required String kode,
      required String nama,
      Value<bool> isActive,
    });
typedef $$LocalJenisBuahTableUpdateCompanionBuilder =
    LocalJenisBuahCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> id,
      Value<String> kode,
      Value<String> nama,
      Value<bool> isActive,
    });

class $$LocalJenisBuahTableFilterComposer
    extends Composer<_$AppDatabase, $LocalJenisBuahTable> {
  $$LocalJenisBuahTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalJenisBuahTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalJenisBuahTable> {
  $$LocalJenisBuahTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalJenisBuahTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalJenisBuahTable> {
  $$LocalJenisBuahTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kode =>
      $composableBuilder(column: $table.kode, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$LocalJenisBuahTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalJenisBuahTable,
          LocalJenisBuahData,
          $$LocalJenisBuahTableFilterComposer,
          $$LocalJenisBuahTableOrderingComposer,
          $$LocalJenisBuahTableAnnotationComposer,
          $$LocalJenisBuahTableCreateCompanionBuilder,
          $$LocalJenisBuahTableUpdateCompanionBuilder,
          (
            LocalJenisBuahData,
            BaseReferences<
              _$AppDatabase,
              $LocalJenisBuahTable,
              LocalJenisBuahData
            >,
          ),
          LocalJenisBuahData,
          PrefetchHooks Function()
        > {
  $$LocalJenisBuahTableTableManager(
    _$AppDatabase db,
    $LocalJenisBuahTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalJenisBuahTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalJenisBuahTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalJenisBuahTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> kode = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => LocalJenisBuahCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                kode: kode,
                nama: nama,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String kode,
                required String nama,
                Value<bool> isActive = const Value.absent(),
              }) => LocalJenisBuahCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                kode: kode,
                nama: nama,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalJenisBuahTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalJenisBuahTable,
      LocalJenisBuahData,
      $$LocalJenisBuahTableFilterComposer,
      $$LocalJenisBuahTableOrderingComposer,
      $$LocalJenisBuahTableAnnotationComposer,
      $$LocalJenisBuahTableCreateCompanionBuilder,
      $$LocalJenisBuahTableUpdateCompanionBuilder,
      (
        LocalJenisBuahData,
        BaseReferences<_$AppDatabase, $LocalJenisBuahTable, LocalJenisBuahData>,
      ),
      LocalJenisBuahData,
      PrefetchHooks Function()
    >;
typedef $$LocalTransaksiTableCreateCompanionBuilder =
    LocalTransaksiCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      required String id,
      required String kodeTransaksi,
      required String penjualId,
      required DateTime tanggalTransaksi,
      Value<String> status,
      Value<String> jenisPembayaran,
      Value<String?> catatan,
      Value<String?> alasanPembatalan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalTransaksiTableUpdateCompanionBuilder =
    LocalTransaksiCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<String> id,
      Value<String> kodeTransaksi,
      Value<String> penjualId,
      Value<DateTime> tanggalTransaksi,
      Value<String> status,
      Value<String> jenisPembayaran,
      Value<String?> catatan,
      Value<String?> alasanPembatalan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalTransaksiTableFilterComposer
    extends Composer<_$AppDatabase, $LocalTransaksiTable> {
  $$LocalTransaksiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kodeTransaksi => $composableBuilder(
    column: $table.kodeTransaksi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get penjualId => $composableBuilder(
    column: $table.penjualId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalTransaksi => $composableBuilder(
    column: $table.tanggalTransaksi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenisPembayaran => $composableBuilder(
    column: $table.jenisPembayaran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasanPembatalan => $composableBuilder(
    column: $table.alasanPembatalan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalTransaksiTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalTransaksiTable> {
  $$LocalTransaksiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kodeTransaksi => $composableBuilder(
    column: $table.kodeTransaksi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get penjualId => $composableBuilder(
    column: $table.penjualId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalTransaksi => $composableBuilder(
    column: $table.tanggalTransaksi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenisPembayaran => $composableBuilder(
    column: $table.jenisPembayaran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasanPembatalan => $composableBuilder(
    column: $table.alasanPembatalan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalTransaksiTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalTransaksiTable> {
  $$LocalTransaksiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kodeTransaksi => $composableBuilder(
    column: $table.kodeTransaksi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get penjualId =>
      $composableBuilder(column: $table.penjualId, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggalTransaksi => $composableBuilder(
    column: $table.tanggalTransaksi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get jenisPembayaran => $composableBuilder(
    column: $table.jenisPembayaran,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get alasanPembatalan => $composableBuilder(
    column: $table.alasanPembatalan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalTransaksiTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalTransaksiTable,
          LocalTransaksiData,
          $$LocalTransaksiTableFilterComposer,
          $$LocalTransaksiTableOrderingComposer,
          $$LocalTransaksiTableAnnotationComposer,
          $$LocalTransaksiTableCreateCompanionBuilder,
          $$LocalTransaksiTableUpdateCompanionBuilder,
          (
            LocalTransaksiData,
            BaseReferences<
              _$AppDatabase,
              $LocalTransaksiTable,
              LocalTransaksiData
            >,
          ),
          LocalTransaksiData,
          PrefetchHooks Function()
        > {
  $$LocalTransaksiTableTableManager(
    _$AppDatabase db,
    $LocalTransaksiTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalTransaksiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalTransaksiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalTransaksiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> kodeTransaksi = const Value.absent(),
                Value<String> penjualId = const Value.absent(),
                Value<DateTime> tanggalTransaksi = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> jenisPembayaran = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> alasanPembatalan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTransaksiCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                kodeTransaksi: kodeTransaksi,
                penjualId: penjualId,
                tanggalTransaksi: tanggalTransaksi,
                status: status,
                jenisPembayaran: jenisPembayaran,
                catatan: catatan,
                alasanPembatalan: alasanPembatalan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required String id,
                required String kodeTransaksi,
                required String penjualId,
                required DateTime tanggalTransaksi,
                Value<String> status = const Value.absent(),
                Value<String> jenisPembayaran = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> alasanPembatalan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTransaksiCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                kodeTransaksi: kodeTransaksi,
                penjualId: penjualId,
                tanggalTransaksi: tanggalTransaksi,
                status: status,
                jenisPembayaran: jenisPembayaran,
                catatan: catatan,
                alasanPembatalan: alasanPembatalan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalTransaksiTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalTransaksiTable,
      LocalTransaksiData,
      $$LocalTransaksiTableFilterComposer,
      $$LocalTransaksiTableOrderingComposer,
      $$LocalTransaksiTableAnnotationComposer,
      $$LocalTransaksiTableCreateCompanionBuilder,
      $$LocalTransaksiTableUpdateCompanionBuilder,
      (
        LocalTransaksiData,
        BaseReferences<_$AppDatabase, $LocalTransaksiTable, LocalTransaksiData>,
      ),
      LocalTransaksiData,
      PrefetchHooks Function()
    >;
typedef $$LocalTransaksiItemTableCreateCompanionBuilder =
    LocalTransaksiItemCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      required String id,
      required String transaksiId,
      required int jenisBuahId,
      required String hargaPerKg,
      required String beratKotorKg,
      Value<String> persentasePotongan,
      required String beratBersihKg,
      Value<String> nilaiPotonganRp,
      required String subtotal,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$LocalTransaksiItemTableUpdateCompanionBuilder =
    LocalTransaksiItemCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<String> id,
      Value<String> transaksiId,
      Value<int> jenisBuahId,
      Value<String> hargaPerKg,
      Value<String> beratKotorKg,
      Value<String> persentasePotongan,
      Value<String> beratBersihKg,
      Value<String> nilaiPotonganRp,
      Value<String> subtotal,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$LocalTransaksiItemTableFilterComposer
    extends Composer<_$AppDatabase, $LocalTransaksiItemTable> {
  $$LocalTransaksiItemTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transaksiId => $composableBuilder(
    column: $table.transaksiId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jenisBuahId => $composableBuilder(
    column: $table.jenisBuahId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beratKotorKg => $composableBuilder(
    column: $table.beratKotorKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get persentasePotongan => $composableBuilder(
    column: $table.persentasePotongan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilaiPotonganRp => $composableBuilder(
    column: $table.nilaiPotonganRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalTransaksiItemTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalTransaksiItemTable> {
  $$LocalTransaksiItemTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transaksiId => $composableBuilder(
    column: $table.transaksiId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jenisBuahId => $composableBuilder(
    column: $table.jenisBuahId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beratKotorKg => $composableBuilder(
    column: $table.beratKotorKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get persentasePotongan => $composableBuilder(
    column: $table.persentasePotongan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilaiPotonganRp => $composableBuilder(
    column: $table.nilaiPotonganRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalTransaksiItemTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalTransaksiItemTable> {
  $$LocalTransaksiItemTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get transaksiId => $composableBuilder(
    column: $table.transaksiId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get jenisBuahId => $composableBuilder(
    column: $table.jenisBuahId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beratKotorKg => $composableBuilder(
    column: $table.beratKotorKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get persentasePotongan => $composableBuilder(
    column: $table.persentasePotongan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nilaiPotonganRp => $composableBuilder(
    column: $table.nilaiPotonganRp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalTransaksiItemTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalTransaksiItemTable,
          LocalTransaksiItemData,
          $$LocalTransaksiItemTableFilterComposer,
          $$LocalTransaksiItemTableOrderingComposer,
          $$LocalTransaksiItemTableAnnotationComposer,
          $$LocalTransaksiItemTableCreateCompanionBuilder,
          $$LocalTransaksiItemTableUpdateCompanionBuilder,
          (
            LocalTransaksiItemData,
            BaseReferences<
              _$AppDatabase,
              $LocalTransaksiItemTable,
              LocalTransaksiItemData
            >,
          ),
          LocalTransaksiItemData,
          PrefetchHooks Function()
        > {
  $$LocalTransaksiItemTableTableManager(
    _$AppDatabase db,
    $LocalTransaksiItemTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalTransaksiItemTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalTransaksiItemTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalTransaksiItemTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> transaksiId = const Value.absent(),
                Value<int> jenisBuahId = const Value.absent(),
                Value<String> hargaPerKg = const Value.absent(),
                Value<String> beratKotorKg = const Value.absent(),
                Value<String> persentasePotongan = const Value.absent(),
                Value<String> beratBersihKg = const Value.absent(),
                Value<String> nilaiPotonganRp = const Value.absent(),
                Value<String> subtotal = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTransaksiItemCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                transaksiId: transaksiId,
                jenisBuahId: jenisBuahId,
                hargaPerKg: hargaPerKg,
                beratKotorKg: beratKotorKg,
                persentasePotongan: persentasePotongan,
                beratBersihKg: beratBersihKg,
                nilaiPotonganRp: nilaiPotonganRp,
                subtotal: subtotal,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required String id,
                required String transaksiId,
                required int jenisBuahId,
                required String hargaPerKg,
                required String beratKotorKg,
                Value<String> persentasePotongan = const Value.absent(),
                required String beratBersihKg,
                Value<String> nilaiPotonganRp = const Value.absent(),
                required String subtotal,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTransaksiItemCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                transaksiId: transaksiId,
                jenisBuahId: jenisBuahId,
                hargaPerKg: hargaPerKg,
                beratKotorKg: beratKotorKg,
                persentasePotongan: persentasePotongan,
                beratBersihKg: beratBersihKg,
                nilaiPotonganRp: nilaiPotonganRp,
                subtotal: subtotal,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalTransaksiItemTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalTransaksiItemTable,
      LocalTransaksiItemData,
      $$LocalTransaksiItemTableFilterComposer,
      $$LocalTransaksiItemTableOrderingComposer,
      $$LocalTransaksiItemTableAnnotationComposer,
      $$LocalTransaksiItemTableCreateCompanionBuilder,
      $$LocalTransaksiItemTableUpdateCompanionBuilder,
      (
        LocalTransaksiItemData,
        BaseReferences<
          _$AppDatabase,
          $LocalTransaksiItemTable,
          LocalTransaksiItemData
        >,
      ),
      LocalTransaksiItemData,
      PrefetchHooks Function()
    >;
typedef $$LocalPabrikTableCreateCompanionBuilder =
    LocalPabrikCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      required String id,
      required String nama,
      Value<String?> alamat,
      Value<String?> kontak,
      Value<bool> isActive,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalPabrikTableUpdateCompanionBuilder =
    LocalPabrikCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<String> id,
      Value<String> nama,
      Value<String?> alamat,
      Value<String?> kontak,
      Value<bool> isActive,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalPabrikTableFilterComposer
    extends Composer<_$AppDatabase, $LocalPabrikTable> {
  $$LocalPabrikTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kontak => $composableBuilder(
    column: $table.kontak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPabrikTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalPabrikTable> {
  $$LocalPabrikTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kontak => $composableBuilder(
    column: $table.kontak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPabrikTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalPabrikTable> {
  $$LocalPabrikTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<String> get kontak =>
      $composableBuilder(column: $table.kontak, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalPabrikTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalPabrikTable,
          LocalPabrikData,
          $$LocalPabrikTableFilterComposer,
          $$LocalPabrikTableOrderingComposer,
          $$LocalPabrikTableAnnotationComposer,
          $$LocalPabrikTableCreateCompanionBuilder,
          $$LocalPabrikTableUpdateCompanionBuilder,
          (
            LocalPabrikData,
            BaseReferences<_$AppDatabase, $LocalPabrikTable, LocalPabrikData>,
          ),
          LocalPabrikData,
          PrefetchHooks Function()
        > {
  $$LocalPabrikTableTableManager(_$AppDatabase db, $LocalPabrikTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPabrikTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPabrikTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalPabrikTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> kontak = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPabrikCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                nama: nama,
                alamat: alamat,
                kontak: kontak,
                isActive: isActive,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required String id,
                required String nama,
                Value<String?> alamat = const Value.absent(),
                Value<String?> kontak = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPabrikCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                nama: nama,
                alamat: alamat,
                kontak: kontak,
                isActive: isActive,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPabrikTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalPabrikTable,
      LocalPabrikData,
      $$LocalPabrikTableFilterComposer,
      $$LocalPabrikTableOrderingComposer,
      $$LocalPabrikTableAnnotationComposer,
      $$LocalPabrikTableCreateCompanionBuilder,
      $$LocalPabrikTableUpdateCompanionBuilder,
      (
        LocalPabrikData,
        BaseReferences<_$AppDatabase, $LocalPabrikTable, LocalPabrikData>,
      ),
      LocalPabrikData,
      PrefetchHooks Function()
    >;
typedef $$LocalPengirimanPabrikTableCreateCompanionBuilder =
    LocalPengirimanPabrikCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      required String id,
      required String kodePengiriman,
      required String pabrikId,
      required String platNomor,
      required String namaSopir,
      required DateTime tanggalKirim,
      required String beratDikirimKg,
      Value<String?> beratSampaiKg,
      Value<String?> beratDitolakKg,
      Value<String?> persentasePotonganPabrik,
      Value<String?> hargaJualPerKg,
      Value<String?> potonganLainnyaRp,
      Value<String?> potonganSortasiPerKg,
      Value<String?> beratDiterimaKg,
      Value<String?> beratBersihKg,
      Value<String?> susutBuahKg,
      Value<String?> nilaiPotonganRp,
      Value<String?> nilaiPotonganSortasiRp,
      Value<String?> totalNilaiJual,
      Value<String> status,
      Value<String?> catatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalPengirimanPabrikTableUpdateCompanionBuilder =
    LocalPengirimanPabrikCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<String> id,
      Value<String> kodePengiriman,
      Value<String> pabrikId,
      Value<String> platNomor,
      Value<String> namaSopir,
      Value<DateTime> tanggalKirim,
      Value<String> beratDikirimKg,
      Value<String?> beratSampaiKg,
      Value<String?> beratDitolakKg,
      Value<String?> persentasePotonganPabrik,
      Value<String?> hargaJualPerKg,
      Value<String?> potonganLainnyaRp,
      Value<String?> potonganSortasiPerKg,
      Value<String?> beratDiterimaKg,
      Value<String?> beratBersihKg,
      Value<String?> susutBuahKg,
      Value<String?> nilaiPotonganRp,
      Value<String?> nilaiPotonganSortasiRp,
      Value<String?> totalNilaiJual,
      Value<String> status,
      Value<String?> catatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalPengirimanPabrikTableFilterComposer
    extends Composer<_$AppDatabase, $LocalPengirimanPabrikTable> {
  $$LocalPengirimanPabrikTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kodePengiriman => $composableBuilder(
    column: $table.kodePengiriman,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pabrikId => $composableBuilder(
    column: $table.pabrikId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platNomor => $composableBuilder(
    column: $table.platNomor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaSopir => $composableBuilder(
    column: $table.namaSopir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalKirim => $composableBuilder(
    column: $table.tanggalKirim,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beratDikirimKg => $composableBuilder(
    column: $table.beratDikirimKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beratSampaiKg => $composableBuilder(
    column: $table.beratSampaiKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beratDitolakKg => $composableBuilder(
    column: $table.beratDitolakKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get persentasePotonganPabrik => $composableBuilder(
    column: $table.persentasePotonganPabrik,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hargaJualPerKg => $composableBuilder(
    column: $table.hargaJualPerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get potonganLainnyaRp => $composableBuilder(
    column: $table.potonganLainnyaRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get potonganSortasiPerKg => $composableBuilder(
    column: $table.potonganSortasiPerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beratDiterimaKg => $composableBuilder(
    column: $table.beratDiterimaKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get susutBuahKg => $composableBuilder(
    column: $table.susutBuahKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilaiPotonganRp => $composableBuilder(
    column: $table.nilaiPotonganRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilaiPotonganSortasiRp => $composableBuilder(
    column: $table.nilaiPotonganSortasiRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get totalNilaiJual => $composableBuilder(
    column: $table.totalNilaiJual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPengirimanPabrikTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalPengirimanPabrikTable> {
  $$LocalPengirimanPabrikTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kodePengiriman => $composableBuilder(
    column: $table.kodePengiriman,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pabrikId => $composableBuilder(
    column: $table.pabrikId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platNomor => $composableBuilder(
    column: $table.platNomor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaSopir => $composableBuilder(
    column: $table.namaSopir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalKirim => $composableBuilder(
    column: $table.tanggalKirim,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beratDikirimKg => $composableBuilder(
    column: $table.beratDikirimKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beratSampaiKg => $composableBuilder(
    column: $table.beratSampaiKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beratDitolakKg => $composableBuilder(
    column: $table.beratDitolakKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get persentasePotonganPabrik => $composableBuilder(
    column: $table.persentasePotonganPabrik,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hargaJualPerKg => $composableBuilder(
    column: $table.hargaJualPerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get potonganLainnyaRp => $composableBuilder(
    column: $table.potonganLainnyaRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get potonganSortasiPerKg => $composableBuilder(
    column: $table.potonganSortasiPerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beratDiterimaKg => $composableBuilder(
    column: $table.beratDiterimaKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get susutBuahKg => $composableBuilder(
    column: $table.susutBuahKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilaiPotonganRp => $composableBuilder(
    column: $table.nilaiPotonganRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilaiPotonganSortasiRp => $composableBuilder(
    column: $table.nilaiPotonganSortasiRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get totalNilaiJual => $composableBuilder(
    column: $table.totalNilaiJual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPengirimanPabrikTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalPengirimanPabrikTable> {
  $$LocalPengirimanPabrikTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kodePengiriman => $composableBuilder(
    column: $table.kodePengiriman,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pabrikId =>
      $composableBuilder(column: $table.pabrikId, builder: (column) => column);

  GeneratedColumn<String> get platNomor =>
      $composableBuilder(column: $table.platNomor, builder: (column) => column);

  GeneratedColumn<String> get namaSopir =>
      $composableBuilder(column: $table.namaSopir, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggalKirim => $composableBuilder(
    column: $table.tanggalKirim,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beratDikirimKg => $composableBuilder(
    column: $table.beratDikirimKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beratSampaiKg => $composableBuilder(
    column: $table.beratSampaiKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beratDitolakKg => $composableBuilder(
    column: $table.beratDitolakKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get persentasePotonganPabrik => $composableBuilder(
    column: $table.persentasePotonganPabrik,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hargaJualPerKg => $composableBuilder(
    column: $table.hargaJualPerKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get potonganLainnyaRp => $composableBuilder(
    column: $table.potonganLainnyaRp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get potonganSortasiPerKg => $composableBuilder(
    column: $table.potonganSortasiPerKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beratDiterimaKg => $composableBuilder(
    column: $table.beratDiterimaKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get susutBuahKg => $composableBuilder(
    column: $table.susutBuahKg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nilaiPotonganRp => $composableBuilder(
    column: $table.nilaiPotonganRp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nilaiPotonganSortasiRp => $composableBuilder(
    column: $table.nilaiPotonganSortasiRp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get totalNilaiJual => $composableBuilder(
    column: $table.totalNilaiJual,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalPengirimanPabrikTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalPengirimanPabrikTable,
          LocalPengirimanPabrikData,
          $$LocalPengirimanPabrikTableFilterComposer,
          $$LocalPengirimanPabrikTableOrderingComposer,
          $$LocalPengirimanPabrikTableAnnotationComposer,
          $$LocalPengirimanPabrikTableCreateCompanionBuilder,
          $$LocalPengirimanPabrikTableUpdateCompanionBuilder,
          (
            LocalPengirimanPabrikData,
            BaseReferences<
              _$AppDatabase,
              $LocalPengirimanPabrikTable,
              LocalPengirimanPabrikData
            >,
          ),
          LocalPengirimanPabrikData,
          PrefetchHooks Function()
        > {
  $$LocalPengirimanPabrikTableTableManager(
    _$AppDatabase db,
    $LocalPengirimanPabrikTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPengirimanPabrikTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalPengirimanPabrikTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalPengirimanPabrikTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> kodePengiriman = const Value.absent(),
                Value<String> pabrikId = const Value.absent(),
                Value<String> platNomor = const Value.absent(),
                Value<String> namaSopir = const Value.absent(),
                Value<DateTime> tanggalKirim = const Value.absent(),
                Value<String> beratDikirimKg = const Value.absent(),
                Value<String?> beratSampaiKg = const Value.absent(),
                Value<String?> beratDitolakKg = const Value.absent(),
                Value<String?> persentasePotonganPabrik = const Value.absent(),
                Value<String?> hargaJualPerKg = const Value.absent(),
                Value<String?> potonganLainnyaRp = const Value.absent(),
                Value<String?> potonganSortasiPerKg = const Value.absent(),
                Value<String?> beratDiterimaKg = const Value.absent(),
                Value<String?> beratBersihKg = const Value.absent(),
                Value<String?> susutBuahKg = const Value.absent(),
                Value<String?> nilaiPotonganRp = const Value.absent(),
                Value<String?> nilaiPotonganSortasiRp = const Value.absent(),
                Value<String?> totalNilaiJual = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPengirimanPabrikCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                kodePengiriman: kodePengiriman,
                pabrikId: pabrikId,
                platNomor: platNomor,
                namaSopir: namaSopir,
                tanggalKirim: tanggalKirim,
                beratDikirimKg: beratDikirimKg,
                beratSampaiKg: beratSampaiKg,
                beratDitolakKg: beratDitolakKg,
                persentasePotonganPabrik: persentasePotonganPabrik,
                hargaJualPerKg: hargaJualPerKg,
                potonganLainnyaRp: potonganLainnyaRp,
                potonganSortasiPerKg: potonganSortasiPerKg,
                beratDiterimaKg: beratDiterimaKg,
                beratBersihKg: beratBersihKg,
                susutBuahKg: susutBuahKg,
                nilaiPotonganRp: nilaiPotonganRp,
                nilaiPotonganSortasiRp: nilaiPotonganSortasiRp,
                totalNilaiJual: totalNilaiJual,
                status: status,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required String id,
                required String kodePengiriman,
                required String pabrikId,
                required String platNomor,
                required String namaSopir,
                required DateTime tanggalKirim,
                required String beratDikirimKg,
                Value<String?> beratSampaiKg = const Value.absent(),
                Value<String?> beratDitolakKg = const Value.absent(),
                Value<String?> persentasePotonganPabrik = const Value.absent(),
                Value<String?> hargaJualPerKg = const Value.absent(),
                Value<String?> potonganLainnyaRp = const Value.absent(),
                Value<String?> potonganSortasiPerKg = const Value.absent(),
                Value<String?> beratDiterimaKg = const Value.absent(),
                Value<String?> beratBersihKg = const Value.absent(),
                Value<String?> susutBuahKg = const Value.absent(),
                Value<String?> nilaiPotonganRp = const Value.absent(),
                Value<String?> nilaiPotonganSortasiRp = const Value.absent(),
                Value<String?> totalNilaiJual = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPengirimanPabrikCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                kodePengiriman: kodePengiriman,
                pabrikId: pabrikId,
                platNomor: platNomor,
                namaSopir: namaSopir,
                tanggalKirim: tanggalKirim,
                beratDikirimKg: beratDikirimKg,
                beratSampaiKg: beratSampaiKg,
                beratDitolakKg: beratDitolakKg,
                persentasePotonganPabrik: persentasePotonganPabrik,
                hargaJualPerKg: hargaJualPerKg,
                potonganLainnyaRp: potonganLainnyaRp,
                potonganSortasiPerKg: potonganSortasiPerKg,
                beratDiterimaKg: beratDiterimaKg,
                beratBersihKg: beratBersihKg,
                susutBuahKg: susutBuahKg,
                nilaiPotonganRp: nilaiPotonganRp,
                nilaiPotonganSortasiRp: nilaiPotonganSortasiRp,
                totalNilaiJual: totalNilaiJual,
                status: status,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPengirimanPabrikTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalPengirimanPabrikTable,
      LocalPengirimanPabrikData,
      $$LocalPengirimanPabrikTableFilterComposer,
      $$LocalPengirimanPabrikTableOrderingComposer,
      $$LocalPengirimanPabrikTableAnnotationComposer,
      $$LocalPengirimanPabrikTableCreateCompanionBuilder,
      $$LocalPengirimanPabrikTableUpdateCompanionBuilder,
      (
        LocalPengirimanPabrikData,
        BaseReferences<
          _$AppDatabase,
          $LocalPengirimanPabrikTable,
          LocalPengirimanPabrikData
        >,
      ),
      LocalPengirimanPabrikData,
      PrefetchHooks Function()
    >;
typedef $$LocalJenisPengeluaranTableCreateCompanionBuilder =
    LocalJenisPengeluaranCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> id,
      required String nama,
      Value<bool> isActive,
    });
typedef $$LocalJenisPengeluaranTableUpdateCompanionBuilder =
    LocalJenisPengeluaranCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<int> id,
      Value<String> nama,
      Value<bool> isActive,
    });

class $$LocalJenisPengeluaranTableFilterComposer
    extends Composer<_$AppDatabase, $LocalJenisPengeluaranTable> {
  $$LocalJenisPengeluaranTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalJenisPengeluaranTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalJenisPengeluaranTable> {
  $$LocalJenisPengeluaranTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalJenisPengeluaranTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalJenisPengeluaranTable> {
  $$LocalJenisPengeluaranTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$LocalJenisPengeluaranTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalJenisPengeluaranTable,
          LocalJenisPengeluaranData,
          $$LocalJenisPengeluaranTableFilterComposer,
          $$LocalJenisPengeluaranTableOrderingComposer,
          $$LocalJenisPengeluaranTableAnnotationComposer,
          $$LocalJenisPengeluaranTableCreateCompanionBuilder,
          $$LocalJenisPengeluaranTableUpdateCompanionBuilder,
          (
            LocalJenisPengeluaranData,
            BaseReferences<
              _$AppDatabase,
              $LocalJenisPengeluaranTable,
              LocalJenisPengeluaranData
            >,
          ),
          LocalJenisPengeluaranData,
          PrefetchHooks Function()
        > {
  $$LocalJenisPengeluaranTableTableManager(
    _$AppDatabase db,
    $LocalJenisPengeluaranTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalJenisPengeluaranTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$LocalJenisPengeluaranTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LocalJenisPengeluaranTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => LocalJenisPengeluaranCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                nama: nama,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String nama,
                Value<bool> isActive = const Value.absent(),
              }) => LocalJenisPengeluaranCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                nama: nama,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalJenisPengeluaranTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalJenisPengeluaranTable,
      LocalJenisPengeluaranData,
      $$LocalJenisPengeluaranTableFilterComposer,
      $$LocalJenisPengeluaranTableOrderingComposer,
      $$LocalJenisPengeluaranTableAnnotationComposer,
      $$LocalJenisPengeluaranTableCreateCompanionBuilder,
      $$LocalJenisPengeluaranTableUpdateCompanionBuilder,
      (
        LocalJenisPengeluaranData,
        BaseReferences<
          _$AppDatabase,
          $LocalJenisPengeluaranTable,
          LocalJenisPengeluaranData
        >,
      ),
      LocalJenisPengeluaranData,
      PrefetchHooks Function()
    >;
typedef $$LocalPengeluaranTableCreateCompanionBuilder =
    LocalPengeluaranCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      required String id,
      required DateTime tanggalPengeluaran,
      required int jenisPengeluaranId,
      Value<String?> keterangan,
      required String nominal,
      Value<String> metodePembayaran,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocalPengeluaranTableUpdateCompanionBuilder =
    LocalPengeluaranCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<String> id,
      Value<DateTime> tanggalPengeluaran,
      Value<int> jenisPengeluaranId,
      Value<String?> keterangan,
      Value<String> nominal,
      Value<String> metodePembayaran,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$LocalPengeluaranTableFilterComposer
    extends Composer<_$AppDatabase, $LocalPengeluaranTable> {
  $$LocalPengeluaranTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalPengeluaran => $composableBuilder(
    column: $table.tanggalPengeluaran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jenisPengeluaranId => $composableBuilder(
    column: $table.jenisPengeluaranId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metodePembayaran => $composableBuilder(
    column: $table.metodePembayaran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPengeluaranTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalPengeluaranTable> {
  $$LocalPengeluaranTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalPengeluaran => $composableBuilder(
    column: $table.tanggalPengeluaran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jenisPengeluaranId => $composableBuilder(
    column: $table.jenisPengeluaranId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metodePembayaran => $composableBuilder(
    column: $table.metodePembayaran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPengeluaranTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalPengeluaranTable> {
  $$LocalPengeluaranTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggalPengeluaran => $composableBuilder(
    column: $table.tanggalPengeluaran,
    builder: (column) => column,
  );

  GeneratedColumn<int> get jenisPengeluaranId => $composableBuilder(
    column: $table.jenisPengeluaranId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nominal =>
      $composableBuilder(column: $table.nominal, builder: (column) => column);

  GeneratedColumn<String> get metodePembayaran => $composableBuilder(
    column: $table.metodePembayaran,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LocalPengeluaranTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalPengeluaranTable,
          LocalPengeluaranData,
          $$LocalPengeluaranTableFilterComposer,
          $$LocalPengeluaranTableOrderingComposer,
          $$LocalPengeluaranTableAnnotationComposer,
          $$LocalPengeluaranTableCreateCompanionBuilder,
          $$LocalPengeluaranTableUpdateCompanionBuilder,
          (
            LocalPengeluaranData,
            BaseReferences<
              _$AppDatabase,
              $LocalPengeluaranTable,
              LocalPengeluaranData
            >,
          ),
          LocalPengeluaranData,
          PrefetchHooks Function()
        > {
  $$LocalPengeluaranTableTableManager(
    _$AppDatabase db,
    $LocalPengeluaranTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPengeluaranTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPengeluaranTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalPengeluaranTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<DateTime> tanggalPengeluaran = const Value.absent(),
                Value<int> jenisPengeluaranId = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String> nominal = const Value.absent(),
                Value<String> metodePembayaran = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPengeluaranCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                tanggalPengeluaran: tanggalPengeluaran,
                jenisPengeluaranId: jenisPengeluaranId,
                keterangan: keterangan,
                nominal: nominal,
                metodePembayaran: metodePembayaran,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required String id,
                required DateTime tanggalPengeluaran,
                required int jenisPengeluaranId,
                Value<String?> keterangan = const Value.absent(),
                required String nominal,
                Value<String> metodePembayaran = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPengeluaranCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                tanggalPengeluaran: tanggalPengeluaran,
                jenisPengeluaranId: jenisPengeluaranId,
                keterangan: keterangan,
                nominal: nominal,
                metodePembayaran: metodePembayaran,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPengeluaranTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalPengeluaranTable,
      LocalPengeluaranData,
      $$LocalPengeluaranTableFilterComposer,
      $$LocalPengeluaranTableOrderingComposer,
      $$LocalPengeluaranTableAnnotationComposer,
      $$LocalPengeluaranTableCreateCompanionBuilder,
      $$LocalPengeluaranTableUpdateCompanionBuilder,
      (
        LocalPengeluaranData,
        BaseReferences<
          _$AppDatabase,
          $LocalPengeluaranTable,
          LocalPengeluaranData
        >,
      ),
      LocalPengeluaranData,
      PrefetchHooks Function()
    >;
typedef $$LocalTopupSaldoTableCreateCompanionBuilder =
    LocalTopupSaldoCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      required String id,
      required DateTime tanggal,
      required String nominal,
      Value<String?> keterangan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$LocalTopupSaldoTableUpdateCompanionBuilder =
    LocalTopupSaldoCompanion Function({
      Value<bool> isSynced,
      Value<String?> deviceId,
      Value<DateTime> localUpdatedAt,
      Value<DateTime?> deletedAt,
      Value<String> id,
      Value<DateTime> tanggal,
      Value<String> nominal,
      Value<String?> keterangan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$LocalTopupSaldoTableFilterComposer
    extends Composer<_$AppDatabase, $LocalTopupSaldoTable> {
  $$LocalTopupSaldoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalTopupSaldoTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalTopupSaldoTable> {
  $$LocalTopupSaldoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nominal => $composableBuilder(
    column: $table.nominal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalTopupSaldoTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalTopupSaldoTable> {
  $$LocalTopupSaldoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<String> get nominal =>
      $composableBuilder(column: $table.nominal, builder: (column) => column);

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$LocalTopupSaldoTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalTopupSaldoTable,
          LocalTopupSaldoData,
          $$LocalTopupSaldoTableFilterComposer,
          $$LocalTopupSaldoTableOrderingComposer,
          $$LocalTopupSaldoTableAnnotationComposer,
          $$LocalTopupSaldoTableCreateCompanionBuilder,
          $$LocalTopupSaldoTableUpdateCompanionBuilder,
          (
            LocalTopupSaldoData,
            BaseReferences<
              _$AppDatabase,
              $LocalTopupSaldoTable,
              LocalTopupSaldoData
            >,
          ),
          LocalTopupSaldoData,
          PrefetchHooks Function()
        > {
  $$LocalTopupSaldoTableTableManager(
    _$AppDatabase db,
    $LocalTopupSaldoTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalTopupSaldoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalTopupSaldoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalTopupSaldoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<DateTime> tanggal = const Value.absent(),
                Value<String> nominal = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTopupSaldoCompanion(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                tanggal: tanggal,
                nominal: nominal,
                keterangan: keterangan,
                createdBy: createdBy,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<bool> isSynced = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<DateTime> localUpdatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                required String id,
                required DateTime tanggal,
                required String nominal,
                Value<String?> keterangan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalTopupSaldoCompanion.insert(
                isSynced: isSynced,
                deviceId: deviceId,
                localUpdatedAt: localUpdatedAt,
                deletedAt: deletedAt,
                id: id,
                tanggal: tanggal,
                nominal: nominal,
                keterangan: keterangan,
                createdBy: createdBy,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalTopupSaldoTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalTopupSaldoTable,
      LocalTopupSaldoData,
      $$LocalTopupSaldoTableFilterComposer,
      $$LocalTopupSaldoTableOrderingComposer,
      $$LocalTopupSaldoTableAnnotationComposer,
      $$LocalTopupSaldoTableCreateCompanionBuilder,
      $$LocalTopupSaldoTableUpdateCompanionBuilder,
      (
        LocalTopupSaldoData,
        BaseReferences<
          _$AppDatabase,
          $LocalTopupSaldoTable,
          LocalTopupSaldoData
        >,
      ),
      LocalTopupSaldoData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalPenjualTableTableManager get localPenjual =>
      $$LocalPenjualTableTableManager(_db, _db.localPenjual);
  $$LocalJenisBuahTableTableManager get localJenisBuah =>
      $$LocalJenisBuahTableTableManager(_db, _db.localJenisBuah);
  $$LocalTransaksiTableTableManager get localTransaksi =>
      $$LocalTransaksiTableTableManager(_db, _db.localTransaksi);
  $$LocalTransaksiItemTableTableManager get localTransaksiItem =>
      $$LocalTransaksiItemTableTableManager(_db, _db.localTransaksiItem);
  $$LocalPabrikTableTableManager get localPabrik =>
      $$LocalPabrikTableTableManager(_db, _db.localPabrik);
  $$LocalPengirimanPabrikTableTableManager get localPengirimanPabrik =>
      $$LocalPengirimanPabrikTableTableManager(_db, _db.localPengirimanPabrik);
  $$LocalJenisPengeluaranTableTableManager get localJenisPengeluaran =>
      $$LocalJenisPengeluaranTableTableManager(_db, _db.localJenisPengeluaran);
  $$LocalPengeluaranTableTableManager get localPengeluaran =>
      $$LocalPengeluaranTableTableManager(_db, _db.localPengeluaran);
  $$LocalTopupSaldoTableTableManager get localTopupSaldo =>
      $$LocalTopupSaldoTableTableManager(_db, _db.localTopupSaldo);
}
