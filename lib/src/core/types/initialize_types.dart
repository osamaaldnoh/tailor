import 'package:tailoring/src/core/constants/app_strings.dart';
import 'package:tailoring/src/features/tailoring_core/domain/entities/items_types_entity.dart';

class InitializeTypes {
  static List<ItemsTypesEntity> initializeDefaultItemTypes() {
    return [
      ItemsTypesEntity(
        id: 1,
        typyName: 'منتج سلعي',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 2,
        typyName: 'منتج غذائي',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 3,
        typyName: 'منتج بطاقات رقمية',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 4,
        typyName: 'منتج رقم',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 5,
        typyName: 'منتج مجمع',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 6,
        typyName: 'منتج صناعي',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 7,
        typyName: 'بطاقات اهداء',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 8,
        typyName: 'منتج تبرع',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 9,
        typyName: 'فرصة تبرع',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 10,
        typyName: 'منتج خدمي',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 11,
        typyName: 'منتج بترولي',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 12,
        typyName: 'منتج خياط / منتج تفصيل',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: AppKeys.fabricsId,
        typyName: 'منتج قماش',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 14,
        typyName: 'مفتوح السعر',
        createdAt: DateTime.now().timeZoneName,
      ),
      ItemsTypesEntity(
        id: 15,
        typyName: 'صنف انتاجي',
        createdAt: DateTime.now().timeZoneName,
      ),
    ];
  }
}
