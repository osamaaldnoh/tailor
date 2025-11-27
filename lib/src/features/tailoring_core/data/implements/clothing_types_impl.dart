import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/clothing_type_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/clothing_types_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/clothing_types_repository.dart';

class ClothingTypesRepositoryImpl implements ClothingTypesRepository {
  final ClothingTypesLocalDataSource localDataSource;

  ClothingTypesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ClothingTypeEntity>>>
  fetchAllClothingTypes() async {
    return fetchListOfDataFromLocalStorage<ClothingTypeEntity>(
      fetchFromLocal: localDataSource.fetchAllClothingTypes,
    );
  }

  @override
  Future<Either<Failure, void>> addClothingType(
    ClothingTypeEntity entity,
  ) async {
    try {
      final response = await localDataSource.addClothingType(
        ClothingTypeModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateClothingType(
    ClothingTypeEntity entity,
  ) async {
    try {
      final response = await localDataSource.updateClothingType(
        ClothingTypeModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteClothingType(int id) async {
    try {
      final response = await localDataSource.deleteClothingType(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
