import 'package:equatable/equatable.dart';

class UnitGuideEntity extends Equatable {
  final int? id;
  final String unitName;

  final bool status;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const UnitGuideEntity({
    this.id,
    required this.unitName,
    required this.status,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory UnitGuideEntity.empty() {
    return const UnitGuideEntity(
      id: null,
      unitName: '',
      status: false,
      createdAt: '',
      createdBy: null,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
      isDeleted: false,
    );
  }

  UnitGuideEntity copyWith({
    int? id,
    String? unitName,
    bool? status,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool? isDeleted,
  }) {
    return UnitGuideEntity(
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
  List<Object?> get props => [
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
}
