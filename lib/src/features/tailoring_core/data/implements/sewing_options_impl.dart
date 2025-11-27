import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/sewing_option_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/sewing_options_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/sewing_options_repository.dart';

class SewingOptionsRepositoryImpl implements SewingOptionsRepository {
  final SewingOptionsLocalDataSource localDataSource;

  SewingOptionsRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<SewingOptionEntity>>>
  fetchAllSewingOptions() async {
    return fetchListOfDataFromLocalStorage<SewingOptionEntity>(
      fetchFromLocal: localDataSource.fetchAllSewingOptions,
    );
  }

  @override
  Future<Either<Failure, void>> addSewingOption(
    SewingOptionEntity entity,
  ) async {
    try {
      final response = await localDataSource.addSewingOption(
        SewingOptionModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateSewingOption(
    SewingOptionEntity entity,
  ) async {
    try {
      final response = await localDataSource.updateSewingOption(
        SewingOptionModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSewingOption(int id) async {
    try {
      final response = await localDataSource.deleteSewingOption(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
