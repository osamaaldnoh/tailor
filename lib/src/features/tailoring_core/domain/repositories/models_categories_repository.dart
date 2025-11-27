import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

abstract class ModelsCategoriesRepository {
  Future<Either<Failure, List<ModelCategoryEntity>>> fetchAllModelCategories();
  Future<Either<Failure, void>> addModelCategory(ModelCategoryEntity entity);
  Future<Either<Failure, void>> updateModelCategory(ModelCategoryEntity entity);
  Future<Either<Failure, void>> deleteModelCategory(int id);
}
