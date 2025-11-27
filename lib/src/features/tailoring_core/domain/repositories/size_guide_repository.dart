import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';

abstract class SizeGuideRepository {
  Future<Either<Failure, List<SizeGuideEntity>>> fetchAllSizeGuides();
  Future<Either<Failure, void>> addSizeGuide(SizeGuideEntity entity);
  Future<Either<Failure, void>> updateSizeGuide(SizeGuideEntity entity);
  Future<Either<Failure, void>> deleteSizeGuide(int id);
}
