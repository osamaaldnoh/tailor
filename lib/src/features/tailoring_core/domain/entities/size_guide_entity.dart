import 'package:equatable/equatable.dart';

class SizeGuideEntity extends Equatable {
  final int? id;
  final String sizeName;
  final int? sizeGroupId;
  final String? notes;
  final bool status;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;
  const SizeGuideEntity({
    this.id,
    required this.sizeName,
    this.notes,
    required this.status,
    this.sizeGroupId,
    this.isDeleted,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
  });

  factory SizeGuideEntity.empty() {
    return const SizeGuideEntity(
      id: null,
      sizeName: '',
      notes: null,
      status: false,
      sizeGroupId: 0,

      createdAt: '',
      createdBy: null,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      isDeleted: false,
    );
  }

  SizeGuideEntity copyWith({
    int? id,
    String? sizeName,
    String? notes,
    bool? status,
    bool? idDeleted,
    int? sizeGroupId,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
  }) {
    return SizeGuideEntity(
      id: id ?? this.id,
      sizeName: sizeName ?? this.sizeName,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      isDeleted: isDeleted ?? this.isDeleted,
      sizeGroupId: sizeGroupId ?? this.sizeGroupId,
      createdAt: createdAt ?? this.createdAt,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedBy: updatedBy ?? this.updatedBy,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    sizeName,
    notes,
    status,
    isDeleted,
    sizeGroupId,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
  ];
}
