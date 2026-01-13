import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/model_convert.dart';
import 'package:tailoring/src/features/app_initialization/data/sources/sources.dart';
import 'package:tailoring/src/features/app_initialization/domain/repositories/repositories.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/items_types_model.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';

class AppInitializationRepositoryImpl implements AppInitializationRepository {
  final AppInitializationLocalDataSource localDataSource;

  AppInitializationRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, Unit>> initializeDefaultItemTypes(
    List<ItemsTypesEntity> entities,
  ) async {
    try {
      final models = ModelConverter.fromEntityList(
        entities,
        (entity) => ItemsTypesModel.fromEntity(entity),
      );

      final response = await localDataSource.initializeDefaultItemTypes(models);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
    // import '../sources/sources.dart';
    // import '../../domain/repositories/repositories.dart';
    
    // class MainRepositoryImp implements MainRepository{

    //     final MainRemoteDataSource remoteDataSource;
    //     MainRepositoryImp({required this.remoteDataSource});
      
    //     // ... example ...
    //     //
    //     // Future<User> getUser(String userId) async {
    //     //     return remoteDataSource.getUser(userId);
    //     //   }
    //     // ...
    // }
    