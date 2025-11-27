import 'package:equatable/equatable.dart';

class ItemUnitEntity extends Equatable {
  final int? id;
  final int itemId;
  final int itemUnitId;
  final int? unitFactor;
  final int wholeSaleprice;
  final int retailPrice;
  final int? spacialPrice;
  final int intialCost;
  final int itemDiscount;
  final String unitBarcode;
  final bool? stopBarcode;
  final bool? unitBuy;
  final bool? unitSale;
  final bool? unitStop;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  ItemUnitEntity({
    this.id,
    required this.itemId,
    required this.itemUnitId,
    this.unitFactor,
    required this.wholeSaleprice,
    required this.retailPrice,
    this.spacialPrice,
    required this.intialCost,
    required this.itemDiscount,
    required this.unitBarcode,
    this.stopBarcode,
    this.unitBuy,
    this.unitSale,
    this.unitStop,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  ItemUnitEntity copyWith({
    int? id,
    int? itemId,
    int? itemUnitId,
    int? unitFactor,
    int? wholeSaleprice,
    int? retailPrice,
    int? spacialPrice,
    int? intialCost,
    int? itemDiscount,
    String? unitBarcode,
    bool? stopBarcode,
    bool? unitBuy,
    bool? unitSale,
    bool? unitStop,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    bool? isDeleted,

    String? deletedAt,
  }) {
    return ItemUnitEntity(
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

  static ItemUnitEntity empty() {
    return ItemUnitEntity(
      id: null,
      itemId: 0,
      itemUnitId: 0,
      unitFactor: null,
      wholeSaleprice: 0,
      retailPrice: 0,
      spacialPrice: null,
      intialCost: 0,
      itemDiscount: 0,
      unitBarcode: '',
      stopBarcode: null,
      unitBuy: null,
      unitSale: null,
      unitStop: null,
      createdAt: '',
      createdBy: null,
      updatedAt: '',
      updatedBy: null,
      deletedAt: '',
      isDeleted: false,
    );
  }

  @override
  List<Object?> get props => [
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
}
