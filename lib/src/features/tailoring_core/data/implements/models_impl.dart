import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/models_local_data_source.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/models_repository.dart';

class ModelsRepositoryImpl implements ModelsRepository {
  final ModelsLocalDataSource localDataSource;

  ModelsRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<ModelEntity>>> fetchAllModels() async {
    return fetchListOfDataFromLocalStorage<ModelEntity>(
      fetchFromLocal: localDataSource.fetchAllModels,
    );
  }

  @override
  Future<Either<Failure, void>> addModel(ModelEntity entity) async {
    try {
      final response = await localDataSource.addModel(
        ModelModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateModel(ModelEntity entity) async {
    try {
      final response = await localDataSource.updateModel(
        ModelModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteModel(int id) async {
    try {
      final response = await localDataSource.deleteModel(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
