// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_db.dart';

// ignore_for_file: type=lint
class $ClothingTypeTableTable extends ClothingTypeTable
    with TableInfo<$ClothingTypeTableTable, ClothingTypeModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClothingTypeTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typeNameMeta = const VerificationMeta(
    'typeName',
  );
  @override
  late final GeneratedColumn<String> typeName = GeneratedColumn<String>(
    'type_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    typeName,
    notes,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clothing_type_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClothingTypeModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type_name')) {
      context.handle(
        _typeNameMeta,
        typeName.isAcceptableOrUnknown(data['type_name']!, _typeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_typeNameMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClothingTypeModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClothingTypeModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      typeName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}type_name'],
          )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $ClothingTypeTableTable createAlias(String alias) {
    return $ClothingTypeTableTable(attachedDatabase, alias);
  }
}

class ClothingTypeTableCompanion extends UpdateCompanion<ClothingTypeModel> {
  final Value<int> id;
  final Value<String> typeName;
  final Value<String?> notes;
  final Value<bool> status;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const ClothingTypeTableCompanion({
    this.id = const Value.absent(),
    this.typeName = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  ClothingTypeTableCompanion.insert({
    this.id = const Value.absent(),
    required String typeName,
    this.notes = const Value.absent(),
    required bool status,
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : typeName = Value(typeName),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<ClothingTypeModel> custom({
    Expression<int>? id,
    Expression<String>? typeName,
    Expression<String>? notes,
    Expression<bool>? status,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (typeName != null) 'type_name': typeName,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  ClothingTypeTableCompanion copyWith({
    Value<int>? id,
    Value<String>? typeName,
    Value<String?>? notes,
    Value<bool>? status,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return ClothingTypeTableCompanion(
      id: id ?? this.id,
      typeName: typeName ?? this.typeName,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (typeName.present) {
      map['type_name'] = Variable<String>(typeName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClothingTypeTableCompanion(')
          ..write('id: $id, ')
          ..write('typeName: $typeName, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $ItemTableTable extends ItemTable
    with TableInfo<$ItemTableTable, ItemModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemGroupIdMeta = const VerificationMeta(
    'itemGroupId',
  );
  @override
  late final GeneratedColumn<int> itemGroupId = GeneratedColumn<int>(
    'item_group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemCodeMeta = const VerificationMeta(
    'itemCode',
  );
  @override
  late final GeneratedColumn<int> itemCode = GeneratedColumn<int>(
    'item_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enNameMeta = const VerificationMeta('enName');
  @override
  late final GeneratedColumn<String> enName = GeneratedColumn<String>(
    'en_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemLimitMeta = const VerificationMeta(
    'itemLimit',
  );
  @override
  late final GeneratedColumn<int> itemLimit = GeneratedColumn<int>(
    'item_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemImageMeta = const VerificationMeta(
    'itemImage',
  );
  @override
  late final GeneratedColumn<Uint8List> itemImage = GeneratedColumn<Uint8List>(
    'item_image',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isExpireMeta = const VerificationMeta(
    'isExpire',
  );
  @override
  late final GeneratedColumn<bool> isExpire = GeneratedColumn<bool>(
    'is_expire',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_expire" IN (0, 1))',
    ),
  );
  static const VerificationMeta _notifyBeforeMeta = const VerificationMeta(
    'notifyBefore',
  );
  @override
  late final GeneratedColumn<int> notifyBefore = GeneratedColumn<int>(
    'notify_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hasTaxMeta = const VerificationMeta('hasTax');
  @override
  late final GeneratedColumn<bool> hasTax = GeneratedColumn<bool>(
    'has_tax',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_tax" IN (0, 1))',
    ),
  );
  static const VerificationMeta _taxRateMeta = const VerificationMeta(
    'taxRate',
  );
  @override
  late final GeneratedColumn<double> taxRate = GeneratedColumn<double>(
    'tax_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isStoppedMeta = const VerificationMeta(
    'isStopped',
  );
  @override
  late final GeneratedColumn<bool> isStopped = GeneratedColumn<bool>(
    'is_stopped',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_stopped" IN (0, 1))',
    ),
  );
  static const VerificationMeta _stopDateMeta = const VerificationMeta(
    'stopDate',
  );
  @override
  late final GeneratedColumn<String> stopDate = GeneratedColumn<String>(
    'stop_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemDescriptionMeta = const VerificationMeta(
    'itemDescription',
  );
  @override
  late final GeneratedColumn<String> itemDescription = GeneratedColumn<String>(
    'item_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemCompanyMeta = const VerificationMeta(
    'itemCompany',
  );
  @override
  late final GeneratedColumn<String> itemCompany = GeneratedColumn<String>(
    'item_company',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasAlternatedMeta = const VerificationMeta(
    'hasAlternated',
  );
  @override
  late final GeneratedColumn<bool> hasAlternated = GeneratedColumn<bool>(
    'has_alternated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_alternated" IN (0, 1))',
    ),
  );
  static const VerificationMeta _itemBarcodeMeta = const VerificationMeta(
    'itemBarcode',
  );
  @override
  late final GeneratedColumn<String> itemBarcode = GeneratedColumn<String>(
    'item_barcode',
    aliasedName,
    false,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemGroupId,
    itemCode,
    name,
    enName,
    type,
    itemLimit,
    itemImage,
    isExpire,
    notifyBefore,
    hasTax,
    taxRate,
    isStopped,
    stopDate,
    itemDescription,
    itemCompany,
    hasAlternated,
    itemBarcode,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_group_id')) {
      context.handle(
        _itemGroupIdMeta,
        itemGroupId.isAcceptableOrUnknown(
          data['item_group_id']!,
          _itemGroupIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemGroupIdMeta);
    }
    if (data.containsKey('item_code')) {
      context.handle(
        _itemCodeMeta,
        itemCode.isAcceptableOrUnknown(data['item_code']!, _itemCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemCodeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('en_name')) {
      context.handle(
        _enNameMeta,
        enName.isAcceptableOrUnknown(data['en_name']!, _enNameMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('item_limit')) {
      context.handle(
        _itemLimitMeta,
        itemLimit.isAcceptableOrUnknown(data['item_limit']!, _itemLimitMeta),
      );
    } else if (isInserting) {
      context.missing(_itemLimitMeta);
    }
    if (data.containsKey('item_image')) {
      context.handle(
        _itemImageMeta,
        itemImage.isAcceptableOrUnknown(data['item_image']!, _itemImageMeta),
      );
    }
    if (data.containsKey('is_expire')) {
      context.handle(
        _isExpireMeta,
        isExpire.isAcceptableOrUnknown(data['is_expire']!, _isExpireMeta),
      );
    } else if (isInserting) {
      context.missing(_isExpireMeta);
    }
    if (data.containsKey('notify_before')) {
      context.handle(
        _notifyBeforeMeta,
        notifyBefore.isAcceptableOrUnknown(
          data['notify_before']!,
          _notifyBeforeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notifyBeforeMeta);
    }
    if (data.containsKey('has_tax')) {
      context.handle(
        _hasTaxMeta,
        hasTax.isAcceptableOrUnknown(data['has_tax']!, _hasTaxMeta),
      );
    } else if (isInserting) {
      context.missing(_hasTaxMeta);
    }
    if (data.containsKey('tax_rate')) {
      context.handle(
        _taxRateMeta,
        taxRate.isAcceptableOrUnknown(data['tax_rate']!, _taxRateMeta),
      );
    } else if (isInserting) {
      context.missing(_taxRateMeta);
    }
    if (data.containsKey('is_stopped')) {
      context.handle(
        _isStoppedMeta,
        isStopped.isAcceptableOrUnknown(data['is_stopped']!, _isStoppedMeta),
      );
    } else if (isInserting) {
      context.missing(_isStoppedMeta);
    }
    if (data.containsKey('stop_date')) {
      context.handle(
        _stopDateMeta,
        stopDate.isAcceptableOrUnknown(data['stop_date']!, _stopDateMeta),
      );
    } else if (isInserting) {
      context.missing(_stopDateMeta);
    }
    if (data.containsKey('item_description')) {
      context.handle(
        _itemDescriptionMeta,
        itemDescription.isAcceptableOrUnknown(
          data['item_description']!,
          _itemDescriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemDescriptionMeta);
    }
    if (data.containsKey('item_company')) {
      context.handle(
        _itemCompanyMeta,
        itemCompany.isAcceptableOrUnknown(
          data['item_company']!,
          _itemCompanyMeta,
        ),
      );
    }
    if (data.containsKey('has_alternated')) {
      context.handle(
        _hasAlternatedMeta,
        hasAlternated.isAcceptableOrUnknown(
          data['has_alternated']!,
          _hasAlternatedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hasAlternatedMeta);
    }
    if (data.containsKey('item_barcode')) {
      context.handle(
        _itemBarcodeMeta,
        itemBarcode.isAcceptableOrUnknown(
          data['item_barcode']!,
          _itemBarcodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemBarcodeMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      itemGroupId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_group_id'],
          )!,
      itemCode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_code'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      enName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}en_name'],
      ),
      type:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}type'],
          )!,
      itemLimit:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_limit'],
          )!,
      itemImage: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}item_image'],
      ),
      isExpire:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_expire'],
          )!,
      notifyBefore:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}notify_before'],
          )!,
      hasTax:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}has_tax'],
          )!,
      taxRate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}tax_rate'],
          )!,
      isStopped:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_stopped'],
          )!,
      stopDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}stop_date'],
          )!,
      itemDescription:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}item_description'],
          )!,
      itemCompany: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_company'],
      ),
      hasAlternated:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}has_alternated'],
          )!,
      itemBarcode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}item_barcode'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $ItemTableTable createAlias(String alias) {
    return $ItemTableTable(attachedDatabase, alias);
  }
}

