import 'package:equatable/equatable.dart';

class ItemUnitEntity extends Equatable {
  final int? id;
  final int itemId;
  final int itemUnitId;
  final int? unitFactor;
  final int wholeordersprice;
  final int retailPrice;
  final int? spacialPrice;
  final int intialCost;
  final int itemDiscount;
  final String unitBarcode;
  final bool? stopBarcode;
  final bool? unitBuy;
  final bool? unitorders;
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
    required this.wholeordersprice,
    required this.retailPrice,
    this.spacialPrice,
    required this.intialCost,
    required this.itemDiscount,
    required this.unitBarcode,
    this.stopBarcode,
    this.unitBuy,
    this.unitorders,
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
    int? wholeordersprice,
    int? retailPrice,
    int? spacialPrice,
    int? intialCost,
    int? itemDiscount,
    String? unitBarcode,
    bool? stopBarcode,
    bool? unitBuy,
    bool? unitorders,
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
      wholeordersprice: wholeordersprice ?? this.wholeordersprice,
      retailPrice: retailPrice ?? this.retailPrice,
      spacialPrice: spacialPrice ?? this.spacialPrice,
      intialCost: intialCost ?? this.intialCost,
      itemDiscount: itemDiscount ?? this.itemDiscount,
      unitBarcode: unitBarcode ?? this.unitBarcode,
      stopBarcode: stopBarcode ?? this.stopBarcode,
      unitBuy: unitBuy ?? this.unitBuy,
      unitorders: unitorders ?? this.unitorders,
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
      wholeordersprice: 0,
      retailPrice: 0,
      spacialPrice: null,
      intialCost: 0,
      itemDiscount: 0,
      unitBarcode: '',
      stopBarcode: null,
      unitBuy: null,
      unitorders: null,
      unitStop: null,
      createdAt: '',
      createdBy: null,
      updatedAt: '',
      updatedBy: null,
      deletedAt: '',
      isDeleted: false,
    );
  }

  int get effectivePrice => spacialPrice ?? wholeordersprice;

  double get priceAfterDiscount {
    final price = effectivePrice;
    return price - (price * (itemDiscount / 100));
  }

  @override
  List<Object?> get props => [
    id,
    itemId,
    itemUnitId,
    unitFactor,
    wholeordersprice,
    retailPrice,
    spacialPrice,
    intialCost,
    itemDiscount,
    unitBarcode,
    stopBarcode,
    unitBuy,
    unitorders,
    unitStop,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
}

// import 'package:equatable/equatable.dart';

// class ItemUnitEntity extends Equatable {
//   final int? id;
//   final int itemId;
//   final int itemUnitId;
//   final int? unitFactor;
//   final int wholeordersprice;
//   final int retailPrice;
//   final int? spacialPrice;
//   final int intialCost;
//   final int itemDiscount;
//   final String unitBarcode;
//   final bool? stopBarcode;
//   final bool? unitBuy;
//   final bool? unitorders;
//   final bool? unitStop;
//   final String createdAt;
//   final int? createdBy;
//   final String? updatedAt;
//   final int? updatedBy;
//   final String? deletedAt;
//   final bool? isDeleted;

//   ItemUnitEntity({
//     this.id,
//     required this.itemId,
//     required this.itemUnitId,
//     this.unitFactor,
//     required this.wholeordersprice,
//     required this.retailPrice,
//     this.spacialPrice,
//     required this.intialCost,
//     required this.itemDiscount,
//     required this.unitBarcode,
//     this.stopBarcode,
//     this.unitBuy,
//     this.unitorders,
//     this.unitStop,
//     required this.createdAt,
//     this.createdBy,
//     this.updatedAt,
//     this.updatedBy,
//     this.deletedAt,
//     this.isDeleted,
//   });

//   ItemUnitEntity copyWith({
//     int? id,
//     int? itemId,
//     int? itemUnitId,
//     int? unitFactor,
//     int? wholeordersprice,
//     int? retailPrice,
//     int? spacialPrice,
//     int? intialCost,
//     int? itemDiscount,
//     String? unitBarcode,
//     bool? stopBarcode,
//     bool? unitBuy,
//     bool? unitorders,
//     bool? unitStop,
//     String? createdAt,
//     int? createdBy,
//     String? updatedAt,
//     int? updatedBy,
//     bool? isDeleted,

//     String? deletedAt,
//   }) {
//     return ItemUnitEntity(
//       id: id ?? this.id,
//       itemId: itemId ?? this.itemId,
//       itemUnitId: itemUnitId ?? this.itemUnitId,
//       unitFactor: unitFactor ?? this.unitFactor,
//       wholeordersprice: wholeordersprice ?? this.wholeordersprice,
//       retailPrice: retailPrice ?? this.retailPrice,
//       spacialPrice: spacialPrice ?? this.spacialPrice,
//       intialCost: intialCost ?? this.intialCost,
//       itemDiscount: itemDiscount ?? this.itemDiscount,
//       unitBarcode: unitBarcode ?? this.unitBarcode,
//       stopBarcode: stopBarcode ?? this.stopBarcode,
//       unitBuy: unitBuy ?? this.unitBuy,
//       unitorders: unitorders ?? this.unitorders,
//       unitStop: unitStop ?? this.unitStop,
//       createdAt: createdAt ?? this.createdAt,
//       createdBy: createdBy ?? this.createdBy,
//       updatedAt: updatedAt ?? this.updatedAt,
//       updatedBy: updatedBy ?? this.updatedBy,
//       deletedAt: deletedAt ?? this.deletedAt,
//       isDeleted: isDeleted ?? this.isDeleted,
//     );
//   }

//   static ItemUnitEntity empty() {
//     return ItemUnitEntity(
//       id: null,
//       itemId: 0,
//       itemUnitId: 0,
//       unitFactor: null,
//       wholeordersprice: 0,
//       retailPrice: 0,
//       spacialPrice: null,
//       intialCost: 0,
//       itemDiscount: 0,
//       unitBarcode: '',
//       stopBarcode: null,
//       unitBuy: null,
//       unitorders: null,
//       unitStop: null,
//       createdAt: '',
//       createdBy: null,
//       updatedAt: '',
//       updatedBy: null,
//       deletedAt: '',
//       isDeleted: false,
//     );
//   }

//   // دالة للحصول على السعر المناسب للطلب
//   int getPriceForOrder() {
//     if (spacialPrice != null && spacialPrice! > 0) {
//       return spacialPrice!;
//     }
//     return wholeordersprice;
//   }

//   // دالة للتحقق إذا كانت الوحدة متاحة للطلب
//   bool isAvailableForOrder() {
//     return unitorders != false && unitStop != true;
//   }

//   // دالة للتحقق إذا كانت الوحدة متاحة للبيع
//   bool isAvailableForSale() {
//     return unitBuy != false && unitStop != true;
//   }

//   // دالة للحصول على السعر بعد الخصم
//   double getPriceAfterDiscount() {
//     return retailPrice - (retailPrice * (itemDiscount / 100));
//   }
//   @override
//   List<Object?> get props => [
//     id,
//     itemId,
//     itemUnitId,
//     unitFactor,
//     wholeordersprice,
//     retailPrice,
//     spacialPrice,
//     intialCost,
//     itemDiscount,
//     unitBarcode,
//     stopBarcode,
//     unitBuy,
//     unitorders,
//     unitStop,
//     createdAt,
//     createdBy,
//     updatedAt,
//     updatedBy,
//     deletedAt,
//     isDeleted,
//   ];
// }
