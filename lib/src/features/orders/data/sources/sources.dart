// import 'package:drift/drift.dart';
// import 'package:tailoring/src/core/error/app_exceptions.dart';
// import 'package:tailoring/src/core/services/db/app_db.dart';
// import 'package:tailoring/src/features/orders/data/models/order_bill_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_detail_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_model_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_option_model.dart';
// import 'package:tailoring/src/features/orders/data/models/order_size_model.dart';

// abstract class OrderLocalDataSource {
//   // ========== CRUD Operations ==========
  
//   // Create
//   Future<int> createOrderBill(OrderBillModel bill);
//   Future<void> createOrderDetails(List<OrderDetailModel> details);
//   Future<void> createOrderSizes(List<OrderSizeModel> sizes);
//   Future<void> createOrderModels(List<OrderModelModel> models);
//   Future<void> createOrderOptions(List<OrderOptionModel> options);
  
//   // Read
//   Future<List<OrderBillModel>> getAllOrders({String? searchQuery});
//   Future<OrderBillModel?> getOrderBillById(int id);
//   Future<List<OrderDetailModel>> getDetailsByBillId(int billId);
//   Future<List<OrderSizeModel>> getSizesByBillId(int billId);
//   Future<List<OrderModelModel>> getModelsByBillId(int billId);
//   Future<List<OrderOptionModel>> getOptionsByBillId(int billId);
  
//   // Update
//   Future<bool> updateOrderBill(OrderBillModel bill);
//   Future<bool> updateOrderStatus(int orderId, int status);
  
//   // Delete
//   Future<bool> deleteOrderBill(int id);
//   Future<bool> deleteOrderDetails(int billId);
//   Future<bool> deleteOrderSizes(int billId);
//   Future<bool> deleteOrderModels(int billId);
//   Future<bool> deleteOrderOptions(int billId);
  
//   // ========== Transactions ==========
//   Future<int> createCompleteOrder({
//     required OrderBillModel bill,
//     required List<OrderDetailModel> details,
//     required List<OrderSizeModel> sizes,
//     required List<OrderModelModel> models,
//     required List<OrderOptionModel> options,
//   });
  
//   Future<Map<String, dynamic>> getCompleteOrder(int orderId);
  
//   // ========== Statistics ==========
//   Future<int> getTotalOrdersCount();
//   Future<double> getTotalOrdersRevenue();
//   Future<Map<String, dynamic>> getOrdersStatistics();
  
//   // ========== Customer Orders ==========
//   Future<List<OrderBillModel>> getOrdersByCustomerId(int customerId);
// }

// class OrderLocalDataSourceImpl implements OrderLocalDataSource {
//   final AppDatabase _db;

//   OrderLocalDataSourceImpl({required AppDatabase db}) : _db = db;

//   // ========== Create Operations ==========
//   @override
//   Future<int> createOrderBill(OrderBillModel bill) async {
//     try {
//       final companion = bill.toCompanion(false);
//       return await _db.saveSingle(_db.orderBillTable, companion);
//     } catch (e) {
//       throw LocalDBException('Failed to create order bill: $e');
//     }
//   }

//   @override
//   Future<void> createOrderDetails(List<OrderDetailModel> details) async {
//     try {
//       final companions = details.map((detail) => detail.toCompanion()).toList();
//       await _db.saveAll(_db.orderDetailTable, companions);
//     } catch (e) {
//       throw LocalDBException('Failed to create order details: $e');
//     }
//   }

//   @override
//   Future<void> createOrderSizes(List<OrderSizeModel> sizes) async {
//     try {
//       final companions = sizes.map((size) => size.toCompanion()).toList();
//       await _db.saveAll(_db.orderSizeTable, companions);
//     } catch (e) {
//       throw LocalDBException('Failed to create order sizes: $e');
//     }
//   }

//   @override
//   Future<void> createOrderModels(List<OrderModelModel> models) async {
//     try {
//       final companions = models.map((model) => model.toCompanion()).toList();
//       await _db.saveAll(_db.orderModelTable, companions);
//     } catch (e) {
//       throw LocalDBException('Failed to create order models: $e');
//     }
//   }

//   @override
//   Future<void> createOrderOptions(List<OrderOptionModel> options) async {
//     try {
//       final companions = options.map((option) => option.toCompanion()).toList();
//       await _db.saveAll(_db.orderOptionTable, companions);
//     } catch (e) {
//       throw LocalDBException('Failed to create order options: $e');
//     }
//   }

//   // ========== Read Operations ==========
//   @override
//   Future<List<OrderBillModel>> getAllOrders({String? searchQuery}) async {
//     try {
//       var query = _db.select(_db.orderBillTable)
//         ..orderBy(<OrderBillModel>[OrderingTerm.desc(_db.orderBillTable.createdAt)]);

//       if (searchQuery != null && searchQuery.isNotEmpty) {
//         query = query.where((tbl) => tbl.notes.like('%$searchQuery%'));
//       }

