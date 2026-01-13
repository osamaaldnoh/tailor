import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity%20.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

enum SelectionStep {
  fabricSelection,
  modelSelection,
  customerMeasurements,
  additionalOptions,
  orderInfo,
  orderConfirmation,
}

class CategorySelectionController extends GetxController {
  // ========== البيانات الأساسية ==========
  final RxList<ModelCategoryEntity> _allCategories =
      <ModelCategoryEntity>[].obs;
  List<ModelCategoryEntity> get allCategories => _allCategories;

  final RxList<SelectionStep> _steps =
      <SelectionStep>[
        SelectionStep.fabricSelection,
        SelectionStep.modelSelection,
        SelectionStep.customerMeasurements,
        SelectionStep.additionalOptions,
        SelectionStep.orderInfo,
        SelectionStep.orderConfirmation,
      ].obs;
  List<SelectionStep> get steps => _steps;

  final RxInt _currentStepIndex = 0.obs;
  int get currentStepIndex => _currentStepIndex.value;
  SelectionStep get currentStep => _steps[currentStepIndex];

  final int itemsPerPage = 6;
  final RxInt _currentModelPage = 0.obs;
  RxInt get currentModelPage => _currentModelPage;

  // ========== بيانات الطلب ==========
  final RxString _selectedFabric = ''.obs;
  RxString get selectedFabric => _selectedFabric;
  final RxInt _selectedFabricId = 0.obs;
  int get selectedFabricId => _selectedFabricId.value;
  final RxDouble _selectedFabricPrice = 0.0.obs;
  double get selectedFabricPrice => _selectedFabricPrice.value;

  final RxMap<int, int> _modelSelections = <int, int>{}.obs;
  Map<int, int> get modelSelections => _modelSelections;

  final RxMap<String, String> _measurements = <String, String>{}.obs;
  Map<String, String> get measurements => _measurements;

  final RxMap<String, bool> _additionalOptions = <String, bool>{}.obs;
  Map<String, bool> get additionalOptions => _additionalOptions;

  final RxMap<String, String> _orderInfo = <String, String>{}.obs;
  Map<String, String> get orderInfo => _orderInfo;

  final RxBool _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  // ========== الكيانات الجديدة ==========
  OrderBillEntity? orderBill;
  final RxList<OrderDetailEntity> _orderDetails = <OrderDetailEntity>[].obs;
  List<OrderDetailEntity> get orderDetails => _orderDetails;

  final RxList<OrderSizeEntity> _orderSizes = <OrderSizeEntity>[].obs;
  List<OrderSizeEntity> get orderSizes => _orderSizes;

  final RxList<OrderModelEntity> _orderModels = <OrderModelEntity>[].obs;
  List<OrderModelEntity> get orderModels => _orderModels;

  final RxList<OrderOptionEntity> _orderOptions = <OrderOptionEntity>[].obs;
  List<OrderOptionEntity> get orderOptions => _orderOptions;

  // ========== بيانات الاختيارات ==========
  final List<Map<String, dynamic>> fabrics = [
    {
      'id': 1,
      'name': 'المينا',
      'price': 150.0,
      'unit': 'متر',
      'value': 'المينا',
      'color': Colors.blue,
    },
    {
      'id': 2,
      'name': 'محلي',
      'price': 500.0,
      'unit': 'ثوب كبير',
      'value': 'محلي',
      'color': Colors.green,
    },
    {
      'id': 3,
      'name': 'قطني',
      'price': 300.0,
      'unit': 'متر',
      'value': 'قطني',
      'color': Colors.orange,
    },
    {
      'id': 4,
      'name': 'حرير',
      'price': 800.0,
      'unit': 'متر',
      'value': 'حرير',
      'color': Colors.purple,
    },
    {
      'id': 5,
      'name': 'صوف',
      'price': 600.0,
      'unit': 'متر',
      'value': 'صوف',
      'color': Colors.brown,
    },
    {
      'id': 6,
      'name': 'مخمل',
      'price': 900.0,
      'unit': 'متر',
      'value': 'مخمل',
      'color': Colors.red,
    },
  ];

