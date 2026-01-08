enum ItemGroupType { main, sub }

class ItemGroupTypeUtils {
  static String getDisplayName(ItemGroupType type) {
    switch (type) {
      case ItemGroupType.main:
        return 'مجموعة رئيسية';
      case ItemGroupType.sub:
        return 'مجموعة فرعية';
    }
  }

  /// main = true , sub = false
  static bool toBool(ItemGroupType type) {
    switch (type) {
      case ItemGroupType.main:
        return true;
      case ItemGroupType.sub:
        return false;
    }
  }

  static ItemGroupType fromBool(bool value) {
    return value ? ItemGroupType.main : ItemGroupType.sub;
  }

  /// main = 1 , sub = 0
  static int toCode(ItemGroupType type) {
    switch (type) {
      case ItemGroupType.main:
        return 1;
      case ItemGroupType.sub:
        return 0;
    }
  }

  static ItemGroupType fromCode(int code) {
    switch (code) {
      case 1:
        return ItemGroupType.main;
      case 0:
        return ItemGroupType.sub;
      default:
        return ItemGroupType.sub;
    }
  }

  static String toStringValue(ItemGroupType type) {
    switch (type) {
      case ItemGroupType.main:
        return 'main';
      case ItemGroupType.sub:
        return 'sub';
    }
  }

  static ItemGroupType fromString(String value) {
    switch (value) {
      case 'main':
        return ItemGroupType.main;
      case 'sub':
        return ItemGroupType.sub;
      default:
        return ItemGroupType.sub;
    }
  }

  static ItemGroupType parse(dynamic value) {
    if (value is bool) return fromBool(value);
    if (value is int) return fromCode(value);
    if (value is String) return fromString(value);
    return ItemGroupType.sub;
  }
}
