import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';

abstract class ItemGroupRepository {
  Future<Either<Failure, List<ItemGroupEntity>>> fetchAllItemGroups();
  Future<Either<Failure, void>> addItemGroup(ItemGroupEntity entity);
  Future<Either<Failure, void>> updateItemGroup(ItemGroupEntity entity);
  Future<Either<Failure, void>> deleteItemGroup(int id);
}
