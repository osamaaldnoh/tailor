import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_strings.dart';
import 'package:tailoring/src/core/enums/status.dart';
import 'package:tailoring/src/core/services/shared_per.dart';
import 'package:tailoring/src/core/types/initialize_types.dart';
import 'package:tailoring/src/core/widgets/dialogs/app_massege.dart';
import 'package:tailoring/src/features/app_initialization/domain/usecases/usecases.dart';

class AppInitializationController extends GetxController {
  final InitializeDefaultItemTypesUseCase initializeDefaultItemTypesUseCase;

  final RxBool _isInitializing = false.obs;
  final RxBool _isInitialized = false.obs;
  final RxString _errorMessage = ''.obs;

  bool get isInitializing => _isInitializing.value;
  bool get isInitialized => _isInitialized.value;
  String get errorMessage => _errorMessage.value;

  AppInitializationController(this.initializeDefaultItemTypesUseCase);

  // هذا الدالة يتم استدعاؤها مرة واحدة عند بداية التطبيق
  Future<void> initializeAppOnce() async {
    // تحقق من حالة التهيئة في SharedPreferences
    final prefs = Get.find<SharedPreferencesService>();
    final alreadyInitialized = prefs.getBool(AppKeys.appInitialized) ?? false;

    if (alreadyInitialized) {
      _isInitialized.value = true;
      return; // تم التهيئة مسبقًا
    }

    try {
      _isInitializing.value = true;
      _errorMessage.value = '';
      final response =
      // 2. إنشاء البيانات الأولية لأنواع المنتجات
      await initializeDefaultItemTypesUseCase.call(
        InitializeTypes.initializeDefaultItemTypes(),
      );

      response.fold(
        (failure) {
          _errorMessage.value = failure.message;
        },
        (success) async {
          _isInitialized.value = true;
          // 3. حفظ حالة التهيئة
          await prefs.setBool('app_initialized', true);

          _isInitialized.value = true;
          Get.snackbar(
            'تم بنجاح',
            'تم تهيئة التطبيق بنجاح',
            snackPosition: SnackPosition.BOTTOM,
          );
        },
      );
    } catch (e) {
      _errorMessage.value = 'فشل في تهيئة التطبيق: $e';
      MessageServiceProvider.snackBar(
        message: "فشل في تهيئة التطبيق",
        toastType: ToastType.error,
      );
    } finally {
      _isInitializing.value = false;
    }
  }

  // لإعادة التهيئة (لأغراض الاختبار)
  Future<void> resetInitialization() async {
    final prefs = Get.find<SharedPreferencesService>();
    await prefs.remove('app_initialized');
    _isInitialized.value = false;
  }
}
