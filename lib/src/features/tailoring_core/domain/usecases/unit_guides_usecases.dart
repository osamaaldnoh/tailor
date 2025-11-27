import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/unit_guides_repository.dart';

class FetchAllUnitGuidesUseCase
    extends UseCase<List<UnitGuideEntity>, NoParams> {
  final UnitGuidesRepository repository;
  FetchAllUnitGuidesUseCase(this.repository);

  @override
  Future<Either<Failure, List<UnitGuideEntity>>> call(NoParams params) {
    return repository.fetchAllUnitGuides();
  }
}

class AddUnitGuideUseCase extends UseCase<void, UnitGuideEntity> {
  final UnitGuidesRepository repository;
  AddUnitGuideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(UnitGuideEntity params) {
    return repository.addUnitGuide(params);
  }
}

class UpdateUnitGuideUseCase extends UseCase<void, UnitGuideEntity> {
  final UnitGuidesRepository repository;
  UpdateUnitGuideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(UnitGuideEntity params) {
    return repository.updateUnitGuide(params);
  }
}

class DeleteUnitGuideUseCase extends UseCase<void, int> {
  final UnitGuidesRepository repository;
  DeleteUnitGuideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteUnitGuide(id);
  }
}
