import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/fabric_category_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/fabric_category_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/fabric_category_repository.dart';

class FabricCategoryRepositoryImpl implements FabricCategoryRepository {
  final FabricCategoryLocalDataSource localDataSource;

  FabricCategoryRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<FabricCategoryEntity>>>
  fetchAllFabricCategories() async {
    return fetchListOfDataFromLocalStorage<FabricCategoryEntity>(
      fetchFromLocal: localDataSource.fetchAllFabricCategories,
    );
  }

  @override
  Future<Either<Failure, void>> addFabricCategory(
    FabricCategoryEntity entity,
  ) async {
    try {
      final response = await localDataSource.addFabricCategory(
        FabricCategoryModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateFabricCategory(
    FabricCategoryEntity entity,
  ) async {
    try {
      final response = await localDataSource.updateFabricCategory(
        FabricCategoryModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFabricCategory(int id) async {
    try {
      final response = await localDataSource.deleteFabricCategory(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, FabricCategoryEntity?>> getFabricCategoryById(
    int id,
  ) async {
    try {
      final result = await localDataSource.getFabricCategoryById(id);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
