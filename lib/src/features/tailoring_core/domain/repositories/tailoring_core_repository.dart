import 'package:dartz/dartz.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import '../../../../core/error/failures.dart';
import '../entities/clothing_type_entity.dart';
import '../entities/model_entity.dart';
import '../entities/model_category_entity.dart';
import '../entities/size_guide_entity.dart';
import '../entities/sewing_option_entity.dart';
import '../entities/unit_guide_entity.dart';

abstract class TailoringCoreRepository {
  // --- Get All ---
  Future<Either<Failure, List<ClothingTypeEntity>>> getAllClothingTypes();
  Future<Either<Failure, List<ModelEntity>>> getAllModels();
  Future<Either<Failure, List<ModelCategoryEntity>>> getAllModelCategories();
  Future<Either<Failure, List<SizeGuideEntity>>> getAllSizeGuides();
  Future<Either<Failure, List<SewingOptionEntity>>> getAllSewingOptions();
  Future<Either<Failure, List<UnitGuideEntity>>> getAllUnitGuides();
  Future<Either<Failure, List<ItemGroupEntity>>> getItemGroups();

  Future<Either<Failure, List<ItemEntity>>> getItems();

  // --- Add ---
  Future<Either<Failure, int>> addItem(ItemEntity entity);
  Future<Either<Failure, int>> addItemGroup(ItemGroupEntity entity);
  Future<Either<Failure, void>> addClothingType(ClothingTypeEntity entity);
  Future<Either<Failure, void>> addModel(ModelEntity entity);
  Future<Either<Failure, void>> addModelCategory(ModelCategoryEntity entity);
  Future<Either<Failure, void>> addSizeGuide(SizeGuideEntity entity);
  Future<Either<Failure, void>> addSewingOption(SewingOptionEntity entity);
  Future<Either<Failure, void>> addUnitGuide(UnitGuideEntity entity);

  // --- Update ---

  Future<Either<Failure, bool>> updateItem(ItemEntity item);
  Future<Either<Failure, bool>> updateItemGroup(ItemGroupEntity entity);
  Future<Either<Failure, void>> updateClothingType(ClothingTypeEntity entity);
  Future<Either<Failure, void>> updateModel(ModelEntity entity);
  Future<Either<Failure, void>> updateModelCategory(ModelCategoryEntity entity);
  Future<Either<Failure, void>> updateSizeGuide(SizeGuideEntity entity);
  Future<Either<Failure, void>> updateSewingOption(SewingOptionEntity entity);
  Future<Either<Failure, void>> updateUnitGuide(UnitGuideEntity entity);

  // --- Delete ---
  Future<Either<Failure, int>> deletItemGroup(int id);
  Future<Either<Failure, int>> deleteItem(int id);

  Future<Either<Failure, void>> deleteClothingType(int id);
  Future<Either<Failure, void>> deleteModel(int id);
  Future<Either<Failure, void>> deleteModelCategory(int id);
  Future<Either<Failure, void>> deleteSizeGuide(int id);
  Future<Either<Failure, void>> deleteSewingOption(int id);
  Future<Either<Failure, void>> deleteUnitGuide(int id);
}
