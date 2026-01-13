import 'package:drift/drift.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:tailoring/src/core/services/db/app_db.dart';
import 'package:tailoring/src/features/sale/domain/entities/size_detail_entity.dart';

part 'size_detail_model.g.dart';

@JsonSerializable()
class SizeDetailModel extends SizeDetailEntity {
  const SizeDetailModel({
    required super.billId,
    super.createdBy,
    super.updatedBy,
    required super.itemId,
    super.sizeDetailsId,
    required super.sizeId,
    required super.createdAt,
    super.updatedAt,
    super.deletedAt,
  });

  factory SizeDetailModel.fromJson(Map<String, dynamic> json) =>
      _$SizeDetailModelFromJson(json);

  Map<String, dynamic> toJson() => _$SizeDetailModelToJson(this);

  factory SizeDetailModel.fromEntity(SizeDetailEntity entity) {
    return SizeDetailModel(
      billId: entity.billId,
      createdBy: entity.createdBy,
      updatedBy: entity.updatedBy,
      itemId: entity.itemId,
      sizeDetailsId: entity.sizeDetailsId,
      sizeId: entity.sizeId,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      deletedAt: entity.deletedAt,
    );
  }

  // SizeDetailTableCompanion toCompanion() {
  //   return SizeDetailTableCompanion(
  //     billId: Value(billId),
  //     createdBy: Value(createdBy),
  //     updatedBy: Value(updatedBy),
  //     itemId: Value(itemId),
  //     sizeDetailsId:
  //         sizeDetailsId == null ? const Value.absent() : Value(sizeDetailsId!),
  //     sizeId: Value(sizeId),
  //     createdAt: Value(createdAt),
  //     updatedAt: Value(updatedAt),
  //     deletedAt: Value(deletedAt),
  //   );
  // }
}
