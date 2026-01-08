import 'package:equatable/equatable.dart';

class FabricCategoryEntity extends Equatable {
  final int? id;
  final String name;
  final String? note;
  final String createdAt;
  final int createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const FabricCategoryEntity({
    this.id,
    required this.name,
    this.note,
    required this.createdAt,
    required this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory FabricCategoryEntity.empty() {
    return const FabricCategoryEntity(
      id: null,
      name: '',
      note: null,
      createdAt: '',
      createdBy: 0,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      isDeleted: false,
    );
  }

  FabricCategoryEntity copyWith({
    int? id,
    String? name,
    String? note,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool? isDeleted,
  }) {
    return FabricCategoryEntity(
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
  List<Object?> get props => [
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
}
