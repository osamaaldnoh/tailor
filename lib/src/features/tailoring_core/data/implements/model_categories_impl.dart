import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_category_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/model_categories_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/models_categories_repository.dart';

class ModelCategoriesRepositoryImpl implements ModelsCategoriesRepository {
  final ModelCategoriesLocalDataSource localDataSource;

  ModelCategoriesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ModelCategoryEntity>>>
  fetchAllModelCategories() async {
    return fetchListOfDataFromLocalStorage<ModelCategoryEntity>(
      fetchFromLocal: localDataSource.fetchAllModelCategories,
    );
  }

  @override
  Future<Either<Failure, void>> addModelCategory(
    ModelCategoryEntity entity,
  ) async {
    try {
      final response = await localDataSource.addModelCategory(
        ModelCategoryModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateModelCategory(
    ModelCategoryEntity entity,
  ) async {
    try {
      final response = await localDataSource.updateModelCategory(
        ModelCategoryModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteModelCategory(int id) async {
    try {
      final response = await localDataSource.deleteModelCategory(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
