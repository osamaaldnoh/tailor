import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';

abstract class ItemUnitRepository {
  Future<Either<Failure, List<ItemUnitEntity>>> fetchAllItemUnits();
  Future<Either<Failure, void>> addItemUnit(ItemUnitEntity entity);
  Future<Either<Failure, void>> updateItemUnit(ItemUnitEntity entity);
  Future<Either<Failure, void>> deleteItemUnit(int id);
}
