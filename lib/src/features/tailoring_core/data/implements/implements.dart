import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/utils/repository_helper.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/clothing_type_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_group_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/item_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_category_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/model_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/sewing_option_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/size_guide_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/models/unit_guide_model.dart';
import 'package:tailoring/src/features/tailoring_core/data/sources/sources.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/clothing_type_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/sewing_option_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/size_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/unit_guide_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/tailoring_core_repository.dart';

class TailoringCoreRepositoryImp implements TailoringCoreRepository {
  final TailoringCoreLocalDataSource localDataSource;

  TailoringCoreRepositoryImp({required this.localDataSource});

  // --- Get All ---
  @override
  Future<Either<Failure, List<ClothingTypeEntity>>>
  getAllClothingTypes() async {
    return fetchListOfDataFromLocalStorage<ClothingTypeEntity>(
      fetchFromLocal: localDataSource.getAllClothingTypes,
    );
  }

  @override
  Future<Either<Failure, List<ModelEntity>>> getAllModels() async {
    return fetchListOfDataFromLocalStorage<ModelEntity>(
      fetchFromLocal: localDataSource.getAllModels,
    );
  }

  @override
  Future<Either<Failure, List<ModelCategoryEntity>>>
  getAllModelCategories() async {
    return fetchListOfDataFromLocalStorage<ModelCategoryEntity>(
      fetchFromLocal: localDataSource.getAllModelCategories,
    );
  }

  @override
  Future<Either<Failure, List<SizeGuideEntity>>> getAllSizeGuides() async {
    return fetchListOfDataFromLocalStorage<SizeGuideEntity>(
      fetchFromLocal: localDataSource.getAllSizeGuides,
    );
  }

  @override
  Future<Either<Failure, List<SewingOptionEntity>>>
  getAllSewingOptions() async {
    return fetchListOfDataFromLocalStorage<SewingOptionEntity>(
      fetchFromLocal: localDataSource.getAllSewingOptions,
    );
  }

  @override
  Future<Either<Failure, List<UnitGuideEntity>>> getAllUnitGuides() async {
    return fetchListOfDataFromLocalStorage<UnitGuideEntity>(
      fetchFromLocal: localDataSource.getAllUnitGuides,
    );
  }

  @override
  Future<Either<Failure, List<ItemGroupEntity>>> getItemGroups() async {
    return fetchListOfDataFromLocalStorage<ItemGroupEntity>(
      fetchFromLocal: localDataSource.getItemGroups,
    );
  }

  @override
  Future<Either<Failure, List<ItemEntity>>> getItems() async {
    return fetchListOfDataFromLocalStorage<ItemEntity>(
      fetchFromLocal: localDataSource.getItems,
    );
  }

  // --- Add ---
  @override
  Future<Either<Failure, int>> addItem(ItemEntity entity) async {
    try {
      final response = await localDataSource.addItem(
        ItemModel.fromEntity(entity),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> addItemGroup(ItemGroupEntity entity) async {
    try {
      final response = await localDataSource.addItemGroup(
        ItemGroupModel.fromEntity(entity),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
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
  Future<Either<Failure, void>> addModelCategory(
    ModelCategoryEntity entity,
  ) async {
    try {
      final response = await localDataSource.addModelCategory(
        ModelCategoryModel.fromEntity(entity),
      );
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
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

  // --- Update ---
  @override
  Future<Either<Failure, bool>> updateItem(ItemEntity item) async {
    try {
      final response = await localDataSource.updateItem(
        ItemModel.fromEntity(item),
      );
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateItemGroup(ItemGroupEntity entity) async {
    try {
      final response = await localDataSource.updateItemGroup(
        ItemGroupModel.fromEntity(entity),
      );
      return Right(response);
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
  Future<Either<Failure, void>> updateModelCategory(
    ModelCategoryEntity entity,
  ) async {
    try {
      final response = await localDataSource.updateModelCategory(
        ModelCategoryModel.fromEntity(entity),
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

  // --- Delete ---
  @override
  Future<Either<Failure, int>> deletItemGroup(int id) async {
    try {
      final response = await localDataSource.deletItemGroup(id);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> deleteItem(int id) async {
    try {
      final response = await localDataSource.deleteItem(id);
      return Right(response);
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

  @override
  Future<Either<Failure, void>> deleteModel(int id) async {
    try {
      final response = await localDataSource.deleteModel(id);
      return Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteModelCategory(int id) async {
    try {
      final response = await localDataSource.deleteModelCategory(id);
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

  @override
  Future<Either<Failure, void>> deleteSewingOption(int id) async {
    try {
      final response = await localDataSource.deleteSewingOption(id);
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

//     import 'package:dartz/dartz.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/repositories/tailoring_core_repository.dart';
// import '../../../../core/error/failures.dart';
// import '../../domain/entities/clothing_type_entity.dart';
// import '../../domain/entities/model_entity.dart';
// import '../../domain/entities/model_category_entity.dart';
// import '../../domain/entities/size_guide_entity.dart';
// import '../../domain/entities/sewing_option_entity.dart';
// import '../../domain/entities/unit_guide_entity.dart';

// class TailoringCoreRepositoryImp implements TailoringCoreRepository {
//   final tailoringLocalDataSource localDataSource;

//   tailoringCoreRepositoryImp(this.localDataSource);

//   @override
//   Future<Either<Failure, List<ClothingTypeEntity>>> getAllClothingTypes() async {
//     try {
//       final result = await localDataSource.getAllClothingTypes();
//       return Right(result);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, List<ModelEntity>>> getAllModels() async {
//     try {
//       final result = await localDataSource.getAllModels();
//       return Right(result);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, List<ModelCategoryEntity>>> getAllModelCategories() async {
//     try {
//       final result = await localDataSource.getAllModelCategories();
//       return Right(result);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, List<SizeGuideEntity>>> getAllSizeGuides() async {
//     try {
//       final result = await localDataSource.getAllSizeGuides();
//       return Right(result);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, List<SewingOptionEntity>>> getAllSewingOptions() async {
//     try {
//       final result = await localDataSource.getAllSewingOptions();
//       return Right(result);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, List<UnitGuideEntity>>> getAllUnitGuides() async {
//     try {
//       final result = await localDataSource.getAllUnitGuides();
//       return Right(result);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   // --- Add / Update / Delete (نفس النمط) ---
//   @override
//   Future<Either<Failure, void>> addClothingType(ClothingTypeEntity entity) async {
//     try {
//       await localDataSource.addClothingType(entity);
//       return const Right(null);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, void>> updateClothingType(ClothingTypeEntity entity) async {
//     try {
//       await localDataSource.updateClothingType(entity);
//       return const Right(null);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

//   @override
//   Future<Either<Failure, void>> deleteClothingType(int id) async {
//     try {
//       await localDataSource.deleteClothingType(id);
//       return const Right(null);
//     } catch (e) {
//       return Left(DatabaseFailure(e.toString()));
//     }
//   }

// }
