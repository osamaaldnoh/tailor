import 'package:dartz/dartz.dart';
import 'package:tailoring/src/core/error/failures.dart';
import 'package:tailoring/src/features/orders/domain/value_objects/order_summary.dart';

abstract class OrderRepository {
  // إنشاء طلب جديد
  Future<Either<Failure, int>> createOrder(OrderSummary orderSummary);

  // التحقق من صحة البيانات قبل الحفظ
  Future<Either<Failure, bool>> validateOrderData(OrderSummary orderSummary);

  // تحديث حالة الطلب
  Future<Either<Failure, Unit>> updateOrderStatus(int orderId, int status);

  // جلب ملخص الطلب
  Future<Either<Failure, OrderSummary>> getOrderSummary(int orderId);

  // التحقق من صحة البيانات قبل الحفظ
}

// import 'package:dartz/dartz.dart';
// import 'package:tailoring/src/core/error/failures.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity.dart';

// abstract class OrderRepository {
//   // إنشاء طلب جديد
//   Future<Either<Failure, int>> createOrder({
//     required OrderBillEntity bill,
//     required List<OrderDetailEntity> details,
//     required List<OrderSizeEntity> sizes,
//     required List<OrderModelEntity> models,
//     required List<OrderOptionEntity> options,
//   });

//   // الحصول على جميع الطلبات
//   Future<Either<Failure, List<OrderBillEntity>>> getOrders();

//   // الحصول على طلب محدد
//   Future<Either<Failure, OrderBillEntity?>> getOrderById(int id);

//   // الحصول على تفاصيل الطلب
//   Future<Either<Failure, List<OrderDetailEntity>>> getOrderDetails(int billId);
//   Future<Either<Failure, List<OrderSizeEntity>>> getOrderSizes(int billId);
//   Future<Either<Failure, List<OrderModelEntity>>> getOrderModels(int billId);
//   Future<Either<Failure, List<OrderOptionEntity>>> getOrderOptions(int billId);

//   // تحديث حالة الطلب
//   Future<Either<Failure, bool>> updateOrderStatus(int orderId, int status);

//   // حذف طلب
//   Future<Either<Failure, bool>> deleteOrder(int orderId);

//   // إحصائيات
//   Future<Either<Failure, int>> getOrdersCount();
//   Future<Either<Failure, double>> getTotalRevenue();
//   Future<Either<Failure, Map<String, dynamic>>> getOrdersSummary();

//   // الحصول على طلبات العميل
//   Future<Either<Failure, List<OrderBillEntity>>> getCustomerOrders(
//     int customerId,
//   );

//   // البحث
//   Future<Either<Failure, List<OrderBillEntity>>> searchOrders(String query);
// }
