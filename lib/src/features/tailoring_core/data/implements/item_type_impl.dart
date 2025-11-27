import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/items_types_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/item_type_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/items_types_repository.dart';

class ItemTypeRepositoryImpl implements ItemsTypesRepository {
  final ItemTypesLocalDataSource localDataSource;

  ItemTypeRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ItemsTypesEntity>>> fetchAllItemsTypes() async {
    return fetchListOfDataFromLocalStorage<ItemsTypesEntity>(
      fetchFromLocal: localDataSource.fetchAllItemTypes,
    );
  }

  @override
  Future<Either<Failure, int>> addItemType(ItemsTypesEntity entity) async {
    try {
      final response = await localDataSource.addItemType(
        ItemsTypesModel.fromEntity(entity),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateItemType(ItemsTypesEntity item) async {
    try {
      final response = await localDataSource.updateItemType(
        ItemsTypesModel.fromEntity(item),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteItemType(int id) async {
    try {
      final response = await localDataSource.deleteItemType(id);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
