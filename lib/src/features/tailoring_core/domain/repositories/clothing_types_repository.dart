import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';

abstract class ClothingTypesRepository {
  Future<Either<Failure, List<ClothingTypeEntity>>> fetchAllClothingTypes();
  Future<Either<Failure, void>> addClothingType(ClothingTypeEntity entity);
  Future<Either<Failure, void>> updateClothingType(ClothingTypeEntity entity);
  Future<Either<Failure, void>> deleteClothingType(int id);
}
