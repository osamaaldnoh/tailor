import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/size_guide_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/size_guides_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/size_guide_repository.dart';

class SizeGuidesRepositoryImpl implements SizeGuideRepository {
  final SizeGuidesLocalDataSource localDataSource;

  SizeGuidesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<SizeGuideEntity>>> fetchAllSizeGuides() async {
    return fetchListOfDataFromLocalStorage<SizeGuideEntity>(
      fetchFromLocal: localDataSource.fetchAllSizeGuides,
    );
  }

  @override
  Future<Either<Failure, void>> addSizeGuide(SizeGuideEntity entity) async {
    try {
      final response = await localDataSource.addSizeGuide(
        SizeGuideModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateSizeGuide(SizeGuideEntity entity) async {
    try {
      final response = await localDataSource.updateSizeGuide(
        SizeGuideModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSizeGuide(int id) async {
    try {
      final response = await localDataSource.deleteSizeGuide(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
