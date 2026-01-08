// color_converter.dart
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';

class ColorListConverter extends TypeConverter<List<Color>, String> {
  const ColorListConverter();

  @override
  List<Color> fromSql(String fromDb) {
    if (fromDb.isEmpty) return [];
    return fromDb.split(',').map((hex) {
      return Color(int.parse(hex, radix: 16));
    }).toList();
  }

  @override
  String toSql(List<Color> value) {
    return value.map((color) => color.value.toRadixString(16)).join(',');
  }
}
