import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/models_repository.dart';

class FetchAllModelsUseCase extends UseCase<List<ModelEntity>, NoParams> {
  final ModelsRepository repository;
  FetchAllModelsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ModelEntity>>> call(NoParams params) {
    return repository.fetchAllModels();
  }
}

class AddModelUseCase extends UseCase<void, ModelEntity> {
  final ModelsRepository repository;
  AddModelUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ModelEntity params) {
    return repository.addModel(params);
  }
}

class UpdateModelUseCase extends UseCase<void, ModelEntity> {
  final ModelsRepository repository;
  UpdateModelUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ModelEntity params) {
    return repository.updateModel(params);
  }
}

class DeleteModelUseCase extends UseCase<void, int> {
  final ModelsRepository repository;
  DeleteModelUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteModel(id);
  }
}
