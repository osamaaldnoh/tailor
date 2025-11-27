import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';

abstract class ItemsTypesRepository {
  Future<Either<Failure, List<ItemsTypesEntity>>> fetchAllItemsTypes();
  Future<Either<Failure, void>> addItemType(ItemsTypesEntity entity);
  Future<Either<Failure, void>> updateItemType(ItemsTypesEntity entity);
  Future<Either<Failure, void>> deleteItemType(int id);
}
