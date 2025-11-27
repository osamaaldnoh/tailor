import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_unit_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/item_unit_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_unit_repository.dart';

class ItemUnitRepositoryImpl implements ItemUnitRepository {
  final ItemUnitsLocalDataSource localDataSource;

  ItemUnitRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ItemUnitEntity>>> fetchAllItemUnits() async {
    return fetchListOfDataFromLocalStorage<ItemUnitEntity>(
      fetchFromLocal: localDataSource.fetchAllItemUnits,
    );
  }

  @override
  Future<Either<Failure, int>> addItemUnit(ItemUnitEntity entity) async {
    try {
      final response = await localDataSource.addItemUnit(
        ItemUnitModel.fromEntity(entity),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateItemUnit(ItemUnitEntity item) async {
    try {
      final response = await localDataSource.updateItemUnit(
        ItemUnitModel.fromEntity(item),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteItemUnit(int id) async {
    try {
      final response = await localDataSource.deleteItemUnit(id);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
