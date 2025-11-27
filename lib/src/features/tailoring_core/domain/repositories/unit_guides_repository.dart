import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';

abstract class UnitGuidesRepository {
  Future<Either<Failure, List<UnitGuideEntity>>> fetchAllUnitGuides();

  Future<Either<Failure, void>> addUnitGuide(UnitGuideEntity entity);

  Future<Either<Failure, void>> updateUnitGuide(UnitGuideEntity entity);
  Future<Either<Failure, void>> deleteUnitGuide(int id);
}
