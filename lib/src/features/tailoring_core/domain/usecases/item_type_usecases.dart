import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/items_types_repository.dart';

class FetchAllItemTypesUseCase
    extends UseCase<List<ItemsTypesEntity>, NoParams> {
  final ItemsTypesRepository repository;
  FetchAllItemTypesUseCase(this.repository);

  @override
  Future<Either<Failure, List<ItemsTypesEntity>>> call(NoParams params) {
    return repository.fetchAllItemsTypes();
  }
}

class AddItemTypeUseCase extends UseCase<void, ItemsTypesEntity> {
  final ItemsTypesRepository repository;
  AddItemTypeUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemsTypesEntity params) {
    return repository.addItemType(params);
  }
}

class UpdateItemTypeUseCase extends UseCase<void, ItemsTypesEntity> {
  final ItemsTypesRepository repository;
  UpdateItemTypeUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemsTypesEntity params) {
    return repository.updateItemType(params);
  }
}

class DeleteItemTypeUseCase extends UseCase<void, int> {
  final ItemsTypesRepository repository;
  DeleteItemTypeUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteItemType(id);
  }
}