  final List<Map<String, dynamic>> measurementFields = [
    {'label': 'طول الكتف', 'key': 'shoulder', 'unit': 'سم', 'required': true},
    {'label': 'طول الصدر', 'key': 'chest', 'unit': 'سم', 'required': true},
    {'label': 'طول الخصر', 'key': 'waist', 'unit': 'سم', 'required': true},
    {'label': 'طول الذراع', 'key': 'arm', 'unit': 'سم', 'required': true},
    {
      'label': 'طول الطقم',
      'key': 'total_length',
      'unit': 'سم',
      'required': true,
    },
    {
      'label': 'محيط الرقبة',
      'key': 'neck_circumference',
      'unit': 'سم',
      'required': false,
    },
    {
      'label': 'محيط اليد',
      'key': 'wrist_circumference',
      'unit': 'سم',
      'required': false,
    },
    {
      'label': 'محيط الفخذ',
      'key': 'thigh_circumference',
      'unit': 'سم',
      'required': false,
    },
  ];

  final List<Map<String, dynamic>> additionalOptionFields = [
    {'label': 'تطريز يدوي', 'key': 'hand_embroidery', 'price': 200.0},
    {'label': 'إضافة جيوب داخلية', 'key': 'inner_pockets', 'price': 50.0},
    {'label': 'خياطة خاصة', 'key': 'special_stitching', 'price': 100.0},
    {'label': 'إضافة سحاب', 'key': 'add_zipper', 'price': 75.0},
    {'label': 'تفصيل سريع (24 ساعة)', 'key': 'fast_delivery', 'price': 150.0},
    {'label': 'تغليف هدايا', 'key': 'gift_packaging', 'price': 30.0},
  ];

  final List<Map<String, dynamic>> orderInfoFields = [
    {
      'label': 'اسم العميل',
      'key': 'customer_name',
      'type': 'text',
      'required': true,
    },
    {
      'label': 'رقم هاتف العميل',
      'key': 'customer_phone',
      'type': 'phone',
      'required': true,
    },
    {
      'label': 'تاريخ التسليم',
      'key': 'delivery_date',
      'type': 'date',
      'required': true,
    },
    {
      'label': 'طريقة الدفع',
      'key': 'payment_method',
      'type': 'dropdown',
      'options': ['نقداً', 'بطاقة ائتمان', 'تحويل بنكي'],
      'required': true,
    },
    {
      'label': 'ملاحظات خاصة',
      'key': 'special_notes',
      'type': 'text',
      'required': false,
    },
    {
      'label': 'العنوان للتسليم',
      'key': 'delivery_address',
      'type': 'text',
      'required': false,
    },
  ];

