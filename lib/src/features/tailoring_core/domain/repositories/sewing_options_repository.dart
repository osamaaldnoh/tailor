import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';

abstract class SewingOptionsRepository {
  Future<Either<Failure, void>> deleteSewingOption(int id);
  Future<Either<Failure, void>> updateSewingOption(SewingOptionEntity entity);
  Future<Either<Failure, void>> addSewingOption(SewingOptionEntity entity);
  Future<Either<Failure, List<SewingOptionEntity>>> fetchAllSewingOptions();
}
