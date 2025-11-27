import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_group_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_group_repository.dart';

class FetchAllItemGroupsUseCase
    extends UseCase<List<ItemGroupEntity>, NoParams> {
  final ItemGroupRepository repository;
  FetchAllItemGroupsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ItemGroupEntity>>> call(NoParams params) {
    return repository.fetchAllItemGroups();
  }
}

class AddItemGroupUseCase extends UseCase<void, ItemGroupEntity> {
  final ItemGroupRepository repository;
  AddItemGroupUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemGroupEntity params) {
    return repository.addItemGroup(params);
  }
}

class UpdateItemGroupUseCase extends UseCase<void, ItemGroupEntity> {
  final ItemGroupRepository repository;
  UpdateItemGroupUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemGroupEntity params) {
    return repository.updateItemGroup(params);
  }
}

class DeleteItemGroupUseCase extends UseCase<void, int> {
  final ItemGroupRepository repository;
  DeleteItemGroupUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteItemGroup(id);
  }
}
