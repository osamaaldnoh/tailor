// import 'package:dartz/dartz.dart';
// import 'package:tailoring/src/core/error/failure.dart';
// import 'package:tailoring/src/features/orders/data/datasources/order_local_data_source.dart';
// import 'package:tailoring/src/features/orders/data/models/order_bill_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_detail_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_model_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_option_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_size_model.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_bill_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
// import 'package:tailoring/src/features/orders/domain/repositories/order_repository.dart';

// class OrderRepositoryImpl implements OrderRepository {
//   final OrderLocalDataSource localDataSource;

//   OrderRepositoryImpl({required this.localDataSource});

//   // ========== Create Order ==========
//   @override
//   Future<Either<Failure, int>> createOrder({
//     required OrderBillEntity bill,
//     required List<OrderDetailEntity> details,
//     required List<OrderSizeEntity> sizes,
//     required List<OrderModelEntity> models,
//     required List<OrderOptionEntity> options,
//   }) async {
//     try {
//       final billModel = OrderBillModel.fromEntity(bill);
//       final detailModels = details.map(OrderDetailModel.fromEntity).toList();
//       final sizeModels = sizes.map(OrderSizeModel.fromEntity).toList();
//       final modelModels = models.map(OrderModelModel.fromEntity).toList();
//       final optionModels = options.map(OrderOptionModel.fromEntity).toList();

//       final orderId = await localDataSource.createCompleteOrder(
//         bill: billModel,
//         details: detailModels,
//         sizes: sizeModels,
//         models: modelModels,
//         options: optionModels,
//       );

//       return Right(orderId);
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to create order: $e'));
//     }
//   }

//   // ========== Get Orders ==========
//   @override
//   Future<Either<Failure, List<OrderBillEntity>>> getOrders() async {
//     try {
//       final orders = await localDataSource.getAllOrders();
//       return Right(orders.map((model) => model.toEntity()).toList());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get orders: $e'));
//     }
//   }

//   @override
//   Future<Either<Failure, OrderBillEntity?>> getOrderById(int id) async {
//     try {
//       final order = await localDataSource.getOrderBillById(id);
//       return Right(order?.toEntity());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get order by id: $e'));
//     }
//   }

//   // ========== Get Order Details ==========
//   @override
//   Future<Either<Failure, List<OrderDetailEntity>>> getOrderDetails(int billId) async {
//     try {
//       final details = await localDataSource.getDetailsByBillId(billId);
//       return Right(details.map((model) => model.toEntity()).toList());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get order details: $e'));
//     }
//   }

//   @override
//   Future<Either<Failure, List<OrderSizeEntity>>> getOrderSizes(int billId) async {
//     try {
//       final sizes = await localDataSource.getSizesByBillId(billId);
//       return Right(sizes.map((model) => model.toEntity()).toList());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get order sizes: $e'));
//     }
//   }

//   @override
//   Future<Either<Failure, List<OrderModelEntity>>> getOrderModels(int billId) async {
//     try {
//       final models = await localDataSource.getModelsByBillId(billId);
//       return Right(models.map((model) => model.toEntity()).toList());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get order models: $e'));
//     }
//   }

//   @override
//   Future<Either<Failure, List<OrderOptionEntity>>> getOrderOptions(int billId) async {
//     try {
//       final options = await localDataSource.getOptionsByBillId(billId);
//       return Right(options.map((model) => model.toEntity()).toList());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get order options: $e'));
//     }
//   }

//   // ========== Update Order ==========
//   @override
//   Future<Either<Failure, bool>> updateOrderStatus(int orderId, int status) async {
//     try {
//       final success = await localDataSource.updateOrderStatus(orderId, status);
//       return Right(success);
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to update order status: $e'));
//     }
//   }

//   // ========== Delete Order ==========
//   @override
//   Future<Either<Failure, bool>> deleteOrder(int orderId) async {
//     try {
//       // حذف جميع التفاصيل المرتبطة أولاً
//       await localDataSource.deleteOrderDetails(orderId);
//       await localDataSource.deleteOrderSizes(orderId);
//       await localDataSource.deleteOrderModels(orderId);
//       await localDataSource.deleteOrderOptions(orderId);
      
//       // ثم حذف الفاتورة
//       final success = await localDataSource.deleteOrderBill(orderId);
//       return Right(success);
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to delete order: $e'));
//     }
//   }

//   // ========== Statistics ==========
//   @override
//   Future<Either<Failure, int>> getOrdersCount() async {
//     try {
//       final count = await localDataSource.getTotalOrdersCount();
//       return Right(count);
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get orders count: $e'));
//     }
//   }

//   @override
//   Future<Either<Failure, double>> getTotalRevenue() async {
//     try {
//       final revenue = await localDataSource.getTotalOrdersRevenue();
//       return Right(revenue);
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get total revenue: $e'));
//     }
//   }

//   @override
//   Future<Either<Failure, Map<String, dynamic>>> getOrdersSummary() async {
//     try {
//       final summary = await localDataSource.getOrdersStatistics();
//       return Right(summary);
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get orders summary: $e'));
//     }
//   }

//   // ========== Customer Orders ==========
//   @override
//   Future<Either<Failure, List<OrderBillEntity>>> getCustomerOrders(int customerId) async {
//     try {
//       final orders = await localDataSource.getOrdersByCustomerId(customerId);
//       return Right(orders.map((model) => model.toEntity()).toList());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to get customer orders: $e'));
//     }
//   }

//   // ========== Search Orders ==========
//   @override
//   Future<Either<Failure, List<OrderBillEntity>>> searchOrders(String query) async {
//     try {
//       final orders = await localDataSource.getAllOrders(searchQuery: query);
//       return Right(orders.map((model) => model.toEntity()).toList());
//     } catch (e) {
//       return Left(DatabaseFailure(message: 'Failed to search orders: $e'));
//     }
//   }
// }