//       final rows = await query.get();
//       return rows.map(OrderBillModel.fromRow).toList();
//     } catch (e) {
//       throw LocalDBException('Failed to get all orders: $e');
//     }
//   }

//   @override
//   Future<OrderBillModel?> getOrderBillById(int id) async {
//     try {
//       final row = await _db.fetchSingleById(
//         _db.orderBillTable,
//         (tbl) => tbl.id,
//         id,
//       );
//       return row != null ? OrderBillModel.fromRow(row) : null;
//     } catch (e) {
//       throw LocalDBException('Failed to get order bill by id: $e');
//     }
//   }

//   @override
//   Future<List<OrderDetailModel>> getDetailsByBillId(int billId) async {
//     try {
//       final rows = await _db.fetchAll(
//         _db.orderDetailTable,
//         where: _db.orderDetailTable.billId.equals(billId),
//       );
//       return rows.map(OrderDetailModel.fromRow).toList();
//     } catch (e) {
//       throw LocalDBException('Failed to get order details: $e');
//     }
//   }

//   @override
//   Future<List<OrderSizeModel>> getSizesByBillId(int billId) async {
//     try {
//       final rows = await _db.fetchAll(
//         _db.orderSizeTable,
//         where: _db.orderSizeTable.billId.equals(billId),
//       );
//       return rows.map(OrderSizeModel.fromRow).toList();
//     } catch (e) {
//       throw LocalDBException('Failed to get order sizes: $e');
//     }
//   }

//   @override
//   Future<List<OrderModelModel>> getModelsByBillId(int billId) async {
//     try {
//       final rows = await _db.fetchAll(
//         _db.orderModelTable,
//         where: _db.orderModelTable.billId.equals(billId),
//       );
//       return rows.map(OrderModelModel.fromRow).toList();
//     } catch (e) {
//       throw LocalDBException('Failed to get order models: $e');
//     }
//   }

//   @override
//   Future<List<OrderOptionModel>> getOptionsByBillId(int billId) async {
//     try {
//       final rows = await _db.fetchAll(
//         _db.orderOptionTable,
//         where: _db.orderOptionTable.billId.equals(billId),
//       );
//       return rows.map(OrderOptionModel.fromRow).toList();
//     } catch (e) {
//       throw LocalDBException('Failed to get order options: $e');
//     }
//   }

//   // ========== Update Operations ==========
//   @override
//   Future<bool> updateOrderBill(OrderBillModel bill) async {
//     try {
//       final companion = bill.toCompanion(true);
//       return await _db.updateSingle(_db.orderBillTable, companion);
//     } catch (e) {
//       throw LocalDBException('Failed to update order bill: $e');
//     }
//   }

//   @override
//   Future<bool> updateOrderStatus(int orderId, int status) async {
//     try {
//       final row = await _db.fetchSingleById(
//         _db.orderBillTable,
//         (tbl) => tbl.id,
//         orderId,
//       );
      
//       if (row == null) return false;
      
//       final updatedRow = row.copyWith(orderStatus: Value(status));
//       return await _db.updateSingle(_db.orderBillTable, updatedRow);
//     } catch (e) {
//       throw LocalDBException('Failed to update order status: $e');
//     }
//   }

//   // ========== Delete Operations ==========
//   @override
//   Future<bool> deleteOrderBill(int id) async {
//     try {
//       final result = await _db.deleteSingleById(
//         _db.orderBillTable,
//         (tbl) => tbl.id,
//         id,
//       );
//       return result > 0;
//     } catch (e) {
//       throw LocalDBException('Failed to delete order bill: $e');
//     }
//   }

//   @override
//   Future<bool> deleteOrderDetails(int billId) async {
//     try {
//       final result = await (_db.delete(_db.orderDetailTable)
//             ..where((tbl) => tbl.billId.equals(billId)))
//           .go();
//       return result > 0;
//     } catch (e) {
//       throw LocalDBException('Failed to delete order details: $e');
//     }
//   }

//   @override
//   Future<bool> deleteOrderSizes(int billId) async {
//     try {
//       final result = await (_db.delete(_db.orderSizeTable)
//             ..where((tbl) => tbl.billId.equals(billId)))
//           .go();
//       return result > 0;
//     } catch (e) {
//       throw LocalDBException('Failed to delete order sizes: $e');
//     }
//   }

//   @override
//   Future<bool> deleteOrderModels(int billId) async {
//     try {
//       final result = await (_db.delete(_db.orderModelTable)
//             ..where((tbl) => tbl.billId.equals(billId)))
//           .go();
//       return result > 0;
//     } catch (e) {
//       throw LocalDBException('Failed to delete order models: $e');
//     }
//   }

//   @override
//   Future<bool> deleteOrderOptions(int billId) async {
//     try {
//       final result = await (_db.delete(_db.orderOptionTable)
//             ..where((tbl) => tbl.billId.equals(billId)))
//           .go();
//       return result > 0;
//     } catch (e) {
//       throw LocalDBException('Failed to delete order options: $e');
//     }
//   }

