import 'package:equatable/equatable.dart';

class OrderBillEntity extends Equatable {
  final int? id;
  final int customerId;
  final String invoiceDate;
  final int paymentMethodId;
  final double subTotal;
  final double totalTax;
  final double totalDiscount;
  final double grandTotal;
  final int? referenseNo;
  final int orderType;
  final int orderStatus;
  final String? notes;
  final String createdAt;
  final int createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;

  const OrderBillEntity({
    this.id,
    required this.customerId,
    required this.invoiceDate,
    required this.paymentMethodId,
    required this.subTotal,
    required this.totalTax,
    required this.totalDiscount,
    required this.grandTotal,
    this.referenseNo,
    required this.orderType,
    required this.orderStatus,
    this.notes,
    required this.createdAt,
    required this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
  });

  factory OrderBillEntity.empty() {
    return OrderBillEntity(
      id: null,
      customerId: 0,
      invoiceDate: '',
      paymentMethodId: 0,
      subTotal: 0.0,
      totalTax: 0.0,
      totalDiscount: 0.0,
      grandTotal: 0.0,
      referenseNo: null,
      orderType: 0,
      orderStatus: 0,
      notes: '',
      createdAt: '',
      createdBy: 0,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
    );
  }

  OrderBillEntity copyWith({
    int? id,
    int? customerId,
    String? invoiceDate,
    int? paymentMethodId,
    double? subTotal,
    double? totalTax,
    double? totalDiscount,
    double? grandTotal,
    int? referenseNo,
    int? orderType,
    int? orderStatus,
    String? notes,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
  }) {
    return OrderBillEntity(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      invoiceDate: invoiceDate ?? this.invoiceDate,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      subTotal: subTotal ?? this.subTotal,
      totalTax: totalTax ?? this.totalTax,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      grandTotal: grandTotal ?? this.grandTotal,
      referenseNo: referenseNo ?? this.referenseNo,
      orderType: orderType ?? this.orderType,
      orderStatus: orderStatus ?? this.orderStatus,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'invoiceDate': invoiceDate,
      'paymentMethodId': paymentMethodId,
      'subTotal': subTotal,
      'totalTax': totalTax,
      'totalDiscount': totalDiscount,
      'grandTotal': grandTotal,
      'referenseNo': referenseNo,
      'orderType': orderType,
      'orderStatus': orderStatus,
      'notes': notes,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'updatedAt': updatedAt,
      'updatedBy': updatedBy,
      'deletedAt': deletedAt,
    };
  }

  @override
  List<Object?> get props => [
    id,
    customerId,
    invoiceDate,
    paymentMethodId,
    subTotal,
    totalTax,
    totalDiscount,
    grandTotal,
    referenseNo,
    orderType,
    orderStatus,
    notes,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
  ];
}
