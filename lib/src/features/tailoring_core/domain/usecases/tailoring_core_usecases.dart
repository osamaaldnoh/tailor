// import 'package:dartz/dartz.dart';
// import 'package:tailoring/src/core/usecases/no_params.dart';
// import 'package:tailoring/src/core/usecases/usecase.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/repositories/tailoring_core_repository.dart';
// import '../../../../core/error/failures.dart';
// import '../entities/clothing_type_entity.dart';
// import '../entities/model_entity.dart';
// import '../entities/model_category_entity.dart';
// import '../entities/size_guide_entity.dart';
// import '../entities/sewing_option_entity.dart';
// import '../entities/unit_guide_entity.dart';

// /// --------------------
// /// GET ALL USECASES
// /// --------------------

// class GetItemsUseCase extends UseCase<List<ItemEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetItemsUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<ItemEntity>>> call(NoParams params) {
//     return repository.getItems();
//   }
// }

// class GetItemGroupsUseCase extends UseCase<List<ItemGroupEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetItemGroupsUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<ItemGroupEntity>>> call(NoParams params) {
//     return repository.getItemGroups();
//   }
// }

// class GetAllClothingTypesUseCase
//     extends UseCase<List<ClothingTypeEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetAllClothingTypesUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<ClothingTypeEntity>>> call(NoParams params) {
//     return repository.getAllClothingTypes();
//   }
// }

// class GetAllModelsUseCase extends UseCase<List<ModelEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetAllModelsUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<ModelEntity>>> call(NoParams params) {
//     return repository.getAllModels();
//   }
// }

// class GetAllModelCategoriesUseCase
//     extends UseCase<List<ModelCategoryEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetAllModelCategoriesUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<ModelCategoryEntity>>> call(NoParams params) {
//     return repository.getAllModelCategories();
//   }
// }

// class GetAllSizeGuidesUseCase extends UseCase<List<SizeGuideEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetAllSizeGuidesUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<SizeGuideEntity>>> call(NoParams params) {
//     return repository.getAllSizeGuides();
//   }
// }

// class GetAllSewingOptionsUseCase
//     extends UseCase<List<SewingOptionEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetAllSewingOptionsUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<SewingOptionEntity>>> call(NoParams params) {
//     return repository.getAllSewingOptions();
//   }
// }

// class GetAllUnitGuidesUseCase extends UseCase<List<UnitGuideEntity>, NoParams> {
//   final TailoringCoreRepository repository;
//   GetAllUnitGuidesUseCase(this.repository);

//   @override
//   Future<Either<Failure, List<UnitGuideEntity>>> call(NoParams params) {
//     return repository.getAllUnitGuides();
//   }
// }

// /// --------------------
// /// ADD USECASES
// /// --------------------
// class AddItemUseCase extends UseCase<void, ItemEntity> {
//   final TailoringCoreRepository repository;
//   AddItemUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ItemEntity params) {
//     return repository.addItem(params);
//   }
// }

// class AddItemGroupUseCase extends UseCase<void, ItemGroupEntity> {
//   final TailoringCoreRepository repository;
//   AddItemGroupUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ItemGroupEntity params) {
//     return repository.addItemGroup(params);
//   }
// }

// class AddClothingTypeUseCase extends UseCase<void, ClothingTypeEntity> {
//   final TailoringCoreRepository repository;
//   AddClothingTypeUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ClothingTypeEntity params) {
//     return repository.addClothingType(params);
//   }
// }

// class AddModelUseCase extends UseCase<void, ModelEntity> {
//   final TailoringCoreRepository repository;
//   AddModelUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ModelEntity params) {
//     return repository.addModel(params);
//   }
// }

// class AddModelCategoryUseCase extends UseCase<void, ModelCategoryEntity> {
//   final TailoringCoreRepository repository;
//   AddModelCategoryUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ModelCategoryEntity params) {
//     return repository.addModelCategory(params);
//   }
// }

