import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/models_categories_repository.dart';

class FetchAllModelCategoriesUseCase
    extends UseCase<List<ModelCategoryEntity>, NoParams> {
  final ModelsCategoriesRepository repository;
  FetchAllModelCategoriesUseCase(this.repository);

  @override
  Future<Either<Failure, List<ModelCategoryEntity>>> call(NoParams params) {
    return repository.fetchAllModelCategories();
  }
}

class AddModelCategoryUseCase extends UseCase<void, ModelCategoryEntity> {
  final ModelsCategoriesRepository repository;
  AddModelCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ModelCategoryEntity params) {
    return repository.addModelCategory(params);
  }
}

class UpdateModelCategoryUseCase extends UseCase<void, ModelCategoryEntity> {
  final ModelsCategoriesRepository repository;
  UpdateModelCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ModelCategoryEntity params) {
    return repository.updateModelCategory(params);
  }
}

class DeleteModelCategoryUseCase extends UseCase<void, int> {
  final ModelsCategoriesRepository repository;
  DeleteModelCategoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteModelCategory(id);
  }
}
