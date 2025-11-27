import 'package:equatable/equatable.dart';

class SewingOptionEntity extends Equatable {
  final int? id;
  final String optionName;
  final String? notes;
  final bool status;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const SewingOptionEntity({
    this.id,
    required this.optionName,
    this.notes,
    required this.status,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory SewingOptionEntity.empty() {
    return const SewingOptionEntity(
      id: null,
      optionName: '',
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

  SewingOptionEntity copyWith({
    int? id,
    String? optionName,
    String? notes,
    bool? status,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,

    bool? isDeleted,
  }) {
    return SewingOptionEntity(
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
  List<Object?> get props => [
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
}
