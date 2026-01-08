import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

enum SelectionStep {
  fabricSelection, // الخطوة 1: اختيار القماش
  modelSelection, // الخطوة 2: اختيار الموديلات
  customerMeasurements, // الخطوة 3: قياسات العميل
  additionalOptions, // الخطوة 4: خيارات إضافية
  orderInfo, // الخطوة 5: معلومات الطلب
  orderConfirmation, // الخطوة 6: تأكيد الطلب
}

class CategorySelectionController extends GetxController {
  // جميع التصنيفات
  final RxList<ModelCategoryEntity> _allCategories =
      <ModelCategoryEntity>[].obs;
  List<ModelCategoryEntity> get allCategories => _allCategories;

  // الخطوات الست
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

  // الخطوة الحالية
  final RxInt _currentStepIndex = 0.obs;
  int get currentStepIndex => _currentStepIndex.value;
  SelectionStep get currentStep => _steps[currentStepIndex];

  // عدد التصنيفات في كل صفحة من اختيار الموديلات
  final int itemsPerPage = 6;

  // الصفحة الحالية في اختيار الموديلات
  final RxInt _currentModelPage = 0.obs;
  RxInt get currentModelPage => _currentModelPage;

  // التحديدات لكل تصنيف
  final RxMap<int, int> _modelSelections = <int, int>{}.obs;
  Map<int, int> get modelSelections => _modelSelections;

  // اختيار القماش
  final RxString _selectedFabric = ''.obs;
  RxString get selectedFabric => _selectedFabric;

  // قياسات العميل
  final RxMap<String, String> _measurements = <String, String>{}.obs;
  Map<String, String> get measurements => _measurements;

  // الخيارات الإضافية
  final RxMap<String, bool> _additionalOptions = <String, bool>{}.obs;
  Map<String, bool> get additionalOptions => _additionalOptions;

  // معلومات الطلب
  final RxMap<String, String> _orderInfo = <String, String>{}.obs;
  Map<String, String> get orderInfo => _orderInfo;

  // حالة التحميل
  final RxBool _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  // قائمة الأقمشة المتاحة
  final List<Map<String, dynamic>> fabrics = [
    {
      'name': 'المينا',
      'price': '0.0',
      'unit': 'متر',
      'value': 'المينا',
      'color': Colors.blue,
    },
    {
      'name': 'محلي',
      'price': '500.0',
      'unit': 'ثوب كبير',
      'value': 'محلي',
      'color': Colors.green,
    },
    {
      'name': 'قطني',
      'price': '300.0',
      'unit': 'متر',
      'value': 'قطني',
      'color': Colors.orange,
    },
    {
      'name': 'حرير',
      'price': '800.0',
      'unit': 'متر',
      'value': 'حرير',
      'color': Colors.purple,
    },
    {
      'name': 'صوف',
      'price': '600.0',
      'unit': 'متر',
      'value': 'صوف',
      'color': Colors.brown,
    },
    {
      'name': 'مخمل',
      'price': '900.0',
      'unit': 'متر',
      'value': 'مخمل',
      'color': Colors.red,
    },
  ];

  // قياسات العميل الأساسية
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

  // الخيارات الإضافية
  final List<Map<String, dynamic>> additionalOptionFields = [
    {'label': 'تطريز يدوي', 'key': 'hand_embroidery', 'price': 200.0},
    {'label': 'إضافة جيوب داخلية', 'key': 'inner_pockets', 'price': 50.0},
    {'label': 'خياطة خاصة', 'key': 'special_stitching', 'price': 100.0},
    {'label': 'إضافة سحاب', 'key': 'add_zipper', 'price': 75.0},
    {'label': 'تفصيل سريع (24 ساعة)', 'key': 'fast_delivery', 'price': 150.0},
    {'label': 'تغليف هدايا', 'key': 'gift_packaging', 'price': 30.0},
  ];

