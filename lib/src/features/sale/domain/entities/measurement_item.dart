class ThobeMeasurement {
  final int id;
  final String label;

  /// نسب مئوية بالنسبة للصورة
  final double x1;
  final double y1;
  final double x2;
  final double y2;

  const ThobeMeasurement({
    required this.id,
    required this.label,
    required this.x1,
    required this.y1,
    required this.x2,
    required this.y2,
  });
}

const thobeMeasurements = [
  // 1️⃣ الطول
  ThobeMeasurement(id: 1, label: 'الطول', x1: 0.5, y1: 0.14, x2: 0.5, y2: 0.96),

  // 2️⃣ عرض الصدر
  ThobeMeasurement(
    id: 2,
    label: 'عرض الصدر',
    x1: 0.36,
    y1: 0.39,
    x2: 0.64,
    y2: 0.39,
  ),

  // 3️⃣ عرض الكتف
  ThobeMeasurement(
    id: 3,
    label: 'عرض الكتف',
    x1: 0.30,
    y1: 0.20,
    x2: 0.70,
    y2: 0.20,
  ),

  // 4️⃣ طول الكم
  ThobeMeasurement(
    id: 4,
    label: 'طول الكم',
    x1: 0.70,
    y1: 0.20,
    x2: 0.78,
    y2: 0.48,
  ),

  // 5️⃣ دوران الرقبة
  ThobeMeasurement(
    id: 5,
    label: 'دوران الرقبة',
    x1: 0.42,
    y1: 0.12,
    x2: 0.58,
    y2: 0.12,
  ),

  // 6️⃣ طول الجنب
  ThobeMeasurement(
    id: 6,
    label: 'طول الجنب',
    x1: 0.34,
    y1: 0.38,
    x2: 0.34,
    y2: 0.96,
  ),

  // 7️⃣ عرض الوسط
  ThobeMeasurement(
    id: 7,
    label: 'عرض الوسط',
    x1: 0.36,
    y1: 0.58,
    x2: 0.64,
    y2: 0.58,
  ),

  // 8️⃣ عرض الكم
  ThobeMeasurement(
    id: 8,
    label: 'عرض الكم',
    x1: 0.70,
    y1: 0.49,
    x2: 0.78,
    y2: 0.49,
  ),
];
