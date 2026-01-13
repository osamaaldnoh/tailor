import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences preferences;

  SharedPreferencesService(this.preferences);

  // ================== SET METHODS ==================
  Future setString(String key, String value) async =>
      await preferences.setString(key, value);

  Future<void> setStringMap(String key, Map<String, dynamic> value) async {
    await preferences.setString(key, json.encode(value));
  }

  Future setBool(String key, bool value) async =>
      await preferences.setBool(key, value);

  Future setInt(String key, int value) async =>
      await preferences.setInt(key, value);

  Future setDouble(String key, double value) async =>
      await preferences.setDouble(key, value);

  Future setStringList(String key, List<String> value) async =>
      await preferences.setStringList(key, value);

  // ================== GET METHODS ==================
  String? getString(String key) => preferences.getString(key);

  Map<String, dynamic>? getStringMap(String key) {
    final value = preferences.getString(key);
    if (value != null) {
      return json.decode(value) as Map<String, dynamic>;
    }
    return null;
  }

  bool? getBool(String key) => preferences.getBool(key);
  int? getInt(String key) => preferences.getInt(key);
  double? getDouble(String key) => preferences.getDouble(key);
  List<String>? getStringList(String key) => preferences.getStringList(key);

  // ================== DELETE METHODS ==================

  /// حذف قيمة بمفتاح معين
  Future<bool> remove(String key) async => await preferences.remove(key);

  /// حذف قائمة من المفاتيح
  Future<void> removeMultiple(List<String> keys) async {
    for (final key in keys) {
      await preferences.remove(key);
    }
  }

  /// حذف جميع البيانات (إعادة تعيين)
  Future<bool> clearAll() async => await preferences.clear();

  /// حذف جميع البيانات باستثناء مفاتيح محددة
  Future<void> clearAllExcept(List<String> keysToKeep) async {
    final allKeys = preferences.getKeys();
    for (final key in allKeys) {
      if (!keysToKeep.contains(key)) {
        await preferences.remove(key);
      }
    }
  }

  // ================== CHECK METHODS ==================

  /// التحقق من وجود مفتاح
  bool containsKey(String key) => preferences.containsKey(key);

  /// الحصول على جميع المفاتيح
  Set<String> getKeys() => preferences.getKeys();

  // ================== COMPLEX DATA METHODS ==================

  /// حفظ قائمة من الخرائط (List<Map>)
  Future<void> setListOfMaps(
    String key,
    List<Map<String, dynamic>> list,
  ) async {
    final jsonList = list.map((map) => json.encode(map)).toList();
    await preferences.setStringList(key, jsonList);
  }

  /// جلب قائمة من الخرائط
  List<Map<String, dynamic>>? getListOfMaps(String key) {
    final jsonList = preferences.getStringList(key);
    if (jsonList != null) {
      return jsonList
          .map((jsonString) => json.decode(jsonString) as Map<String, dynamic>)
          .toList();
    }
    return null;
  }
}
