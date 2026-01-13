import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';

import '../repositories/repositories.dart';

class InitializeDefaultItemTypesUseCase
    extends UseCase<Unit, List<ItemsTypesEntity>> {
  final AppInitializationRepository repository;
  InitializeDefaultItemTypesUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(List<ItemsTypesEntity> params) {
    return repository.initializeDefaultItemTypes(params);
  }
}
