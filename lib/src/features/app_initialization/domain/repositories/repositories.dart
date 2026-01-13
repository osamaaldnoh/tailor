import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';

abstract class AppInitializationRepository {
  Future<Either<Failure, Unit>> initializeDefaultItemTypes(
    List<ItemsTypesEntity> entity,
  );
}
