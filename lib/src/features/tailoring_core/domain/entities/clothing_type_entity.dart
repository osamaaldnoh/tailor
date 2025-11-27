import 'package:equatable/equatable.dart';

class ClothingTypeEntity extends Equatable {
  final int? id;
  final String typeName;
  final String? notes;
  final bool status;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const ClothingTypeEntity({
    this.id,
    required this.typeName,
    this.notes,
    required this.status,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory ClothingTypeEntity.empty() {
    return const ClothingTypeEntity(
      id: null,
      typeName: '',
      notes: null,
      status: false,
      createdAt: '',
      createdBy: null,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      isDeleted: false,
    );
  }

  ClothingTypeEntity copyWith({
    int? id,
    String? typeName,
    String? notes,
    bool? status,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool? isDeleted,
  }) {
    return ClothingTypeEntity(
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
  List<Object?> get props => [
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
}
