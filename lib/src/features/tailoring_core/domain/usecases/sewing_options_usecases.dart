import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/sewing_options_repository.dart';

class FetchAllSewingOptionsUseCase
    extends UseCase<List<SewingOptionEntity>, NoParams> {
  final SewingOptionsRepository repository;
  FetchAllSewingOptionsUseCase(this.repository);

  @override
  Future<Either<Failure, List<SewingOptionEntity>>> call(NoParams params) {
    return repository.fetchAllSewingOptions();
  }
}

class AddSewingOptionUseCase extends UseCase<void, SewingOptionEntity> {
  final SewingOptionsRepository repository;
  AddSewingOptionUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SewingOptionEntity params) {
    return repository.addSewingOption(params);
  }
}

class UpdateSewingOptionUseCase extends UseCase<void, SewingOptionEntity> {
  final SewingOptionsRepository repository;
  UpdateSewingOptionUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(SewingOptionEntity params) {
    return repository.updateSewingOption(params);
  }
}

class DeleteSewingOptionUseCase extends UseCase<void, int> {
  final SewingOptionsRepository repository;
  DeleteSewingOptionUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteSewingOption(id);
  }
}