  // معلومات الطلب
  final List<Map<String, dynamic>> orderInfoFields = [
    {'label': 'تاريخ التسليم', 'key': 'delivery_date', 'type': 'date'},
    {
      'label': 'طريقة الدفع',
      'key': 'payment_method',
      'type': 'dropdown',
      'options': ['نقداً', 'بطاقة ائتمان', 'تحويل بنكي'],
    },
    {'label': 'ملاحظات خاصة', 'key': 'special_notes', 'type': 'text'},
    {'label': 'العنوان للتسليم', 'key': 'delivery_address', 'type': 'text'},
    {'label': 'رقم هاتف العميل', 'key': 'customer_phone', 'type': 'phone'},
    {
      'label': 'اسم العميل',
      'key': 'customer_name',
      'type': 'text',
      'required': true,
    },
  ];

  // تهيئة البيانات
  Future<void> initialize(List<ModelCategoryEntity> categories) async {
    _isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 100));
    _allCategories.assignAll(categories);

    // تهيئة الخيارات الإضافية
    for (var option in additionalOptionFields) {
      _additionalOptions[option['key']] = false;
    }

    // تهيئة معلومات الطلب
    _orderInfo['payment_method'] = 'نقداً';
    _orderInfo['delivery_date'] = _formatDate(
      DateTime.now().add(const Duration(days: 7)),
    );

    _isLoading.value = false;
    update();
  }

  // تنسيق التاريخ
  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // التصنيفات للصفحة الحالية من اختيار الموديلات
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

  // إجمالي عدد صفحات اختيار الموديلات
  int get totalModelPages {
    if (_allCategories.isEmpty) return 0;
    return (_allCategories.length / itemsPerPage).ceil();
  }

  // التحقق من إكمال الخطوة الحالية
  bool get isCurrentStepCompleted {
    switch (currentStep) {
      case SelectionStep.fabricSelection:
        return _selectedFabric.isNotEmpty;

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
        // التحقق من القياسات الأساسية
        for (var field in measurementFields) {
          if (field['required'] == true &&
              (_measurements[field['key']]?.isEmpty ?? true)) {
            return false;
          }
        }
        return true;

      case SelectionStep.additionalOptions:
        // الخيارات الإضافية اختيارية
        return true;

      case SelectionStep.orderInfo:
        // التحقق من المعلومات الأساسية
        return _orderInfo['customer_name']?.isNotEmpty == true &&
            _orderInfo['customer_phone']?.isNotEmpty == true;

      case SelectionStep.orderConfirmation:
        // يمكن التأكيد إذا كانت جميع الخطوات مكتملة
        return _selectedFabric.isNotEmpty &&
            _modelSelections.isNotEmpty &&
            _measurements.isNotEmpty &&
            _orderInfo['customer_name']?.isNotEmpty == true;
    }
  }

  // حساب السعر الإجمالي
  double get totalPrice {
    double total = 0.0;

    // سعر القماش
    final selectedFabricData = fabrics.firstWhere(
      (f) => f['value'] == selectedFabric.value,
      orElse: () => {'price': 0.0},
    );
    total += double.tryParse(selectedFabricData['price'].toString()) ?? 0.0;

    // إضافة أسعار الخيارات الإضافية
    for (var option in additionalOptionFields) {
      if (_additionalOptions[option['key']] == true) {
        total += option['price'];
      }
    }

    return total;
  }

  // اختيار القماش
  void selectFabric(String fabric) {
    _selectedFabric.value = fabric;
    update();
  }

  // تحديد موديل
  void selectModel(int categoryId, int modelId) {
    _modelSelections[categoryId] = modelId;
    update();
  }

  // تحديث قياسات العميل
  void updateMeasurement(String key, String value) {
    _measurements[key] = value;
    update();
  }

  // تحديث الخيارات الإضافية
  void toggleAdditionalOption(String key, bool value) {
    _additionalOptions[key] = value;
    update();
  }

  // تحديث معلومات الطلب
  void updateOrderInfo(String key, String value) {
    _orderInfo[key] = value;
    update();
  }

  // الانتقال للخطوة التالية
  void goToNextStep() {
    if (currentStepIndex < _steps.length - 1) {
      _currentStepIndex.value++;
      update();
    }
  }

  // الانتقال للخطوة السابقة
  void goToPreviousStep() {
    if (currentStepIndex > 0) {
      _currentStepIndex.value--;
      update();
    }
  }

  // الانتقال لخطوة محددة
  void goToStep(int stepIndex) {
    if (stepIndex >= 0 && stepIndex < _steps.length) {
      _currentStepIndex.value = stepIndex;
      update();
    }
  }

  // الانتقال للصفحة التالية في اختيار الموديلات
  void goToNextModelPage() {
    if (currentModelPage < totalModelPages - 1) {
      _currentModelPage.value++;
      update();
    }
  }

  // الانتقال للصفحة السابقة في اختيار الموديلات
  void goToPreviousModelPage() {
    if (currentModelPage > 0) {
      _currentModelPage.value--;
      update();
    }
  }

  // الحصول على ملخص الطلب
  Map<String, dynamic> getOrderSummary() {
    return {
      'fabric': selectedFabric.value,
      'models': Map.from(_modelSelections),
      'measurements': Map.from(_measurements),
      'additional_options': Map.from(_additionalOptions),
      'order_info': Map.from(_orderInfo),
      'total_price': totalPrice,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  // إرسال الطلب النهائي
  Future<bool> submitOrder() async {
    try {
      // هنا يمكنك إضافة منطق إرسال الطلب إلى الخادم
      final orderData = getOrderSummary();
      print('إرسال الطلب: $orderData');

      // محاكاة إرسال الطلب
      await Future.delayed(const Duration(seconds: 2));

      return true;
    } catch (e) {
      print('خطأ في إرسال الطلب: $e');
      return false;
    }
  }

  // إعادة تعيين الطلب
  void resetOrder() {
    _selectedFabric.value = '';
    _modelSelections.clear();
    _measurements.clear();
    _additionalOptions.clear();
    _orderInfo.clear();
    _currentStepIndex.value = 0;
    _currentModelPage.value = 0;

    // إعادة تعيين الخيارات الإضافية
    for (var option in additionalOptionFields) {
      _additionalOptions[option['key']] = false;
    }

    // إعادة تعيين معلومات الطلب
    _orderInfo['payment_method'] = 'نقداً';
    _orderInfo['delivery_date'] = _formatDate(
      DateTime.now().add(const Duration(days: 7)),
    );

    update();
  }

  // الحصول على عنوان الخطوة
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

  // الحصول على أيقونة الخطوة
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

// // controllers/category_selection_controller.dart
// import 'package:get/get.dart';
// import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

// class CategorySelectionController extends GetxController {
//   // جميع التصنيفات
//   final RxList<ModelCategoryEntity> _allCategories =
//       <ModelCategoryEntity>[].obs;
//   List<ModelCategoryEntity> get allCategories => _allCategories;

//   // الخطوة الحالية
//   final RxInt _currentStep = 1.obs;
//   int get currentStep => _currentStep.value;

//   // عدد التصنيفات في كل خطوة
//   final int itemsPerStep = 6;

//   // التحديدات لكل تصنيف
//   final RxMap<int, int> _selections = <int, int>{}.obs;
//   Map<int, int> get selections => _selections;

//   // حالة التحميل
//   final RxBool _isLoading = false.obs;
//   bool get isLoading => _isLoading.value;

//   // تهيئة البيانات
//   Future<void> initialize(List<ModelCategoryEntity> categories) async {
//     _isLoading.value = true;
//     await Future.delayed(const Duration(milliseconds: 100)); // تأخير بسيط

//     _allCategories.assignAll(categories);
//     _currentStep.value = 1;
//     _selections.clear();

//     _isLoading.value = false;
//     update(); // تحديث الواجهة
//   }

//   // التصنيفات للخطوة الحالية
//   List<ModelCategoryEntity> get currentStepCategories {
//     if (_allCategories.isEmpty) return [];

//     final startIndex = (currentStep - 1) * itemsPerStep;
//     if (startIndex >= _allCategories.length) return [];

//     final endIndex = startIndex + itemsPerStep;
//     return _allCategories.sublist(
//       startIndex,
//       endIndex > _allCategories.length ? _allCategories.length : endIndex,
//     );
//   }

//   // إجمالي عدد الخطوات
//   int get totalSteps {
//     if (_allCategories.isEmpty) return 0;
//     return (_allCategories.length / itemsPerStep).ceil();
//   }

//   // التحقق من إكمال الخطوة الحالية
//   bool get isCurrentStepCompleted {
//     final categories = currentStepCategories;
//     if (categories.isEmpty) return false;

//     for (final category in categories) {
//       if (category.id != null && !_selections.containsKey(category.id!)) {
//         return false;
//       }
//     }
//     return true;
//   }

//   // تحديد موديل
//   void selectModel(int categoryId, int modelId) {
//     _selections[categoryId] = modelId;
//     update();
//   }

//   // الانتقال للخطوة التالية
//   void goToNextStep() {
//     if (currentStep < totalSteps) {
//       _currentStep.value++;
//       update();
//     }
//   }

//   // الانتقال للخطوة السابقة
//   void goToPreviousStep() {
//     if (currentStep > 1) {
//       _currentStep.value--;
//       update();
//     }
//   }

//   // الانتقال لخطوة محددة
//   void goToStep(int step) {
//     if (step >= 1 && step <= totalSteps) {
//       _currentStep.value = step;
//       update();
//     }
//   }

//   // الحصول على ملخص التحديدات
//   Map<int, int> getSelectionsSummary() {
//     return Map.from(_selections);
//   }

//   // التحقق مما إذا كان هناك المزيد من الخطوات
//   bool get hasMoreSteps {
//     return currentStep < totalSteps;
//   }

//   // تحديث البيانات من الخارج
//   void refreshData(List<ModelCategoryEntity> categories) {
//     _allCategories.assignAll(categories);
//     update();
//   }
// }
// // // controllers/category_selection_controller.dart
// // import 'package:get/get.dart';
// // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

// // class CategorySelectionController extends GetxController {
// //   // جميع التصنيفات مقسمة إلى خطوات
// //   List<List<ModelCategoryEntity>> allSteps = [];
// //   RxInt currentStep = 1.obs; // الخطوة الحالية
// //   RxInt totalSteps = 0.obs; // إجمالي الخطوات

// //   // التحديدات لكل خطوة
// //   RxMap<int, int?> selections = <int, int?>{}.obs;

// //   // التحديدات النهائية
// //   RxMap<int, int> finalSelections = <int, int>{}.obs;

// //   // تهيئة الخطوات
// //   void setSteps(List<List<ModelCategoryEntity>> steps) {
// //     allSteps = steps;
// //     totalSteps.value = steps.length;
// //     if (currentStep.value > totalSteps.value) {
// //       currentStep.value = 1;
// //     }
// //     _initializeSelections();
// //   }

// //   // تهيئة التحديدات
// //   void _initializeSelections() {
// //     selections.clear();
// //     for (final step in allSteps) {
// //       for (final category in step) {
// //         if (category.id != null) {
// //           selections[category.id!] = null;
// //         }
// //       }
// //     }
// //   }

// //   // التصنيفات للخطوة الحالية
// //   List<ModelCategoryEntity> get currentStepCategories {
// //     if (allSteps.isEmpty || currentStep.value - 1 >= allSteps.length) {
// //       return [];
// //     }
// //     return allSteps[currentStep.value - 1];
// //   }

// //   // تحديد موديل
// //   void selectModel(int categoryId, int modelId) {
// //     selections[categoryId] = modelId;
// //     finalSelections[categoryId] = modelId;
// //     update();
// //   }

// //   // التحقق من إكمال الخطوة الحالية
// //   bool get isCurrentStepCompleted {
// //     if (currentStep.value - 1 >= allSteps.length) return false;

// //     final currentCategories = allSteps[currentStep.value - 1];
// //     for (final category in currentCategories) {
// //       if (category.id != null && selections[category.id] == null) {
// //         return false;
// //       }
// //     }
// //     return true;
// //   }

// //   // الانتقال للخطوة التالية
// //   void goToNextStep() {
// //     if (currentStep.value < totalSteps.value) {
// //       currentStep.value++;
// //       update();
// //     }
// //   }

// //   // الانتقال للخطوة السابقة
// //   void goToPreviousStep() {
// //     if (currentStep.value > 1) {
// //       currentStep.value--;
// //       update();
// //     }
// //   }

// //   // الانتقال لخطوة محددة
// //   void goToStep(int step) {
// //     if (step >= 1 && step <= totalSteps.value) {
// //       currentStep.value = step;
// //       update();
// //     }
// //   }

// //   // الحصول على ملخص التحديدات
// //   Map<int, int> getSelectionsSummary() {
// //     return Map.from(finalSelections);
// //   }

// //   // مسح التحديدات
// //   void clearSelections() {
// //     selections.clear();
// //     finalSelections.clear();
// //     update();
// //   }

// //   // الحصول على الموديلات المحددة كنص
// //   String getSelectedModelsText() {
// //     if (finalSelections.isEmpty) return 'لم يتم تحديد أي موديلات';

// //     final List<String> selected = [];
// //     for (final entry in finalSelections.entries) {
// //       selected.add('التصنيف ${entry.key}: الموديل ${entry.value}');
// //     }
// //     return selected.join('\n');
// //   }
// // }

// // // import 'package:get/get.dart';
// // // import 'package:tailoring/src/features/tailoring_core/domain/entities/model_category_entity.dart';

// // // class CategorySelectionController extends GetxController {
// // //   final int stepIndex;
// // //   CategorySelectionController({required this.stepIndex});

// // //   /// categoryId -> modelId
// // //   final Map<int, int> selections = {};

// // //   late List<ModelCategoryEntity> currentCategories;

// // //   void setCategories(List<ModelCategoryEntity> categories) {
// // //     currentCategories = categories;
// // //   }

// // //   void selectModel(int categoryId, int modelId) {
// // //     selections[categoryId] = modelId;
// // //     update();
// // //   }

// // //   bool get isStepCompleted => selections.length == currentCategories.length;
// // // }

// // // // import 'package:get/get.dart';

// // // // class CategorySelectionController extends GetxController {
// // // //   /// الاختيارات الحالية في الخطوة
// // // //   final RxSet<String> selections = <String>{}.obs;

// // // //   /// عدد الاختيارات المطلوبة للانتقال
// // // //   final RxInt requiredCount = 0.obs;

// // // //   /// تهيئة الخطوة
// // // //   void initStep(int count) {
// // // //     requiredCount.value = count;
// // // //     selections.clear();
// // // //   }

// // // //   /// اختيار عنصر
// // // //   void toggleSelection(String value, {bool single = true}) {
// // // //     if (single) {
// // // //       selections
// // // //         ..clear()
// // // //         ..add(value);
// // // //     } else {
// // // //       selections.contains(value)
// // // //           ? selections.remove(value)
// // // //           : selections.add(value);
// // // //     }
// // // //   }

// // // //   /// هل يمكن الانتقال
// // // //   bool get canProceed => selections.length >= requiredCount.value;
// // // // }

// // // // // // import 'package:get/get.dart';
// // // // // // class SaleController extends GetxController {
// // // // // // }

// // // // // import 'package:get/get.dart';

// // // // // class CategorySelectionPage extends GetxController {
// // // // //   /// يخزن الاختيارات حسب المفتاح
// // // // //   final selections = <String, RxSet<String>>{}.obs;

// // // // //   /// تسجيل متطلبات خطوة
// // // // //   void registerStep(String stepKey) {
// // // // //     selections.putIfAbsent(stepKey, () => <String>{}.obs);
// // // // //   }

// // // // //   /// اختيار عنصر
// // // // //   void toggleSelection(
// // // // //     String stepKey,
// // // // //     String value, {
// // // // //     bool singleChoice = true,
// // // // //   }) {
// // // // //     final set = selections[stepKey]!;

// // // // //     if (singleChoice) {
// // // // //       set
// // // // //         ..clear()
// // // // //         ..add(value);
// // // // //     } else {
// // // // //       set.contains(value) ? set.remove(value) : set.add(value);
// // // // //     }
// // // // //   }

// // // // //   /// التحقق من اكتمال خطوة
// // // // //   bool isStepComplete(String stepKey, int requiredCount) {
// // // // //     return selections[stepKey]!.length >= requiredCount;
// // // // //   }
// // // // // }
