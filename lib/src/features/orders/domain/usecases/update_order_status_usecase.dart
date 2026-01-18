// import 'package:dartz/dartz.dart';
// import 'package:tailoring/src/core/error/failures.dart';
// import 'package:tailoring/src/core/usecases/usecase.dart';
// import 'package:tailoring/src/features/orders/domain/repositories/repositories.dart';

// class UpdateOrderStatusUseCase
//     implements UseCase<bool, UpdateOrderStatusParams> {
//   final OrderRepository repository;

//   UpdateOrderStatusUseCase(this.repository);

//   @override
//   Future<Either<Failure, bool>> call(UpdateOrderStatusParams params) async {
//     return await repository.updateOrderStatus(params.orderId, params.status);
//   }
// }

// class UpdateOrderStatusParams {
//   final int orderId;
//   final int status;

//   UpdateOrderStatusParams({required this.orderId, required this.status});
// }
