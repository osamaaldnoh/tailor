import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

enum SelectionStep {
  fabricSelection,
  modelSelection,
  customerMeasurements,
  additionalOptions,
  orderInfo,
  orderConfirmation,
}

class OrderController extends GetxController {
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
  final RxInt _selectedFabricId = 0.obs;
  int get selectedFabricId => _selectedFabricId.value;

  final RxMap<int, int> _modelSelections = <int, int>{}.obs;
  Map<int, int> get modelSelections => _modelSelections;

  final RxMap<String, String> _measurements = <String, String>{}.obs;
  Map<String, String> get measurements => _measurements;

  final RxMap<String, bool> _additionalOptions = <String, bool>{}.obs;
  Map<String, bool> get additionalOptions => _additionalOptions;

  final RxMap<String, String> _orderInfo = <String, String>{}.obs;
  Map<String, String> get orderInfo => _orderInfo;

  final RxBool isLoading = false.obs;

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

  // ========== تهيئة الكونترولر ==========
  @override
  void onInit() {
    super.onInit();
  }

  // ========== الدوال الأساسية ==========
  Future<void> initialize(List<ModelCategoryEntity> categories) async {
    isLoading.value = true;
    update();

    try {
      _allCategories.assignAll(categories);

      // تعيين القيم الافتراضية لمعلومات الطلب
      _orderInfo['payment_method'] = 'نقداً';
      _orderInfo['delivery_date'] = _formatDate(
        DateTime.now().add(const Duration(days: 7)),
      );
      _orderInfo['customer_id'] = '1';
      _orderInfo['customer_name'] = '';
      _orderInfo['customer_phone'] = '';
      _orderInfo['delivery_address'] = '';
    } catch (e) {
      print('خطأ في تهيئة OrderController: $e');
    } finally {
      isLoading.value = false;
      update();
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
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
        return _selectedFabricId.value > 0;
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
        return true;
      case SelectionStep.additionalOptions:
        return true;
      case SelectionStep.orderInfo:
        return _orderInfo['customer_name']?.isNotEmpty == true &&
            _orderInfo['customer_phone']?.isNotEmpty == true &&
            _orderInfo['delivery_date']?.isNotEmpty == true;
      case SelectionStep.orderConfirmation:
        return _selectedFabricId.value > 0 &&
            _modelSelections.isNotEmpty &&
            _measurements.isNotEmpty &&
            _orderInfo['customer_name']?.isNotEmpty == true;
    }
  }

