import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';

abstract class ItemRepository {
  Future<Either<Failure, int>> fetchItemCode(int? itemGroup);
  Future<Either<Failure, List<ItemEntity>>> fetchAllItems();

  // Future<Either<Failure, void>> addItem(ItemEntity entity);
  Future<Either<Failure, int>> addItem(ItemWithUnits itemWithUnits);

  Future<Either<Failure, void>> updateItem(ItemEntity entity);
  Future<Either<Failure, void>> deleteItem(int id);
}
