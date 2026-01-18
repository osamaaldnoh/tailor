import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/orders/domain/repositories/repositories.dart';
import 'package:tailoring/src/features/orders/domain/value_objects/order_summary.dart';

class ValidateOrderUseCase implements UseCase<bool, OrderSummary> {
  final OrderRepository repository;

  ValidateOrderUseCase(this.repository);

  @override
  Future<Either<Failure, bool>> call(OrderSummary orderSummary) async {
    return await repository.validateOrderData(orderSummary);
  }
}
