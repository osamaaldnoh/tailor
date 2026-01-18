import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/core/usecases/usecase.dart';
import 'package:tailoring/src/features/orders/domain/repositories/repositories.dart';
import 'package:tailoring/src/features/orders/domain/value_objects/order_summary.dart';

class CreateOrderUseCase implements UseCase<int, OrderSummary> {
  final OrderRepository repository;

  CreateOrderUseCase(this.repository);

  @override
  Future<Either<Failure, int>> call(OrderSummary orderSummary) async {
    // التحقق من صحة البيانات قبل الإنشاء
    final validationResult = await repository.validateOrderData(orderSummary);

    return await validationResult.fold((failure) => Left(failure), (
      isValid,
    ) async {
      if (!isValid) {
        return Left(ValidationFailure('بيانات الطلب غير صالحة'));
      }
      return await repository.createOrder(orderSummary);
    });
  }
}

// import 'package:dartz/dartz.dart';
// import 'package:tailoring/src/core/error/failures.dart';
// import 'package:tailoring/src/core/usecases/usecase.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity.dart';
// import 'package:tailoring/src/features/orders/domain/repositories/repositories.dart';

// class CreateOrderUseCase implements UseCase<int, CreateOrderParams> {
//   final OrderRepository repository;

//   CreateOrderUseCase(this.repository);

//   @override
//   Future<Either<Failure, int>> call(CreateOrderParams params) {
//     return repository.createOrder(
//       bill: params.bill,
//       details: params.details,
//       sizes: params.sizes,
//       models: params.models,
//       options: params.options,
//     );
//   }
// }

// class CreateOrderParams {
//   final OrderBillEntity bill;
//   final List<OrderDetailEntity> details;
//   final List<OrderSizeEntity> sizes;
//   final List<OrderModelEntity> models;
//   final List<OrderOptionEntity> options;

//   CreateOrderParams({
//     required this.bill,
//     required this.details,
//     required this.sizes,
//     required this.models,
//     required this.options,
//   });
// }
