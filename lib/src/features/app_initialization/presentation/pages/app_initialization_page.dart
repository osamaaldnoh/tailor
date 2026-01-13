import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/routes/routes.dart';
import 'package:tailoring/src/features/app_initialization/presentation/getX/app_initialization_controller.dart';

class AppInitializationPage extends StatelessWidget {
  final AppInitializationController _controller = Get.find();

  @override
  Widget build(BuildContext context) {
    // استدعاء التهيئة عند أول تحميل للشاشة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.initializeAppOnce();
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (_controller.isInitializing) {
          return _buildLoadingScreen();
        }

        if (_controller.errorMessage.isNotEmpty) {
          return _buildErrorScreen();
        }

        if (_controller.isInitialized) {
          // الانتقال إلى الشاشة الرئيسية بعد التهيئة
          Future.delayed(Duration.zero, () {
            Get.offNamed(AppRoutes.bottomNavBar);
          });
          return _buildSuccessScreen();
        }

        return _buildInitialScreen();
      }),
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: CircularProgressIndicator(
              strokeWidth: 8,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          ),
          SizedBox(height: 30),
          Text(
            'جاري تهيئة التطبيق...',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'هذه العملية تتم مرة واحدة فقط',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 20),
          LinearProgressIndicator(
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 80),
            SizedBox(height: 20),
            Text(
              'خطأ في التهيئة',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              _controller.errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[700]),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => _controller.initializeAppOnce(),
              icon: Icon(Icons.refresh),
              label: Text('إعادة المحاولة'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Get.offNamed(AppRoutes.bottomNavBar); // الانتقال رغم الخطأ
              },
              child: Text('المتابعة رغم الخطأ'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 80),
          SizedBox(height: 20),
          Text(
            'تم التهيئة بنجاح',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'جاري الانتقال إلى الشاشة الرئيسية...',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 20),
          CircularProgressIndicator(),
        ],
      ),
    );
  }

  Widget _buildInitialScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FlutterLogo(size: 100),
          SizedBox(height: 30),
          Text(
            'مرحباً بك في التطبيق',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'سيتم تهيئة البيانات المطلوبة',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => _controller.initializeAppOnce(),
            child: Text('بدء التهيئة'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            ),
          ),
        ],
      ),
    );
  }
}
