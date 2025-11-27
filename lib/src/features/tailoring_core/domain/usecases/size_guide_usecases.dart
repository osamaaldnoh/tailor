import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/size_guide_repository.dart';

class FetchAllSizeGuidesUseCase
    extends UseCase<List<SizeGuideEntity>, NoParams> {
  final SizeGuideRepository repository;
  FetchAllSizeGuidesUseCase(this.repository);

  @override
  Future<Either<Failure, List<SizeGuideEntity>>> call(NoParams params) {
    return repository.fetchAllSizeGuides();
  }
}

class AddSizeGuideUseCase extends UseCase<void, SizeGuideEntity> {
  final SizeGuideRepository repository;
  AddSizeGuideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SizeGuideEntity params) {
    return repository.addSizeGuide(params);
  }
}

class UpdateSizeGuideUseCase extends UseCase<void, SizeGuideEntity> {
  final SizeGuideRepository repository;
  UpdateSizeGuideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SizeGuideEntity params) {
    return repository.updateSizeGuide(params);
  }
}

class DeleteSizeGuideUseCase extends UseCase<void, int> {
  final SizeGuideRepository repository;
  DeleteSizeGuideUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteSizeGuide(id);
  }
}
