// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ItemsTypesEntity extends Equatable {
  final int? id;
  final String typyName;
  final String? typeCode;
  final String? typeDescription;
  final bool? status;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const ItemsTypesEntity({
    this.id,
    required this.typyName,
    this.typeCode,
    this.typeDescription,
    this.status,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory ItemsTypesEntity.empty() {
    return const ItemsTypesEntity(
      id: null,
      typeCode: '',
      typyName: '',
      typeDescription: '',
      status: null,
      createdAt: '',
      createdBy: null,
      updatedAt: '',
      updatedBy: null,
      deletedAt: '',
      isDeleted: false,
    );
  }

  ItemsTypesEntity copyWith({
    int? id,
    String? typyName,
    String? typeCode,
    String? typeDescription,
    bool? status,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    bool? isDeleted,

    String? deletedAt,
  }) {
    return ItemsTypesEntity(
      id: id ?? this.id,
      typyName: typyName ?? this.typyName,
      typeCode: typeCode ?? this.typeCode,
      typeDescription: typeDescription ?? this.typeDescription,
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
    typyName,
    typeCode,
    typeDescription,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
}
