import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_group_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/item_group_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_group_repository.dart';

class ItemGroupRepositoryImpl implements ItemGroupRepository {
  final ItemGroupLocalDataSource localDataSource;

  ItemGroupRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ItemGroupEntity>>> fetchAllItemGroups() async {
    return fetchListOfDataFromLocalStorage<ItemGroupEntity>(
      fetchFromLocal: localDataSource.fetchAllItemGroups,
    );
  }

  @override
  Future<Either<Failure, int>> addItemGroup(ItemGroupEntity entity) async {
    try {
      final response = await localDataSource.addItemGroup(
        ItemGroupModel.fromEntity(entity),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateItemGroup(ItemGroupEntity item) async {
    try {
      final response = await localDataSource.updateItemGroup(
        ItemGroupModel.fromEntity(item),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteItemGroup(int id) async {
    try {
      final response = await localDataSource.deleteItemGroup(id);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
