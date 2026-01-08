import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';

abstract class FabricCategoryRepository {
  Future<Either<Failure, List<FabricCategoryEntity>>>
  fetchAllFabricCategories();
  Future<Either<Failure, void>> addFabricCategory(FabricCategoryEntity entity);
  Future<Either<Failure, void>> updateFabricCategory(
    FabricCategoryEntity entity,
  );
  Future<Either<Failure, void>> deleteFabricCategory(int id);
}
