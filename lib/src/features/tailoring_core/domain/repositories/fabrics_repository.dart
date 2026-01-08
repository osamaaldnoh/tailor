import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/fabrics_entity.dart';

abstract class FabricsRepository {
  Future<Either<Failure, List<FabricsEntity>>> fetchAllFabrics();
  Future<Either<Failure, void>> addFabric(FabricsEntity entity);
  Future<Either<Failure, void>> updateFabric(FabricsEntity entity);
  Future<Either<Failure, void>> deleteFabric(int id);
  Future<Either<Failure, bool>> checkFabricCodeExists(
    String code, {
    int? excludeId,
  });
}
