import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_unit_repository.dart';

class FetchAllItemUnitUseCase extends UseCase<List<ItemUnitEntity>, NoParams> {
  final ItemUnitRepository repository;
  FetchAllItemUnitUseCase(this.repository);

  @override
  Future<Either<Failure, List<ItemUnitEntity>>> call(NoParams params) {
    return repository.fetchAllItemUnits();
  }
}

class AddItemUnitUseCase extends UseCase<void, ItemUnitEntity> {
  final ItemUnitRepository repository;
  AddItemUnitUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemUnitEntity params) {
    return repository.addItemUnit(params);
  }
}

class UpdateItemUnitUseCase extends UseCase<void, ItemUnitEntity> {
  final ItemUnitRepository repository;
  UpdateItemUnitUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemUnitEntity params) {
    return repository.updateItemUnit(params);
  }
}

class DeleteItemUnitUseCase extends UseCase<void, int> {
  final ItemUnitRepository repository;
  DeleteItemUnitUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteItemUnit(id);
  }
}
