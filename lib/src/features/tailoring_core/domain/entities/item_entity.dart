import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/utils/image_convert.dart';

class ItemEntity extends Equatable {
  final int? id;
  final int itemGroupId;
  final int itemCode;
  final String name;
  final String? enName;
  final int? type;
  final int? itemLimit;
  @Uint8ListConverter()
  @JsonKey(name: 'item_image')
  final Uint8List? itemImage;
  final bool? isExpire;
  final int? notifyBefore;
  final bool? hasTax;
  final double? taxRate;
  final bool? isStopped;
  final String? stopDate;
  final String? itemDescription;

  final String? itemCompany;
  final bool? hasAlternated;
  final String? itemBarcode;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const ItemEntity({
    this.id,
    required this.itemGroupId,
    required this.itemCode,
    required this.name,
    this.enName,
    this.type,
    this.itemLimit,
    this.itemImage,
    this.isExpire,
    this.notifyBefore,
    this.hasTax,
    this.taxRate,
    this.isStopped,
    this.stopDate,
    this.itemDescription,
    this.itemCompany,
    this.hasAlternated,
    this.itemBarcode,

    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory ItemEntity.empty() {
    return const ItemEntity(
      id: null,
      itemGroupId: 0,
      itemCode: 0,
      name: '',
      enName: null,
      type: 0,
      itemLimit: 0,
      itemImage: null,
      isExpire: false,
      notifyBefore: 0,
      hasTax: false,
      taxRate: 0.0,
      isStopped: false,
      stopDate: '',
      itemDescription: '',
      itemCompany: null,
      hasAlternated: false,
      itemBarcode: '',
      createdAt: '',
      createdBy: null,
      updatedAt: '',
      updatedBy: null,
      deletedAt: '',
      isDeleted: false,
    );
  }

  ItemEntity copyWith({
    int? id,
    int? itemGroupId,
    int? itemCode,
    String? name,
    String? enName,
    int? type,
    int? itemLimit,
    Uint8List? itemImage,
    bool? isExpire,
    int? notifyBefore,
    bool? hasTax,
    double? taxRate,
    bool? isStopped,
    String? stopDate,
    String? itemDescription,
    String? itemCompany,
    bool? hasAlternated,
    String? itemBarcode,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    bool? isDeleted,

    String? deletedAt,
  }) {
    return ItemEntity(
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
  List<Object?> get props => [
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
}
