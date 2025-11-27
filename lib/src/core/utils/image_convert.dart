import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' as services;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart' show getTemporaryDirectory;
import 'package:json_annotation/json_annotation.dart';

class ImageUtils {
  /// تحويل مسار الصورة إلى Uint8List مع معالجة الأخطاء
  static Future<Uint8List?> convertImageToUint8List(String? imagePath) async {
    if (imagePath == null) return null;

    try {
      return await File(imagePath).readAsBytes();
    } catch (e) {
      debugPrint('Error reading image file: $e');
      return null;
    }
  }

  /// تحويل أصول التطبيق إلى Uint8List
  static Future<Uint8List> convertAssetImageToUint8List(
    String assetPath,
  ) async {
    try {
      final ByteData data = await services.rootBundle.load(assetPath);
      return data.buffer.asUint8List();
    } catch (e) {
      debugPrint('Error loading asset: $e');
      rethrow; // إعادة الخطأ لأنها مشكلة في التكوين
    }
  }

  /// اختيار صورة من الجهاز وإرجاعها كـ Uint8List
  static Future<Uint8List?> pickImageAsUint8List({
    required ImageSource source,
    int imageQuality = 100,
  }) async {
    try {
      final XFile? pickedFile = await ImagePicker().pickImage(
        source: source,
        imageQuality: imageQuality,
      );
      return pickedFile != null
          ? await convertImageToUint8List(pickedFile.path)
          : null;
    } catch (e) {
      debugPrint('Image picking failed: $e');
      return null;
    }
  }

  /// حفظ Uint8List في ملف مؤقت مع اسم فريد
  static Future<String?> saveUint8ListToTempFile(Uint8List? data) async {
    if (data == null || data.isEmpty) return null;

    try {
      final tempDir = await getTemporaryDirectory();
      final fileName = 'img_${DateTime.now().millisecondsSinceEpoch}.png';
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(data);
      return file.path;
    } catch (e) {
      debugPrint('Error saving temp file: $e');
      return null;
    }
  }
}

class Uint8ListConverter extends JsonConverter<Uint8List?, String?> {
  const Uint8ListConverter();

  @override
  Uint8List? fromJson(String? json) {
    if (json == null || json.isEmpty) return null;

    try {
      return base64Decode(json);
    } catch (e) {
      debugPrint('Base64 decode error: $e');
      return null;
    }
  }

  @override
  String? toJson(Uint8List? object) {
    if (object == null || object.isEmpty) return null;
    return base64Encode(object);
  }

  // الدوال المساعدة للاستخدام مع @JsonKey
  static Uint8List? fromJsonStatic(String? json) =>
      const Uint8ListConverter().fromJson(json);

  static String? toJsonStatic(Uint8List? object) =>
      const Uint8ListConverter().toJson(object);
}