class ItemTableCompanion extends UpdateCompanion<ItemModel> {
  final Value<int> id;
  final Value<int> itemGroupId;
  final Value<int> itemCode;
  final Value<String> name;
  final Value<String?> enName;
  final Value<int> type;
  final Value<int> itemLimit;
  final Value<Uint8List?> itemImage;
  final Value<bool> isExpire;
  final Value<int> notifyBefore;
  final Value<bool> hasTax;
  final Value<double> taxRate;
  final Value<bool> isStopped;
  final Value<String> stopDate;
  final Value<String> itemDescription;
  final Value<String?> itemCompany;
  final Value<bool> hasAlternated;
  final Value<String> itemBarcode;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const ItemTableCompanion({
    this.id = const Value.absent(),
    this.itemGroupId = const Value.absent(),
    this.itemCode = const Value.absent(),
    this.name = const Value.absent(),
    this.enName = const Value.absent(),
    this.type = const Value.absent(),
    this.itemLimit = const Value.absent(),
    this.itemImage = const Value.absent(),
    this.isExpire = const Value.absent(),
    this.notifyBefore = const Value.absent(),
    this.hasTax = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.isStopped = const Value.absent(),
    this.stopDate = const Value.absent(),
    this.itemDescription = const Value.absent(),
    this.itemCompany = const Value.absent(),
    this.hasAlternated = const Value.absent(),
    this.itemBarcode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  ItemTableCompanion.insert({
    this.id = const Value.absent(),
    required int itemGroupId,
    required int itemCode,
    required String name,
    this.enName = const Value.absent(),
    required int type,
    required int itemLimit,
    this.itemImage = const Value.absent(),
    required bool isExpire,
    required int notifyBefore,
    required bool hasTax,
    required double taxRate,
    required bool isStopped,
    required String stopDate,
    required String itemDescription,
    this.itemCompany = const Value.absent(),
    required bool hasAlternated,
    required String itemBarcode,
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : itemGroupId = Value(itemGroupId),
       itemCode = Value(itemCode),
       name = Value(name),
       type = Value(type),
       itemLimit = Value(itemLimit),
       isExpire = Value(isExpire),
       notifyBefore = Value(notifyBefore),
       hasTax = Value(hasTax),
       taxRate = Value(taxRate),
       isStopped = Value(isStopped),
       stopDate = Value(stopDate),
       itemDescription = Value(itemDescription),
       hasAlternated = Value(hasAlternated),
       itemBarcode = Value(itemBarcode),
       createdAt = Value(createdAt);
  static Insertable<ItemModel> custom({
    Expression<int>? id,
    Expression<int>? itemGroupId,
    Expression<int>? itemCode,
    Expression<String>? name,
    Expression<String>? enName,
    Expression<int>? type,
    Expression<int>? itemLimit,
    Expression<Uint8List>? itemImage,
    Expression<bool>? isExpire,
    Expression<int>? notifyBefore,
    Expression<bool>? hasTax,
    Expression<double>? taxRate,
    Expression<bool>? isStopped,
    Expression<String>? stopDate,
    Expression<String>? itemDescription,
    Expression<String>? itemCompany,
    Expression<bool>? hasAlternated,
    Expression<String>? itemBarcode,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemGroupId != null) 'item_group_id': itemGroupId,
      if (itemCode != null) 'item_code': itemCode,
      if (name != null) 'name': name,
      if (enName != null) 'en_name': enName,
      if (type != null) 'type': type,
      if (itemLimit != null) 'item_limit': itemLimit,
      if (itemImage != null) 'item_image': itemImage,
      if (isExpire != null) 'is_expire': isExpire,
      if (notifyBefore != null) 'notify_before': notifyBefore,
      if (hasTax != null) 'has_tax': hasTax,
      if (taxRate != null) 'tax_rate': taxRate,
      if (isStopped != null) 'is_stopped': isStopped,
      if (stopDate != null) 'stop_date': stopDate,
      if (itemDescription != null) 'item_description': itemDescription,
      if (itemCompany != null) 'item_company': itemCompany,
      if (hasAlternated != null) 'has_alternated': hasAlternated,
      if (itemBarcode != null) 'item_barcode': itemBarcode,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  ItemTableCompanion copyWith({
    Value<int>? id,
    Value<int>? itemGroupId,
    Value<int>? itemCode,
    Value<String>? name,
    Value<String?>? enName,
    Value<int>? type,
    Value<int>? itemLimit,
    Value<Uint8List?>? itemImage,
    Value<bool>? isExpire,
    Value<int>? notifyBefore,
    Value<bool>? hasTax,
    Value<double>? taxRate,
    Value<bool>? isStopped,
    Value<String>? stopDate,
    Value<String>? itemDescription,
    Value<String?>? itemCompany,
    Value<bool>? hasAlternated,
    Value<String>? itemBarcode,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return ItemTableCompanion(
      id: id ?? this.id,
      itemGroupId: itemGroupId ?? this.itemGroupId,
      itemCode: itemCode ?? this.itemCode,
      name: name ?? this.name,
      enName: enName ?? this.enName,
      type: type ?? this.type,
      itemLimit: itemLimit ?? this.itemLimit,
      itemImage: itemImage ?? this.itemImage,
      isExpire: isExpire ?? this.isExpire,
      notifyBefore: notifyBefore ?? this.notifyBefore,
      hasTax: hasTax ?? this.hasTax,
      taxRate: taxRate ?? this.taxRate,
      isStopped: isStopped ?? this.isStopped,
      stopDate: stopDate ?? this.stopDate,
      itemDescription: itemDescription ?? this.itemDescription,
      itemCompany: itemCompany ?? this.itemCompany,
      hasAlternated: hasAlternated ?? this.hasAlternated,
      itemBarcode: itemBarcode ?? this.itemBarcode,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemGroupId.present) {
      map['item_group_id'] = Variable<int>(itemGroupId.value);
    }
    if (itemCode.present) {
      map['item_code'] = Variable<int>(itemCode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (enName.present) {
      map['en_name'] = Variable<String>(enName.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (itemLimit.present) {
      map['item_limit'] = Variable<int>(itemLimit.value);
    }
    if (itemImage.present) {
      map['item_image'] = Variable<Uint8List>(itemImage.value);
    }
    if (isExpire.present) {
      map['is_expire'] = Variable<bool>(isExpire.value);
    }
    if (notifyBefore.present) {
      map['notify_before'] = Variable<int>(notifyBefore.value);
    }
    if (hasTax.present) {
      map['has_tax'] = Variable<bool>(hasTax.value);
    }
    if (taxRate.present) {
      map['tax_rate'] = Variable<double>(taxRate.value);
    }
    if (isStopped.present) {
      map['is_stopped'] = Variable<bool>(isStopped.value);
    }
    if (stopDate.present) {
      map['stop_date'] = Variable<String>(stopDate.value);
    }
    if (itemDescription.present) {
      map['item_description'] = Variable<String>(itemDescription.value);
    }
    if (itemCompany.present) {
      map['item_company'] = Variable<String>(itemCompany.value);
    }
    if (hasAlternated.present) {
      map['has_alternated'] = Variable<bool>(hasAlternated.value);
    }
    if (itemBarcode.present) {
      map['item_barcode'] = Variable<String>(itemBarcode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemTableCompanion(')
          ..write('id: $id, ')
          ..write('itemGroupId: $itemGroupId, ')
          ..write('itemCode: $itemCode, ')
          ..write('name: $name, ')
          ..write('enName: $enName, ')
          ..write('type: $type, ')
          ..write('itemLimit: $itemLimit, ')
          ..write('itemImage: $itemImage, ')
          ..write('isExpire: $isExpire, ')
          ..write('notifyBefore: $notifyBefore, ')
          ..write('hasTax: $hasTax, ')
          ..write('taxRate: $taxRate, ')
          ..write('isStopped: $isStopped, ')
          ..write('stopDate: $stopDate, ')
          ..write('itemDescription: $itemDescription, ')
          ..write('itemCompany: $itemCompany, ')
          ..write('hasAlternated: $hasAlternated, ')
          ..write('itemBarcode: $itemBarcode, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $ItemGroupTableTable extends ItemGroupTable
    with TableInfo<$ItemGroupTableTable, ItemGroupModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemGroupTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<int> code = GeneratedColumn<int>(
    'code',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentMeta = const VerificationMeta('parent');
  @override
  late final GeneratedColumn<int> parent = GeneratedColumn<int>(
    'parent',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    type,
    parent,
    note,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_group_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemGroupModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('parent')) {
      context.handle(
        _parentMeta,
        parent.isAcceptableOrUnknown(data['parent']!, _parentMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemGroupModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemGroupModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}code'],
      ),
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}type'],
      ),
      parent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent'],
      ),
      note:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}note'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $ItemGroupTableTable createAlias(String alias) {
    return $ItemGroupTableTable(attachedDatabase, alias);
  }
}

class ItemGroupTableCompanion extends UpdateCompanion<ItemGroupModel> {
  final Value<int> id;
  final Value<int?> code;
  final Value<String> name;
  final Value<int?> type;
  final Value<int?> parent;
  final Value<String> note;
  final Value<bool> status;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const ItemGroupTableCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.parent = const Value.absent(),
    this.note = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  ItemGroupTableCompanion.insert({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    required String name,
    this.type = const Value.absent(),
    this.parent = const Value.absent(),
    required String note,
    required bool status,
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : name = Value(name),
       note = Value(note),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<ItemGroupModel> custom({
    Expression<int>? id,
    Expression<int>? code,
    Expression<String>? name,
    Expression<int>? type,
    Expression<int>? parent,
    Expression<String>? note,
    Expression<bool>? status,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (parent != null) 'parent': parent,
      if (note != null) 'note': note,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  ItemGroupTableCompanion copyWith({
    Value<int>? id,
    Value<int?>? code,
    Value<String>? name,
    Value<int?>? type,
    Value<int?>? parent,
    Value<String>? note,
    Value<bool>? status,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return ItemGroupTableCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      type: type ?? this.type,
      parent: parent ?? this.parent,
      note: note ?? this.note,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<int>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (parent.present) {
      map['parent'] = Variable<int>(parent.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemGroupTableCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('parent: $parent, ')
          ..write('note: $note, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $ModelCategoryTableTable extends ModelCategoryTable
    with TableInfo<$ModelCategoryTableTable, ModelCategoryModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelCategoryTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _mcNameMeta = const VerificationMeta('mcName');
  @override
  late final GeneratedColumn<String> mcName = GeneratedColumn<String>(
    'mc_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mcImageMeta = const VerificationMeta(
    'mcImage',
  );
  @override
  late final GeneratedColumn<Uint8List> mcImage = GeneratedColumn<Uint8List>(
    'mc_image',
    aliasedName,
    true,
    type: DriftSqlType.blob,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  static const VerificationMeta _isFeaturedMeta = const VerificationMeta(
    'isFeatured',
  );
  @override
  late final GeneratedColumn<bool> isFeatured = GeneratedColumn<bool>(
    'is_featured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_featured" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mcName,
    notes,
    status,
    description,
    mcImage,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
    isFeatured,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'model_category_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModelCategoryModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mc_name')) {
      context.handle(
        _mcNameMeta,
        mcName.isAcceptableOrUnknown(data['mc_name']!, _mcNameMeta),
      );
    } else if (isInserting) {
      context.missing(_mcNameMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('mc_image')) {
      context.handle(
        _mcImageMeta,
        mcImage.isAcceptableOrUnknown(data['mc_image']!, _mcImageMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('is_featured')) {
      context.handle(
        _isFeaturedMeta,
        isFeatured.isAcceptableOrUnknown(data['is_featured']!, _isFeaturedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModelCategoryModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModelCategoryModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      mcName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}mc_name'],
          )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}status'],
          )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      mcImage: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}mc_image'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
      isFeatured:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_featured'],
          )!,
    );
  }

  @override
  $ModelCategoryTableTable createAlias(String alias) {
    return $ModelCategoryTableTable(attachedDatabase, alias);
  }
}

class ModelCategoryTableCompanion extends UpdateCompanion<ModelCategoryModel> {
  final Value<int> id;
  final Value<String> mcName;
  final Value<String?> notes;
  final Value<bool> status;
  final Value<String?> description;
  final Value<Uint8List?> mcImage;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  final Value<bool> isFeatured;
  const ModelCategoryTableCompanion({
    this.id = const Value.absent(),
    this.mcName = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.description = const Value.absent(),
    this.mcImage = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isFeatured = const Value.absent(),
  });
  ModelCategoryTableCompanion.insert({
    this.id = const Value.absent(),
    required String mcName,
    this.notes = const Value.absent(),
    required bool status,
    this.description = const Value.absent(),
    this.mcImage = const Value.absent(),
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.isFeatured = const Value.absent(),
  }) : mcName = Value(mcName),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<ModelCategoryModel> custom({
    Expression<int>? id,
    Expression<String>? mcName,
    Expression<String>? notes,
    Expression<bool>? status,
    Expression<String>? description,
    Expression<Uint8List>? mcImage,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
    Expression<bool>? isFeatured,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mcName != null) 'mc_name': mcName,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (description != null) 'description': description,
      if (mcImage != null) 'mc_image': mcImage,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (isFeatured != null) 'is_featured': isFeatured,
    });
  }

  ModelCategoryTableCompanion copyWith({
    Value<int>? id,
    Value<String>? mcName,
    Value<String?>? notes,
    Value<bool>? status,
    Value<String?>? description,
    Value<Uint8List?>? mcImage,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
    Value<bool>? isFeatured,
  }) {
    return ModelCategoryTableCompanion(
      id: id ?? this.id,
      mcName: mcName ?? this.mcName,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      description: description ?? this.description,
      mcImage: mcImage ?? this.mcImage,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mcName.present) {
      map['mc_name'] = Variable<String>(mcName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (mcImage.present) {
      map['mc_image'] = Variable<Uint8List>(mcImage.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (isFeatured.present) {
      map['is_featured'] = Variable<bool>(isFeatured.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelCategoryTableCompanion(')
          ..write('id: $id, ')
          ..write('mcName: $mcName, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('mcImage: $mcImage, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('isFeatured: $isFeatured')
          ..write(')'))
        .toString();
  }
}

class $ModelTableTable extends ModelTable
    with TableInfo<$ModelTableTable, ModelModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _mcIdMeta = const VerificationMeta('mcId');
  @override
  late final GeneratedColumn<int> mcId = GeneratedColumn<int>(
    'mc_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelNameMeta = const VerificationMeta(
    'modelName',
  );
  @override
  late final GeneratedColumn<String> modelName = GeneratedColumn<String>(
    'model_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelProfileMeta = const VerificationMeta(
    'modelProfile',
  );
  @override
  late final GeneratedColumn<Uint8List> modelProfile =
      GeneratedColumn<Uint8List>(
        'model_profile',
        aliasedName,
        true,
        type: DriftSqlType.blob,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _modelOrderingMeta = const VerificationMeta(
    'modelOrdering',
  );
  @override
  late final GeneratedColumn<int> modelOrdering = GeneratedColumn<int>(
    'model_ordering',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  static const VerificationMeta _videoUrlMeta = const VerificationMeta(
    'videoUrl',
  );
  @override
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>(
    'video_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isFeaturedMeta = const VerificationMeta(
    'isFeatured',
  );
  @override
  late final GeneratedColumn<bool> isFeatured = GeneratedColumn<bool>(
    'is_featured',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_featured" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mcId,
    modelName,
    modelProfile,
    modelOrdering,
    notes,
    status,
    description,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
    videoUrl,
    isFeatured,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'model_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModelModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mc_id')) {
      context.handle(
        _mcIdMeta,
        mcId.isAcceptableOrUnknown(data['mc_id']!, _mcIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mcIdMeta);
    }
    if (data.containsKey('model_name')) {
      context.handle(
        _modelNameMeta,
        modelName.isAcceptableOrUnknown(data['model_name']!, _modelNameMeta),
      );
    } else if (isInserting) {
      context.missing(_modelNameMeta);
    }
    if (data.containsKey('model_profile')) {
      context.handle(
        _modelProfileMeta,
        modelProfile.isAcceptableOrUnknown(
          data['model_profile']!,
          _modelProfileMeta,
        ),
      );
    }
    if (data.containsKey('model_ordering')) {
      context.handle(
        _modelOrderingMeta,
        modelOrdering.isAcceptableOrUnknown(
          data['model_ordering']!,
          _modelOrderingMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('video_url')) {
      context.handle(
        _videoUrlMeta,
        videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta),
      );
    }
    if (data.containsKey('is_featured')) {
      context.handle(
        _isFeaturedMeta,
        isFeatured.isAcceptableOrUnknown(data['is_featured']!, _isFeaturedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModelModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModelModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      mcId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}mc_id'],
          )!,
      modelName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}model_name'],
          )!,
      modelProfile: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}model_profile'],
      ),
      modelOrdering: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}model_ordering'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}status'],
          )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
      videoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_url'],
      ),
      isFeatured:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_featured'],
          )!,
    );
  }

  @override
  $ModelTableTable createAlias(String alias) {
    return $ModelTableTable(attachedDatabase, alias);
  }
}

class ModelTableCompanion extends UpdateCompanion<ModelModel> {
  final Value<int> id;
  final Value<int> mcId;
  final Value<String> modelName;
  final Value<Uint8List?> modelProfile;
  final Value<int?> modelOrdering;
  final Value<String?> notes;
  final Value<bool> status;
  final Value<String?> description;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  final Value<String?> videoUrl;
  final Value<bool> isFeatured;
  const ModelTableCompanion({
    this.id = const Value.absent(),
    this.mcId = const Value.absent(),
    this.modelName = const Value.absent(),
    this.modelProfile = const Value.absent(),
    this.modelOrdering = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.isFeatured = const Value.absent(),
  });
  ModelTableCompanion.insert({
    this.id = const Value.absent(),
    required int mcId,
    required String modelName,
    this.modelProfile = const Value.absent(),
    this.modelOrdering = const Value.absent(),
    this.notes = const Value.absent(),
    required bool status,
    this.description = const Value.absent(),
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.isFeatured = const Value.absent(),
  }) : mcId = Value(mcId),
       modelName = Value(modelName),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<ModelModel> custom({
    Expression<int>? id,
    Expression<int>? mcId,
    Expression<String>? modelName,
    Expression<Uint8List>? modelProfile,
    Expression<int>? modelOrdering,
    Expression<String>? notes,
    Expression<bool>? status,
    Expression<String>? description,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
    Expression<String>? videoUrl,
    Expression<bool>? isFeatured,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mcId != null) 'mc_id': mcId,
      if (modelName != null) 'model_name': modelName,
      if (modelProfile != null) 'model_profile': modelProfile,
      if (modelOrdering != null) 'model_ordering': modelOrdering,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (videoUrl != null) 'video_url': videoUrl,
      if (isFeatured != null) 'is_featured': isFeatured,
    });
  }

  ModelTableCompanion copyWith({
    Value<int>? id,
    Value<int>? mcId,
    Value<String>? modelName,
    Value<Uint8List?>? modelProfile,
    Value<int?>? modelOrdering,
    Value<String?>? notes,
    Value<bool>? status,
    Value<String?>? description,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
    Value<String?>? videoUrl,
    Value<bool>? isFeatured,
  }) {
    return ModelTableCompanion(
      id: id ?? this.id,
      mcId: mcId ?? this.mcId,
      modelName: modelName ?? this.modelName,
      modelProfile: modelProfile ?? this.modelProfile,
      modelOrdering: modelOrdering ?? this.modelOrdering,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
      videoUrl: videoUrl ?? this.videoUrl,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (mcId.present) {
      map['mc_id'] = Variable<int>(mcId.value);
    }
    if (modelName.present) {
      map['model_name'] = Variable<String>(modelName.value);
    }
    if (modelProfile.present) {
      map['model_profile'] = Variable<Uint8List>(modelProfile.value);
    }
    if (modelOrdering.present) {
      map['model_ordering'] = Variable<int>(modelOrdering.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (isFeatured.present) {
      map['is_featured'] = Variable<bool>(isFeatured.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelTableCompanion(')
          ..write('id: $id, ')
          ..write('mcId: $mcId, ')
          ..write('modelName: $modelName, ')
          ..write('modelProfile: $modelProfile, ')
          ..write('modelOrdering: $modelOrdering, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('isFeatured: $isFeatured')
          ..write(')'))
        .toString();
  }
}

class $SewingOptionTableTable extends SewingOptionTable
    with TableInfo<$SewingOptionTableTable, SewingOptionModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SewingOptionTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _optionNameMeta = const VerificationMeta(
    'optionName',
  );
  @override
  late final GeneratedColumn<String> optionName = GeneratedColumn<String>(
    'option_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    optionName,
    notes,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sewing_option_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SewingOptionModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('option_name')) {
      context.handle(
        _optionNameMeta,
        optionName.isAcceptableOrUnknown(data['option_name']!, _optionNameMeta),
      );
    } else if (isInserting) {
      context.missing(_optionNameMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SewingOptionModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SewingOptionModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      optionName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}option_name'],
          )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $SewingOptionTableTable createAlias(String alias) {
    return $SewingOptionTableTable(attachedDatabase, alias);
  }
}

class SewingOptionTableCompanion extends UpdateCompanion<SewingOptionModel> {
  final Value<int> id;
  final Value<String> optionName;
  final Value<String?> notes;
  final Value<bool> status;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const SewingOptionTableCompanion({
    this.id = const Value.absent(),
    this.optionName = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  SewingOptionTableCompanion.insert({
    this.id = const Value.absent(),
    required String optionName,
    this.notes = const Value.absent(),
    required bool status,
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : optionName = Value(optionName),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<SewingOptionModel> custom({
    Expression<int>? id,
    Expression<String>? optionName,
    Expression<String>? notes,
    Expression<bool>? status,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (optionName != null) 'option_name': optionName,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  SewingOptionTableCompanion copyWith({
    Value<int>? id,
    Value<String>? optionName,
    Value<String?>? notes,
    Value<bool>? status,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return SewingOptionTableCompanion(
      id: id ?? this.id,
      optionName: optionName ?? this.optionName,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (optionName.present) {
      map['option_name'] = Variable<String>(optionName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SewingOptionTableCompanion(')
          ..write('id: $id, ')
          ..write('optionName: $optionName, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $SizeGuideTableTable extends SizeGuideTable
    with TableInfo<$SizeGuideTableTable, SizeGuideModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SizeGuideTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sizeNameMeta = const VerificationMeta(
    'sizeName',
  );
  @override
  late final GeneratedColumn<String> sizeName = GeneratedColumn<String>(
    'size_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
  );
  static const VerificationMeta _sizeGroupIdMeta = const VerificationMeta(
    'sizeGroupId',
  );
  @override
  late final GeneratedColumn<int> sizeGroupId = GeneratedColumn<int>(
    'size_group_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sizeName,
    notes,
    status,
    sizeGroupId,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'size_guide_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SizeGuideModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('size_name')) {
      context.handle(
        _sizeNameMeta,
        sizeName.isAcceptableOrUnknown(data['size_name']!, _sizeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeNameMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('size_group_id')) {
      context.handle(
        _sizeGroupIdMeta,
        sizeGroupId.isAcceptableOrUnknown(
          data['size_group_id']!,
          _sizeGroupIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SizeGuideModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SizeGuideModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      sizeName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}size_name'],
          )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}status'],
          )!,
      sizeGroupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_group_id'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $SizeGuideTableTable createAlias(String alias) {
    return $SizeGuideTableTable(attachedDatabase, alias);
  }
}

class SizeGuideTableCompanion extends UpdateCompanion<SizeGuideModel> {
  final Value<int> id;
  final Value<String> sizeName;
  final Value<String?> notes;
  final Value<bool> status;
  final Value<int?> sizeGroupId;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const SizeGuideTableCompanion({
    this.id = const Value.absent(),
    this.sizeName = const Value.absent(),
    this.notes = const Value.absent(),
    this.status = const Value.absent(),
    this.sizeGroupId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  SizeGuideTableCompanion.insert({
    this.id = const Value.absent(),
    required String sizeName,
    this.notes = const Value.absent(),
    required bool status,
    this.sizeGroupId = const Value.absent(),
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : sizeName = Value(sizeName),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<SizeGuideModel> custom({
    Expression<int>? id,
    Expression<String>? sizeName,
    Expression<String>? notes,
    Expression<bool>? status,
    Expression<int>? sizeGroupId,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sizeName != null) 'size_name': sizeName,
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (sizeGroupId != null) 'size_group_id': sizeGroupId,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  SizeGuideTableCompanion copyWith({
    Value<int>? id,
    Value<String>? sizeName,
    Value<String?>? notes,
    Value<bool>? status,
    Value<int?>? sizeGroupId,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return SizeGuideTableCompanion(
      id: id ?? this.id,
      sizeName: sizeName ?? this.sizeName,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      sizeGroupId: sizeGroupId ?? this.sizeGroupId,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sizeName.present) {
      map['size_name'] = Variable<String>(sizeName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (sizeGroupId.present) {
      map['size_group_id'] = Variable<int>(sizeGroupId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SizeGuideTableCompanion(')
          ..write('id: $id, ')
          ..write('sizeName: $sizeName, ')
          ..write('notes: $notes, ')
          ..write('status: $status, ')
          ..write('sizeGroupId: $sizeGroupId, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $UnitGuideTableTable extends UnitGuideTable
    with TableInfo<$UnitGuideTableTable, UnitGuideModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnitGuideTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _unitNameMeta = const VerificationMeta(
    'unitName',
  );
  @override
  late final GeneratedColumn<String> unitName = GeneratedColumn<String>(
    'unit_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    unitName,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'unit_guide_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UnitGuideModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('unit_name')) {
      context.handle(
        _unitNameMeta,
        unitName.isAcceptableOrUnknown(data['unit_name']!, _unitNameMeta),
      );
    } else if (isInserting) {
      context.missing(_unitNameMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UnitGuideModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UnitGuideModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      unitName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unit_name'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $UnitGuideTableTable createAlias(String alias) {
    return $UnitGuideTableTable(attachedDatabase, alias);
  }
}

class UnitGuideTableCompanion extends UpdateCompanion<UnitGuideModel> {
  final Value<int> id;
  final Value<String> unitName;
  final Value<bool> status;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const UnitGuideTableCompanion({
    this.id = const Value.absent(),
    this.unitName = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  UnitGuideTableCompanion.insert({
    this.id = const Value.absent(),
    required String unitName,
    required bool status,
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : unitName = Value(unitName),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<UnitGuideModel> custom({
    Expression<int>? id,
    Expression<String>? unitName,
    Expression<bool>? status,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (unitName != null) 'unit_name': unitName,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  UnitGuideTableCompanion copyWith({
    Value<int>? id,
    Value<String>? unitName,
    Value<bool>? status,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return UnitGuideTableCompanion(
      id: id ?? this.id,
      unitName: unitName ?? this.unitName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (unitName.present) {
      map['unit_name'] = Variable<String>(unitName.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnitGuideTableCompanion(')
          ..write('id: $id, ')
          ..write('unitName: $unitName, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $ItemUnitTableTable extends ItemUnitTable
    with TableInfo<$ItemUnitTableTable, ItemUnitModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemUnitTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemUnitIdMeta = const VerificationMeta(
    'itemUnitId',
  );
  @override
  late final GeneratedColumn<int> itemUnitId = GeneratedColumn<int>(
    'item_unit_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitFactorMeta = const VerificationMeta(
    'unitFactor',
  );
  @override
  late final GeneratedColumn<int> unitFactor = GeneratedColumn<int>(
    'unit_factor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wholeSalepriceMeta = const VerificationMeta(
    'wholeSaleprice',
  );
  @override
  late final GeneratedColumn<int> wholeSaleprice = GeneratedColumn<int>(
    'whole_saleprice',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _retailPriceMeta = const VerificationMeta(
    'retailPrice',
  );
  @override
  late final GeneratedColumn<int> retailPrice = GeneratedColumn<int>(
    'retail_price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spacialPriceMeta = const VerificationMeta(
    'spacialPrice',
  );
  @override
  late final GeneratedColumn<int> spacialPrice = GeneratedColumn<int>(
    'spacial_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intialCostMeta = const VerificationMeta(
    'intialCost',
  );
  @override
  late final GeneratedColumn<int> intialCost = GeneratedColumn<int>(
    'intial_cost',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemDiscountMeta = const VerificationMeta(
    'itemDiscount',
  );
  @override
  late final GeneratedColumn<int> itemDiscount = GeneratedColumn<int>(
    'item_discount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitBarcodeMeta = const VerificationMeta(
    'unitBarcode',
  );
  @override
  late final GeneratedColumn<String> unitBarcode = GeneratedColumn<String>(
    'unit_barcode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stopBarcodeMeta = const VerificationMeta(
    'stopBarcode',
  );
  @override
  late final GeneratedColumn<bool> stopBarcode = GeneratedColumn<bool>(
    'stop_barcode',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("stop_barcode" IN (0, 1))',
    ),
  );
  static const VerificationMeta _unitBuyMeta = const VerificationMeta(
    'unitBuy',
  );
  @override
  late final GeneratedColumn<bool> unitBuy = GeneratedColumn<bool>(
    'unit_buy',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("unit_buy" IN (0, 1))',
    ),
  );
  static const VerificationMeta _unitSaleMeta = const VerificationMeta(
    'unitSale',
  );
  @override
  late final GeneratedColumn<bool> unitSale = GeneratedColumn<bool>(
    'unit_sale',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("unit_sale" IN (0, 1))',
    ),
  );
  static const VerificationMeta _unitStopMeta = const VerificationMeta(
    'unitStop',
  );
  @override
  late final GeneratedColumn<bool> unitStop = GeneratedColumn<bool>(
    'unit_stop',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("unit_stop" IN (0, 1))',
    ),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    itemUnitId,
    unitFactor,
    wholeSaleprice,
    retailPrice,
    spacialPrice,
    intialCost,
    itemDiscount,
    unitBarcode,
    stopBarcode,
    unitBuy,
    unitSale,
    unitStop,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_unit_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemUnitModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('item_unit_id')) {
      context.handle(
        _itemUnitIdMeta,
        itemUnitId.isAcceptableOrUnknown(
          data['item_unit_id']!,
          _itemUnitIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemUnitIdMeta);
    }
    if (data.containsKey('unit_factor')) {
      context.handle(
        _unitFactorMeta,
        unitFactor.isAcceptableOrUnknown(data['unit_factor']!, _unitFactorMeta),
      );
    }
    if (data.containsKey('whole_saleprice')) {
      context.handle(
        _wholeSalepriceMeta,
        wholeSaleprice.isAcceptableOrUnknown(
          data['whole_saleprice']!,
          _wholeSalepriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_wholeSalepriceMeta);
    }
    if (data.containsKey('retail_price')) {
      context.handle(
        _retailPriceMeta,
        retailPrice.isAcceptableOrUnknown(
          data['retail_price']!,
          _retailPriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_retailPriceMeta);
    }
    if (data.containsKey('spacial_price')) {
      context.handle(
        _spacialPriceMeta,
        spacialPrice.isAcceptableOrUnknown(
          data['spacial_price']!,
          _spacialPriceMeta,
        ),
      );
    }
    if (data.containsKey('intial_cost')) {
      context.handle(
        _intialCostMeta,
        intialCost.isAcceptableOrUnknown(data['intial_cost']!, _intialCostMeta),
      );
    } else if (isInserting) {
      context.missing(_intialCostMeta);
    }
    if (data.containsKey('item_discount')) {
      context.handle(
        _itemDiscountMeta,
        itemDiscount.isAcceptableOrUnknown(
          data['item_discount']!,
          _itemDiscountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_itemDiscountMeta);
    }
    if (data.containsKey('unit_barcode')) {
      context.handle(
        _unitBarcodeMeta,
        unitBarcode.isAcceptableOrUnknown(
          data['unit_barcode']!,
          _unitBarcodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitBarcodeMeta);
    }
    if (data.containsKey('stop_barcode')) {
      context.handle(
        _stopBarcodeMeta,
        stopBarcode.isAcceptableOrUnknown(
          data['stop_barcode']!,
          _stopBarcodeMeta,
        ),
      );
    }
    if (data.containsKey('unit_buy')) {
      context.handle(
        _unitBuyMeta,
        unitBuy.isAcceptableOrUnknown(data['unit_buy']!, _unitBuyMeta),
      );
    }
    if (data.containsKey('unit_sale')) {
      context.handle(
        _unitSaleMeta,
        unitSale.isAcceptableOrUnknown(data['unit_sale']!, _unitSaleMeta),
      );
    }
    if (data.containsKey('unit_stop')) {
      context.handle(
        _unitStopMeta,
        unitStop.isAcceptableOrUnknown(data['unit_stop']!, _unitStopMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemUnitModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemUnitModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      itemId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_id'],
          )!,
      itemUnitId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_unit_id'],
          )!,
      unitFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_factor'],
      ),
      wholeSaleprice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}whole_saleprice'],
          )!,
      retailPrice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}retail_price'],
          )!,
      spacialPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}spacial_price'],
      ),
      intialCost:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}intial_cost'],
          )!,
      itemDiscount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_discount'],
          )!,
      unitBarcode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}unit_barcode'],
          )!,
      stopBarcode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}stop_barcode'],
      ),
      unitBuy: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}unit_buy'],
      ),
      unitSale: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}unit_sale'],
      ),
      unitStop: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}unit_stop'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $ItemUnitTableTable createAlias(String alias) {
    return $ItemUnitTableTable(attachedDatabase, alias);
  }
}

class ItemUnitTableCompanion extends UpdateCompanion<ItemUnitModel> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<int> itemUnitId;
  final Value<int?> unitFactor;
  final Value<int> wholeSaleprice;
  final Value<int> retailPrice;
  final Value<int?> spacialPrice;
  final Value<int> intialCost;
  final Value<int> itemDiscount;
  final Value<String> unitBarcode;
  final Value<bool?> stopBarcode;
  final Value<bool?> unitBuy;
  final Value<bool?> unitSale;
  final Value<bool?> unitStop;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const ItemUnitTableCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.itemUnitId = const Value.absent(),
    this.unitFactor = const Value.absent(),
    this.wholeSaleprice = const Value.absent(),
    this.retailPrice = const Value.absent(),
    this.spacialPrice = const Value.absent(),
    this.intialCost = const Value.absent(),
    this.itemDiscount = const Value.absent(),
    this.unitBarcode = const Value.absent(),
    this.stopBarcode = const Value.absent(),
    this.unitBuy = const Value.absent(),
    this.unitSale = const Value.absent(),
    this.unitStop = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  ItemUnitTableCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required int itemUnitId,
    this.unitFactor = const Value.absent(),
    required int wholeSaleprice,
    required int retailPrice,
    this.spacialPrice = const Value.absent(),
    required int intialCost,
    required int itemDiscount,
    required String unitBarcode,
    this.stopBarcode = const Value.absent(),
    this.unitBuy = const Value.absent(),
    this.unitSale = const Value.absent(),
    this.unitStop = const Value.absent(),
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : itemId = Value(itemId),
       itemUnitId = Value(itemUnitId),
       wholeSaleprice = Value(wholeSaleprice),
       retailPrice = Value(retailPrice),
       intialCost = Value(intialCost),
       itemDiscount = Value(itemDiscount),
       unitBarcode = Value(unitBarcode),
       createdAt = Value(createdAt);
  static Insertable<ItemUnitModel> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<int>? itemUnitId,
    Expression<int>? unitFactor,
    Expression<int>? wholeSaleprice,
    Expression<int>? retailPrice,
    Expression<int>? spacialPrice,
    Expression<int>? intialCost,
    Expression<int>? itemDiscount,
    Expression<String>? unitBarcode,
    Expression<bool>? stopBarcode,
    Expression<bool>? unitBuy,
    Expression<bool>? unitSale,
    Expression<bool>? unitStop,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (itemUnitId != null) 'item_unit_id': itemUnitId,
      if (unitFactor != null) 'unit_factor': unitFactor,
      if (wholeSaleprice != null) 'whole_saleprice': wholeSaleprice,
      if (retailPrice != null) 'retail_price': retailPrice,
      if (spacialPrice != null) 'spacial_price': spacialPrice,
      if (intialCost != null) 'intial_cost': intialCost,
      if (itemDiscount != null) 'item_discount': itemDiscount,
      if (unitBarcode != null) 'unit_barcode': unitBarcode,
      if (stopBarcode != null) 'stop_barcode': stopBarcode,
      if (unitBuy != null) 'unit_buy': unitBuy,
      if (unitSale != null) 'unit_sale': unitSale,
      if (unitStop != null) 'unit_stop': unitStop,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  ItemUnitTableCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<int>? itemUnitId,
    Value<int?>? unitFactor,
    Value<int>? wholeSaleprice,
    Value<int>? retailPrice,
    Value<int?>? spacialPrice,
    Value<int>? intialCost,
    Value<int>? itemDiscount,
    Value<String>? unitBarcode,
    Value<bool?>? stopBarcode,
    Value<bool?>? unitBuy,
    Value<bool?>? unitSale,
    Value<bool?>? unitStop,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return ItemUnitTableCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      itemUnitId: itemUnitId ?? this.itemUnitId,
      unitFactor: unitFactor ?? this.unitFactor,
      wholeSaleprice: wholeSaleprice ?? this.wholeSaleprice,
      retailPrice: retailPrice ?? this.retailPrice,
      spacialPrice: spacialPrice ?? this.spacialPrice,
      intialCost: intialCost ?? this.intialCost,
      itemDiscount: itemDiscount ?? this.itemDiscount,
      unitBarcode: unitBarcode ?? this.unitBarcode,
      stopBarcode: stopBarcode ?? this.stopBarcode,
      unitBuy: unitBuy ?? this.unitBuy,
      unitSale: unitSale ?? this.unitSale,
      unitStop: unitStop ?? this.unitStop,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (itemUnitId.present) {
      map['item_unit_id'] = Variable<int>(itemUnitId.value);
    }
    if (unitFactor.present) {
      map['unit_factor'] = Variable<int>(unitFactor.value);
    }
    if (wholeSaleprice.present) {
      map['whole_saleprice'] = Variable<int>(wholeSaleprice.value);
    }
    if (retailPrice.present) {
      map['retail_price'] = Variable<int>(retailPrice.value);
    }
    if (spacialPrice.present) {
      map['spacial_price'] = Variable<int>(spacialPrice.value);
    }
    if (intialCost.present) {
      map['intial_cost'] = Variable<int>(intialCost.value);
    }
    if (itemDiscount.present) {
      map['item_discount'] = Variable<int>(itemDiscount.value);
    }
    if (unitBarcode.present) {
      map['unit_barcode'] = Variable<String>(unitBarcode.value);
    }
    if (stopBarcode.present) {
      map['stop_barcode'] = Variable<bool>(stopBarcode.value);
    }
    if (unitBuy.present) {
      map['unit_buy'] = Variable<bool>(unitBuy.value);
    }
    if (unitSale.present) {
      map['unit_sale'] = Variable<bool>(unitSale.value);
    }
    if (unitStop.present) {
      map['unit_stop'] = Variable<bool>(unitStop.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemUnitTableCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('itemUnitId: $itemUnitId, ')
          ..write('unitFactor: $unitFactor, ')
          ..write('wholeSaleprice: $wholeSaleprice, ')
          ..write('retailPrice: $retailPrice, ')
          ..write('spacialPrice: $spacialPrice, ')
          ..write('intialCost: $intialCost, ')
          ..write('itemDiscount: $itemDiscount, ')
          ..write('unitBarcode: $unitBarcode, ')
          ..write('stopBarcode: $stopBarcode, ')
          ..write('unitBuy: $unitBuy, ')
          ..write('unitSale: $unitSale, ')
          ..write('unitStop: $unitStop, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $ItemsTypesTableTable extends ItemsTypesTable
    with TableInfo<$ItemsTypesTableTable, ItemsTypesModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemsTypesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _typyNameMeta = const VerificationMeta(
    'typyName',
  );
  @override
  late final GeneratedColumn<String> typyName = GeneratedColumn<String>(
    'typy_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeCodeMeta = const VerificationMeta(
    'typeCode',
  );
  @override
  late final GeneratedColumn<String> typeCode = GeneratedColumn<String>(
    'type_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeDescriptionMeta = const VerificationMeta(
    'typeDescription',
  );
  @override
  late final GeneratedColumn<String> typeDescription = GeneratedColumn<String>(
    'type_description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<bool> status = GeneratedColumn<bool>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("status" IN (0, 1))',
    ),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    typyName,
    typeCode,
    typeDescription,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'items_types_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemsTypesModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('typy_name')) {
      context.handle(
        _typyNameMeta,
        typyName.isAcceptableOrUnknown(data['typy_name']!, _typyNameMeta),
      );
    } else if (isInserting) {
      context.missing(_typyNameMeta);
    }
    if (data.containsKey('type_code')) {
      context.handle(
        _typeCodeMeta,
        typeCode.isAcceptableOrUnknown(data['type_code']!, _typeCodeMeta),
      );
    }
    if (data.containsKey('type_description')) {
      context.handle(
        _typeDescriptionMeta,
        typeDescription.isAcceptableOrUnknown(
          data['type_description']!,
          _typeDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemsTypesModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemsTypesModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      typyName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}typy_name'],
          )!,
      typeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_code'],
      ),
      typeDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_description'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}status'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $ItemsTypesTableTable createAlias(String alias) {
    return $ItemsTypesTableTable(attachedDatabase, alias);
  }
}

class ItemsTypesTableCompanion extends UpdateCompanion<ItemsTypesModel> {
  final Value<int> id;
  final Value<String> typyName;
  final Value<String?> typeCode;
  final Value<String?> typeDescription;
  final Value<bool?> status;
  final Value<String> createdAt;
  final Value<int?> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const ItemsTypesTableCompanion({
    this.id = const Value.absent(),
    this.typyName = const Value.absent(),
    this.typeCode = const Value.absent(),
    this.typeDescription = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  ItemsTypesTableCompanion.insert({
    this.id = const Value.absent(),
    required String typyName,
    this.typeCode = const Value.absent(),
    this.typeDescription = const Value.absent(),
    this.status = const Value.absent(),
    required String createdAt,
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : typyName = Value(typyName),
       createdAt = Value(createdAt);
  static Insertable<ItemsTypesModel> custom({
    Expression<int>? id,
    Expression<String>? typyName,
    Expression<String>? typeCode,
    Expression<String>? typeDescription,
    Expression<bool>? status,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (typyName != null) 'typy_name': typyName,
      if (typeCode != null) 'type_code': typeCode,
      if (typeDescription != null) 'type_description': typeDescription,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  ItemsTypesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? typyName,
    Value<String?>? typeCode,
    Value<String?>? typeDescription,
    Value<bool?>? status,
    Value<String>? createdAt,
    Value<int?>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return ItemsTypesTableCompanion(
      id: id ?? this.id,
      typyName: typyName ?? this.typyName,
      typeCode: typeCode ?? this.typeCode,
      typeDescription: typeDescription ?? this.typeDescription,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (typyName.present) {
      map['typy_name'] = Variable<String>(typyName.value);
    }
    if (typeCode.present) {
      map['type_code'] = Variable<String>(typeCode.value);
    }
    if (typeDescription.present) {
      map['type_description'] = Variable<String>(typeDescription.value);
    }
    if (status.present) {
      map['status'] = Variable<bool>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemsTypesTableCompanion(')
          ..write('id: $id, ')
          ..write('typyName: $typyName, ')
          ..write('typeCode: $typeCode, ')
          ..write('typeDescription: $typeDescription, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $FabricCategoryTableTable extends FabricCategoryTable
    with TableInfo<$FabricCategoryTableTable, FabricCategoryModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FabricCategoryTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    note,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fabric_category_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FabricCategoryModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FabricCategoryModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FabricCategoryModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}created_by'],
          )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $FabricCategoryTableTable createAlias(String alias) {
    return $FabricCategoryTableTable(attachedDatabase, alias);
  }
}

class FabricCategoryTableCompanion
    extends UpdateCompanion<FabricCategoryModel> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> note;
  final Value<String> createdAt;
  final Value<int> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const FabricCategoryTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  FabricCategoryTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.note = const Value.absent(),
    required String createdAt,
    required int createdBy,
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : name = Value(name),
       createdAt = Value(createdAt),
       createdBy = Value(createdBy);
  static Insertable<FabricCategoryModel> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? note,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  FabricCategoryTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? note,
    Value<String>? createdAt,
    Value<int>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return FabricCategoryTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FabricCategoryTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $FabricsTableTable extends FabricsTable
    with TableInfo<$FabricsTableTable, FabricsModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FabricsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _fabricCodeMeta = const VerificationMeta(
    'fabricCode',
  );
  @override
  late final GeneratedColumn<String> fabricCode = GeneratedColumn<String>(
    'fabric_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fabricNameMeta = const VerificationMeta(
    'fabricName',
  );
  @override
  late final GeneratedColumn<String> fabricName = GeneratedColumn<String>(
    'fabric_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<Uint8List> image = GeneratedColumn<Uint8List>(
    'image',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fabricCategoryIdMeta = const VerificationMeta(
    'fabricCategoryId',
  );
  @override
  late final GeneratedColumn<int> fabricCategoryId = GeneratedColumn<int>(
    'fabric_category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<Color>, String> colors =
      GeneratedColumn<String>(
        'colors',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<Color>>($FabricsTableTable.$convertercolors);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fabricCode,
    fabricName,
    image,
    fabricCategoryId,
    colors,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fabrics_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<FabricsModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fabric_code')) {
      context.handle(
        _fabricCodeMeta,
        fabricCode.isAcceptableOrUnknown(data['fabric_code']!, _fabricCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_fabricCodeMeta);
    }
    if (data.containsKey('fabric_name')) {
      context.handle(
        _fabricNameMeta,
        fabricName.isAcceptableOrUnknown(data['fabric_name']!, _fabricNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fabricNameMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    }
    if (data.containsKey('fabric_category_id')) {
      context.handle(
        _fabricCategoryIdMeta,
        fabricCategoryId.isAcceptableOrUnknown(
          data['fabric_category_id']!,
          _fabricCategoryIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fabricCategoryIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FabricsModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FabricsModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      fabricCode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}fabric_code'],
          )!,
      fabricName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}fabric_name'],
          )!,
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}image'],
      ),
      fabricCategoryId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}fabric_category_id'],
          )!,
      colors: $FabricsTableTable.$convertercolors.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}colors'],
        )!,
      ),
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      createdBy:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}created_by'],
          )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      isDeleted:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_deleted'],
          )!,
    );
  }

  @override
  $FabricsTableTable createAlias(String alias) {
    return $FabricsTableTable(attachedDatabase, alias);
  }

  static TypeConverter<List<Color>, String> $convertercolors =
      const ColorListConverter();
}

class FabricsTableCompanion extends UpdateCompanion<FabricsModel> {
  final Value<int> id;
  final Value<String> fabricCode;
  final Value<String> fabricName;
  final Value<Uint8List?> image;
  final Value<int> fabricCategoryId;
  final Value<List<Color>> colors;
  final Value<String> createdAt;
  final Value<int> createdBy;
  final Value<String?> updatedAt;
  final Value<int?> updatedBy;
  final Value<String?> deletedAt;
  final Value<bool> isDeleted;
  const FabricsTableCompanion({
    this.id = const Value.absent(),
    this.fabricCode = const Value.absent(),
    this.fabricName = const Value.absent(),
    this.image = const Value.absent(),
    this.fabricCategoryId = const Value.absent(),
    this.colors = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  });
  FabricsTableCompanion.insert({
    this.id = const Value.absent(),
    required String fabricCode,
    required String fabricName,
    this.image = const Value.absent(),
    required int fabricCategoryId,
    required List<Color> colors,
    required String createdAt,
    required int createdBy,
    this.updatedAt = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.isDeleted = const Value.absent(),
  }) : fabricCode = Value(fabricCode),
       fabricName = Value(fabricName),
       fabricCategoryId = Value(fabricCategoryId),
       colors = Value(colors),
       createdAt = Value(createdAt),
       createdBy = Value(createdBy);
  static Insertable<FabricsModel> custom({
    Expression<int>? id,
    Expression<String>? fabricCode,
    Expression<String>? fabricName,
    Expression<Uint8List>? image,
    Expression<int>? fabricCategoryId,
    Expression<String>? colors,
    Expression<String>? createdAt,
    Expression<int>? createdBy,
    Expression<String>? updatedAt,
    Expression<int>? updatedBy,
    Expression<String>? deletedAt,
    Expression<bool>? isDeleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fabricCode != null) 'fabric_code': fabricCode,
      if (fabricName != null) 'fabric_name': fabricName,
      if (image != null) 'image': image,
      if (fabricCategoryId != null) 'fabric_category_id': fabricCategoryId,
      if (colors != null) 'colors': colors,
      if (createdAt != null) 'created_at': createdAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (isDeleted != null) 'is_deleted': isDeleted,
    });
  }

  FabricsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? fabricCode,
    Value<String>? fabricName,
    Value<Uint8List?>? image,
    Value<int>? fabricCategoryId,
    Value<List<Color>>? colors,
    Value<String>? createdAt,
    Value<int>? createdBy,
    Value<String?>? updatedAt,
    Value<int?>? updatedBy,
    Value<String?>? deletedAt,
    Value<bool>? isDeleted,
  }) {
    return FabricsTableCompanion(
      id: id ?? this.id,
      fabricCode: fabricCode ?? this.fabricCode,
      fabricName: fabricName ?? this.fabricName,
      image: image ?? this.image,
      fabricCategoryId: fabricCategoryId ?? this.fabricCategoryId,
      colors: colors ?? this.colors,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fabricCode.present) {
      map['fabric_code'] = Variable<String>(fabricCode.value);
    }
    if (fabricName.present) {
      map['fabric_name'] = Variable<String>(fabricName.value);
    }
    if (image.present) {
      map['image'] = Variable<Uint8List>(image.value);
    }
    if (fabricCategoryId.present) {
      map['fabric_category_id'] = Variable<int>(fabricCategoryId.value);
    }
    if (colors.present) {
      map['colors'] = Variable<String>(
        $FabricsTableTable.$convertercolors.toSql(colors.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FabricsTableCompanion(')
          ..write('id: $id, ')
          ..write('fabricCode: $fabricCode, ')
          ..write('fabricName: $fabricName, ')
          ..write('image: $image, ')
          ..write('fabricCategoryId: $fabricCategoryId, ')
          ..write('colors: $colors, ')
          ..write('createdAt: $createdAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }
}

class $ModelDetailTableTable extends ModelDetailTable
    with TableInfo<$ModelDetailTableTable, ModelDetailModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModelDetailTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _billIdMeta = const VerificationMeta('billId');
  @override
  late final GeneratedColumn<int> billId = GeneratedColumn<int>(
    'bill_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelIdMeta = const VerificationMeta(
    'modelId',
  );
  @override
  late final GeneratedColumn<int> modelId = GeneratedColumn<int>(
    'model_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    billId,
    itemId,
    createdAt,
    updatedAt,
    modelId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'model_detail_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModelDetailModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bill_id')) {
      context.handle(
        _billIdMeta,
        billId.isAcceptableOrUnknown(data['bill_id']!, _billIdMeta),
      );
    } else if (isInserting) {
      context.missing(_billIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('model_id')) {
      context.handle(
        _modelIdMeta,
        modelId.isAcceptableOrUnknown(data['model_id']!, _modelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modelIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModelDetailModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModelDetailModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      billId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}bill_id'],
          )!,
      itemId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_id'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      modelId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}model_id'],
          )!,
    );
  }

  @override
  $ModelDetailTableTable createAlias(String alias) {
    return $ModelDetailTableTable(attachedDatabase, alias);
  }
}

class ModelDetailTableCompanion extends UpdateCompanion<ModelDetailModel> {
  final Value<int> id;
  final Value<int> billId;
  final Value<int> itemId;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<int> modelId;
  const ModelDetailTableCompanion({
    this.id = const Value.absent(),
    this.billId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.modelId = const Value.absent(),
  });
  ModelDetailTableCompanion.insert({
    this.id = const Value.absent(),
    required int billId,
    required int itemId,
    required String createdAt,
    this.updatedAt = const Value.absent(),
    required int modelId,
  }) : billId = Value(billId),
       itemId = Value(itemId),
       createdAt = Value(createdAt),
       modelId = Value(modelId);
  static Insertable<ModelDetailModel> custom({
    Expression<int>? id,
    Expression<int>? billId,
    Expression<int>? itemId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<int>? modelId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (billId != null) 'bill_id': billId,
      if (itemId != null) 'item_id': itemId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (modelId != null) 'model_id': modelId,
    });
  }

  ModelDetailTableCompanion copyWith({
    Value<int>? id,
    Value<int>? billId,
    Value<int>? itemId,
    Value<String>? createdAt,
    Value<String?>? updatedAt,
    Value<int>? modelId,
  }) {
    return ModelDetailTableCompanion(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      itemId: itemId ?? this.itemId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      modelId: modelId ?? this.modelId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (billId.present) {
      map['bill_id'] = Variable<int>(billId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (modelId.present) {
      map['model_id'] = Variable<int>(modelId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModelDetailTableCompanion(')
          ..write('id: $id, ')
          ..write('billId: $billId, ')
          ..write('itemId: $itemId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('modelId: $modelId')
          ..write(')'))
        .toString();
  }
}

class $PaymentMethodTableTable extends PaymentMethodTable
    with TableInfo<$PaymentMethodTableTable, PaymentMethodModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentMethodTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _methodNameMeta = const VerificationMeta(
    'methodName',
  );
  @override
  late final GeneratedColumn<String> methodName = GeneratedColumn<String>(
    'method_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, methodName];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_method_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PaymentMethodModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('method_name')) {
      context.handle(
        _methodNameMeta,
        methodName.isAcceptableOrUnknown(data['method_name']!, _methodNameMeta),
      );
    } else if (isInserting) {
      context.missing(_methodNameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentMethodModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentMethodModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      methodName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}method_name'],
          )!,
    );
  }

  @override
  $PaymentMethodTableTable createAlias(String alias) {
    return $PaymentMethodTableTable(attachedDatabase, alias);
  }
}

class PaymentMethodTableCompanion extends UpdateCompanion<PaymentMethodModel> {
  final Value<int> id;
  final Value<String> methodName;
  const PaymentMethodTableCompanion({
    this.id = const Value.absent(),
    this.methodName = const Value.absent(),
  });
  PaymentMethodTableCompanion.insert({
    this.id = const Value.absent(),
    required String methodName,
  }) : methodName = Value(methodName);
  static Insertable<PaymentMethodModel> custom({
    Expression<int>? id,
    Expression<String>? methodName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (methodName != null) 'method_name': methodName,
    });
  }

  PaymentMethodTableCompanion copyWith({
    Value<int>? id,
    Value<String>? methodName,
  }) {
    return PaymentMethodTableCompanion(
      id: id ?? this.id,
      methodName: methodName ?? this.methodName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (methodName.present) {
      map['method_name'] = Variable<String>(methodName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentMethodTableCompanion(')
          ..write('id: $id, ')
          ..write('methodName: $methodName')
          ..write(')'))
        .toString();
  }
}

class $SaleDetailTableTable extends SaleDetailTable
    with TableInfo<$SaleDetailTableTable, SaleDetailModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleDetailTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _billIdMeta = const VerificationMeta('billId');
  @override
  late final GeneratedColumn<int> billId = GeneratedColumn<int>(
    'bill_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowTotalMeta = const VerificationMeta(
    'rowTotal',
  );
  @override
  late final GeneratedColumn<double> rowTotal = GeneratedColumn<double>(
    'row_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    billId,
    qty,
    unitPrice,
    rowTotal,
    status,
    createdAt,
    updatedAt,
    deletedAt,
    createdBy,
    updatedBy,
    itemId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_detail_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleDetailModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bill_id')) {
      context.handle(
        _billIdMeta,
        billId.isAcceptableOrUnknown(data['bill_id']!, _billIdMeta),
      );
    } else if (isInserting) {
      context.missing(_billIdMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('row_total')) {
      context.handle(
        _rowTotalMeta,
        rowTotal.isAcceptableOrUnknown(data['row_total']!, _rowTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_rowTotalMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleDetailModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleDetailModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      billId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}bill_id'],
          )!,
      qty:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}qty'],
          )!,
      unitPrice:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}unit_price'],
          )!,
      rowTotal:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}row_total'],
          )!,
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}status'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      itemId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_id'],
          )!,
    );
  }

  @override
  $SaleDetailTableTable createAlias(String alias) {
    return $SaleDetailTableTable(attachedDatabase, alias);
  }
}

class SaleDetailTableCompanion extends UpdateCompanion<SaleDetailModel> {
  final Value<int> id;
  final Value<int> billId;
  final Value<double> qty;
  final Value<double> unitPrice;
  final Value<double> rowTotal;
  final Value<int> status;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<String?> deletedAt;
  final Value<int?> createdBy;
  final Value<int?> updatedBy;
  final Value<int> itemId;
  const SaleDetailTableCompanion({
    this.id = const Value.absent(),
    this.billId = const Value.absent(),
    this.qty = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.rowTotal = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.itemId = const Value.absent(),
  });
  SaleDetailTableCompanion.insert({
    this.id = const Value.absent(),
    required int billId,
    required double qty,
    required double unitPrice,
    required double rowTotal,
    required int status,
    required String createdAt,
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    required int itemId,
  }) : billId = Value(billId),
       qty = Value(qty),
       unitPrice = Value(unitPrice),
       rowTotal = Value(rowTotal),
       status = Value(status),
       createdAt = Value(createdAt),
       itemId = Value(itemId);
  static Insertable<SaleDetailModel> custom({
    Expression<int>? id,
    Expression<int>? billId,
    Expression<double>? qty,
    Expression<double>? unitPrice,
    Expression<double>? rowTotal,
    Expression<int>? status,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? createdBy,
    Expression<int>? updatedBy,
    Expression<int>? itemId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (billId != null) 'bill_id': billId,
      if (qty != null) 'qty': qty,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (rowTotal != null) 'row_total': rowTotal,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (itemId != null) 'item_id': itemId,
    });
  }

  SaleDetailTableCompanion copyWith({
    Value<int>? id,
    Value<int>? billId,
    Value<double>? qty,
    Value<double>? unitPrice,
    Value<double>? rowTotal,
    Value<int>? status,
    Value<String>? createdAt,
    Value<String?>? updatedAt,
    Value<String?>? deletedAt,
    Value<int?>? createdBy,
    Value<int?>? updatedBy,
    Value<int>? itemId,
  }) {
    return SaleDetailTableCompanion(
      id: id ?? this.id,
      billId: billId ?? this.billId,
      qty: qty ?? this.qty,
      unitPrice: unitPrice ?? this.unitPrice,
      rowTotal: rowTotal ?? this.rowTotal,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      itemId: itemId ?? this.itemId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (billId.present) {
      map['bill_id'] = Variable<int>(billId.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (rowTotal.present) {
      map['row_total'] = Variable<double>(rowTotal.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleDetailTableCompanion(')
          ..write('id: $id, ')
          ..write('billId: $billId, ')
          ..write('qty: $qty, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('rowTotal: $rowTotal, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('itemId: $itemId')
          ..write(')'))
        .toString();
  }
}

class $SalesBillTableTable extends SalesBillTable
    with TableInfo<$SalesBillTableTable, SalesBillModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesBillTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<int> customerId = GeneratedColumn<int>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invoiceDateMeta = const VerificationMeta(
    'invoiceDate',
  );
  @override
  late final GeneratedColumn<String> invoiceDate = GeneratedColumn<String>(
    'invoice_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subTotalMeta = const VerificationMeta(
    'subTotal',
  );
  @override
  late final GeneratedColumn<double> subTotal = GeneratedColumn<double>(
    'sub_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalTaxMeta = const VerificationMeta(
    'totalTax',
  );
  @override
  late final GeneratedColumn<double> totalTax = GeneratedColumn<double>(
    'total_tax',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentMethodIdMeta = const VerificationMeta(
    'paymentMethodId',
  );
  @override
  late final GeneratedColumn<int> paymentMethodId = GeneratedColumn<int>(
    'payment_method_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalDiscountMeta = const VerificationMeta(
    'totalDiscount',
  );
  @override
  late final GeneratedColumn<double> totalDiscount = GeneratedColumn<double>(
    'total_discount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grandTotalMeta = const VerificationMeta(
    'grandTotal',
  );
  @override
  late final GeneratedColumn<double> grandTotal = GeneratedColumn<double>(
    'grand_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerId,
    invoiceDate,
    subTotal,
    totalTax,
    paymentMethodId,
    totalDiscount,
    grandTotal,
    notes,
    createdAt,
    updatedAt,
    deletedAt,
    createdBy,
    updatedBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales_bill_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalesBillModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('invoice_date')) {
      context.handle(
        _invoiceDateMeta,
        invoiceDate.isAcceptableOrUnknown(
          data['invoice_date']!,
          _invoiceDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_invoiceDateMeta);
    }
    if (data.containsKey('sub_total')) {
      context.handle(
        _subTotalMeta,
        subTotal.isAcceptableOrUnknown(data['sub_total']!, _subTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subTotalMeta);
    }
    if (data.containsKey('total_tax')) {
      context.handle(
        _totalTaxMeta,
        totalTax.isAcceptableOrUnknown(data['total_tax']!, _totalTaxMeta),
      );
    } else if (isInserting) {
      context.missing(_totalTaxMeta);
    }
    if (data.containsKey('payment_method_id')) {
      context.handle(
        _paymentMethodIdMeta,
        paymentMethodId.isAcceptableOrUnknown(
          data['payment_method_id']!,
          _paymentMethodIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentMethodIdMeta);
    }
    if (data.containsKey('total_discount')) {
      context.handle(
        _totalDiscountMeta,
        totalDiscount.isAcceptableOrUnknown(
          data['total_discount']!,
          _totalDiscountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalDiscountMeta);
    }
    if (data.containsKey('grand_total')) {
      context.handle(
        _grandTotalMeta,
        grandTotal.isAcceptableOrUnknown(data['grand_total']!, _grandTotalMeta),
      );
    } else if (isInserting) {
      context.missing(_grandTotalMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalesBillModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalesBillModel(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      customerId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}customer_id'],
          )!,
      invoiceDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}invoice_date'],
          )!,
      subTotal:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}sub_total'],
          )!,
      totalTax:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}total_tax'],
          )!,
      paymentMethodId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}payment_method_id'],
          )!,
      totalDiscount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}total_discount'],
          )!,
      grandTotal:
          attachedDatabase.typeMapping.read(
            DriftSqlType.double,
            data['${effectivePrefix}grand_total'],
          )!,
      notes:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}notes'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
    );
  }

  @override
  $SalesBillTableTable createAlias(String alias) {
    return $SalesBillTableTable(attachedDatabase, alias);
  }
}

class SalesBillTableCompanion extends UpdateCompanion<SalesBillModel> {
  final Value<int> id;
  final Value<int> customerId;
  final Value<String> invoiceDate;
  final Value<double> subTotal;
  final Value<double> totalTax;
  final Value<int> paymentMethodId;
  final Value<double> totalDiscount;
  final Value<double> grandTotal;
  final Value<String> notes;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<String?> deletedAt;
  final Value<int?> createdBy;
  final Value<int?> updatedBy;
  const SalesBillTableCompanion({
    this.id = const Value.absent(),
    this.customerId = const Value.absent(),
    this.invoiceDate = const Value.absent(),
    this.subTotal = const Value.absent(),
    this.totalTax = const Value.absent(),
    this.paymentMethodId = const Value.absent(),
    this.totalDiscount = const Value.absent(),
    this.grandTotal = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
  });
  SalesBillTableCompanion.insert({
    this.id = const Value.absent(),
    required int customerId,
    required String invoiceDate,
    required double subTotal,
    required double totalTax,
    required int paymentMethodId,
    required double totalDiscount,
    required double grandTotal,
    required String notes,
    required String createdAt,
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
  }) : customerId = Value(customerId),
       invoiceDate = Value(invoiceDate),
       subTotal = Value(subTotal),
       totalTax = Value(totalTax),
       paymentMethodId = Value(paymentMethodId),
       totalDiscount = Value(totalDiscount),
       grandTotal = Value(grandTotal),
       notes = Value(notes),
       createdAt = Value(createdAt);
  static Insertable<SalesBillModel> custom({
    Expression<int>? id,
    Expression<int>? customerId,
    Expression<String>? invoiceDate,
    Expression<double>? subTotal,
    Expression<double>? totalTax,
    Expression<int>? paymentMethodId,
    Expression<double>? totalDiscount,
    Expression<double>? grandTotal,
    Expression<String>? notes,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
    Expression<int>? createdBy,
    Expression<int>? updatedBy,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerId != null) 'customer_id': customerId,
      if (invoiceDate != null) 'invoice_date': invoiceDate,
      if (subTotal != null) 'sub_total': subTotal,
      if (totalTax != null) 'total_tax': totalTax,
      if (paymentMethodId != null) 'payment_method_id': paymentMethodId,
      if (totalDiscount != null) 'total_discount': totalDiscount,
      if (grandTotal != null) 'grand_total': grandTotal,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
    });
  }

  SalesBillTableCompanion copyWith({
    Value<int>? id,
    Value<int>? customerId,
    Value<String>? invoiceDate,
    Value<double>? subTotal,
    Value<double>? totalTax,
    Value<int>? paymentMethodId,
    Value<double>? totalDiscount,
    Value<double>? grandTotal,
    Value<String>? notes,
    Value<String>? createdAt,
    Value<String?>? updatedAt,
    Value<String?>? deletedAt,
    Value<int?>? createdBy,
    Value<int?>? updatedBy,
  }) {
    return SalesBillTableCompanion(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      subTotal: subTotal ?? this.subTotal,
      totalTax: totalTax ?? this.totalTax,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      grandTotal: grandTotal ?? this.grandTotal,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<int>(customerId.value);
    }
    if (invoiceDate.present) {
      map['invoice_date'] = Variable<String>(invoiceDate.value);
    }
    if (subTotal.present) {
      map['sub_total'] = Variable<double>(subTotal.value);
    }
    if (totalTax.present) {
      map['total_tax'] = Variable<double>(totalTax.value);
    }
    if (paymentMethodId.present) {
      map['payment_method_id'] = Variable<int>(paymentMethodId.value);
    }
    if (totalDiscount.present) {
      map['total_discount'] = Variable<double>(totalDiscount.value);
    }
    if (grandTotal.present) {
      map['grand_total'] = Variable<double>(grandTotal.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesBillTableCompanion(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('invoiceDate: $invoiceDate, ')
          ..write('subTotal: $subTotal, ')
          ..write('totalTax: $totalTax, ')
          ..write('paymentMethodId: $paymentMethodId, ')
          ..write('totalDiscount: $totalDiscount, ')
          ..write('grandTotal: $grandTotal, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy')
          ..write(')'))
        .toString();
  }
}

class $SizeDetailTableTable extends SizeDetailTable
    with TableInfo<$SizeDetailTableTable, SizeDetailModel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SizeDetailTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _billIdMeta = const VerificationMeta('billId');
  @override
  late final GeneratedColumn<int> billId = GeneratedColumn<int>(
    'bill_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedByMeta = const VerificationMeta(
    'updatedBy',
  );
  @override
  late final GeneratedColumn<int> updatedBy = GeneratedColumn<int>(
    'updated_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeDetailsIdMeta = const VerificationMeta(
    'sizeDetailsId',
  );
  @override
  late final GeneratedColumn<int> sizeDetailsId = GeneratedColumn<int>(
    'size_details_id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sizeIdMeta = const VerificationMeta('sizeId');
  @override
  late final GeneratedColumn<int> sizeId = GeneratedColumn<int>(
    'size_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    billId,
    createdBy,
    updatedBy,
    itemId,
    sizeDetailsId,
    sizeId,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'size_detail_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SizeDetailModel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('bill_id')) {
      context.handle(
        _billIdMeta,
        billId.isAcceptableOrUnknown(data['bill_id']!, _billIdMeta),
      );
    } else if (isInserting) {
      context.missing(_billIdMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_by')) {
      context.handle(
        _updatedByMeta,
        updatedBy.isAcceptableOrUnknown(data['updated_by']!, _updatedByMeta),
      );
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('size_details_id')) {
      context.handle(
        _sizeDetailsIdMeta,
        sizeDetailsId.isAcceptableOrUnknown(
          data['size_details_id']!,
          _sizeDetailsIdMeta,
        ),
      );
    }
    if (data.containsKey('size_id')) {
      context.handle(
        _sizeIdMeta,
        sizeId.isAcceptableOrUnknown(data['size_id']!, _sizeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sizeDetailsId};
  @override
  SizeDetailModel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SizeDetailModel(
      billId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}bill_id'],
          )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      ),
      updatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_by'],
      ),
      itemId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}item_id'],
          )!,
      sizeDetailsId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}size_details_id'],
          )!,
      sizeId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}size_id'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $SizeDetailTableTable createAlias(String alias) {
    return $SizeDetailTableTable(attachedDatabase, alias);
  }
}

class SizeDetailTableCompanion extends UpdateCompanion<SizeDetailModel> {
  final Value<int> billId;
  final Value<int?> createdBy;
  final Value<int?> updatedBy;
  final Value<int> itemId;
  final Value<int> sizeDetailsId;
  final Value<int> sizeId;
  final Value<String> createdAt;
  final Value<String?> updatedAt;
  final Value<String?> deletedAt;
  const SizeDetailTableCompanion({
    this.billId = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    this.itemId = const Value.absent(),
    this.sizeDetailsId = const Value.absent(),
    this.sizeId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
  });
  SizeDetailTableCompanion.insert({
    required int billId,
    this.createdBy = const Value.absent(),
    this.updatedBy = const Value.absent(),
    required int itemId,
    this.sizeDetailsId = const Value.absent(),
    required int sizeId,
    required String createdAt,
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
  }) : billId = Value(billId),
       itemId = Value(itemId),
       sizeId = Value(sizeId),
       createdAt = Value(createdAt);
  static Insertable<SizeDetailModel> custom({
    Expression<int>? billId,
    Expression<int>? createdBy,
    Expression<int>? updatedBy,
    Expression<int>? itemId,
    Expression<int>? sizeDetailsId,
    Expression<int>? sizeId,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
    Expression<String>? deletedAt,
  }) {
    return RawValuesInsertable({
      if (billId != null) 'bill_id': billId,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
      if (itemId != null) 'item_id': itemId,
      if (sizeDetailsId != null) 'size_details_id': sizeDetailsId,
      if (sizeId != null) 'size_id': sizeId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
    });
  }

  SizeDetailTableCompanion copyWith({
    Value<int>? billId,
    Value<int?>? createdBy,
    Value<int?>? updatedBy,
    Value<int>? itemId,
    Value<int>? sizeDetailsId,
    Value<int>? sizeId,
    Value<String>? createdAt,
    Value<String?>? updatedAt,
    Value<String?>? deletedAt,
  }) {
    return SizeDetailTableCompanion(
      billId: billId ?? this.billId,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      itemId: itemId ?? this.itemId,
      sizeDetailsId: sizeDetailsId ?? this.sizeDetailsId,
      sizeId: sizeId ?? this.sizeId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (billId.present) {
      map['bill_id'] = Variable<int>(billId.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    if (updatedBy.present) {
      map['updated_by'] = Variable<int>(updatedBy.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (sizeDetailsId.present) {
      map['size_details_id'] = Variable<int>(sizeDetailsId.value);
    }
    if (sizeId.present) {
      map['size_id'] = Variable<int>(sizeId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SizeDetailTableCompanion(')
          ..write('billId: $billId, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedBy: $updatedBy, ')
          ..write('itemId: $itemId, ')
          ..write('sizeDetailsId: $sizeDetailsId, ')
          ..write('sizeId: $sizeId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClothingTypeTableTable clothingTypeTable =
      $ClothingTypeTableTable(this);
  late final $ItemTableTable itemTable = $ItemTableTable(this);
  late final $ItemGroupTableTable itemGroupTable = $ItemGroupTableTable(this);
  late final $ModelCategoryTableTable modelCategoryTable =
      $ModelCategoryTableTable(this);
  late final $ModelTableTable modelTable = $ModelTableTable(this);
  late final $SewingOptionTableTable sewingOptionTable =
      $SewingOptionTableTable(this);
  late final $SizeGuideTableTable sizeGuideTable = $SizeGuideTableTable(this);
  late final $UnitGuideTableTable unitGuideTable = $UnitGuideTableTable(this);
  late final $ItemUnitTableTable itemUnitTable = $ItemUnitTableTable(this);
  late final $ItemsTypesTableTable itemsTypesTable = $ItemsTypesTableTable(
    this,
  );
  late final $FabricCategoryTableTable fabricCategoryTable =
      $FabricCategoryTableTable(this);
  late final $FabricsTableTable fabricsTable = $FabricsTableTable(this);
  late final $ModelDetailTableTable modelDetailTable = $ModelDetailTableTable(
    this,
  );
  late final $PaymentMethodTableTable paymentMethodTable =
      $PaymentMethodTableTable(this);
  late final $SaleDetailTableTable saleDetailTable = $SaleDetailTableTable(
    this,
  );
  late final $SalesBillTableTable salesBillTable = $SalesBillTableTable(this);
  late final $SizeDetailTableTable sizeDetailTable = $SizeDetailTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    clothingTypeTable,
    itemTable,
    itemGroupTable,
    modelCategoryTable,
    modelTable,
    sewingOptionTable,
    sizeGuideTable,
    unitGuideTable,
    itemUnitTable,
    itemsTypesTable,
    fabricCategoryTable,
    fabricsTable,
    modelDetailTable,
    paymentMethodTable,
    saleDetailTable,
    salesBillTable,
    sizeDetailTable,
  ];
}

typedef $$ClothingTypeTableTableCreateCompanionBuilder =
    ClothingTypeTableCompanion Function({
      Value<int> id,
      required String typeName,
      Value<String?> notes,
      required bool status,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$ClothingTypeTableTableUpdateCompanionBuilder =
    ClothingTypeTableCompanion Function({
      Value<int> id,
      Value<String> typeName,
      Value<String?> notes,
      Value<bool> status,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$ClothingTypeTableTableFilterComposer
    extends Composer<_$AppDatabase, $ClothingTypeTableTable> {
  $$ClothingTypeTableTableFilterComposer({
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

  ColumnFilters<String> get typeName => $composableBuilder(
    column: $table.typeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClothingTypeTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ClothingTypeTableTable> {
  $$ClothingTypeTableTableOrderingComposer({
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

  ColumnOrderings<String> get typeName => $composableBuilder(
    column: $table.typeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClothingTypeTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClothingTypeTableTable> {
  $$ClothingTypeTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get typeName =>
      $composableBuilder(column: $table.typeName, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$ClothingTypeTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClothingTypeTableTable,
          ClothingTypeModel,
          $$ClothingTypeTableTableFilterComposer,
          $$ClothingTypeTableTableOrderingComposer,
          $$ClothingTypeTableTableAnnotationComposer,
          $$ClothingTypeTableTableCreateCompanionBuilder,
          $$ClothingTypeTableTableUpdateCompanionBuilder,
          (
            ClothingTypeModel,
            BaseReferences<
              _$AppDatabase,
              $ClothingTypeTableTable,
              ClothingTypeModel
            >,
          ),
          ClothingTypeModel,
          PrefetchHooks Function()
        > {
  $$ClothingTypeTableTableTableManager(
    _$AppDatabase db,
    $ClothingTypeTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ClothingTypeTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$ClothingTypeTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ClothingTypeTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> typeName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ClothingTypeTableCompanion(
                id: id,
                typeName: typeName,
                notes: notes,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String typeName,
                Value<String?> notes = const Value.absent(),
                required bool status,
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ClothingTypeTableCompanion.insert(
                id: id,
                typeName: typeName,
                notes: notes,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClothingTypeTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClothingTypeTableTable,
      ClothingTypeModel,
      $$ClothingTypeTableTableFilterComposer,
      $$ClothingTypeTableTableOrderingComposer,
      $$ClothingTypeTableTableAnnotationComposer,
      $$ClothingTypeTableTableCreateCompanionBuilder,
      $$ClothingTypeTableTableUpdateCompanionBuilder,
      (
        ClothingTypeModel,
        BaseReferences<
          _$AppDatabase,
          $ClothingTypeTableTable,
          ClothingTypeModel
        >,
      ),
      ClothingTypeModel,
      PrefetchHooks Function()
    >;
typedef $$ItemTableTableCreateCompanionBuilder =
    ItemTableCompanion Function({
      Value<int> id,
      required int itemGroupId,
      required int itemCode,
      required String name,
      Value<String?> enName,
      required int type,
      required int itemLimit,
      Value<Uint8List?> itemImage,
      required bool isExpire,
      required int notifyBefore,
      required bool hasTax,
      required double taxRate,
      required bool isStopped,
      required String stopDate,
      required String itemDescription,
      Value<String?> itemCompany,
      required bool hasAlternated,
      required String itemBarcode,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$ItemTableTableUpdateCompanionBuilder =
    ItemTableCompanion Function({
      Value<int> id,
      Value<int> itemGroupId,
      Value<int> itemCode,
      Value<String> name,
      Value<String?> enName,
      Value<int> type,
      Value<int> itemLimit,
      Value<Uint8List?> itemImage,
      Value<bool> isExpire,
      Value<int> notifyBefore,
      Value<bool> hasTax,
      Value<double> taxRate,
      Value<bool> isStopped,
      Value<String> stopDate,
      Value<String> itemDescription,
      Value<String?> itemCompany,
      Value<bool> hasAlternated,
      Value<String> itemBarcode,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$ItemTableTableFilterComposer
    extends Composer<_$AppDatabase, $ItemTableTable> {
  $$ItemTableTableFilterComposer({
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

  ColumnFilters<int> get itemGroupId => $composableBuilder(
    column: $table.itemGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get enName => $composableBuilder(
    column: $table.enName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemLimit => $composableBuilder(
    column: $table.itemLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get itemImage => $composableBuilder(
    column: $table.itemImage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isExpire => $composableBuilder(
    column: $table.isExpire,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notifyBefore => $composableBuilder(
    column: $table.notifyBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasTax => $composableBuilder(
    column: $table.hasTax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taxRate => $composableBuilder(
    column: $table.taxRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isStopped => $composableBuilder(
    column: $table.isStopped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stopDate => $composableBuilder(
    column: $table.stopDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemDescription => $composableBuilder(
    column: $table.itemDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemCompany => $composableBuilder(
    column: $table.itemCompany,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasAlternated => $composableBuilder(
    column: $table.hasAlternated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemBarcode => $composableBuilder(
    column: $table.itemBarcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemTableTable> {
  $$ItemTableTableOrderingComposer({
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

  ColumnOrderings<int> get itemGroupId => $composableBuilder(
    column: $table.itemGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemCode => $composableBuilder(
    column: $table.itemCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get enName => $composableBuilder(
    column: $table.enName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemLimit => $composableBuilder(
    column: $table.itemLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get itemImage => $composableBuilder(
    column: $table.itemImage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isExpire => $composableBuilder(
    column: $table.isExpire,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notifyBefore => $composableBuilder(
    column: $table.notifyBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasTax => $composableBuilder(
    column: $table.hasTax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taxRate => $composableBuilder(
    column: $table.taxRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isStopped => $composableBuilder(
    column: $table.isStopped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stopDate => $composableBuilder(
    column: $table.stopDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemDescription => $composableBuilder(
    column: $table.itemDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemCompany => $composableBuilder(
    column: $table.itemCompany,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasAlternated => $composableBuilder(
    column: $table.hasAlternated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemBarcode => $composableBuilder(
    column: $table.itemBarcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemTableTable> {
  $$ItemTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get itemGroupId => $composableBuilder(
    column: $table.itemGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get itemCode =>
      $composableBuilder(column: $table.itemCode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get enName =>
      $composableBuilder(column: $table.enName, builder: (column) => column);

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get itemLimit =>
      $composableBuilder(column: $table.itemLimit, builder: (column) => column);

  GeneratedColumn<Uint8List> get itemImage =>
      $composableBuilder(column: $table.itemImage, builder: (column) => column);

  GeneratedColumn<bool> get isExpire =>
      $composableBuilder(column: $table.isExpire, builder: (column) => column);

  GeneratedColumn<int> get notifyBefore => $composableBuilder(
    column: $table.notifyBefore,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasTax =>
      $composableBuilder(column: $table.hasTax, builder: (column) => column);

  GeneratedColumn<double> get taxRate =>
      $composableBuilder(column: $table.taxRate, builder: (column) => column);

  GeneratedColumn<bool> get isStopped =>
      $composableBuilder(column: $table.isStopped, builder: (column) => column);

  GeneratedColumn<String> get stopDate =>
      $composableBuilder(column: $table.stopDate, builder: (column) => column);

  GeneratedColumn<String> get itemDescription => $composableBuilder(
    column: $table.itemDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemCompany => $composableBuilder(
    column: $table.itemCompany,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasAlternated => $composableBuilder(
    column: $table.hasAlternated,
    builder: (column) => column,
  );

  GeneratedColumn<String> get itemBarcode => $composableBuilder(
    column: $table.itemBarcode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$ItemTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemTableTable,
          ItemModel,
          $$ItemTableTableFilterComposer,
          $$ItemTableTableOrderingComposer,
          $$ItemTableTableAnnotationComposer,
          $$ItemTableTableCreateCompanionBuilder,
          $$ItemTableTableUpdateCompanionBuilder,
          (
            ItemModel,
            BaseReferences<_$AppDatabase, $ItemTableTable, ItemModel>,
          ),
          ItemModel,
          PrefetchHooks Function()
        > {
  $$ItemTableTableTableManager(_$AppDatabase db, $ItemTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ItemTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ItemTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ItemTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemGroupId = const Value.absent(),
                Value<int> itemCode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> enName = const Value.absent(),
                Value<int> type = const Value.absent(),
                Value<int> itemLimit = const Value.absent(),
                Value<Uint8List?> itemImage = const Value.absent(),
                Value<bool> isExpire = const Value.absent(),
                Value<int> notifyBefore = const Value.absent(),
                Value<bool> hasTax = const Value.absent(),
                Value<double> taxRate = const Value.absent(),
                Value<bool> isStopped = const Value.absent(),
                Value<String> stopDate = const Value.absent(),
                Value<String> itemDescription = const Value.absent(),
                Value<String?> itemCompany = const Value.absent(),
                Value<bool> hasAlternated = const Value.absent(),
                Value<String> itemBarcode = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemTableCompanion(
                id: id,
                itemGroupId: itemGroupId,
                itemCode: itemCode,
                name: name,
                enName: enName,
                type: type,
                itemLimit: itemLimit,
                itemImage: itemImage,
                isExpire: isExpire,
                notifyBefore: notifyBefore,
                hasTax: hasTax,
                taxRate: taxRate,
                isStopped: isStopped,
                stopDate: stopDate,
                itemDescription: itemDescription,
                itemCompany: itemCompany,
                hasAlternated: hasAlternated,
                itemBarcode: itemBarcode,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemGroupId,
                required int itemCode,
                required String name,
                Value<String?> enName = const Value.absent(),
                required int type,
                required int itemLimit,
                Value<Uint8List?> itemImage = const Value.absent(),
                required bool isExpire,
                required int notifyBefore,
                required bool hasTax,
                required double taxRate,
                required bool isStopped,
                required String stopDate,
                required String itemDescription,
                Value<String?> itemCompany = const Value.absent(),
                required bool hasAlternated,
                required String itemBarcode,
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemTableCompanion.insert(
                id: id,
                itemGroupId: itemGroupId,
                itemCode: itemCode,
                name: name,
                enName: enName,
                type: type,
                itemLimit: itemLimit,
                itemImage: itemImage,
                isExpire: isExpire,
                notifyBefore: notifyBefore,
                hasTax: hasTax,
                taxRate: taxRate,
                isStopped: isStopped,
                stopDate: stopDate,
                itemDescription: itemDescription,
                itemCompany: itemCompany,
                hasAlternated: hasAlternated,
                itemBarcode: itemBarcode,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemTableTable,
      ItemModel,
      $$ItemTableTableFilterComposer,
      $$ItemTableTableOrderingComposer,
      $$ItemTableTableAnnotationComposer,
      $$ItemTableTableCreateCompanionBuilder,
      $$ItemTableTableUpdateCompanionBuilder,
      (ItemModel, BaseReferences<_$AppDatabase, $ItemTableTable, ItemModel>),
      ItemModel,
      PrefetchHooks Function()
    >;
typedef $$ItemGroupTableTableCreateCompanionBuilder =
    ItemGroupTableCompanion Function({
      Value<int> id,
      Value<int?> code,
      required String name,
      Value<int?> type,
      Value<int?> parent,
      required String note,
      required bool status,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$ItemGroupTableTableUpdateCompanionBuilder =
    ItemGroupTableCompanion Function({
      Value<int> id,
      Value<int?> code,
      Value<String> name,
      Value<int?> type,
      Value<int?> parent,
      Value<String> note,
      Value<bool> status,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$ItemGroupTableTableFilterComposer
    extends Composer<_$AppDatabase, $ItemGroupTableTable> {
  $$ItemGroupTableTableFilterComposer({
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

  ColumnFilters<int> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get parent => $composableBuilder(
    column: $table.parent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemGroupTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemGroupTableTable> {
  $$ItemGroupTableTableOrderingComposer({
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

  ColumnOrderings<int> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get parent => $composableBuilder(
    column: $table.parent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemGroupTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemGroupTableTable> {
  $$ItemGroupTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get parent =>
      $composableBuilder(column: $table.parent, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$ItemGroupTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemGroupTableTable,
          ItemGroupModel,
          $$ItemGroupTableTableFilterComposer,
          $$ItemGroupTableTableOrderingComposer,
          $$ItemGroupTableTableAnnotationComposer,
          $$ItemGroupTableTableCreateCompanionBuilder,
          $$ItemGroupTableTableUpdateCompanionBuilder,
          (
            ItemGroupModel,
            BaseReferences<_$AppDatabase, $ItemGroupTableTable, ItemGroupModel>,
          ),
          ItemGroupModel,
          PrefetchHooks Function()
        > {
  $$ItemGroupTableTableTableManager(
    _$AppDatabase db,
    $ItemGroupTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ItemGroupTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ItemGroupTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ItemGroupTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> type = const Value.absent(),
                Value<int?> parent = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<bool> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemGroupTableCompanion(
                id: id,
                code: code,
                name: name,
                type: type,
                parent: parent,
                note: note,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> code = const Value.absent(),
                required String name,
                Value<int?> type = const Value.absent(),
                Value<int?> parent = const Value.absent(),
                required String note,
                required bool status,
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemGroupTableCompanion.insert(
                id: id,
                code: code,
                name: name,
                type: type,
                parent: parent,
                note: note,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemGroupTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemGroupTableTable,
      ItemGroupModel,
      $$ItemGroupTableTableFilterComposer,
      $$ItemGroupTableTableOrderingComposer,
      $$ItemGroupTableTableAnnotationComposer,
      $$ItemGroupTableTableCreateCompanionBuilder,
      $$ItemGroupTableTableUpdateCompanionBuilder,
      (
        ItemGroupModel,
        BaseReferences<_$AppDatabase, $ItemGroupTableTable, ItemGroupModel>,
      ),
      ItemGroupModel,
      PrefetchHooks Function()
    >;
typedef $$ModelCategoryTableTableCreateCompanionBuilder =
    ModelCategoryTableCompanion Function({
      Value<int> id,
      required String mcName,
      Value<String?> notes,
      required bool status,
      Value<String?> description,
      Value<Uint8List?> mcImage,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
      Value<bool> isFeatured,
    });
typedef $$ModelCategoryTableTableUpdateCompanionBuilder =
    ModelCategoryTableCompanion Function({
      Value<int> id,
      Value<String> mcName,
      Value<String?> notes,
      Value<bool> status,
      Value<String?> description,
      Value<Uint8List?> mcImage,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
      Value<bool> isFeatured,
    });

class $$ModelCategoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $ModelCategoryTableTable> {
  $$ModelCategoryTableTableFilterComposer({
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

  ColumnFilters<String> get mcName => $composableBuilder(
    column: $table.mcName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get mcImage => $composableBuilder(
    column: $table.mcImage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ModelCategoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelCategoryTableTable> {
  $$ModelCategoryTableTableOrderingComposer({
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

  ColumnOrderings<String> get mcName => $composableBuilder(
    column: $table.mcName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get mcImage => $composableBuilder(
    column: $table.mcImage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModelCategoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelCategoryTableTable> {
  $$ModelCategoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get mcName =>
      $composableBuilder(column: $table.mcName, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get mcImage =>
      $composableBuilder(column: $table.mcImage, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => column,
  );
}

class $$ModelCategoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelCategoryTableTable,
          ModelCategoryModel,
          $$ModelCategoryTableTableFilterComposer,
          $$ModelCategoryTableTableOrderingComposer,
          $$ModelCategoryTableTableAnnotationComposer,
          $$ModelCategoryTableTableCreateCompanionBuilder,
          $$ModelCategoryTableTableUpdateCompanionBuilder,
          (
            ModelCategoryModel,
            BaseReferences<
              _$AppDatabase,
              $ModelCategoryTableTable,
              ModelCategoryModel
            >,
          ),
          ModelCategoryModel,
          PrefetchHooks Function()
        > {
  $$ModelCategoryTableTableTableManager(
    _$AppDatabase db,
    $ModelCategoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ModelCategoryTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$ModelCategoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ModelCategoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> mcName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> status = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<Uint8List?> mcImage = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
              }) => ModelCategoryTableCompanion(
                id: id,
                mcName: mcName,
                notes: notes,
                status: status,
                description: description,
                mcImage: mcImage,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
                isFeatured: isFeatured,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String mcName,
                Value<String?> notes = const Value.absent(),
                required bool status,
                Value<String?> description = const Value.absent(),
                Value<Uint8List?> mcImage = const Value.absent(),
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
              }) => ModelCategoryTableCompanion.insert(
                id: id,
                mcName: mcName,
                notes: notes,
                status: status,
                description: description,
                mcImage: mcImage,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
                isFeatured: isFeatured,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ModelCategoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelCategoryTableTable,
      ModelCategoryModel,
      $$ModelCategoryTableTableFilterComposer,
      $$ModelCategoryTableTableOrderingComposer,
      $$ModelCategoryTableTableAnnotationComposer,
      $$ModelCategoryTableTableCreateCompanionBuilder,
      $$ModelCategoryTableTableUpdateCompanionBuilder,
      (
        ModelCategoryModel,
        BaseReferences<
          _$AppDatabase,
          $ModelCategoryTableTable,
          ModelCategoryModel
        >,
      ),
      ModelCategoryModel,
      PrefetchHooks Function()
    >;
typedef $$ModelTableTableCreateCompanionBuilder =
    ModelTableCompanion Function({
      Value<int> id,
      required int mcId,
      required String modelName,
      Value<Uint8List?> modelProfile,
      Value<int?> modelOrdering,
      Value<String?> notes,
      required bool status,
      Value<String?> description,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
      Value<String?> videoUrl,
      Value<bool> isFeatured,
    });
typedef $$ModelTableTableUpdateCompanionBuilder =
    ModelTableCompanion Function({
      Value<int> id,
      Value<int> mcId,
      Value<String> modelName,
      Value<Uint8List?> modelProfile,
      Value<int?> modelOrdering,
      Value<String?> notes,
      Value<bool> status,
      Value<String?> description,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
      Value<String?> videoUrl,
      Value<bool> isFeatured,
    });

class $$ModelTableTableFilterComposer
    extends Composer<_$AppDatabase, $ModelTableTable> {
  $$ModelTableTableFilterComposer({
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

  ColumnFilters<int> get mcId => $composableBuilder(
    column: $table.mcId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get modelProfile => $composableBuilder(
    column: $table.modelProfile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get modelOrdering => $composableBuilder(
    column: $table.modelOrdering,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ModelTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelTableTable> {
  $$ModelTableTableOrderingComposer({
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

  ColumnOrderings<int> get mcId => $composableBuilder(
    column: $table.mcId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelName => $composableBuilder(
    column: $table.modelName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get modelProfile => $composableBuilder(
    column: $table.modelProfile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get modelOrdering => $composableBuilder(
    column: $table.modelOrdering,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModelTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelTableTable> {
  $$ModelTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get mcId =>
      $composableBuilder(column: $table.mcId, builder: (column) => column);

  GeneratedColumn<String> get modelName =>
      $composableBuilder(column: $table.modelName, builder: (column) => column);

  GeneratedColumn<Uint8List> get modelProfile => $composableBuilder(
    column: $table.modelProfile,
    builder: (column) => column,
  );

  GeneratedColumn<int> get modelOrdering => $composableBuilder(
    column: $table.modelOrdering,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get videoUrl =>
      $composableBuilder(column: $table.videoUrl, builder: (column) => column);

  GeneratedColumn<bool> get isFeatured => $composableBuilder(
    column: $table.isFeatured,
    builder: (column) => column,
  );
}

class $$ModelTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelTableTable,
          ModelModel,
          $$ModelTableTableFilterComposer,
          $$ModelTableTableOrderingComposer,
          $$ModelTableTableAnnotationComposer,
          $$ModelTableTableCreateCompanionBuilder,
          $$ModelTableTableUpdateCompanionBuilder,
          (
            ModelModel,
            BaseReferences<_$AppDatabase, $ModelTableTable, ModelModel>,
          ),
          ModelModel,
          PrefetchHooks Function()
        > {
  $$ModelTableTableTableManager(_$AppDatabase db, $ModelTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ModelTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ModelTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ModelTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> mcId = const Value.absent(),
                Value<String> modelName = const Value.absent(),
                Value<Uint8List?> modelProfile = const Value.absent(),
                Value<int?> modelOrdering = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> status = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
              }) => ModelTableCompanion(
                id: id,
                mcId: mcId,
                modelName: modelName,
                modelProfile: modelProfile,
                modelOrdering: modelOrdering,
                notes: notes,
                status: status,
                description: description,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
                videoUrl: videoUrl,
                isFeatured: isFeatured,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int mcId,
                required String modelName,
                Value<Uint8List?> modelProfile = const Value.absent(),
                Value<int?> modelOrdering = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required bool status,
                Value<String?> description = const Value.absent(),
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<bool> isFeatured = const Value.absent(),
              }) => ModelTableCompanion.insert(
                id: id,
                mcId: mcId,
                modelName: modelName,
                modelProfile: modelProfile,
                modelOrdering: modelOrdering,
                notes: notes,
                status: status,
                description: description,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
                videoUrl: videoUrl,
                isFeatured: isFeatured,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ModelTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelTableTable,
      ModelModel,
      $$ModelTableTableFilterComposer,
      $$ModelTableTableOrderingComposer,
      $$ModelTableTableAnnotationComposer,
      $$ModelTableTableCreateCompanionBuilder,
      $$ModelTableTableUpdateCompanionBuilder,
      (ModelModel, BaseReferences<_$AppDatabase, $ModelTableTable, ModelModel>),
      ModelModel,
      PrefetchHooks Function()
    >;
typedef $$SewingOptionTableTableCreateCompanionBuilder =
    SewingOptionTableCompanion Function({
      Value<int> id,
      required String optionName,
      Value<String?> notes,
      required bool status,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$SewingOptionTableTableUpdateCompanionBuilder =
    SewingOptionTableCompanion Function({
      Value<int> id,
      Value<String> optionName,
      Value<String?> notes,
      Value<bool> status,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$SewingOptionTableTableFilterComposer
    extends Composer<_$AppDatabase, $SewingOptionTableTable> {
  $$SewingOptionTableTableFilterComposer({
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

  ColumnFilters<String> get optionName => $composableBuilder(
    column: $table.optionName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SewingOptionTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SewingOptionTableTable> {
  $$SewingOptionTableTableOrderingComposer({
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

  ColumnOrderings<String> get optionName => $composableBuilder(
    column: $table.optionName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SewingOptionTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SewingOptionTableTable> {
  $$SewingOptionTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get optionName => $composableBuilder(
    column: $table.optionName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$SewingOptionTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SewingOptionTableTable,
          SewingOptionModel,
          $$SewingOptionTableTableFilterComposer,
          $$SewingOptionTableTableOrderingComposer,
          $$SewingOptionTableTableAnnotationComposer,
          $$SewingOptionTableTableCreateCompanionBuilder,
          $$SewingOptionTableTableUpdateCompanionBuilder,
          (
            SewingOptionModel,
            BaseReferences<
              _$AppDatabase,
              $SewingOptionTableTable,
              SewingOptionModel
            >,
          ),
          SewingOptionModel,
          PrefetchHooks Function()
        > {
  $$SewingOptionTableTableTableManager(
    _$AppDatabase db,
    $SewingOptionTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SewingOptionTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$SewingOptionTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$SewingOptionTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> optionName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => SewingOptionTableCompanion(
                id: id,
                optionName: optionName,
                notes: notes,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String optionName,
                Value<String?> notes = const Value.absent(),
                required bool status,
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => SewingOptionTableCompanion.insert(
                id: id,
                optionName: optionName,
                notes: notes,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SewingOptionTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SewingOptionTableTable,
      SewingOptionModel,
      $$SewingOptionTableTableFilterComposer,
      $$SewingOptionTableTableOrderingComposer,
      $$SewingOptionTableTableAnnotationComposer,
      $$SewingOptionTableTableCreateCompanionBuilder,
      $$SewingOptionTableTableUpdateCompanionBuilder,
      (
        SewingOptionModel,
        BaseReferences<
          _$AppDatabase,
          $SewingOptionTableTable,
          SewingOptionModel
        >,
      ),
      SewingOptionModel,
      PrefetchHooks Function()
    >;
typedef $$SizeGuideTableTableCreateCompanionBuilder =
    SizeGuideTableCompanion Function({
      Value<int> id,
      required String sizeName,
      Value<String?> notes,
      required bool status,
      Value<int?> sizeGroupId,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$SizeGuideTableTableUpdateCompanionBuilder =
    SizeGuideTableCompanion Function({
      Value<int> id,
      Value<String> sizeName,
      Value<String?> notes,
      Value<bool> status,
      Value<int?> sizeGroupId,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$SizeGuideTableTableFilterComposer
    extends Composer<_$AppDatabase, $SizeGuideTableTable> {
  $$SizeGuideTableTableFilterComposer({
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

  ColumnFilters<String> get sizeName => $composableBuilder(
    column: $table.sizeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeGroupId => $composableBuilder(
    column: $table.sizeGroupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SizeGuideTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SizeGuideTableTable> {
  $$SizeGuideTableTableOrderingComposer({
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

  ColumnOrderings<String> get sizeName => $composableBuilder(
    column: $table.sizeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeGroupId => $composableBuilder(
    column: $table.sizeGroupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SizeGuideTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SizeGuideTableTable> {
  $$SizeGuideTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sizeName =>
      $composableBuilder(column: $table.sizeName, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get sizeGroupId => $composableBuilder(
    column: $table.sizeGroupId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$SizeGuideTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SizeGuideTableTable,
          SizeGuideModel,
          $$SizeGuideTableTableFilterComposer,
          $$SizeGuideTableTableOrderingComposer,
          $$SizeGuideTableTableAnnotationComposer,
          $$SizeGuideTableTableCreateCompanionBuilder,
          $$SizeGuideTableTableUpdateCompanionBuilder,
          (
            SizeGuideModel,
            BaseReferences<_$AppDatabase, $SizeGuideTableTable, SizeGuideModel>,
          ),
          SizeGuideModel,
          PrefetchHooks Function()
        > {
  $$SizeGuideTableTableTableManager(
    _$AppDatabase db,
    $SizeGuideTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SizeGuideTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$SizeGuideTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SizeGuideTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sizeName = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> status = const Value.absent(),
                Value<int?> sizeGroupId = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => SizeGuideTableCompanion(
                id: id,
                sizeName: sizeName,
                notes: notes,
                status: status,
                sizeGroupId: sizeGroupId,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sizeName,
                Value<String?> notes = const Value.absent(),
                required bool status,
                Value<int?> sizeGroupId = const Value.absent(),
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => SizeGuideTableCompanion.insert(
                id: id,
                sizeName: sizeName,
                notes: notes,
                status: status,
                sizeGroupId: sizeGroupId,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SizeGuideTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SizeGuideTableTable,
      SizeGuideModel,
      $$SizeGuideTableTableFilterComposer,
      $$SizeGuideTableTableOrderingComposer,
      $$SizeGuideTableTableAnnotationComposer,
      $$SizeGuideTableTableCreateCompanionBuilder,
      $$SizeGuideTableTableUpdateCompanionBuilder,
      (
        SizeGuideModel,
        BaseReferences<_$AppDatabase, $SizeGuideTableTable, SizeGuideModel>,
      ),
      SizeGuideModel,
      PrefetchHooks Function()
    >;
typedef $$UnitGuideTableTableCreateCompanionBuilder =
    UnitGuideTableCompanion Function({
      Value<int> id,
      required String unitName,
      required bool status,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$UnitGuideTableTableUpdateCompanionBuilder =
    UnitGuideTableCompanion Function({
      Value<int> id,
      Value<String> unitName,
      Value<bool> status,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$UnitGuideTableTableFilterComposer
    extends Composer<_$AppDatabase, $UnitGuideTableTable> {
  $$UnitGuideTableTableFilterComposer({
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

  ColumnFilters<String> get unitName => $composableBuilder(
    column: $table.unitName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UnitGuideTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UnitGuideTableTable> {
  $$UnitGuideTableTableOrderingComposer({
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

  ColumnOrderings<String> get unitName => $composableBuilder(
    column: $table.unitName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UnitGuideTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UnitGuideTableTable> {
  $$UnitGuideTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get unitName =>
      $composableBuilder(column: $table.unitName, builder: (column) => column);

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$UnitGuideTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UnitGuideTableTable,
          UnitGuideModel,
          $$UnitGuideTableTableFilterComposer,
          $$UnitGuideTableTableOrderingComposer,
          $$UnitGuideTableTableAnnotationComposer,
          $$UnitGuideTableTableCreateCompanionBuilder,
          $$UnitGuideTableTableUpdateCompanionBuilder,
          (
            UnitGuideModel,
            BaseReferences<_$AppDatabase, $UnitGuideTableTable, UnitGuideModel>,
          ),
          UnitGuideModel,
          PrefetchHooks Function()
        > {
  $$UnitGuideTableTableTableManager(
    _$AppDatabase db,
    $UnitGuideTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$UnitGuideTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$UnitGuideTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$UnitGuideTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> unitName = const Value.absent(),
                Value<bool> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => UnitGuideTableCompanion(
                id: id,
                unitName: unitName,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String unitName,
                required bool status,
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => UnitGuideTableCompanion.insert(
                id: id,
                unitName: unitName,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UnitGuideTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UnitGuideTableTable,
      UnitGuideModel,
      $$UnitGuideTableTableFilterComposer,
      $$UnitGuideTableTableOrderingComposer,
      $$UnitGuideTableTableAnnotationComposer,
      $$UnitGuideTableTableCreateCompanionBuilder,
      $$UnitGuideTableTableUpdateCompanionBuilder,
      (
        UnitGuideModel,
        BaseReferences<_$AppDatabase, $UnitGuideTableTable, UnitGuideModel>,
      ),
      UnitGuideModel,
      PrefetchHooks Function()
    >;
typedef $$ItemUnitTableTableCreateCompanionBuilder =
    ItemUnitTableCompanion Function({
      Value<int> id,
      required int itemId,
      required int itemUnitId,
      Value<int?> unitFactor,
      required int wholeSaleprice,
      required int retailPrice,
      Value<int?> spacialPrice,
      required int intialCost,
      required int itemDiscount,
      required String unitBarcode,
      Value<bool?> stopBarcode,
      Value<bool?> unitBuy,
      Value<bool?> unitSale,
      Value<bool?> unitStop,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$ItemUnitTableTableUpdateCompanionBuilder =
    ItemUnitTableCompanion Function({
      Value<int> id,
      Value<int> itemId,
      Value<int> itemUnitId,
      Value<int?> unitFactor,
      Value<int> wholeSaleprice,
      Value<int> retailPrice,
      Value<int?> spacialPrice,
      Value<int> intialCost,
      Value<int> itemDiscount,
      Value<String> unitBarcode,
      Value<bool?> stopBarcode,
      Value<bool?> unitBuy,
      Value<bool?> unitSale,
      Value<bool?> unitStop,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$ItemUnitTableTableFilterComposer
    extends Composer<_$AppDatabase, $ItemUnitTableTable> {
  $$ItemUnitTableTableFilterComposer({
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

  ColumnFilters<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemUnitId => $composableBuilder(
    column: $table.itemUnitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitFactor => $composableBuilder(
    column: $table.unitFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wholeSaleprice => $composableBuilder(
    column: $table.wholeSaleprice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retailPrice => $composableBuilder(
    column: $table.retailPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get spacialPrice => $composableBuilder(
    column: $table.spacialPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intialCost => $composableBuilder(
    column: $table.intialCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemDiscount => $composableBuilder(
    column: $table.itemDiscount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitBarcode => $composableBuilder(
    column: $table.unitBarcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get stopBarcode => $composableBuilder(
    column: $table.stopBarcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get unitBuy => $composableBuilder(
    column: $table.unitBuy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get unitSale => $composableBuilder(
    column: $table.unitSale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get unitStop => $composableBuilder(
    column: $table.unitStop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemUnitTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemUnitTableTable> {
  $$ItemUnitTableTableOrderingComposer({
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

  ColumnOrderings<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemUnitId => $composableBuilder(
    column: $table.itemUnitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitFactor => $composableBuilder(
    column: $table.unitFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wholeSaleprice => $composableBuilder(
    column: $table.wholeSaleprice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retailPrice => $composableBuilder(
    column: $table.retailPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get spacialPrice => $composableBuilder(
    column: $table.spacialPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intialCost => $composableBuilder(
    column: $table.intialCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemDiscount => $composableBuilder(
    column: $table.itemDiscount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitBarcode => $composableBuilder(
    column: $table.unitBarcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get stopBarcode => $composableBuilder(
    column: $table.stopBarcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get unitBuy => $composableBuilder(
    column: $table.unitBuy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get unitSale => $composableBuilder(
    column: $table.unitSale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get unitStop => $composableBuilder(
    column: $table.unitStop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemUnitTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemUnitTableTable> {
  $$ItemUnitTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<int> get itemUnitId => $composableBuilder(
    column: $table.itemUnitId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitFactor => $composableBuilder(
    column: $table.unitFactor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get wholeSaleprice => $composableBuilder(
    column: $table.wholeSaleprice,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retailPrice => $composableBuilder(
    column: $table.retailPrice,
    builder: (column) => column,
  );

  GeneratedColumn<int> get spacialPrice => $composableBuilder(
    column: $table.spacialPrice,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intialCost => $composableBuilder(
    column: $table.intialCost,
    builder: (column) => column,
  );

  GeneratedColumn<int> get itemDiscount => $composableBuilder(
    column: $table.itemDiscount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitBarcode => $composableBuilder(
    column: $table.unitBarcode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get stopBarcode => $composableBuilder(
    column: $table.stopBarcode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get unitBuy =>
      $composableBuilder(column: $table.unitBuy, builder: (column) => column);

  GeneratedColumn<bool> get unitSale =>
      $composableBuilder(column: $table.unitSale, builder: (column) => column);

  GeneratedColumn<bool> get unitStop =>
      $composableBuilder(column: $table.unitStop, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$ItemUnitTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemUnitTableTable,
          ItemUnitModel,
          $$ItemUnitTableTableFilterComposer,
          $$ItemUnitTableTableOrderingComposer,
          $$ItemUnitTableTableAnnotationComposer,
          $$ItemUnitTableTableCreateCompanionBuilder,
          $$ItemUnitTableTableUpdateCompanionBuilder,
          (
            ItemUnitModel,
            BaseReferences<_$AppDatabase, $ItemUnitTableTable, ItemUnitModel>,
          ),
          ItemUnitModel,
          PrefetchHooks Function()
        > {
  $$ItemUnitTableTableTableManager(_$AppDatabase db, $ItemUnitTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ItemUnitTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ItemUnitTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ItemUnitTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<int> itemUnitId = const Value.absent(),
                Value<int?> unitFactor = const Value.absent(),
                Value<int> wholeSaleprice = const Value.absent(),
                Value<int> retailPrice = const Value.absent(),
                Value<int?> spacialPrice = const Value.absent(),
                Value<int> intialCost = const Value.absent(),
                Value<int> itemDiscount = const Value.absent(),
                Value<String> unitBarcode = const Value.absent(),
                Value<bool?> stopBarcode = const Value.absent(),
                Value<bool?> unitBuy = const Value.absent(),
                Value<bool?> unitSale = const Value.absent(),
                Value<bool?> unitStop = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemUnitTableCompanion(
                id: id,
                itemId: itemId,
                itemUnitId: itemUnitId,
                unitFactor: unitFactor,
                wholeSaleprice: wholeSaleprice,
                retailPrice: retailPrice,
                spacialPrice: spacialPrice,
                intialCost: intialCost,
                itemDiscount: itemDiscount,
                unitBarcode: unitBarcode,
                stopBarcode: stopBarcode,
                unitBuy: unitBuy,
                unitSale: unitSale,
                unitStop: unitStop,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required int itemUnitId,
                Value<int?> unitFactor = const Value.absent(),
                required int wholeSaleprice,
                required int retailPrice,
                Value<int?> spacialPrice = const Value.absent(),
                required int intialCost,
                required int itemDiscount,
                required String unitBarcode,
                Value<bool?> stopBarcode = const Value.absent(),
                Value<bool?> unitBuy = const Value.absent(),
                Value<bool?> unitSale = const Value.absent(),
                Value<bool?> unitStop = const Value.absent(),
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemUnitTableCompanion.insert(
                id: id,
                itemId: itemId,
                itemUnitId: itemUnitId,
                unitFactor: unitFactor,
                wholeSaleprice: wholeSaleprice,
                retailPrice: retailPrice,
                spacialPrice: spacialPrice,
                intialCost: intialCost,
                itemDiscount: itemDiscount,
                unitBarcode: unitBarcode,
                stopBarcode: stopBarcode,
                unitBuy: unitBuy,
                unitSale: unitSale,
                unitStop: unitStop,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemUnitTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemUnitTableTable,
      ItemUnitModel,
      $$ItemUnitTableTableFilterComposer,
      $$ItemUnitTableTableOrderingComposer,
      $$ItemUnitTableTableAnnotationComposer,
      $$ItemUnitTableTableCreateCompanionBuilder,
      $$ItemUnitTableTableUpdateCompanionBuilder,
      (
        ItemUnitModel,
        BaseReferences<_$AppDatabase, $ItemUnitTableTable, ItemUnitModel>,
      ),
      ItemUnitModel,
      PrefetchHooks Function()
    >;
typedef $$ItemsTypesTableTableCreateCompanionBuilder =
    ItemsTypesTableCompanion Function({
      Value<int> id,
      required String typyName,
      Value<String?> typeCode,
      Value<String?> typeDescription,
      Value<bool?> status,
      required String createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$ItemsTypesTableTableUpdateCompanionBuilder =
    ItemsTypesTableCompanion Function({
      Value<int> id,
      Value<String> typyName,
      Value<String?> typeCode,
      Value<String?> typeDescription,
      Value<bool?> status,
      Value<String> createdAt,
      Value<int?> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$ItemsTypesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ItemsTypesTableTable> {
  $$ItemsTypesTableTableFilterComposer({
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

  ColumnFilters<String> get typyName => $composableBuilder(
    column: $table.typyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeCode => $composableBuilder(
    column: $table.typeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeDescription => $composableBuilder(
    column: $table.typeDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ItemsTypesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemsTypesTableTable> {
  $$ItemsTypesTableTableOrderingComposer({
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

  ColumnOrderings<String> get typyName => $composableBuilder(
    column: $table.typyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeCode => $composableBuilder(
    column: $table.typeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeDescription => $composableBuilder(
    column: $table.typeDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ItemsTypesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemsTypesTableTable> {
  $$ItemsTypesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get typyName =>
      $composableBuilder(column: $table.typyName, builder: (column) => column);

  GeneratedColumn<String> get typeCode =>
      $composableBuilder(column: $table.typeCode, builder: (column) => column);

  GeneratedColumn<String> get typeDescription => $composableBuilder(
    column: $table.typeDescription,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$ItemsTypesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemsTypesTableTable,
          ItemsTypesModel,
          $$ItemsTypesTableTableFilterComposer,
          $$ItemsTypesTableTableOrderingComposer,
          $$ItemsTypesTableTableAnnotationComposer,
          $$ItemsTypesTableTableCreateCompanionBuilder,
          $$ItemsTypesTableTableUpdateCompanionBuilder,
          (
            ItemsTypesModel,
            BaseReferences<
              _$AppDatabase,
              $ItemsTypesTableTable,
              ItemsTypesModel
            >,
          ),
          ItemsTypesModel,
          PrefetchHooks Function()
        > {
  $$ItemsTypesTableTableTableManager(
    _$AppDatabase db,
    $ItemsTypesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$ItemsTypesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ItemsTypesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ItemsTypesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> typyName = const Value.absent(),
                Value<String?> typeCode = const Value.absent(),
                Value<String?> typeDescription = const Value.absent(),
                Value<bool?> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemsTypesTableCompanion(
                id: id,
                typyName: typyName,
                typeCode: typeCode,
                typeDescription: typeDescription,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String typyName,
                Value<String?> typeCode = const Value.absent(),
                Value<String?> typeDescription = const Value.absent(),
                Value<bool?> status = const Value.absent(),
                required String createdAt,
                Value<int?> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => ItemsTypesTableCompanion.insert(
                id: id,
                typyName: typyName,
                typeCode: typeCode,
                typeDescription: typeDescription,
                status: status,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItemsTypesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemsTypesTableTable,
      ItemsTypesModel,
      $$ItemsTypesTableTableFilterComposer,
      $$ItemsTypesTableTableOrderingComposer,
      $$ItemsTypesTableTableAnnotationComposer,
      $$ItemsTypesTableTableCreateCompanionBuilder,
      $$ItemsTypesTableTableUpdateCompanionBuilder,
      (
        ItemsTypesModel,
        BaseReferences<_$AppDatabase, $ItemsTypesTableTable, ItemsTypesModel>,
      ),
      ItemsTypesModel,
      PrefetchHooks Function()
    >;
typedef $$FabricCategoryTableTableCreateCompanionBuilder =
    FabricCategoryTableCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> note,
      required String createdAt,
      required int createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$FabricCategoryTableTableUpdateCompanionBuilder =
    FabricCategoryTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> note,
      Value<String> createdAt,
      Value<int> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$FabricCategoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $FabricCategoryTableTable> {
  $$FabricCategoryTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FabricCategoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FabricCategoryTableTable> {
  $$FabricCategoryTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FabricCategoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FabricCategoryTableTable> {
  $$FabricCategoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$FabricCategoryTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FabricCategoryTableTable,
          FabricCategoryModel,
          $$FabricCategoryTableTableFilterComposer,
          $$FabricCategoryTableTableOrderingComposer,
          $$FabricCategoryTableTableAnnotationComposer,
          $$FabricCategoryTableTableCreateCompanionBuilder,
          $$FabricCategoryTableTableUpdateCompanionBuilder,
          (
            FabricCategoryModel,
            BaseReferences<
              _$AppDatabase,
              $FabricCategoryTableTable,
              FabricCategoryModel
            >,
          ),
          FabricCategoryModel,
          PrefetchHooks Function()
        > {
  $$FabricCategoryTableTableTableManager(
    _$AppDatabase db,
    $FabricCategoryTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FabricCategoryTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$FabricCategoryTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$FabricCategoryTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => FabricCategoryTableCompanion(
                id: id,
                name: name,
                note: note,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> note = const Value.absent(),
                required String createdAt,
                required int createdBy,
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => FabricCategoryTableCompanion.insert(
                id: id,
                name: name,
                note: note,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FabricCategoryTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FabricCategoryTableTable,
      FabricCategoryModel,
      $$FabricCategoryTableTableFilterComposer,
      $$FabricCategoryTableTableOrderingComposer,
      $$FabricCategoryTableTableAnnotationComposer,
      $$FabricCategoryTableTableCreateCompanionBuilder,
      $$FabricCategoryTableTableUpdateCompanionBuilder,
      (
        FabricCategoryModel,
        BaseReferences<
          _$AppDatabase,
          $FabricCategoryTableTable,
          FabricCategoryModel
        >,
      ),
      FabricCategoryModel,
      PrefetchHooks Function()
    >;
typedef $$FabricsTableTableCreateCompanionBuilder =
    FabricsTableCompanion Function({
      Value<int> id,
      required String fabricCode,
      required String fabricName,
      Value<Uint8List?> image,
      required int fabricCategoryId,
      required List<Color> colors,
      required String createdAt,
      required int createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });
typedef $$FabricsTableTableUpdateCompanionBuilder =
    FabricsTableCompanion Function({
      Value<int> id,
      Value<String> fabricCode,
      Value<String> fabricName,
      Value<Uint8List?> image,
      Value<int> fabricCategoryId,
      Value<List<Color>> colors,
      Value<String> createdAt,
      Value<int> createdBy,
      Value<String?> updatedAt,
      Value<int?> updatedBy,
      Value<String?> deletedAt,
      Value<bool> isDeleted,
    });

class $$FabricsTableTableFilterComposer
    extends Composer<_$AppDatabase, $FabricsTableTable> {
  $$FabricsTableTableFilterComposer({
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

  ColumnFilters<String> get fabricCode => $composableBuilder(
    column: $table.fabricCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fabricName => $composableBuilder(
    column: $table.fabricName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fabricCategoryId => $composableBuilder(
    column: $table.fabricCategoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<Color>, List<Color>, String> get colors =>
      $composableBuilder(
        column: $table.colors,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FabricsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $FabricsTableTable> {
  $$FabricsTableTableOrderingComposer({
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

  ColumnOrderings<String> get fabricCode => $composableBuilder(
    column: $table.fabricCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fabricName => $composableBuilder(
    column: $table.fabricName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fabricCategoryId => $composableBuilder(
    column: $table.fabricCategoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colors => $composableBuilder(
    column: $table.colors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FabricsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $FabricsTableTable> {
  $$FabricsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fabricCode => $composableBuilder(
    column: $table.fabricCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fabricName => $composableBuilder(
    column: $table.fabricName,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<int> get fabricCategoryId => $composableBuilder(
    column: $table.fabricCategoryId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<Color>, String> get colors =>
      $composableBuilder(column: $table.colors, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$FabricsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FabricsTableTable,
          FabricsModel,
          $$FabricsTableTableFilterComposer,
          $$FabricsTableTableOrderingComposer,
          $$FabricsTableTableAnnotationComposer,
          $$FabricsTableTableCreateCompanionBuilder,
          $$FabricsTableTableUpdateCompanionBuilder,
          (
            FabricsModel,
            BaseReferences<_$AppDatabase, $FabricsTableTable, FabricsModel>,
          ),
          FabricsModel,
          PrefetchHooks Function()
        > {
  $$FabricsTableTableTableManager(_$AppDatabase db, $FabricsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$FabricsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$FabricsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$FabricsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fabricCode = const Value.absent(),
                Value<String> fabricName = const Value.absent(),
                Value<Uint8List?> image = const Value.absent(),
                Value<int> fabricCategoryId = const Value.absent(),
                Value<List<Color>> colors = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<int> createdBy = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => FabricsTableCompanion(
                id: id,
                fabricCode: fabricCode,
                fabricName: fabricName,
                image: image,
                fabricCategoryId: fabricCategoryId,
                colors: colors,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fabricCode,
                required String fabricName,
                Value<Uint8List?> image = const Value.absent(),
                required int fabricCategoryId,
                required List<Color> colors,
                required String createdAt,
                required int createdBy,
                Value<String?> updatedAt = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
              }) => FabricsTableCompanion.insert(
                id: id,
                fabricCode: fabricCode,
                fabricName: fabricName,
                image: image,
                fabricCategoryId: fabricCategoryId,
                colors: colors,
                createdAt: createdAt,
                createdBy: createdBy,
                updatedAt: updatedAt,
                updatedBy: updatedBy,
                deletedAt: deletedAt,
                isDeleted: isDeleted,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FabricsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FabricsTableTable,
      FabricsModel,
      $$FabricsTableTableFilterComposer,
      $$FabricsTableTableOrderingComposer,
      $$FabricsTableTableAnnotationComposer,
      $$FabricsTableTableCreateCompanionBuilder,
      $$FabricsTableTableUpdateCompanionBuilder,
      (
        FabricsModel,
        BaseReferences<_$AppDatabase, $FabricsTableTable, FabricsModel>,
      ),
      FabricsModel,
      PrefetchHooks Function()
    >;
typedef $$ModelDetailTableTableCreateCompanionBuilder =
    ModelDetailTableCompanion Function({
      Value<int> id,
      required int billId,
      required int itemId,
      required String createdAt,
      Value<String?> updatedAt,
      required int modelId,
    });
typedef $$ModelDetailTableTableUpdateCompanionBuilder =
    ModelDetailTableCompanion Function({
      Value<int> id,
      Value<int> billId,
      Value<int> itemId,
      Value<String> createdAt,
      Value<String?> updatedAt,
      Value<int> modelId,
    });

class $$ModelDetailTableTableFilterComposer
    extends Composer<_$AppDatabase, $ModelDetailTableTable> {
  $$ModelDetailTableTableFilterComposer({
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

  ColumnFilters<int> get billId => $composableBuilder(
    column: $table.billId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemId => $composableBuilder(
    column: $table.itemId,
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

  ColumnFilters<int> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ModelDetailTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ModelDetailTableTable> {
  $$ModelDetailTableTableOrderingComposer({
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

  ColumnOrderings<int> get billId => $composableBuilder(
    column: $table.billId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemId => $composableBuilder(
    column: $table.itemId,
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

  ColumnOrderings<int> get modelId => $composableBuilder(
    column: $table.modelId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ModelDetailTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModelDetailTableTable> {
  $$ModelDetailTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get billId =>
      $composableBuilder(column: $table.billId, builder: (column) => column);

  GeneratedColumn<int> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get modelId =>
      $composableBuilder(column: $table.modelId, builder: (column) => column);
}

class $$ModelDetailTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModelDetailTableTable,
          ModelDetailModel,
          $$ModelDetailTableTableFilterComposer,
          $$ModelDetailTableTableOrderingComposer,
          $$ModelDetailTableTableAnnotationComposer,
          $$ModelDetailTableTableCreateCompanionBuilder,
          $$ModelDetailTableTableUpdateCompanionBuilder,
          (
            ModelDetailModel,
            BaseReferences<
              _$AppDatabase,
              $ModelDetailTableTable,
              ModelDetailModel
            >,
          ),
          ModelDetailModel,
          PrefetchHooks Function()
        > {
  $$ModelDetailTableTableTableManager(
    _$AppDatabase db,
    $ModelDetailTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$ModelDetailTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$ModelDetailTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$ModelDetailTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> billId = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<int> modelId = const Value.absent(),
              }) => ModelDetailTableCompanion(
                id: id,
                billId: billId,
                itemId: itemId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                modelId: modelId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int billId,
                required int itemId,
                required String createdAt,
                Value<String?> updatedAt = const Value.absent(),
                required int modelId,
              }) => ModelDetailTableCompanion.insert(
                id: id,
                billId: billId,
                itemId: itemId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                modelId: modelId,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ModelDetailTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModelDetailTableTable,
      ModelDetailModel,
      $$ModelDetailTableTableFilterComposer,
      $$ModelDetailTableTableOrderingComposer,
      $$ModelDetailTableTableAnnotationComposer,
      $$ModelDetailTableTableCreateCompanionBuilder,
      $$ModelDetailTableTableUpdateCompanionBuilder,
      (
        ModelDetailModel,
        BaseReferences<_$AppDatabase, $ModelDetailTableTable, ModelDetailModel>,
      ),
      ModelDetailModel,
      PrefetchHooks Function()
    >;
typedef $$PaymentMethodTableTableCreateCompanionBuilder =
    PaymentMethodTableCompanion Function({
      Value<int> id,
      required String methodName,
    });
typedef $$PaymentMethodTableTableUpdateCompanionBuilder =
    PaymentMethodTableCompanion Function({
      Value<int> id,
      Value<String> methodName,
    });

class $$PaymentMethodTableTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentMethodTableTable> {
  $$PaymentMethodTableTableFilterComposer({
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

  ColumnFilters<String> get methodName => $composableBuilder(
    column: $table.methodName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PaymentMethodTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentMethodTableTable> {
  $$PaymentMethodTableTableOrderingComposer({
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

  ColumnOrderings<String> get methodName => $composableBuilder(
    column: $table.methodName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaymentMethodTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentMethodTableTable> {
  $$PaymentMethodTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get methodName => $composableBuilder(
    column: $table.methodName,
    builder: (column) => column,
  );
}

class $$PaymentMethodTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentMethodTableTable,
          PaymentMethodModel,
          $$PaymentMethodTableTableFilterComposer,
          $$PaymentMethodTableTableOrderingComposer,
          $$PaymentMethodTableTableAnnotationComposer,
          $$PaymentMethodTableTableCreateCompanionBuilder,
          $$PaymentMethodTableTableUpdateCompanionBuilder,
          (
            PaymentMethodModel,
            BaseReferences<
              _$AppDatabase,
              $PaymentMethodTableTable,
              PaymentMethodModel
            >,
          ),
          PaymentMethodModel,
          PrefetchHooks Function()
        > {
  $$PaymentMethodTableTableTableManager(
    _$AppDatabase db,
    $PaymentMethodTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$PaymentMethodTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$PaymentMethodTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$PaymentMethodTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> methodName = const Value.absent(),
              }) => PaymentMethodTableCompanion(id: id, methodName: methodName),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String methodName,
              }) => PaymentMethodTableCompanion.insert(
                id: id,
                methodName: methodName,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PaymentMethodTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentMethodTableTable,
      PaymentMethodModel,
      $$PaymentMethodTableTableFilterComposer,
      $$PaymentMethodTableTableOrderingComposer,
      $$PaymentMethodTableTableAnnotationComposer,
      $$PaymentMethodTableTableCreateCompanionBuilder,
      $$PaymentMethodTableTableUpdateCompanionBuilder,
      (
        PaymentMethodModel,
        BaseReferences<
          _$AppDatabase,
          $PaymentMethodTableTable,
          PaymentMethodModel
        >,
      ),
      PaymentMethodModel,
      PrefetchHooks Function()
    >;
typedef $$SaleDetailTableTableCreateCompanionBuilder =
    SaleDetailTableCompanion Function({
      Value<int> id,
      required int billId,
      required double qty,
      required double unitPrice,
      required double rowTotal,
      required int status,
      required String createdAt,
      Value<String?> updatedAt,
      Value<String?> deletedAt,
      Value<int?> createdBy,
      Value<int?> updatedBy,
      required int itemId,
    });
typedef $$SaleDetailTableTableUpdateCompanionBuilder =
    SaleDetailTableCompanion Function({
      Value<int> id,
      Value<int> billId,
      Value<double> qty,
      Value<double> unitPrice,
      Value<double> rowTotal,
      Value<int> status,
      Value<String> createdAt,
      Value<String?> updatedAt,
      Value<String?> deletedAt,
      Value<int?> createdBy,
      Value<int?> updatedBy,
      Value<int> itemId,
    });

class $$SaleDetailTableTableFilterComposer
    extends Composer<_$AppDatabase, $SaleDetailTableTable> {
  $$SaleDetailTableTableFilterComposer({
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

  ColumnFilters<int> get billId => $composableBuilder(
    column: $table.billId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rowTotal => $composableBuilder(
    column: $table.rowTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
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

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SaleDetailTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleDetailTableTable> {
  $$SaleDetailTableTableOrderingComposer({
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

  ColumnOrderings<int> get billId => $composableBuilder(
    column: $table.billId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rowTotal => $composableBuilder(
    column: $table.rowTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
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

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SaleDetailTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleDetailTableTable> {
  $$SaleDetailTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get billId =>
      $composableBuilder(column: $table.billId, builder: (column) => column);

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<double> get rowTotal =>
      $composableBuilder(column: $table.rowTotal, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);
}

class $$SaleDetailTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleDetailTableTable,
          SaleDetailModel,
          $$SaleDetailTableTableFilterComposer,
          $$SaleDetailTableTableOrderingComposer,
          $$SaleDetailTableTableAnnotationComposer,
          $$SaleDetailTableTableCreateCompanionBuilder,
          $$SaleDetailTableTableUpdateCompanionBuilder,
          (
            SaleDetailModel,
            BaseReferences<
              _$AppDatabase,
              $SaleDetailTableTable,
              SaleDetailModel
            >,
          ),
          SaleDetailModel,
          PrefetchHooks Function()
        > {
  $$SaleDetailTableTableTableManager(
    _$AppDatabase db,
    $SaleDetailTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$SaleDetailTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SaleDetailTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$SaleDetailTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> billId = const Value.absent(),
                Value<double> qty = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<double> rowTotal = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<int> itemId = const Value.absent(),
              }) => SaleDetailTableCompanion(
                id: id,
                billId: billId,
                qty: qty,
                unitPrice: unitPrice,
                rowTotal: rowTotal,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                itemId: itemId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int billId,
                required double qty,
                required double unitPrice,
                required double rowTotal,
                required int status,
                required String createdAt,
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                required int itemId,
              }) => SaleDetailTableCompanion.insert(
                id: id,
                billId: billId,
                qty: qty,
                unitPrice: unitPrice,
                rowTotal: rowTotal,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
                itemId: itemId,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SaleDetailTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleDetailTableTable,
      SaleDetailModel,
      $$SaleDetailTableTableFilterComposer,
      $$SaleDetailTableTableOrderingComposer,
      $$SaleDetailTableTableAnnotationComposer,
      $$SaleDetailTableTableCreateCompanionBuilder,
      $$SaleDetailTableTableUpdateCompanionBuilder,
      (
        SaleDetailModel,
        BaseReferences<_$AppDatabase, $SaleDetailTableTable, SaleDetailModel>,
      ),
      SaleDetailModel,
      PrefetchHooks Function()
    >;
typedef $$SalesBillTableTableCreateCompanionBuilder =
    SalesBillTableCompanion Function({
      Value<int> id,
      required int customerId,
      required String invoiceDate,
      required double subTotal,
      required double totalTax,
      required int paymentMethodId,
      required double totalDiscount,
      required double grandTotal,
      required String notes,
      required String createdAt,
      Value<String?> updatedAt,
      Value<String?> deletedAt,
      Value<int?> createdBy,
      Value<int?> updatedBy,
    });
typedef $$SalesBillTableTableUpdateCompanionBuilder =
    SalesBillTableCompanion Function({
      Value<int> id,
      Value<int> customerId,
      Value<String> invoiceDate,
      Value<double> subTotal,
      Value<double> totalTax,
      Value<int> paymentMethodId,
      Value<double> totalDiscount,
      Value<double> grandTotal,
      Value<String> notes,
      Value<String> createdAt,
      Value<String?> updatedAt,
      Value<String?> deletedAt,
      Value<int?> createdBy,
      Value<int?> updatedBy,
    });

class $$SalesBillTableTableFilterComposer
    extends Composer<_$AppDatabase, $SalesBillTableTable> {
  $$SalesBillTableTableFilterComposer({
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

  ColumnFilters<int> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get subTotal => $composableBuilder(
    column: $table.subTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalTax => $composableBuilder(
    column: $table.totalTax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalDiscount => $composableBuilder(
    column: $table.totalDiscount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grandTotal => $composableBuilder(
    column: $table.grandTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SalesBillTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesBillTableTable> {
  $$SalesBillTableTableOrderingComposer({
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

  ColumnOrderings<int> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get subTotal => $composableBuilder(
    column: $table.subTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalTax => $composableBuilder(
    column: $table.totalTax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalDiscount => $composableBuilder(
    column: $table.totalDiscount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grandTotal => $composableBuilder(
    column: $table.grandTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalesBillTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesBillTableTable> {
  $$SalesBillTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invoiceDate => $composableBuilder(
    column: $table.invoiceDate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get subTotal =>
      $composableBuilder(column: $table.subTotal, builder: (column) => column);

  GeneratedColumn<double> get totalTax =>
      $composableBuilder(column: $table.totalTax, builder: (column) => column);

  GeneratedColumn<int> get paymentMethodId => $composableBuilder(
    column: $table.paymentMethodId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalDiscount => $composableBuilder(
    column: $table.totalDiscount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get grandTotal => $composableBuilder(
    column: $table.grandTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);
}

class $$SalesBillTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalesBillTableTable,
          SalesBillModel,
          $$SalesBillTableTableFilterComposer,
          $$SalesBillTableTableOrderingComposer,
          $$SalesBillTableTableAnnotationComposer,
          $$SalesBillTableTableCreateCompanionBuilder,
          $$SalesBillTableTableUpdateCompanionBuilder,
          (
            SalesBillModel,
            BaseReferences<_$AppDatabase, $SalesBillTableTable, SalesBillModel>,
          ),
          SalesBillModel,
          PrefetchHooks Function()
        > {
  $$SalesBillTableTableTableManager(
    _$AppDatabase db,
    $SalesBillTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$SalesBillTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$SalesBillTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$SalesBillTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> customerId = const Value.absent(),
                Value<String> invoiceDate = const Value.absent(),
                Value<double> subTotal = const Value.absent(),
                Value<double> totalTax = const Value.absent(),
                Value<int> paymentMethodId = const Value.absent(),
                Value<double> totalDiscount = const Value.absent(),
                Value<double> grandTotal = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
              }) => SalesBillTableCompanion(
                id: id,
                customerId: customerId,
                invoiceDate: invoiceDate,
                subTotal: subTotal,
                totalTax: totalTax,
                paymentMethodId: paymentMethodId,
                totalDiscount: totalDiscount,
                grandTotal: grandTotal,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int customerId,
                required String invoiceDate,
                required double subTotal,
                required double totalTax,
                required int paymentMethodId,
                required double totalDiscount,
                required double grandTotal,
                required String notes,
                required String createdAt,
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
              }) => SalesBillTableCompanion.insert(
                id: id,
                customerId: customerId,
                invoiceDate: invoiceDate,
                subTotal: subTotal,
                totalTax: totalTax,
                paymentMethodId: paymentMethodId,
                totalDiscount: totalDiscount,
                grandTotal: grandTotal,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                createdBy: createdBy,
                updatedBy: updatedBy,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalesBillTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalesBillTableTable,
      SalesBillModel,
      $$SalesBillTableTableFilterComposer,
      $$SalesBillTableTableOrderingComposer,
      $$SalesBillTableTableAnnotationComposer,
      $$SalesBillTableTableCreateCompanionBuilder,
      $$SalesBillTableTableUpdateCompanionBuilder,
      (
        SalesBillModel,
        BaseReferences<_$AppDatabase, $SalesBillTableTable, SalesBillModel>,
      ),
      SalesBillModel,
      PrefetchHooks Function()
    >;
typedef $$SizeDetailTableTableCreateCompanionBuilder =
    SizeDetailTableCompanion Function({
      required int billId,
      Value<int?> createdBy,
      Value<int?> updatedBy,
      required int itemId,
      Value<int> sizeDetailsId,
      required int sizeId,
      required String createdAt,
      Value<String?> updatedAt,
      Value<String?> deletedAt,
    });
typedef $$SizeDetailTableTableUpdateCompanionBuilder =
    SizeDetailTableCompanion Function({
      Value<int> billId,
      Value<int?> createdBy,
      Value<int?> updatedBy,
      Value<int> itemId,
      Value<int> sizeDetailsId,
      Value<int> sizeId,
      Value<String> createdAt,
      Value<String?> updatedAt,
      Value<String?> deletedAt,
    });

class $$SizeDetailTableTableFilterComposer
    extends Composer<_$AppDatabase, $SizeDetailTableTable> {
  $$SizeDetailTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get billId => $composableBuilder(
    column: $table.billId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeDetailsId => $composableBuilder(
    column: $table.sizeDetailsId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeId => $composableBuilder(
    column: $table.sizeId,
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

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SizeDetailTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SizeDetailTableTable> {
  $$SizeDetailTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get billId => $composableBuilder(
    column: $table.billId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedBy => $composableBuilder(
    column: $table.updatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeDetailsId => $composableBuilder(
    column: $table.sizeDetailsId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeId => $composableBuilder(
    column: $table.sizeId,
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

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SizeDetailTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SizeDetailTableTable> {
  $$SizeDetailTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get billId =>
      $composableBuilder(column: $table.billId, builder: (column) => column);

  GeneratedColumn<int> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<int> get updatedBy =>
      $composableBuilder(column: $table.updatedBy, builder: (column) => column);

  GeneratedColumn<int> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<int> get sizeDetailsId => $composableBuilder(
    column: $table.sizeDetailsId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeId =>
      $composableBuilder(column: $table.sizeId, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$SizeDetailTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SizeDetailTableTable,
          SizeDetailModel,
          $$SizeDetailTableTableFilterComposer,
          $$SizeDetailTableTableOrderingComposer,
          $$SizeDetailTableTableAnnotationComposer,
          $$SizeDetailTableTableCreateCompanionBuilder,
          $$SizeDetailTableTableUpdateCompanionBuilder,
          (
            SizeDetailModel,
            BaseReferences<
              _$AppDatabase,
              $SizeDetailTableTable,
              SizeDetailModel
            >,
          ),
          SizeDetailModel,
          PrefetchHooks Function()
        > {
  $$SizeDetailTableTableTableManager(
    _$AppDatabase db,
    $SizeDetailTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () =>
                  $$SizeDetailTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$SizeDetailTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$SizeDetailTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> billId = const Value.absent(),
                Value<int?> createdBy = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<int> sizeDetailsId = const Value.absent(),
                Value<int> sizeId = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
              }) => SizeDetailTableCompanion(
                billId: billId,
                createdBy: createdBy,
                updatedBy: updatedBy,
                itemId: itemId,
                sizeDetailsId: sizeDetailsId,
                sizeId: sizeId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
              ),
          createCompanionCallback:
              ({
                required int billId,
                Value<int?> createdBy = const Value.absent(),
                Value<int?> updatedBy = const Value.absent(),
                required int itemId,
                Value<int> sizeDetailsId = const Value.absent(),
                required int sizeId,
                required String createdAt,
                Value<String?> updatedAt = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
              }) => SizeDetailTableCompanion.insert(
                billId: billId,
                createdBy: createdBy,
                updatedBy: updatedBy,
                itemId: itemId,
                sizeDetailsId: sizeDetailsId,
                sizeId: sizeId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SizeDetailTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SizeDetailTableTable,
      SizeDetailModel,
      $$SizeDetailTableTableFilterComposer,
      $$SizeDetailTableTableOrderingComposer,
      $$SizeDetailTableTableAnnotationComposer,
      $$SizeDetailTableTableCreateCompanionBuilder,
      $$SizeDetailTableTableUpdateCompanionBuilder,
      (
        SizeDetailModel,
        BaseReferences<_$AppDatabase, $SizeDetailTableTable, SizeDetailModel>,
      ),
      SizeDetailModel,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClothingTypeTableTableTableManager get clothingTypeTable =>
      $$ClothingTypeTableTableTableManager(_db, _db.clothingTypeTable);
  $$ItemTableTableTableManager get itemTable =>
      $$ItemTableTableTableManager(_db, _db.itemTable);
  $$ItemGroupTableTableTableManager get itemGroupTable =>
      $$ItemGroupTableTableTableManager(_db, _db.itemGroupTable);
  $$ModelCategoryTableTableTableManager get modelCategoryTable =>
      $$ModelCategoryTableTableTableManager(_db, _db.modelCategoryTable);
  $$ModelTableTableTableManager get modelTable =>
      $$ModelTableTableTableManager(_db, _db.modelTable);
  $$SewingOptionTableTableTableManager get sewingOptionTable =>
      $$SewingOptionTableTableTableManager(_db, _db.sewingOptionTable);
  $$SizeGuideTableTableTableManager get sizeGuideTable =>
      $$SizeGuideTableTableTableManager(_db, _db.sizeGuideTable);
  $$UnitGuideTableTableTableManager get unitGuideTable =>
      $$UnitGuideTableTableTableManager(_db, _db.unitGuideTable);
  $$ItemUnitTableTableTableManager get itemUnitTable =>
      $$ItemUnitTableTableTableManager(_db, _db.itemUnitTable);
  $$ItemsTypesTableTableTableManager get itemsTypesTable =>
      $$ItemsTypesTableTableTableManager(_db, _db.itemsTypesTable);
  $$FabricCategoryTableTableTableManager get fabricCategoryTable =>
      $$FabricCategoryTableTableTableManager(_db, _db.fabricCategoryTable);
  $$FabricsTableTableTableManager get fabricsTable =>
      $$FabricsTableTableTableManager(_db, _db.fabricsTable);
  $$ModelDetailTableTableTableManager get modelDetailTable =>
      $$ModelDetailTableTableTableManager(_db, _db.modelDetailTable);
  $$PaymentMethodTableTableTableManager get paymentMethodTable =>
      $$PaymentMethodTableTableTableManager(_db, _db.paymentMethodTable);
  $$SaleDetailTableTableTableManager get saleDetailTable =>
      $$SaleDetailTableTableTableManager(_db, _db.saleDetailTable);
  $$SalesBillTableTableTableManager get salesBillTable =>
      $$SalesBillTableTableTableManager(_db, _db.salesBillTable);
  $$SizeDetailTableTableTableManager get sizeDetailTable =>
      $$SizeDetailTableTableTableManager(_db, _db.sizeDetailTable);
}
