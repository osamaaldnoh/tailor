import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/clothing_types_repository.dart';

class FetchAllClothingTypesUseCase
    extends UseCase<List<ClothingTypeEntity>, NoParams> {
  final ClothingTypesRepository repository;
  FetchAllClothingTypesUseCase(this.repository);

  @override
  Future<Either<Failure, List<ClothingTypeEntity>>> call(NoParams params) {
    return repository.fetchAllClothingTypes();
  }
}

class AddClothingTypeUseCase extends UseCase<void, ClothingTypeEntity> {
  final ClothingTypesRepository repository;
  AddClothingTypeUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ClothingTypeEntity params) {
    return repository.addClothingType(params);
  }
}

class UpdateClothingTypeUseCase extends UseCase<void, ClothingTypeEntity> {
  final ClothingTypesRepository repository;
  UpdateClothingTypeUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ClothingTypeEntity params) {
    return repository.updateClothingType(params);
  }
}

class DeleteClothingTypeUseCase extends UseCase<void, int> {
  final ClothingTypesRepository repository;
  DeleteClothingTypeUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteClothingType(id);
  }
}