  // ========== الدوال الأساسية ==========
  Future<void> initialize(List<ModelCategoryEntity> categories) async {
    _isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 100));
    _allCategories.assignAll(categories);

    for (var option in additionalOptionFields) {
      _additionalOptions[option['key']] = false;
    }

    _orderInfo['payment_method'] = 'نقداً';
    _orderInfo['delivery_date'] = _formatDate(
      DateTime.now().add(const Duration(days: 7)),
    );
    _orderInfo['customer_id'] = '1'; // TODO: استبدال بـ ID العميل الفعلي

    _isLoading.value = false;
    update();
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  List<ModelCategoryEntity> get currentPageCategories {
    if (_allCategories.isEmpty) return [];
    final startIndex = currentModelPage.value * itemsPerPage;
    if (startIndex >= _allCategories.length) return [];
    final endIndex = startIndex + itemsPerPage;
    return _allCategories.sublist(
      startIndex,
      endIndex > _allCategories.length ? _allCategories.length : endIndex,
    );
  }

  int get totalModelPages {
    if (_allCategories.isEmpty) return 0;
    return (_allCategories.length / itemsPerPage).ceil();
  }

  bool get isCurrentStepCompleted {
    switch (currentStep) {
      case SelectionStep.fabricSelection:
        return _selectedFabric.isNotEmpty && _selectedFabricId.value > 0;
      case SelectionStep.modelSelection:
        final pageCategories = currentPageCategories;
        if (pageCategories.isEmpty) return false;
        for (final category in pageCategories) {
          if (category.id != null &&
              !_modelSelections.containsKey(category.id!)) {
            return false;
          }
        }
        return true;
      case SelectionStep.customerMeasurements:
        for (var field in measurementFields) {
          if (field['required'] == true &&
              (_measurements[field['key']]?.isEmpty ?? true)) {
            return false;
          }
        }
        return true;
      case SelectionStep.additionalOptions:
        return true;
      case SelectionStep.orderInfo:
        return _orderInfo['customer_name']?.isNotEmpty == true &&
            _orderInfo['customer_phone']?.isNotEmpty == true &&
            _orderInfo['delivery_date']?.isNotEmpty == true;
      case SelectionStep.orderConfirmation:
        return _selectedFabric.isNotEmpty &&
            _modelSelections.isNotEmpty &&
            _measurements.isNotEmpty &&
            _orderInfo['customer_name']?.isNotEmpty == true;
    }
  }

  double get totalPrice {
    double total = selectedFabricPrice;
    for (var option in additionalOptionFields) {
      if (_additionalOptions[option['key']] == true) {
        total += option['price'];
      }
    }
    return total;
  }

  // ========== دوال التحديد ==========
  void selectFabric(String fabric, int fabricId, double price) {
    _selectedFabric.value = fabric;
    _selectedFabricId.value = fabricId;
    _selectedFabricPrice.value = price;
    update();
  }

  void selectModel(int categoryId, int modelId) {
    _modelSelections[categoryId] = modelId;
    update();
  }

  void updateMeasurement(String key, String value) {
    _measurements[key] = value;
    update();
  }

  void toggleAdditionalOption(String key, bool value) {
    _additionalOptions[key] = value;
    update();
  }

  void updateOrderInfo(String key, String value) {
    _orderInfo[key] = value;
    update();
  }

  // ========== التنقل ==========
  void goToNextStep() {
    if (currentStepIndex < _steps.length - 1 && isCurrentStepCompleted) {
      _currentStepIndex.value++;
      update();
    }
  }

  void goToPreviousStep() {
    if (currentStepIndex > 0) {
      _currentStepIndex.value--;
      update();
    }
  }

  void goToStep(int stepIndex) {
    if (stepIndex >= 0 && stepIndex < _steps.length) {
      _currentStepIndex.value = stepIndex;
      update();
    }
  }

  void goToNextModelPage() {
    if (currentModelPage < totalModelPages - 1) {
      _currentModelPage.value++;
      update();
    }
  }

  void goToPreviousModelPage() {
    if (currentModelPage > 0) {
      _currentModelPage.value--;
      update();
    }
  }

  // ========== دوال الطلب الجديدة ==========
  Future<Map<String, dynamic>> prepareOrderData() async {
    final timestamp = DateTime.now().toIso8601String();
    final customerId = int.tryParse(_orderInfo['customer_id'] ?? '0') ?? 0;
    final subTotal = _calculateSubTotal();
    final totalTax = _calculateTax();
    final grandTotal = _calculateGrandTotal();

    // 1. إنشاء فاتورة الطلب
    orderBill = OrderBillEntity(
      id: null,
      customerId: customerId,
      invoiceDate: timestamp,
      paymentMethodId: _getPaymentMethodId(_orderInfo['payment_method'] ?? ''),
      subTotal: subTotal,
      totalTax: totalTax,
      totalDiscount: 0.0,
      grandTotal: grandTotal,
      referenseNo: null,
      orderType: 0,
      orderStatus: 0,
      notes: _orderInfo['special_notes'] ?? '',
      createdAt: timestamp,
      createdBy: 1,
      updatedAt: null,
      updatedBy: null,
      deletedAt: null,
    );

    // 2. إنشاء تفاصيل الطلب
    _orderDetails.clear();
    _orderDetails.add(
      OrderDetailEntity(
        id: null,
        billId: 0,
        fabricId: selectedFabricId,
        qty: 1.0,
        unitPrice: selectedFabricPrice,
        rowTotal: selectedFabricPrice,
        status: 1,
        createdAt: timestamp,
        createdBy: 1,
        updatedAt: null,
        updatedBy: null,
        deletedAt: null,
      ),
    );

    // 3. إنشاء قياسات الطلب
    _orderSizes.clear();
    for (var entry in _measurements.entries) {
      if (entry.value.isNotEmpty) {
        _orderSizes.add(
          OrderSizeEntity(
            sizeDetailsId: null,
            billId: 0,
            itemId: _getMainItemId(),
            sizeId: _getSizeIdByKey(entry.key),
            sizeValue: double.tryParse(entry.value) ?? 0.0,
            sizeGuideId: 1,
            createdAt: timestamp,
            createdBy: 1,
            updatedAt: null,
            updatedBy: null,
            deletedAt: null,
          ),
        );
      }
    }

    // 4. إنشاء موديلات الطلب
    _orderModels.clear();
    for (var entry in _modelSelections.entries) {
      _orderModels.add(
        OrderModelEntity(
          id: null,
          billId: 0,
          itemId: _getMainItemId(),
          modelId: entry.value,
          createdAt: timestamp,
          updatedAt: null,
        ),
      );
    }

    // 5. إنشاء خيارات الطلب
    _orderOptions.clear();
    final selectedOptions = _additionalOptions.entries.where((e) => e.value);
    for (var option in selectedOptions) {
      final optionId = _getSewingOptionId(option.key);
      if (optionId > 0) {
        _orderOptions.add(
          OrderOptionEntity(
            id: null,
            billId: 0,
            itemId: _getMainItemId(),
            sewingOptionsId: optionId,
            createdAt: timestamp,
            updatedAt: null,
          ),
        );
      }
    }

    return {
      'bill': orderBill,
      'details': _orderDetails,
      'sizes': _orderSizes,
      'models': _orderModels,
      'options': _orderOptions,
      'summary': getOrderSummary(),
    };
  }

  // ========== دوال مساعدة ==========
  int _getPaymentMethodId(String method) {
    switch (method) {
      case 'بطاقة ائتمان':
        return 1;
      case 'تحويل بنكي':
        return 2;
      default:
        return 0;
    }
  }

  double _calculateSubTotal() {
    double total = selectedFabricPrice;
    for (var option in additionalOptionFields) {
      if (_additionalOptions[option['key']] == true) {
        total += option['price'];
      }
    }
    return total;
  }

  double _calculateTax() {
    return _calculateSubTotal() * 0.15;
  }

  double _calculateGrandTotal() {
    return _calculateSubTotal() + _calculateTax();
  }

  int _getMainItemId() {
    return 1;
  }

  int _getSizeIdByKey(String key) {
    final sizeMap = {
      'shoulder': 1,
      'chest': 2,
      'waist': 3,
      'arm': 4,
      'total_length': 5,
      'neck_circumference': 6,
      'wrist_circumference': 7,
      'thigh_circumference': 8,
    };
    return sizeMap[key] ?? 0;
  }

  int _getSewingOptionId(String key) {
    final optionMap = {
      'hand_embroidery': 1,
      'inner_pockets': 2,
      'special_stitching': 3,
      'add_zipper': 4,
      'fast_delivery': 5,
      'gift_packaging': 6,
    };
    return optionMap[key] ?? 0;
  }

  // ========== إرسال الطلب ==========
  Future<bool> submitOrder() async {
    try {
      _isLoading.value = true;
      update();

      final orderData = await prepareOrderData();
      print('بيانات الطلب الجاهزة:');
      print('فاتورة: ${jsonEncode(orderData['bill'])}');
      print('عدد التفاصيل: ${_orderDetails.length}');
      print('عدد القياسات: ${_orderSizes.length}');
      print('عدد الموديلات: ${_orderModels.length}');
      print('عدد الخيارات: ${_orderOptions.length}');

      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar(
        'نجاح',
        'تم حفظ الطلب بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      resetOrder();
      return true;
    } catch (e) {
      print('خطأ في إرسال الطلب: $e');
      Get.snackbar(
        'خطأ',
        'فشل في حفظ الطلب: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    } finally {
      _isLoading.value = false;
      update();
    }
  }

  // ========== دوال إضافية ==========
  Map<String, dynamic> getOrderSummary() {
    return {
      'fabric': selectedFabric.value,
      'fabric_price': selectedFabricPrice,
      'models': Map.from(_modelSelections),
      'measurements': Map.from(_measurements),
      'additional_options': Map.from(_additionalOptions),
      'order_info': Map.from(_orderInfo),
      'total_price': totalPrice,
      'tax': _calculateTax(),
      'grand_total': _calculateGrandTotal(),
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  void resetOrder() {
    _selectedFabric.value = '';
    _selectedFabricId.value = 0;
    _selectedFabricPrice.value = 0.0;
    _modelSelections.clear();
    _measurements.clear();
    _additionalOptions.clear();
    _orderInfo.clear();
    _orderDetails.clear();
    _orderSizes.clear();
    _orderModels.clear();
    _orderOptions.clear();
    orderBill = null;
    _currentStepIndex.value = 0;
    _currentModelPage.value = 0;

    for (var option in additionalOptionFields) {
      _additionalOptions[option['key']] = false;
    }

    _orderInfo['payment_method'] = 'نقداً';
    _orderInfo['delivery_date'] = _formatDate(
      DateTime.now().add(const Duration(days: 7)),
    );
    _orderInfo['customer_id'] = '1';

    update();
  }

  String getStepTitle(SelectionStep step) {
    switch (step) {
      case SelectionStep.fabricSelection:
        return 'اختيار القماش';
      case SelectionStep.modelSelection:
        return 'اختيار الموديلات';
      case SelectionStep.customerMeasurements:
        return 'قياسات العميل';
      case SelectionStep.additionalOptions:
        return 'خيارات إضافية';
      case SelectionStep.orderInfo:
        return 'معلومات الطلب';
      case SelectionStep.orderConfirmation:
        return 'تأكيد الطلب';
    }
  }

  IconData getStepIcon(SelectionStep step) {
    switch (step) {
      case SelectionStep.fabricSelection:
        return Icons.shopping_bag;
      case SelectionStep.modelSelection:
        return Icons.category;
      case SelectionStep.customerMeasurements:
        return Icons.straighten;
      case SelectionStep.additionalOptions:
        return Icons.add_circle;
      case SelectionStep.orderInfo:
        return Icons.description;
      case SelectionStep.orderConfirmation:
        return Icons.check_circle;
    }
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

// enum SelectionStep {
//   fabricSelection, // الخطوة 1: اختيار القماش
//   modelSelection, // الخطوة 2: اختيار الموديلات
//   customerMeasurements, // الخطوة 3: قياسات العميل
//   additionalOptions, // الخطوة 4: خيارات إضافية
//   orderInfo, // الخطوة 5: معلومات الطلب
//   orderConfirmation, // الخطوة 6: تأكيد الطلب
// }

// class CategorySelectionController extends GetxController {
//   // جميع التصنيفات
//   final RxList<ModelCategoryEntity> _allCategories =
//       <ModelCategoryEntity>[].obs;
//   List<ModelCategoryEntity> get allCategories => _allCategories;

//   // الخطوات الست
//   final RxList<SelectionStep> _steps =
//       <SelectionStep>[
//         SelectionStep.fabricSelection,
//         SelectionStep.modelSelection,
//         SelectionStep.customerMeasurements,
//         SelectionStep.additionalOptions,
//         SelectionStep.orderInfo,
//         SelectionStep.orderConfirmation,
//       ].obs;

//   List<SelectionStep> get steps => _steps;

//   // الخطوة الحالية
//   final RxInt _currentStepIndex = 0.obs;
//   int get currentStepIndex => _currentStepIndex.value;
//   SelectionStep get currentStep => _steps[currentStepIndex];

//   // عدد التصنيفات في كل صفحة من اختيار الموديلات
//   final int itemsPerPage = 6;

//   // الصفحة الحالية في اختيار الموديلات
//   final RxInt _currentModelPage = 0.obs;
//   RxInt get currentModelPage => _currentModelPage;

//   // التحديدات لكل تصنيف
//   final RxMap<int, int> _modelSelections = <int, int>{}.obs;
//   Map<int, int> get modelSelections => _modelSelections;

//   // اختيار القماش
//   final RxString _selectedFabric = ''.obs;
//   RxString get selectedFabric => _selectedFabric;

//   // قياسات العميل
//   final RxMap<String, String> _measurements = <String, String>{}.obs;
//   Map<String, String> get measurements => _measurements;

//   // الخيارات الإضافية
//   final RxMap<String, bool> _additionalOptions = <String, bool>{}.obs;
//   Map<String, bool> get additionalOptions => _additionalOptions;

//   // معلومات الطلب
//   final RxMap<String, String> _orderInfo = <String, String>{}.obs;
//   Map<String, String> get orderInfo => _orderInfo;

//   // حالة التحميل
//   final RxBool _isLoading = false.obs;
//   bool get isLoading => _isLoading.value;

//   // // قائمة الأقمشة المتاحة
//   // final List<Map<String, dynamic>> fabrics = [
//   //   {
//   //     'name': 'المينا',
//   //     'price': '0.0',
//   //     'unit': 'متر',
//   //     'value': 'المينا',
//   //     'color': Colors.blue,
//   //   },
//   //   {
//   //     'name': 'محلي',
//   //     'price': '500.0',
//   //     'unit': 'ثوب كبير',
//   //     'value': 'محلي',
//   //     'color': Colors.green,
//   //   },
//   //   {
//   //     'name': 'قطني',
//   //     'price': '300.0',
//   //     'unit': 'متر',
//   //     'value': 'قطني',
//   //     'color': Colors.orange,
//   //   },
//   //   {
//   //     'name': 'حرير',
//   //     'price': '800.0',
//   //     'unit': 'متر',
//   //     'value': 'حرير',
//   //     'color': Colors.purple,
//   //   },
//   //   {
//   //     'name': 'صوف',
//   //     'price': '600.0',
//   //     'unit': 'متر',
//   //     'value': 'صوف',
//   //     'color': Colors.brown,
//   //   },
//   //   {
//   //     'name': 'مخمل',
//   //     'price': '900.0',
//   //     'unit': 'متر',
//   //     'value': 'مخمل',
//   //     'color': Colors.red,
//   //   },
//   // ];

//   // قياسات العميل الأساسية
//   final List<Map<String, dynamic>> measurementFields = [
//     {'label': 'طول الكتف', 'key': 'shoulder', 'unit': 'سم', 'required': true},
//     {'label': 'طول الصدر', 'key': 'chest', 'unit': 'سم', 'required': true},
//     {'label': 'طول الخصر', 'key': 'waist', 'unit': 'سم', 'required': true},
//     {'label': 'طول الذراع', 'key': 'arm', 'unit': 'سم', 'required': true},
//     {
//       'label': 'طول الطقم',
//       'key': 'total_length',
//       'unit': 'سم',
//       'required': true,
//     },
//     {
//       'label': 'محيط الرقبة',
//       'key': 'neck_circumference',
//       'unit': 'سم',
//       'required': false,
//     },
//     {
//       'label': 'محيط اليد',
//       'key': 'wrist_circumference',
//       'unit': 'سم',
//       'required': false,
//     },
//     {
//       'label': 'محيط الفخذ',
//       'key': 'thigh_circumference',
//       'unit': 'سم',
//       'required': false,
//     },
//   ];

//   // الخيارات الإضافية
//   final List<Map<String, dynamic>> additionalOptionFields = [
//     {'label': 'تطريز يدوي', 'key': 'hand_embroidery', 'price': 200.0},
//     {'label': 'إضافة جيوب داخلية', 'key': 'inner_pockets', 'price': 50.0},
//     {'label': 'خياطة خاصة', 'key': 'special_stitching', 'price': 100.0},
//     {'label': 'إضافة سحاب', 'key': 'add_zipper', 'price': 75.0},
//     {'label': 'تفصيل سريع (24 ساعة)', 'key': 'fast_delivery', 'price': 150.0},
//     {'label': 'تغليف هدايا', 'key': 'gift_packaging', 'price': 30.0},
//   ];

//   // معلومات الطلب
//   final List<Map<String, dynamic>> orderInfoFields = [
//     {'label': 'تاريخ التسليم', 'key': 'delivery_date', 'type': 'date'},
//     {
//       'label': 'طريقة الدفع',
//       'key': 'payment_method',
//       'type': 'dropdown',
//       'options': ['نقداً', 'بطاقة ائتمان', 'تحويل بنكي'],
//     },
//     {'label': 'ملاحظات خاصة', 'key': 'special_notes', 'type': 'text'},
//     {'label': 'العنوان للتسليم', 'key': 'delivery_address', 'type': 'text'},
//     {'label': 'رقم هاتف العميل', 'key': 'customer_phone', 'type': 'phone'},
//     {
//       'label': 'اسم العميل',
//       'key': 'customer_name',
//       'type': 'text',
//       'required': true,
//     },
//   ];

//   // تهيئة البيانات
//   Future<void> initialize(List<ModelCategoryEntity> categories) async {
//     _isLoading.value = true;

//     await Future.delayed(const Duration(milliseconds: 100));
//     _allCategories.assignAll(categories);

//     // تهيئة الخيارات الإضافية
//     for (var option in additionalOptionFields) {
//       _additionalOptions[option['key']] = false;
//     }

//     // تهيئة معلومات الطلب
//     _orderInfo['payment_method'] = 'نقداً';
//     _orderInfo['delivery_date'] = _formatDate(
//       DateTime.now().add(const Duration(days: 7)),
//     );

//     _isLoading.value = false;
//     update();
//   }

//   // تنسيق التاريخ
//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year}';
//   }

//   // التصنيفات للصفحة الحالية من اختيار الموديلات
//   List<ModelCategoryEntity> get currentPageCategories {
//     if (_allCategories.isEmpty) return [];

//     final startIndex = currentModelPage.value * itemsPerPage;
//     if (startIndex >= _allCategories.length) return [];

//     final endIndex = startIndex + itemsPerPage;
//     return _allCategories.sublist(
//       startIndex,
//       endIndex > _allCategories.length ? _allCategories.length : endIndex,
//     );
//   }

//   // إجمالي عدد صفحات اختيار الموديلات
//   int get totalModelPages {
//     if (_allCategories.isEmpty) return 0;
//     return (_allCategories.length / itemsPerPage).ceil();
//   }

//   // التحقق من إكمال الخطوة الحالية
//   bool get isCurrentStepCompleted {
//     switch (currentStep) {
//       case SelectionStep.fabricSelection:
//         return _selectedFabric.isNotEmpty;

//       case SelectionStep.modelSelection:
//         final pageCategories = currentPageCategories;
//         if (pageCategories.isEmpty) return false;

//         for (final category in pageCategories) {
//           if (category.id != null &&
//               !_modelSelections.containsKey(category.id!)) {
//             return false;
//           }
//         }
//         return true;

//       case SelectionStep.customerMeasurements:
//         // التحقق من القياسات الأساسية
//         for (var field in measurementFields) {
//           if (field['required'] == true &&
//               (_measurements[field['key']]?.isEmpty ?? true)) {
//             return false;
//           }
//         }
//         return true;

//       case SelectionStep.additionalOptions:
//         // الخيارات الإضافية اختيارية
//         return true;

//       case SelectionStep.orderInfo:
//         // التحقق من المعلومات الأساسية
//         return _orderInfo['customer_name']?.isNotEmpty == true &&
//             _orderInfo['customer_phone']?.isNotEmpty == true;

//       case SelectionStep.orderConfirmation:
//         // يمكن التأكيد إذا كانت جميع الخطوات مكتملة
//         return _selectedFabric.isNotEmpty &&
//             _modelSelections.isNotEmpty &&
//             _measurements.isNotEmpty &&
//             _orderInfo['customer_name']?.isNotEmpty == true;
//     }
//   }

//   // // حساب السعر الإجمالي
//   // double get totalPrice {
//   //   double total = 0.0;

//   //   // سعر القماش
//   //   final selectedFabricData = fabrics.firstWhere(
//   //     (f) => f['value'] == selectedFabric.value,
//   //     orElse: () => {'price': 0.0},
//   //   );
//   //   total += double.tryParse(selectedFabricData['price'].toString()) ?? 0.0;

//   //   // إضافة أسعار الخيارات الإضافية
//   //   for (var option in additionalOptionFields) {
//   //     if (_additionalOptions[option['key']] == true) {
//   //       total += option['price'];
//   //     }
//   //   }

//   //   return total;
//   // }

//   // اختيار القماش
//   void selectFabric(String fabric) {
//     _selectedFabric.value = fabric;
//     update();
//   }

//   // تحديد موديل
//   void selectModel(int categoryId, int modelId) {
//     _modelSelections[categoryId] = modelId;
//     update();
//   }

//   // تحديث قياسات العميل
//   void updateMeasurement(String key, String value) {
//     _measurements[key] = value;
//     update();
//   }

//   // تحديث الخيارات الإضافية
//   void toggleAdditionalOption(String key, bool value) {
//     _additionalOptions[key] = value;
//     update();
//   }

//   // تحديث معلومات الطلب
//   void updateOrderInfo(String key, String value) {
//     _orderInfo[key] = value;
//     update();
//   }

//   // الانتقال للخطوة التالية
//   void goToNextStep() {
//     if (currentStepIndex < _steps.length - 1) {
//       _currentStepIndex.value++;
//       update();
//     }
//   }

//   // الانتقال للخطوة السابقة
//   void goToPreviousStep() {
//     if (currentStepIndex > 0) {
//       _currentStepIndex.value--;
//       update();
//     }
//   }

//   // الانتقال لخطوة محددة
//   void goToStep(int stepIndex) {
//     if (stepIndex >= 0 && stepIndex < _steps.length) {
//       _currentStepIndex.value = stepIndex;
//       update();
//     }
//   }

//   // الانتقال للصفحة التالية في اختيار الموديلات
//   void goToNextModelPage() {
//     if (currentModelPage < totalModelPages - 1) {
//       _currentModelPage.value++;
//       update();
//     }
//   }

//   // الانتقال للصفحة السابقة في اختيار الموديلات
//   void goToPreviousModelPage() {
//     if (currentModelPage > 0) {
//       _currentModelPage.value--;
//       update();
//     }
//   }

//   // الحصول على ملخص الطلب
//   Map<String, dynamic> getOrderSummary() {
//     return {
//       'fabric': selectedFabric.value,
//       'models': Map.from(_modelSelections),
//       'measurements': Map.from(_measurements),
//       'additional_options': Map.from(_additionalOptions),
//       'order_info': Map.from(_orderInfo),
//       // 'total_price': totalPrice,
//       'timestamp': DateTime.now().toIso8601String(),
//     };
//   }

//   // إرسال الطلب النهائي
//   Future<bool> submitOrder() async {
//     try {
//       // هنا يمكنك إضافة منطق إرسال الطلب إلى الخادم
//       final orderData = getOrderSummary();
//       print('إرسال الطلب: $orderData');

//       // محاكاة إرسال الطلب
//       await Future.delayed(const Duration(seconds: 2));

//       return true;
//     } catch (e) {
//       print('خطأ في إرسال الطلب: $e');
//       return false;
//     }
//   }

//   // إعادة تعيين الطلب
//   void resetOrder() {
//     _selectedFabric.value = '';
//     _modelSelections.clear();
//     _measurements.clear();
//     _additionalOptions.clear();
//     _orderInfo.clear();
//     _currentStepIndex.value = 0;
//     _currentModelPage.value = 0;

//     // إعادة تعيين الخيارات الإضافية
//     for (var option in additionalOptionFields) {
//       _additionalOptions[option['key']] = false;
//     }

//     // إعادة تعيين معلومات الطلب
//     _orderInfo['payment_method'] = 'نقداً';
//     _orderInfo['delivery_date'] = _formatDate(
//       DateTime.now().add(const Duration(days: 7)),
//     );

//     update();
//   }

//   // الحصول على عنوان الخطوة
//   String getStepTitle(SelectionStep step) {
//     switch (step) {
//       case SelectionStep.fabricSelection:
//         return 'اختيار القماش';
//       case SelectionStep.modelSelection:
//         return 'اختيار الموديلات';
//       case SelectionStep.customerMeasurements:
//         return 'قياسات العميل';
//       case SelectionStep.additionalOptions:
//         return 'خيارات إضافية';
//       case SelectionStep.orderInfo:
//         return 'معلومات الطلب';
//       case SelectionStep.orderConfirmation:
//         return 'تأكيد الطلب';
//     }
//   }

//   // الحصول على أيقونة الخطوة
//   IconData getStepIcon(SelectionStep step) {
//     switch (step) {
//       case SelectionStep.fabricSelection:
//         return Icons.shopping_bag;
//       case SelectionStep.modelSelection:
//         return Icons.category;
//       case SelectionStep.customerMeasurements:
//         return Icons.straighten;
//       case SelectionStep.additionalOptions:
//         return Icons.add_circle;
//       case SelectionStep.orderInfo:
//         return Icons.description;
//       case SelectionStep.orderConfirmation:
//         return Icons.check_circle;
//     }
//   }
// }