  // ========== دوال التحديث ==========
  void selectFabric(ItemEntity fabric) {
    try {
      _selectedFabricId.value = fabric.id ?? 0;
      update();
    } catch (e) {
      print('خطأ في اختيار القماش: $e');
    }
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

  addOrderDetail(
    OrderDetailEntity detailNew, {
    bool? isEdit,
    OrderDetailEntity? oldDetail,
  }) {
    if (isEdit == true) {
      // في حالة التعديل، نبحث عن العنصر القديم أولاً
      if (oldDetail != null) {
        // البحث عن العنصر القديم باستخدام معايير الهوية الخاصة به
        final oldIndex = _orderDetails.indexWhere(
          (d) => d.fabricId == oldDetail.fabricId,
        );

        if (oldIndex != -1) {
          // حذف العنصر القديم
          _orderDetails.removeAt(oldIndex);

          // البحث عن عنصر موجود مسبقاً بنفس معايير الهوية للعنصر الجديد
          final newIndex = _orderDetails.indexWhere(
            (d) => d.fabricId == detailNew.fabricId,
          );

          if (newIndex != -1) {
            // إذا وجد عنصر بنفس معايير الهوية، نستبدله
            _orderDetails[newIndex] = detailNew;
          } else {
            // إذا لم يوجد، نضيف العنصر الجديد
            _orderDetails.add(detailNew);
          }

          _orderDetails.value = _orderDetails;
          Get.back();
        } else {
          // إذا لم يتم العثور على العنصر القديم
          Get.snackbar(
            'خطأ',
            'لم يتم العثور على العنصر المطلوب للتعديل',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        // إذا لم يتم توفير العنصر القديم
        Get.snackbar(
          'خطأ',
          'بيانات العنصر القديم مطلوبة للتعديل',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } else {
      // حالة الإضافة العادية (بدون تعديل)
      final index = _orderDetails.indexWhere(
        (deta) => deta.fabricId == detailNew.fabricId,
      );

      if (index == -1) {
        _orderDetails.add(detailNew);
        _orderDetails.value = _orderDetails;
        Get.back();
      } else {
        MessageServiceImpl().showConfirmationDialog(
          // : Get.context!,
          title: 'تم اضافة الصنف بنفس الوحدة مسبقاً',
          message: 'هل تريد تعديل الكمية او الاستبدال',
          onConfirm: () {
            final existingDetail = _orderDetails[index];
            final updatedDetail = existingDetail.copyWith(
              qty: detailNew.qty,
              unitPrice: detailNew.unitPrice,
              rowTotal: (detailNew.qty) * existingDetail.unitPrice,
            );
            _orderDetails[index] = updatedDetail;
            _orderDetails.value = _orderDetails;
            Get.back();
          },
          // onCancel: () {
          //   _orderDetails[index] = detailNew;
          //   _orderDetails.value = _orderDetails;
          //   Get.back();
          // },
          confirmText: 'الكمية',
          cancelText: 'الاستبدال',
          confirmTextColor: Get.context!.theme.primaryColor,
          // : Icons.warning,
        );
      }
    }
    _orderDetails.refresh();
    _orderDetails.refresh();
  }

  // ========== دوال الطلب ==========
  Map<String, dynamic> prepareOrderData() {
    final timestamp = DateTime.now().toIso8601String();
    final customerId = int.tryParse(_orderInfo['customer_id'] ?? '0') ?? 0;

    return {
      'bill': {
        'customerId': customerId,
        'invoiceDate': timestamp,
        'paymentMethodId': _getPaymentMethodId(
          _orderInfo['payment_method'] ?? '',
        ),
        'notes': _orderInfo['special_notes'] ?? '',
      },
      'fabric': {'id': selectedFabricId},
      'models': Map.from(_modelSelections),
      'measurements': Map.from(_measurements),
      'options': Map.from(_additionalOptions),
      'orderInfo': Map.from(_orderInfo),
      'summary': getOrderSummary(),
    };
  }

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

  Map<String, dynamic> getOrderSummary() {
    return {
      'fabric_id': selectedFabricId,
      'models': Map.from(_modelSelections),
      'measurements': Map.from(_measurements),
      'additional_options': Map.from(_additionalOptions),
      'order_info': Map.from(_orderInfo),
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  // ========== إعادة التعيين ==========
  void resetOrder() {
    _selectedFabricId.value = 0;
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

    // إعادة تعيين معلومات الطلب
    _orderInfo['payment_method'] = 'نقداً';
    _orderInfo['delivery_date'] = _formatDate(
      DateTime.now().add(const Duration(days: 7)),
    );
    _orderInfo['customer_id'] = '1';
    _orderInfo['customer_name'] = '';
    _orderInfo['customer_phone'] = '';
    _orderInfo['delivery_address'] = '';

    update();
  }

  // ========== دوال العرض ==========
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


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:tailoring/src/core/constants/constants.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
// import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/item_unit_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/item_unit/item_unit_controller.dart';
// import 'package:tailoring/src/features/tailoring_core/presentation/getX/items/item_controller.dart';

// enum SelectionStep {
//   fabricSelection,
//   modelSelection,
//   customerMeasurements,
//   additionalOptions,
//   orderInfo,
//   orderConfirmation,
// }

// class OrderController extends GetxController {
//   // ========== التبعيات ==========
//   late final ItemController itemController;
//   late final ItemUnitController itemUnitController;

//   // ========== البيانات الأساسية ==========
//   final RxList<ModelCategoryEntity> _allCategories =
//       <ModelCategoryEntity>[].obs;
//   List<ModelCategoryEntity> get allCategories => _allCategories;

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

//   final RxInt _currentStepIndex = 0.obs;
//   int get currentStepIndex => _currentStepIndex.value;
//   SelectionStep get currentStep => _steps[currentStepIndex];

//   final int itemsPerPage = 6;
//   final RxInt _currentModelPage = 0.obs;
//   RxInt get currentModelPage => _currentModelPage;

//   // ========== بيانات الطلب ==========
//   final RxString _selectedFabric = ''.obs;
//   RxString get selectedFabric => _selectedFabric;
//   final RxInt _selectedFabricId = 0.obs;
//   int get selectedFabricId => _selectedFabricId.value;
//   final RxDouble _selectedFabricPrice = 0.0.obs;
//   double get selectedFabricPrice => _selectedFabricPrice.value;
//   final RxInt _selectedFabricUnitId = 0.obs;
//   int get selectedFabricUnitId => _selectedFabricUnitId.value;

//   final RxMap<int, int> _modelSelections = <int, int>{}.obs;
//   Map<int, int> get modelSelections => _modelSelections;

//   final RxMap<String, String> _measurements = <String, String>{}.obs;
//   Map<String, String> get measurements => _measurements;

//   final RxMap<String, bool> _additionalOptions = <String, bool>{}.obs;
//   Map<String, bool> get additionalOptions => _additionalOptions;

//   final RxMap<String, String> _orderInfo = <String, String>{}.obs;
//   Map<String, String> get orderInfo => _orderInfo;

//   final RxBool isLoading = false.obs;
//   bool get _isLoading => isLoading.value;

//   // ========== الكيانات الجديدة ==========
//   OrderBillEntity? orderBill;
//   final RxList<OrderDetailEntity> _orderDetails = <OrderDetailEntity>[].obs;
//   List<OrderDetailEntity> get orderDetails => _orderDetails;

//   final RxList<OrderSizeEntity> _orderSizes = <OrderSizeEntity>[].obs;
//   List<OrderSizeEntity> get orderSizes => _orderSizes;

//   final RxList<OrderModelEntity> _orderModels = <OrderModelEntity>[].obs;
//   List<OrderModelEntity> get orderModels => _orderModels;

//   final RxList<OrderOptionEntity> _orderOptions = <OrderOptionEntity>[].obs;
//   List<OrderOptionEntity> get orderOptions => _orderOptions;

//   // ========== الأقمشة الحقيقية ==========
//   final RxList<ItemEntity> _fabrics = <ItemEntity>[].obs;
//   List<ItemEntity> get fabrics => _fabrics;

//   final RxMap<int, ItemUnitEntity> _fabricUnits = <int, ItemUnitEntity>{}.obs;
//   Map<int, ItemUnitEntity> get fabricUnits => _fabricUnits;

//   // ألوان للأقمشة (للعرض فقط)
//   static const Map<String, Color> _fabricColors = {
//     'المينا': Colors.blue,
//     'محلي': Colors.green,
//     'قطني': Colors.orange,
//     'حرير': Colors.purple,
//     'صوف': Colors.brown,
//     'مخمل': Colors.red,
//     'قزاز': Colors.teal,
//     'ساتان': Colors.pink,
//     'دبلن': Colors.indigo,
//     'كشمير': Colors.amber,
//     'دينم': Colors.blueGrey,
//     'ليكرا': Colors.lightBlue,
//   };

//   // ========== بيانات الاختيارات ==========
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

//   final List<Map<String, dynamic>> additionalOptionFields = [
//     {'label': 'تطريز يدوي', 'key': 'hand_embroidery', 'price': 200.0},
//     {'label': 'إضافة جيوب داخلية', 'key': 'inner_pockets', 'price': 50.0},
//     {'label': 'خياطة خاصة', 'key': 'special_stitching', 'price': 100.0},
//     {'label': 'إضافة سحاب', 'key': 'add_zipper', 'price': 75.0},
//     {'label': 'تفصيل سريع (24 ساعة)', 'key': 'fast_delivery', 'price': 150.0},
//     {'label': 'تغليف هدايا', 'key': 'gift_packaging', 'price': 30.0},
//   ];

//   final List<Map<String, dynamic>> orderInfoFields = [
//     {
//       'label': 'اسم العميل',
//       'key': 'customer_name',
//       'type': 'text',
//       'required': true,
//     },
//     {
//       'label': 'رقم هاتف العميل',
//       'key': 'customer_phone',
//       'type': 'phone',
//       'required': true,
//     },
//     {
//       'label': 'تاريخ التسليم',
//       'key': 'delivery_date',
//       'type': 'date',
//       'required': true,
//     },
//     {
//       'label': 'طريقة الدفع',
//       'key': 'payment_method',
//       'type': 'dropdown',
//       'options': ['نقداً', 'بطاقة ائتمان', 'تحويل بنكي'],
//       'required': true,
//     },
//     {
//       'label': 'ملاحظات خاصة',
//       'key': 'special_notes',
//       'type': 'text',
//       'required': false,
//     },
//     {
//       'label': 'العنوان للتسليم',
//       'key': 'delivery_address',
//       'type': 'text',
//       'required': false,
//     },
//   ];

//   // ========== تهيئة الكونترولر ==========
//   @override
//   void onInit() {
//     super.onInit();
//     // الحصول على التبعيات
//     itemController = Get.find<ItemController>();
//     itemUnitController = Get.find<ItemUnitController>();
//   }

//   // ========== الدوال الأساسية ==========
//   Future<void> initialize(List<ModelCategoryEntity> categories) async {
//     isLoading.value = true;
//     update();

//     try {
//       _allCategories.assignAll(categories);

//       // تحميل الأقمشة الحقيقية
//       await _loadRealFabrics();

//       // تهيئة الخيارات الإضافية
//       for (var option in additionalOptionFields) {
//         _additionalOptions[option['key']] = false;
//       }

//       // تعيين القيم الافتراضية لمعلومات الطلب
//       _orderInfo['payment_method'] = 'نقداً';
//       _orderInfo['delivery_date'] = _formatDate(
//         DateTime.now().add(const Duration(days: 7)),
//       );
//       _orderInfo['customer_id'] = '1';
//       _orderInfo['customer_name'] = '';
//       _orderInfo['customer_phone'] = '';
//       _orderInfo['delivery_address'] = '';
//     } catch (e) {
//       print('خطأ في تهيئة OrderController: $e');
//       Get.snackbar(
//         'خطأ',
//         'فشل في تحميل البيانات: $e',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//       update();
//     }
//   }

//   Future<void> _loadRealFabrics() async {
//     try {
//       // انتظار تحميل الأصناف إذا لم تكن محملة
//       if (itemController.items.isEmpty) {
//         await itemController.fetchItems();
//       }

//       // فلترة الأقمشة (افترض أن type == 1 للأقمشة)
//       final fabricItems =
//           itemController.items
//               .where(
//                 (item) =>
//                     item.type == AppKeys.fabricsId && item.isStopped != true,
//               )
//               .toList();

//       _fabrics.assignAll(fabricItems);

//       // تحميل وحدات القياس للأقمشة
//       await _loadFabricUnits(fabricItems);

//       print('تم تحميل ${_fabrics.length} نوع قماش');
//     } catch (e) {
//       print('خطأ في تحميل الأقمشة الحقيقية: $e');
//       _fabrics.assignAll([]);
//       Get.snackbar(
//         'تحذير',
//         'لم يتم العثور على أقمشة، يرجى إضافة أقمشة أولاً',
//         backgroundColor: Colors.orange,
//         colorText: Colors.white,
//       );
//     }
//   }

//   Future<void> _loadFabricUnits(List<ItemEntity> fabrics) async {
//     try {
//       if (itemUnitController.itemUnits.isEmpty) {
//         await itemUnitController.fetchItemUnits();
//       }

//       for (var fabric in fabrics) {
//         final fabricId = fabric.id;
//         if (fabricId != null) {
         
//           // البحث عن وحدة القياس الرئيسية للقماش
//           final unit = itemUnitController.itemUnits.firstWhere(
//             (unit) => unit.itemId == fabricId && unit.unitorders == true,
//             orElse: () => ItemUnitEntity.empty(),
//           );
//           print("unit: $unit");

//           if (unit.id != null) {
//             _fabricUnits[fabricId] = unit;
//           }
//         }
//       }
//     } catch (e) {
//       print('خطأ في تحميل وحدات القياس: $e');
//     }
//   }

//   String _formatDate(DateTime date) {
//     return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
//   }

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

//   int get totalModelPages {
//     if (_allCategories.isEmpty) return 0;
//     return (_allCategories.length / itemsPerPage).ceil();
//   }

//   bool get isCurrentStepCompleted {
//     switch (currentStep) {
//       case SelectionStep.fabricSelection:
//         return _selectedFabric.isNotEmpty && _selectedFabricId.value > 0;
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
//         for (var field in measurementFields) {
//           if (field['required'] == true &&
//               (_measurements[field['key']]?.isEmpty ?? true)) {
//             return false;
//           }
//         }
//         return true;
//       case SelectionStep.additionalOptions:
//         return true;
//       case SelectionStep.orderInfo:
//         return _orderInfo['customer_name']?.isNotEmpty == true &&
//             _orderInfo['customer_phone']?.isNotEmpty == true &&
//             _orderInfo['delivery_date']?.isNotEmpty == true;
//       case SelectionStep.orderConfirmation:
//         return _selectedFabric.isNotEmpty &&
//             _modelSelections.isNotEmpty &&
//             _measurements.isNotEmpty &&
//             _orderInfo['customer_name']?.isNotEmpty == true;
//     }
//   }

//   double get totalPrice {
//     double total = selectedFabricPrice;
//     for (var option in additionalOptionFields) {
//       if (_additionalOptions[option['key']] == true) {
//         total += option['price'];
//       }
//     }
//     return total;
//   }

//   // ========== دوال التحديد ==========
//   void selectFabric(ItemEntity fabric, ItemUnitEntity unit, double price) {
//     _selectedFabric.value = fabric.name;
//     _selectedFabricId.value = fabric.id ?? 0;
//     _selectedFabricPrice.value = price;
//     _selectedFabricUnitId.value = unit.id ?? 0;
//     update();
//   }

//   void selectModel(int categoryId, int modelId) {
//     _modelSelections[categoryId] = modelId;
//     update();
//   }

//   void updateMeasurement(String key, String value) {
//     _measurements[key] = value;
//     update();
//   }

//   void toggleAdditionalOption(String key, bool value) {
//     _additionalOptions[key] = value;
//     update();
//   }

//   void updateOrderInfo(String key, String value) {
//     _orderInfo[key] = value;
//     update();
//   }

//   // ========== التنقل ==========
//   void goToNextStep() {
//     if (currentStepIndex < _steps.length - 1 && isCurrentStepCompleted) {
//       _currentStepIndex.value++;
//       update();
//     }
//   }

//   void goToPreviousStep() {
//     if (currentStepIndex > 0) {
//       _currentStepIndex.value--;
//       update();
//     }
//   }

//   void goToStep(int stepIndex) {
//     if (stepIndex >= 0 && stepIndex < _steps.length) {
//       _currentStepIndex.value = stepIndex;
//       update();
//     }
//   }

//   void goToNextModelPage() {
//     if (currentModelPage < totalModelPages - 1) {
//       _currentModelPage.value++;
//       update();
//     }
//   }

//   void goToPreviousModelPage() {
//     if (currentModelPage > 0) {
//       _currentModelPage.value--;
//       update();
//     }
//   }

//   // ========== دوال مساعدة للأقمشة ==========
//   Color getFabricColor(String fabricName) {
//     return _fabricColors[fabricName] ?? _getRandomColor(fabricName);
//   }

//   Color _getRandomColor(String seed) {
//     // توليد لون عشوائي ثابت بناءً على اسم القماش
//     final hash = seed.hashCode;
//     return Color(hash & 0xFFFFFF).withOpacity(1.0);
//   }

//   double getFabricPrice(ItemEntity fabric) {
//     final fabricId = fabric.id;
//     if (fabricId == null) return 0.0;

//     final unit = _fabricUnits[fabricId];
//     if (unit?.id == null) return 0.0;

//     // استخدام سعر البيع بالتجزئة
//     return unit!.retailPrice.toDouble();
//   }

//   String getFabricUnit(ItemEntity fabric) {
//     final fabricId = fabric.id;
//     if (fabricId == null) return 'متر';

//     final unit = _fabricUnits[fabricId];
//     // يمكنك إضافة منطق للحصول على اسم الوحدة
//     return 'متر';
//   }

//   ItemUnitEntity? getFabricUnitEntity(int fabricId) {
//     return _fabricUnits[fabricId];
//   }

//   // ========== دوال الطلب الجديدة ==========
//   Future<Map<String, dynamic>> prepareOrderData() async {
//     final timestamp = DateTime.now().toIso8601String();
//     final customerId = int.tryParse(_orderInfo['customer_id'] ?? '0') ?? 0;
//     final subTotal = _calculateSubTotal();
//     final totalTax = _calculateTax();
//     final grandTotal = _calculateGrandTotal();

//     // 1. إنشاء فاتورة الطلب
//     orderBill = OrderBillEntity(
//       id: null,
//       customerId: customerId,
//       invoiceDate: timestamp,
//       paymentMethodId: _getPaymentMethodId(_orderInfo['payment_method'] ?? ''),
//       subTotal: subTotal,
//       totalTax: totalTax,
//       totalDiscount: 0.0,
//       grandTotal: grandTotal,
//       referenseNo: null,
//       orderType: 0,
//       orderStatus: 0,
//       notes: _orderInfo['special_notes'] ?? '',
//       createdAt: timestamp,
//       createdBy: 1,
//       updatedAt: null,
//       updatedBy: null,
//       deletedAt: null,
//     );

//     // 2. إنشاء تفاصيل الطلب
//     _orderDetails.clear();
//     _orderDetails.add(
//       OrderDetailEntity(
//         id: null,
//         billId: 0,
//         fabricId: selectedFabricId,
//         qty: 1.0,
//         unitPrice: selectedFabricPrice,
//         rowTotal: selectedFabricPrice,
//         status: 1,
//         createdAt: timestamp,
//         createdBy: 1,
//         updatedAt: null,
//         updatedBy: null,
//         deletedAt: null,
//       ),
//     );

//     // 3. إنشاء قياسات الطلب
//     _orderSizes.clear();
//     for (var entry in _measurements.entries) {
//       if (entry.value.isNotEmpty) {
//         _orderSizes.add(
//           OrderSizeEntity(
//             sizeDetailsId: null,
//             billId: 0,
//             itemId: _getMainItemId(),
//             sizeId: _getSizeIdByKey(entry.key),
//             sizeValue: double.tryParse(entry.value) ?? 0.0,
//             sizeGuideId: 1,
//             createdAt: timestamp,
//             createdBy: 1,
//             updatedAt: null,
//             updatedBy: null,
//             deletedAt: null,
//           ),
//         );
//       }
//     }

//     // 4. إنشاء موديلات الطلب
//     _orderModels.clear();
//     for (var entry in _modelSelections.entries) {
//       _orderModels.add(
//         OrderModelEntity(
//           id: null,
//           billId: 0,
//           itemId: _getMainItemId(),
//           modelId: entry.value,
//           createdAt: timestamp,
//           updatedAt: null,
//         ),
//       );
//     }

//     // 5. إنشاء خيارات الطلب
//     _orderOptions.clear();
//     final selectedOptions = _additionalOptions.entries.where((e) => e.value);
//     for (var option in selectedOptions) {
//       final optionId = _getSewingOptionId(option.key);
//       if (optionId > 0) {
//         _orderOptions.add(
//           OrderOptionEntity(
//             id: null,
//             billId: 0,
//             itemId: _getMainItemId(),
//             sewingOptionsId: optionId,
//             createdAt: timestamp,
//             updatedAt: null,
//           ),
//         );
//       }
//     }

//     return {
//       'bill': orderBill,
//       'details': _orderDetails,
//       'sizes': _orderSizes,
//       'models': _orderModels,
//       'options': _orderOptions,
//       'summary': getOrderSummary(),
//     };
//   }

//   // ========== دوال مساعدة ==========
//   int _getPaymentMethodId(String method) {
//     switch (method) {
//       case 'بطاقة ائتمان':
//         return 1;
//       case 'تحويل بنكي':
//         return 2;
//       default:
//         return 0;
//     }
//   }

//   double _calculateSubTotal() {
//     double total = selectedFabricPrice;
//     for (var option in additionalOptionFields) {
//       if (_additionalOptions[option['key']] == true) {
//         total += option['price'];
//       }
//     }
//     return total;
//   }

//   double _calculateTax() {
//     return _calculateSubTotal() * 0.15;
//   }

//   double _calculateGrandTotal() {
//     return _calculateSubTotal() + _calculateTax();
//   }

//   int _getMainItemId() {
//     return 1;
//   }

//   int _getSizeIdByKey(String key) {
//     final sizeMap = {
//       'shoulder': 1,
//       'chest': 2,
//       'waist': 3,
//       'arm': 4,
//       'total_length': 5,
//       'neck_circumference': 6,
//       'wrist_circumference': 7,
//       'thigh_circumference': 8,
//     };
//     return sizeMap[key] ?? 0;
//   }

//   int _getSewingOptionId(String key) {
//     final optionMap = {
//       'hand_embroidery': 1,
//       'inner_pockets': 2,
//       'special_stitching': 3,
//       'add_zipper': 4,
//       'fast_delivery': 5,
//       'gift_packaging': 6,
//     };
//     return optionMap[key] ?? 0;
//   }

//   // ========== إرسال الطلب ==========
//   Future<bool> submitOrder() async {
//     try {
//       isLoading.value = true;
//       update();

//       final orderData = await prepareOrderData();
//       print('بيانات الطلب الجاهزة:');
//       print('فاتورة: ${jsonEncode(orderData['bill'])}');
//       print('عدد التفاصيل: ${_orderDetails.length}');
//       print('عدد القياسات: ${_orderSizes.length}');
//       print('عدد الموديلات: ${_orderModels.length}');
//       print('عدد الخيارات: ${_orderOptions.length}');

//       // هنا ستقوم بإرسال البيانات إلى API
//       // await _orderRepository.createOrder(orderData);

//       await Future.delayed(const Duration(seconds: 2));

//       Get.snackbar(
//         'نجاح',
//         'تم حفظ الطلب بنجاح',
//         backgroundColor: Colors.green,
//         colorText: Colors.white,
//       );

//       resetOrder();
//       return true;
//     } catch (e) {
//       print('خطأ في إرسال الطلب: $e');
//       Get.snackbar(
//         'خطأ',
//         'فشل في حفظ الطلب: $e',
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       return false;
//     } finally {
//       isLoading.value = false;
//       update();
//     }
//   }

//   // ========== دوال إضافية ==========
//   Map<String, dynamic> getOrderSummary() {
//     final fabric = fabrics.firstWhere(
//       (f) => f.id == selectedFabricId,
//       orElse: () => ItemEntity.empty(),
//     );

//     return {
//       'fabric': selectedFabric.value,
//       'fabric_id': selectedFabricId,
//       'fabric_price': selectedFabricPrice,
//       'fabric_unit': getFabricUnit(fabric),
//       'models': Map.from(_modelSelections),
//       'measurements': Map.from(_measurements),
//       'additional_options': Map.from(_additionalOptions),
//       'order_info': Map.from(_orderInfo),
//       'total_price': totalPrice,
//       'tax': _calculateTax(),
//       'grand_total': _calculateGrandTotal(),
//       'timestamp': DateTime.now().toIso8601String(),
//     };
//   }

//   void resetOrder() {
//     _selectedFabric.value = '';
//     _selectedFabricId.value = 0;
//     _selectedFabricPrice.value = 0.0;
//     _selectedFabricUnitId.value = 0;
//     _modelSelections.clear();
//     _measurements.clear();
//     _additionalOptions.clear();
//     _orderInfo.clear();
//     _orderDetails.clear();
//     _orderSizes.clear();
//     _orderModels.clear();
//     _orderOptions.clear();
//     orderBill = null;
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
//     _orderInfo['customer_id'] = '1';
//     _orderInfo['customer_name'] = '';
//     _orderInfo['customer_phone'] = '';
//     _orderInfo['delivery_address'] = '';

//     update();
//   }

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

//   // دالة للتحقق من وجود أقمشة
//   bool get hasFabrics => _fabrics.isNotEmpty;

//   // دالة لإعادة تحميل الأقمشة
//   Future<void> reloadFabrics() async {
//     await _loadRealFabrics();
//     update();
//   }
// }



// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/features/orders/domain/entities/order_detail_entity.dart';
// // import 'package:tailoring/src/features/orders/domain/entities/order_model_entity.dart';
// // import 'package:tailoring/src/features/orders/domain/entities/order_option_entity.dart';
// // import 'package:tailoring/src/features/orders/domain/entities/order_size_entity.dart';
// // import 'package:tailoring/src/features/orders/domain/entities/orders_bill_entity.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

// // enum SelectionStep {
// //   fabricSelection,
// //   modelSelection,
// //   customerMeasurements,
// //   additionalOptions,
// //   orderInfo,
// //   orderConfirmation,
// // }

// // class OrderController extends GetxController {
// //   // ========== البيانات الأساسية ==========
// //   final RxList<ModelCategoryEntity> _allCategories =
// //       <ModelCategoryEntity>[].obs;
// //   List<ModelCategoryEntity> get allCategories => _allCategories;

// //   final RxList<SelectionStep> _steps =
// //       <SelectionStep>[
// //         SelectionStep.fabricSelection,
// //         SelectionStep.modelSelection,
// //         SelectionStep.customerMeasurements,
// //         SelectionStep.additionalOptions,
// //         SelectionStep.orderInfo,
// //         SelectionStep.orderConfirmation,
// //       ].obs;
// //   List<SelectionStep> get steps => _steps;

// //   final RxInt _currentStepIndex = 0.obs;
// //   int get currentStepIndex => _currentStepIndex.value;
// //   SelectionStep get currentStep => _steps[currentStepIndex];

// //   final int itemsPerPage = 6;
// //   final RxInt _currentModelPage = 0.obs;
// //   RxInt get currentModelPage => _currentModelPage;

// //   // ========== بيانات الطلب ==========
// //   final RxString _selectedFabric = ''.obs;
// //   RxString get selectedFabric => _selectedFabric;
// //   final RxInt _selectedFabricId = 0.obs;
// //   int get selectedFabricId => _selectedFabricId.value;
// //   final RxDouble _selectedFabricPrice = 0.0.obs;
// //   double get selectedFabricPrice => _selectedFabricPrice.value;

// //   final RxMap<int, int> _modelSelections = <int, int>{}.obs;
// //   Map<int, int> get modelSelections => _modelSelections;

// //   final RxMap<String, String> _measurements = <String, String>{}.obs;
// //   Map<String, String> get measurements => _measurements;

// //   final RxMap<String, bool> _additionalOptions = <String, bool>{}.obs;
// //   Map<String, bool> get additionalOptions => _additionalOptions;

// //   final RxMap<String, String> _orderInfo = <String, String>{}.obs;
// //   Map<String, String> get orderInfo => _orderInfo;

// //   final RxBool _isLoading = false.obs;
// //   bool get isLoading => _isLoading.value;

// //   // ========== الكيانات الجديدة ==========
// //   OrderBillEntity? orderBill;
// //   final RxList<OrderDetailEntity> _orderDetails = <OrderDetailEntity>[].obs;
// //   List<OrderDetailEntity> get orderDetails => _orderDetails;

// //   final RxList<OrderSizeEntity> _orderSizes = <OrderSizeEntity>[].obs;
// //   List<OrderSizeEntity> get orderSizes => _orderSizes;

// //   final RxList<OrderModelEntity> _orderModels = <OrderModelEntity>[].obs;
// //   List<OrderModelEntity> get orderModels => _orderModels;

// //   final RxList<OrderOptionEntity> _orderOptions = <OrderOptionEntity>[].obs;
// //   List<OrderOptionEntity> get orderOptions => _orderOptions;

// //   // ========== بيانات الاختيارات ==========
// //   final List<Map<String, dynamic>> fabrics = [
// //     {
// //       'id': 1,
// //       'name': 'المينا',
// //       'price': 150.0,
// //       'unit': 'متر',
// //       'value': 'المينا',
// //       'color': Colors.blue,
// //     },
// //     {
// //       'id': 2,
// //       'name': 'محلي',
// //       'price': 500.0,
// //       'unit': 'ثوب كبير',
// //       'value': 'محلي',
// //       'color': Colors.green,
// //     },
// //     {
// //       'id': 3,
// //       'name': 'قطني',
// //       'price': 300.0,
// //       'unit': 'متر',
// //       'value': 'قطني',
// //       'color': Colors.orange,
// //     },
// //     {
// //       'id': 4,
// //       'name': 'حرير',
// //       'price': 800.0,
// //       'unit': 'متر',
// //       'value': 'حرير',
// //       'color': Colors.purple,
// //     },
// //     {
// //       'id': 5,
// //       'name': 'صوف',
// //       'price': 600.0,
// //       'unit': 'متر',
// //       'value': 'صوف',
// //       'color': Colors.brown,
// //     },
// //     {
// //       'id': 6,
// //       'name': 'مخمل',
// //       'price': 900.0,
// //       'unit': 'متر',
// //       'value': 'مخمل',
// //       'color': Colors.red,
// //     },
// //   ];

// //   final List<Map<String, dynamic>> measurementFields = [
// //     {'label': 'طول الكتف', 'key': 'shoulder', 'unit': 'سم', 'required': true},
// //     {'label': 'طول الصدر', 'key': 'chest', 'unit': 'سم', 'required': true},
// //     {'label': 'طول الخصر', 'key': 'waist', 'unit': 'سم', 'required': true},
// //     {'label': 'طول الذراع', 'key': 'arm', 'unit': 'سم', 'required': true},
// //     {
// //       'label': 'طول الطقم',
// //       'key': 'total_length',
// //       'unit': 'سم',
// //       'required': true,
// //     },
// //     {
// //       'label': 'محيط الرقبة',
// //       'key': 'neck_circumference',
// //       'unit': 'سم',
// //       'required': false,
// //     },
// //     {
// //       'label': 'محيط اليد',
// //       'key': 'wrist_circumference',
// //       'unit': 'سم',
// //       'required': false,
// //     },
// //     {
// //       'label': 'محيط الفخذ',
// //       'key': 'thigh_circumference',
// //       'unit': 'سم',
// //       'required': false,
// //     },
// //   ];

// //   final List<Map<String, dynamic>> additionalOptionFields = [
// //     {'label': 'تطريز يدوي', 'key': 'hand_embroidery', 'price': 200.0},
// //     {'label': 'إضافة جيوب داخلية', 'key': 'inner_pockets', 'price': 50.0},
// //     {'label': 'خياطة خاصة', 'key': 'special_stitching', 'price': 100.0},
// //     {'label': 'إضافة سحاب', 'key': 'add_zipper', 'price': 75.0},
// //     {'label': 'تفصيل سريع (24 ساعة)', 'key': 'fast_delivery', 'price': 150.0},
// //     {'label': 'تغليف هدايا', 'key': 'gift_packaging', 'price': 30.0},
// //   ];

// //   final List<Map<String, dynamic>> orderInfoFields = [
// //     {
// //       'label': 'اسم العميل',
// //       'key': 'customer_name',
// //       'type': 'text',
// //       'required': true,
// //     },
// //     {
// //       'label': 'رقم هاتف العميل',
// //       'key': 'customer_phone',
// //       'type': 'phone',
// //       'required': true,
// //     },
// //     {
// //       'label': 'تاريخ التسليم',
// //       'key': 'delivery_date',
// //       'type': 'date',
// //       'required': true,
// //     },
// //     {
// //       'label': 'طريقة الدفع',
// //       'key': 'payment_method',
// //       'type': 'dropdown',
// //       'options': ['نقداً', 'بطاقة ائتمان', 'تحويل بنكي'],
// //       'required': true,
// //     },
// //     {
// //       'label': 'ملاحظات خاصة',
// //       'key': 'special_notes',
// //       'type': 'text',
// //       'required': false,
// //     },
// //     {
// //       'label': 'العنوان للتسليم',
// //       'key': 'delivery_address',
// //       'type': 'text',
// //       'required': false,
// //     },
// //   ];

// //   // ========== الدوال الأساسية ==========
// //   Future<void> initialize(List<ModelCategoryEntity> categories) async {
// //     _isLoading.value = true;
// //     await Future.delayed(const Duration(milliseconds: 100));
// //     _allCategories.assignAll(categories);

// //     for (var option in additionalOptionFields) {
// //       _additionalOptions[option['key']] = false;
// //     }

// //     _orderInfo['payment_method'] = 'نقداً';
// //     _orderInfo['delivery_date'] = _formatDate(
// //       DateTime.now().add(const Duration(days: 7)),
// //     );
// //     _orderInfo['customer_id'] = '1'; // TODO: استبدال بـ ID العميل الفعلي

// //     _isLoading.value = false;
// //     update();
// //   }

// //   String _formatDate(DateTime date) {
// //     return '${date.day}/${date.month}/${date.year}';
// //   }

// //   List<ModelCategoryEntity> get currentPageCategories {
// //     if (_allCategories.isEmpty) return [];
// //     final startIndex = currentModelPage.value * itemsPerPage;
// //     if (startIndex >= _allCategories.length) return [];
// //     final endIndex = startIndex + itemsPerPage;
// //     return _allCategories.sublist(
// //       startIndex,
// //       endIndex > _allCategories.length ? _allCategories.length : endIndex,
// //     );
// //   }

// //   int get totalModelPages {
// //     if (_allCategories.isEmpty) return 0;
// //     return (_allCategories.length / itemsPerPage).ceil();
// //   }

// //   bool get isCurrentStepCompleted {
// //     switch (currentStep) {
// //       case SelectionStep.fabricSelection:
// //         return _selectedFabric.isNotEmpty && _selectedFabricId.value > 0;
// //       case SelectionStep.modelSelection:
// //         final pageCategories = currentPageCategories;
// //         if (pageCategories.isEmpty) return false;
// //         for (final category in pageCategories) {
// //           if (category.id != null &&
// //               !_modelSelections.containsKey(category.id!)) {
// //             return false;
// //           }
// //         }
// //         return true;
// //       case SelectionStep.customerMeasurements:
// //         for (var field in measurementFields) {
// //           if (field['required'] == true &&
// //               (_measurements[field['key']]?.isEmpty ?? true)) {
// //             return false;
// //           }
// //         }
// //         return true;
// //       case SelectionStep.additionalOptions:
// //         return true;
// //       case SelectionStep.orderInfo:
// //         return _orderInfo['customer_name']?.isNotEmpty == true &&
// //             _orderInfo['customer_phone']?.isNotEmpty == true &&
// //             _orderInfo['delivery_date']?.isNotEmpty == true;
// //       case SelectionStep.orderConfirmation:
// //         return _selectedFabric.isNotEmpty &&
// //             _modelSelections.isNotEmpty &&
// //             _measurements.isNotEmpty &&
// //             _orderInfo['customer_name']?.isNotEmpty == true;
// //     }
// //   }

// //   double get totalPrice {
// //     double total = selectedFabricPrice;
// //     for (var option in additionalOptionFields) {
// //       if (_additionalOptions[option['key']] == true) {
// //         total += option['price'];
// //       }
// //     }
// //     return total;
// //   }

// //   // ========== دوال التحديد ==========
// //   void selectFabric(String fabric, int fabricId, double price) {
// //     _selectedFabric.value = fabric;
// //     _selectedFabricId.value = fabricId;
// //     _selectedFabricPrice.value = price;
// //     update();
// //   }

// //   void selectModel(int categoryId, int modelId) {
// //     _modelSelections[categoryId] = modelId;
// //     update();
// //   }

// //   void updateMeasurement(String key, String value) {
// //     _measurements[key] = value;
// //     update();
// //   }

// //   void toggleAdditionalOption(String key, bool value) {
// //     _additionalOptions[key] = value;
// //     update();
// //   }

// //   void updateOrderInfo(String key, String value) {
// //     _orderInfo[key] = value;
// //     update();
// //   }

// //   // ========== التنقل ==========
// //   void goToNextStep() {
// //     if (currentStepIndex < _steps.length - 1 && isCurrentStepCompleted) {
// //       _currentStepIndex.value++;
// //       update();
// //     }
// //   }

// //   void goToPreviousStep() {
// //     if (currentStepIndex > 0) {
// //       _currentStepIndex.value--;
// //       update();
// //     }
// //   }

// //   void goToStep(int stepIndex) {
// //     if (stepIndex >= 0 && stepIndex < _steps.length) {
// //       _currentStepIndex.value = stepIndex;
// //       update();
// //     }
// //   }

// //   void goToNextModelPage() {
// //     if (currentModelPage < totalModelPages - 1) {
// //       _currentModelPage.value++;
// //       update();
// //     }
// //   }

// //   void goToPreviousModelPage() {
// //     if (currentModelPage > 0) {
// //       _currentModelPage.value--;
// //       update();
// //     }
// //   }

// //   // ========== دوال الطلب الجديدة ==========
// //   Future<Map<String, dynamic>> prepareOrderData() async {
// //     final timestamp = DateTime.now().toIso8601String();
// //     final customerId = int.tryParse(_orderInfo['customer_id'] ?? '0') ?? 0;
// //     final subTotal = _calculateSubTotal();
// //     final totalTax = _calculateTax();
// //     final grandTotal = _calculateGrandTotal();

// //     // 1. إنشاء فاتورة الطلب
// //     orderBill = OrderBillEntity(
// //       id: null,
// //       customerId: customerId,
// //       invoiceDate: timestamp,
// //       paymentMethodId: _getPaymentMethodId(_orderInfo['payment_method'] ?? ''),
// //       subTotal: subTotal,
// //       totalTax: totalTax,
// //       totalDiscount: 0.0,
// //       grandTotal: grandTotal,
// //       referenseNo: null,
// //       orderType: 0,
// //       orderStatus: 0,
// //       notes: _orderInfo['special_notes'] ?? '',
// //       createdAt: timestamp,
// //       createdBy: 1,
// //       updatedAt: null,
// //       updatedBy: null,
// //       deletedAt: null,
// //     );

// //     // 2. إنشاء تفاصيل الطلب
// //     _orderDetails.clear();
// //     _orderDetails.add(
// //       OrderDetailEntity(
// //         id: null,
// //         billId: 0,
// //         fabricId: selectedFabricId,
// //         qty: 1.0,
// //         unitPrice: selectedFabricPrice,
// //         rowTotal: selectedFabricPrice,
// //         status: 1,
// //         createdAt: timestamp,
// //         createdBy: 1,
// //         updatedAt: null,
// //         updatedBy: null,
// //         deletedAt: null,
// //       ),
// //     );

// //     // 3. إنشاء قياسات الطلب
// //     _orderSizes.clear();
// //     for (var entry in _measurements.entries) {
// //       if (entry.value.isNotEmpty) {
// //         _orderSizes.add(
// //           OrderSizeEntity(
// //             sizeDetailsId: null,
// //             billId: 0,
// //             itemId: _getMainItemId(),
// //             sizeId: _getSizeIdByKey(entry.key),
// //             sizeValue: double.tryParse(entry.value) ?? 0.0,
// //             sizeGuideId: 1,
// //             createdAt: timestamp,
// //             createdBy: 1,
// //             updatedAt: null,
// //             updatedBy: null,
// //             deletedAt: null,
// //           ),
// //         );
// //       }
// //     }

// //     // 4. إنشاء موديلات الطلب
// //     _orderModels.clear();
// //     for (var entry in _modelSelections.entries) {
// //       _orderModels.add(
// //         OrderModelEntity(
// //           id: null,
// //           billId: 0,
// //           itemId: _getMainItemId(),
// //           modelId: entry.value,
// //           createdAt: timestamp,
// //           updatedAt: null,
// //         ),
// //       );
// //     }

// //     // 5. إنشاء خيارات الطلب
// //     _orderOptions.clear();
// //     final selectedOptions = _additionalOptions.entries.where((e) => e.value);
// //     for (var option in selectedOptions) {
// //       final optionId = _getSewingOptionId(option.key);
// //       if (optionId > 0) {
// //         _orderOptions.add(
// //           OrderOptionEntity(
// //             id: null,
// //             billId: 0,
// //             itemId: _getMainItemId(),
// //             sewingOptionsId: optionId,
// //             createdAt: timestamp,
// //             updatedAt: null,
// //           ),
// //         );
// //       }
// //     }

// //     return {
// //       'bill': orderBill,
// //       'details': _orderDetails,
// //       'sizes': _orderSizes,
// //       'models': _orderModels,
// //       'options': _orderOptions,
// //       'summary': getOrderSummary(),
// //     };
// //   }

// //   // ========== دوال مساعدة ==========
// //   int _getPaymentMethodId(String method) {
// //     switch (method) {
// //       case 'بطاقة ائتمان':
// //         return 1;
// //       case 'تحويل بنكي':
// //         return 2;
// //       default:
// //         return 0;
// //     }
// //   }

// //   double _calculateSubTotal() {
// //     double total = selectedFabricPrice;
// //     for (var option in additionalOptionFields) {
// //       if (_additionalOptions[option['key']] == true) {
// //         total += option['price'];
// //       }
// //     }
// //     return total;
// //   }

// //   double _calculateTax() {
// //     return _calculateSubTotal() * 0.15;
// //   }

// //   double _calculateGrandTotal() {
// //     return _calculateSubTotal() + _calculateTax();
// //   }

// //   int _getMainItemId() {
// //     return 1;
// //   }

// //   int _getSizeIdByKey(String key) {
// //     final sizeMap = {
// //       'shoulder': 1,
// //       'chest': 2,
// //       'waist': 3,
// //       'arm': 4,
// //       'total_length': 5,
// //       'neck_circumference': 6,
// //       'wrist_circumference': 7,
// //       'thigh_circumference': 8,
// //     };
// //     return sizeMap[key] ?? 0;
// //   }

// //   int _getSewingOptionId(String key) {
// //     final optionMap = {
// //       'hand_embroidery': 1,
// //       'inner_pockets': 2,
// //       'special_stitching': 3,
// //       'add_zipper': 4,
// //       'fast_delivery': 5,
// //       'gift_packaging': 6,
// //     };
// //     return optionMap[key] ?? 0;
// //   }

// //   // ========== إرسال الطلب ==========
// //   Future<bool> submitOrder() async {
// //     try {
// //       _isLoading.value = true;
// //       update();

// //       final orderData = await prepareOrderData();
// //       print('بيانات الطلب الجاهزة:');
// //       print('فاتورة: ${jsonEncode(orderData['bill'])}');
// //       print('عدد التفاصيل: ${_orderDetails.length}');
// //       print('عدد القياسات: ${_orderSizes.length}');
// //       print('عدد الموديلات: ${_orderModels.length}');
// //       print('عدد الخيارات: ${_orderOptions.length}');

// //       await Future.delayed(const Duration(seconds: 2));

// //       Get.snackbar(
// //         'نجاح',
// //         'تم حفظ الطلب بنجاح',
// //         backgroundColor: Colors.green,
// //         colorText: Colors.white,
// //       );

// //       resetOrder();
// //       return true;
// //     } catch (e) {
// //       print('خطأ في إرسال الطلب: $e');
// //       Get.snackbar(
// //         'خطأ',
// //         'فشل في حفظ الطلب: $e',
// //         backgroundColor: Colors.red,
// //         colorText: Colors.white,
// //       );
// //       return false;
// //     } finally {
// //       _isLoading.value = false;
// //       update();
// //     }
// //   }

// //   // ========== دوال إضافية ==========
// //   Map<String, dynamic> getOrderSummary() {
// //     return {
// //       'fabric': selectedFabric.value,
// //       'fabric_price': selectedFabricPrice,
// //       'models': Map.from(_modelSelections),
// //       'measurements': Map.from(_measurements),
// //       'additional_options': Map.from(_additionalOptions),
// //       'order_info': Map.from(_orderInfo),
// //       'total_price': totalPrice,
// //       'tax': _calculateTax(),
// //       'grand_total': _calculateGrandTotal(),
// //       'timestamp': DateTime.now().toIso8601String(),
// //     };
// //   }

// //   void resetOrder() {
// //     _selectedFabric.value = '';
// //     _selectedFabricId.value = 0;
// //     _selectedFabricPrice.value = 0.0;
// //     _modelSelections.clear();
// //     _measurements.clear();
// //     _additionalOptions.clear();
// //     _orderInfo.clear();
// //     _orderDetails.clear();
// //     _orderSizes.clear();
// //     _orderModels.clear();
// //     _orderOptions.clear();
// //     orderBill = null;
// //     _currentStepIndex.value = 0;
// //     _currentModelPage.value = 0;

// //     for (var option in additionalOptionFields) {
// //       _additionalOptions[option['key']] = false;
// //     }

// //     _orderInfo['payment_method'] = 'نقداً';
// //     _orderInfo['delivery_date'] = _formatDate(
// //       DateTime.now().add(const Duration(days: 7)),
// //     );
// //     _orderInfo['customer_id'] = '1';

// //     update();
// //   }

// //   String getStepTitle(SelectionStep step) {
// //     switch (step) {
// //       case SelectionStep.fabricSelection:
// //         return 'اختيار القماش';
// //       case SelectionStep.modelSelection:
// //         return 'اختيار الموديلات';
// //       case SelectionStep.customerMeasurements:
// //         return 'قياسات العميل';
// //       case SelectionStep.additionalOptions:
// //         return 'خيارات إضافية';
// //       case SelectionStep.orderInfo:
// //         return 'معلومات الطلب';
// //       case SelectionStep.orderConfirmation:
// //         return 'تأكيد الطلب';
// //     }
// //   }

// //   IconData getStepIcon(SelectionStep step) {
// //     switch (step) {
// //       case SelectionStep.fabricSelection:
// //         return Icons.shopping_bag;
// //       case SelectionStep.modelSelection:
// //         return Icons.category;
// //       case SelectionStep.customerMeasurements:
// //         return Icons.straighten;
// //       case SelectionStep.additionalOptions:
// //         return Icons.add_circle;
// //       case SelectionStep.orderInfo:
// //         return Icons.description;
// //       case SelectionStep.orderConfirmation:
// //         return Icons.check_circle;
// //     }
// //   }
// // }


