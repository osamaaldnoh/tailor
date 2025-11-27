import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/no_params.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_with_units_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/repositories/item_repository.dart';

class FetchAllItemsUseCase extends UseCase<List<ItemEntity>, NoParams> {
  final ItemRepository repository;
  FetchAllItemsUseCase(this.repository);

  @override
  Future<Either<Failure, List<ItemEntity>>> call(NoParams params) {
    return repository.fetchAllItems();
  }
}

class FetchItemCodeUsecases extends UseCase<int, int> {
  final ItemRepository repository;

  FetchItemCodeUsecases({required this.repository});

  @override
  Future<Either<Failure, int>> call(int? params) async {
    return repository.fetchItemCode(params);
  }
}

class AddItemUseCase extends UseCase<void, ItemWithUnits> {
  final ItemRepository repository;
  AddItemUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemWithUnits params) {
    return repository.addItem(params);
  }
}

class UpdateItemUseCase extends UseCase<void, ItemEntity> {
  final ItemRepository repository;
  UpdateItemUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ItemEntity params) {
    return repository.updateItem(params);
  }
}

class DeleteItemUseCase extends UseCase<void, int> {
  final ItemRepository repository;
  DeleteItemUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(int id) {
    return repository.deleteItem(id);
  }
}