// class AddSizeGuideUseCase extends UseCase<void, SizeGuideEntity> {
//   final TailoringCoreRepository repository;
//   AddSizeGuideUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(SizeGuideEntity params) {
//     return repository.addSizeGuide(params);
//   }
// }

// class AddSewingOptionUseCase extends UseCase<void, SewingOptionEntity> {
//   final TailoringCoreRepository repository;
//   AddSewingOptionUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(SewingOptionEntity params) {
//     return repository.addSewingOption(params);
//   }
// }

// class AddUnitGuideUseCase extends UseCase<void, UnitGuideEntity> {
//   final TailoringCoreRepository repository;
//   AddUnitGuideUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(UnitGuideEntity params) {
//     return repository.addUnitGuide(params);
//   }
// }

// /// --------------------
// /// UPDATE USECASES
// /// --------------------
// class UpdateItemUseCase extends UseCase<void, ItemEntity> {
//   final TailoringCoreRepository repository;
//   UpdateItemUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ItemEntity params) {
//     return repository.updateItem(params);
//   }
// }

// class UpdateItemGroupUseCase extends UseCase<void, ItemGroupEntity> {
//   final TailoringCoreRepository repository;
//   UpdateItemGroupUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ItemGroupEntity params) {
//     return repository.updateItemGroup(params);
//   }
// }

// class UpdateClothingTypeUseCase extends UseCase<void, ClothingTypeEntity> {
//   final TailoringCoreRepository repository;
//   UpdateClothingTypeUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ClothingTypeEntity params) {
//     return repository.updateClothingType(params);
//   }
// }

// class UpdateModelUseCase extends UseCase<void, ModelEntity> {
//   final TailoringCoreRepository repository;
//   UpdateModelUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ModelEntity params) {
//     return repository.updateModel(params);
//   }
// }

// class UpdateModelCategoryUseCase extends UseCase<void, ModelCategoryEntity> {
//   final TailoringCoreRepository repository;
//   UpdateModelCategoryUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(ModelCategoryEntity params) {
//     return repository.updateModelCategory(params);
//   }
// }

// class UpdateSizeGuideUseCase extends UseCase<void, SizeGuideEntity> {
//   final TailoringCoreRepository repository;
//   UpdateSizeGuideUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(SizeGuideEntity params) {
//     return repository.updateSizeGuide(params);
//   }
// }

// class UpdateSewingOptionUseCase extends UseCase<void, SewingOptionEntity> {
//   final TailoringCoreRepository repository;
//   UpdateSewingOptionUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(SewingOptionEntity params) {
//     return repository.updateSewingOption(params);
//   }
// }

// class UpdateUnitGuideUseCase extends UseCase<void, UnitGuideEntity> {
//   final TailoringCoreRepository repository;
//   UpdateUnitGuideUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(UnitGuideEntity params) {
//     return repository.updateUnitGuide(params);
//   }
// }

// /// --------------------
// /// DELETE USECASES
// /// --------------------

// class DeleteItemUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteItemUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deleteItem(id);
//   }
// }

// class DeleteItemGroupUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteItemGroupUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deletItemGroup(id);
//   }
// }

// class DeleteClothingTypeUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteClothingTypeUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deleteClothingType(id);
//   }
// }

// class DeleteModelUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteModelUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deleteModel(id);
//   }
// }

// class DeleteModelCategoryUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteModelCategoryUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deleteModelCategory(id);
//   }
// }

// class DeleteSizeGuideUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteSizeGuideUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deleteSizeGuide(id);
//   }
// }

// class DeleteSewingOptionUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteSewingOptionUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deleteSewingOption(id);
//   }
// }

// class DeleteUnitGuideUseCase extends UseCase<void, int> {
//   final TailoringCoreRepository repository;
//   DeleteUnitGuideUseCase(this.repository);

//   @override
//   Future<Either<Failure, void>> call(int id) {
//     return repository.deleteUnitGuide(id);
//   }
// }
