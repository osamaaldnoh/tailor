import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabrics_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/fabrics_repository.dart';

class FetchAllFabricsUseCase extends UseCase<List<FabricsEntity>, NoParams> {
  final FabricsRepository repository;
  FetchAllFabricsUseCase(this.repository);

  @override
  Future<Either<Failure, List<FabricsEntity>>> call(NoParams params) {
    return repository.fetchAllFabrics();
  }
}

class AddFabricUseCase extends UseCase<void, FabricsEntity> {
  final FabricsRepository repository;
  AddFabricUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(FabricsEntity params) {
    return repository.addFabric(params);
  }
}

class UpdateFabricUseCase extends UseCase<void, FabricsEntity> {
  final FabricsRepository repository;
  UpdateFabricUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(FabricsEntity params) {
    return repository.updateFabric(params);
  }
}

class DeleteFabricUseCase extends UseCase<void, int> {
  final FabricsRepository repository;
  DeleteFabricUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteFabric(id);
  }
}

class CheckFabricCodeExistsUseCase extends BaseUseCaseMult<bool, String, int> {
  final FabricsRepository repository;
  CheckFabricCodeExistsUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(String code, int? excludeId) {
    return repository.checkFabricCodeExists(code, excludeId: excludeId);
  }
}
