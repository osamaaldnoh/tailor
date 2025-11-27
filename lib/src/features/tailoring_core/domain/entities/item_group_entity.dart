import 'package:equatable/equatable.dart';

class ItemGroupEntity extends Equatable {
  final int? id;
  final int? code;
  final String name;
  final int? type;
  final int? parent;
  final String note;
  final bool status;
  final String createdAt;
  final int? createdBy;
  final String? updatedAt;
  final int? updatedBy;
  final String? deletedAt;
  final bool? isDeleted;

  const ItemGroupEntity({
    this.id,
    this.code,
    required this.name,
    required this.note,
    this.type,
    this.parent,
    required this.status,
    required this.createdAt,
    this.createdBy,
    this.updatedAt,
    this.updatedBy,
    this.deletedAt,
    this.isDeleted,
  });

  factory ItemGroupEntity.empty() {
    return const ItemGroupEntity(
      id: null,
      code: null,
      name: '',
      type: null,
      note: '',
      status: false,
      parent: null,
      createdAt: '',
      createdBy: null,
      updatedAt: '',
      updatedBy: null,
      deletedAt: '',
      isDeleted: false,
    );
  }

  ItemGroupEntity copyWith({
    int? id,
    int? code,
    String? name,
    int? type,
    int? parent,
    String? note,
    bool? status,
    String? createdAt,
    int? createdBy,
    String? updatedAt,
    int? updatedBy,
    String? deletedAt,
    bool? isDeleted,
  }) {
    return ItemGroupEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      type: type ?? this.type,
      parent: parent ?? this.parent,
      note: note ?? this.note,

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
    code,
    name,
    type,
    parent,
    note,
    status,
    createdAt,
    createdBy,
    updatedAt,
    updatedBy,
    deletedAt,
    isDeleted,
  ];
}
