import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';

abstract class ModelsRepository {
  Future<Either<Failure, List<ModelEntity>>> fetchAllModels();
  Future<Either<Failure, void>> addModel(ModelEntity entity);
  Future<Either<Failure, void>> updateModel(ModelEntity entity);
  Future<Either<Failure, void>> deleteModel(int id);
}