//   // ========== Transaction Operations ==========
//   @override
//   Future<int> createCompleteOrder({
//     required OrderBillModel bill,
//     required List<OrderDetailModel> details,
//     required List<OrderSizeModel> sizes,
//     required List<OrderModelModel> models,
//     required List<OrderOptionModel> options,
//   }) async {
//     return await _db.transaction(() async {
//       // 1. حفظ الفاتورة
//       final billId = await createOrderBill(bill);
      
//       // 2. تحديث IDs في التفاصيل
//       final updatedDetails = details.map((detail) {
//         return detail.copyWith(billId: billId);
//       }).toList();
      
//       final updatedSizes = sizes.map((size) {
//         return size.copyWith(billId: billId);
//       }).toList();
      
//       final updatedModels = models.map((model) {
//         return model.copyWith(billId: billId);
//       }).toList();
      
//       final updatedOptions = options.map((option) {
//         return option.copyWith(billId: billId);
//       }).toList();
      
//       // 3. حفظ جميع التفاصيل
//       await createOrderDetails(updatedDetails);
//       if (updatedSizes.isNotEmpty) await createOrderSizes(updatedSizes);
//       if (updatedModels.isNotEmpty) await createOrderModels(updatedModels);
//       if (updatedOptions.isNotEmpty) await createOrderOptions(updatedOptions);
      
//       return billId;
//     });
//   }

//   @override
//   Future<Map<String, dynamic>> getCompleteOrder(int orderId) async {
//     return await _db.transaction(() async {
//       final bill = await getOrderBillById(orderId);
//       if (bill == null) {
//         throw LocalDBException('Order not found');
//       }
      
//       final details = await getDetailsByBillId(orderId);
//       final sizes = await getSizesByBillId(orderId);
//       final models = await getModelsByBillId(orderId);
//       final options = await getOptionsByBillId(orderId);
      
//       return {
//         'bill': bill,
//         'details': details,
//         'sizes': sizes,
//         'models': models,
//         'options': options,
//       };
//     });
//   }

//   // ========== Statistics ==========
//   @override
//   Future<int> getTotalOrdersCount() async {
//     try {
//       final result = await _db.customSelect(
//         'SELECT COUNT(*) as count FROM ${_db.orderBillTable.actualTableName}',
//       ).getSingle();
//       return result.read<int>('count') ?? 0;
//     } catch (e) {
//       throw LocalDBException('Failed to get orders count: $e');
//     }
//   }

//   @override
//   Future<double> getTotalOrdersRevenue() async {
//     try {
//       final result = await _db.customSelect(
//         'SELECT SUM(grand_total) as total FROM ${_db.orderBillTable.actualTableName}',
//       ).getSingle();
//       return result.read<double>('total') ?? 0.0;
//     } catch (e) {
//       throw LocalDBException('Failed to get total revenue: $e');
//     }
//   }

//   @override
//   Future<Map<String, dynamic>> getOrdersStatistics() async {
//     try {
//       final result = await _db.customSelect('''
//         SELECT 
//           COUNT(*) as total_orders,
//           SUM(grand_total) as total_revenue,
//           AVG(grand_total) as average_order,
//           MIN(created_at) as first_order,
//           MAX(created_at) as last_order,
//           SUM(CASE WHEN order_status = 0 THEN 1 ELSE 0 END) as pending_orders,
//           SUM(CASE WHEN order_status = 1 THEN 1 ELSE 0 END) as completed_orders,
//           SUM(CASE WHEN order_status = 2 THEN 1 ELSE 0 END) as cancelled_orders
//         FROM ${_db.orderBillTable.actualTableName}
//       ''').getSingle();
      
//       return {
//         'total_orders': result.read<int>('total_orders') ?? 0,
//         'total_revenue': result.read<double>('total_revenue') ?? 0.0,
//         'average_order': result.read<double>('average_order') ?? 0.0,
//         'first_order': result.read<String>('first_order') ?? '',
//         'last_order': result.read<String>('last_order') ?? '',
//         'pending_orders': result.read<int>('pending_orders') ?? 0,
//         'completed_orders': result.read<int>('completed_orders') ?? 0,
//         'cancelled_orders': result.read<int>('cancelled_orders') ?? 0,
//       };
//     } catch (e) {
//       throw LocalDBException('Failed to get orders statistics: $e');
//     }
//   }

//   // ========== Customer Orders ==========
//   @override
//   Future<List<OrderBillModel>> getOrdersByCustomerId(int customerId) async {
//     try {
//       final rows = await _db.fetchAll(
//         _db.orderBillTable,
//         where: _db.orderBillTable.customerId.equals(customerId),
//         orderBy: [OrderingTerm.desc(_db.orderBillTable.createdAt)],
//       );
//       return rows.map(OrderBillModel.fromRow).toList();
//     } catch (e) {
//       throw LocalDBException('Failed to get customer orders: $e');
//     }
//   }
// }