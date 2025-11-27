abstract class JsonSerializable {
  Map<String, dynamic> toJson();

  static T fromJson<T extends JsonSerializable>(Map<String, dynamic> json) {
    throw UnimplementedError('fromJson is not implemented for this class.');
  }
}

abstract class ModelConverter {
  static List<TModel> fromEntityList<TModel, TEntity>(
      List<TEntity> entities, TModel Function(TEntity entity) fromEntity) {
    return entities.map(fromEntity).toList();
  }
}
