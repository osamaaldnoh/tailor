import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabric_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/fabric_category_repository.dart';

class FetchAllFabricCategoriesUseCase
    extends UseCase<List<FabricCategoryEntity>, NoParams> {
  final FabricCategoryRepository repository;
  FetchAllFabricCategoriesUseCase(this.repository);

  @override
  Future<Either<Failure, List<FabricCategoryEntity>>> call(NoParams params) {
    return repository.fetchAllFabricCategories();
  }
}

class AddFabricCategoryUseCase extends UseCase<void, FabricCategoryEntity> {
  final FabricCategoryRepository repository;
  AddFabricCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(FabricCategoryEntity params) {
    return repository.addFabricCategory(params);
  }
}

class UpdateFabricCategoryUseCase extends UseCase<void, FabricCategoryEntity> {
  final FabricCategoryRepository repository;
  UpdateFabricCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(FabricCategoryEntity params) {
    return repository.updateFabricCategory(params);
  }
}

class DeleteFabricCategoryUseCase extends UseCase<void, int> {
  final FabricCategoryRepository repository;
  DeleteFabricCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteFabricCategory(id);
  }
}
