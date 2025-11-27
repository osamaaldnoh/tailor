import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/unit_guide_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/unit_guides_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/unit_guides_repository.dart';

class UnitGuidesRepositoryImpl implements UnitGuidesRepository {
  final UnitGuidesLocalDataSource localDataSource;

  UnitGuidesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<UnitGuideEntity>>> fetchAllUnitGuides() async {
    return fetchListOfDataFromLocalStorage<UnitGuideEntity>(
      fetchFromLocal: localDataSource.fetchAllUnitGuides,
    );
  }

  @override
  Future<Either<Failure, void>> addUnitGuide(UnitGuideEntity entity) async {
    try {
      final response = await localDataSource.addUnitGuide(
        UnitGuideModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUnitGuide(UnitGuideEntity entity) async {
    try {
      final response = await localDataSource.updateUnitGuide(
        UnitGuideModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUnitGuide(int id) async {
    try {
      final response = await localDataSource.deleteUnitGuide(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
