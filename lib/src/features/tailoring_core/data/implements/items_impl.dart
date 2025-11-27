import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_unit_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/items_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_repository.dart';

class ItemsRepositoryImpl implements ItemRepository {
  final ItemsLocalDataSource localDataSource;

  ItemsRepositoryImpl({required this.localDataSource});

  // @override
  // Future<Either<Failure, List<ItemGroupEntity>>> getItemGroups() async {
  //   return fetchListOfDataFromLocalStorage<ItemGroupEntity>(
  //     fetchFromLocal: localDataSource.getItemGroups,
  //   );
  // }

  @override
  Future<Either<Failure, int>> fetchItemCode(int? itemGroup) async {
    try {
      final response = await localDataSource.fetchItemCode(itemGroup);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ItemEntity>>> fetchAllItems() async {
    return fetchListOfDataFromLocalStorage<ItemEntity>(
      fetchFromLocal: localDataSource.fetchAllItems,
    );
  }

  @override
  Future<Either<Failure, int>> addItem(ItemWithUnits entity) async {
    try {
      final response = await localDataSource.addItem(
        ItemModel.fromEntity(entity.item),
      );
      final itemUnits =
          entity.units
              .map(
                (unit) =>
                    ItemUnitModel.fromEntity(unit.copyWith(itemId: response)),
              )
              .toList();
      await localDataSource.addItemUnit(itemUnits);

      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // @override
  // Future<Either<Failure, int>> addItemGroup(ItemGroupEntity entity) async {
  //   try {
  //     final response = await localDataSource.addItemGroup(
  //       ItemGroupModel.fromEntity(entity),
  //     );
  //     return Right(response);
  //   } catch (e) {
  //     return Left(ServerFailure(e.toString()));
  //   }
  // }

  @override
  Future<Either<Failure, bool>> updateItem(ItemEntity item) async {
    try {
      final response = await localDataSource.updateItem(
        ItemModel.fromEntity(item),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // @override
  // Future<Either<Failure, bool>> updateItemGroup(ItemGroupEntity entity) async {
  //   try {
  //     final response = await localDataSource.updateItemGroup(
  //       ItemGroupModel.fromEntity(entity),
  //     );
  //     return Right(response);
  //   } catch (e) {
  //     return Left(ServerFailure(e.toString()));
  //   }
  // }

  // @override
  // Future<Either<Failure, int>> deletItemGroup(int id) async {
  //   try {
  //     final response = await localDataSource.deletItemGroup(id);
  //     return Right(response);
  //   } catch (e) {
  //     return Left(ServerFailure(e.toString()));
  //   }
  // }

  @override
  Future<Either<Failure, int>> deleteItem(int id) async {
    try {
      final response = await localDataSource.deleteItem(id);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
