import 'package:flutter/material.dart';

/// طرق الدفع المتاحة
enum PaymentMethod {
  cash,
  // creditCard,
  // bankTransfer,
  // cheque,
  // wallet,
  deferred, // آجل
  // other,
}

class PaymentMethodUtils {
  /// اسم العرض بالعربية
  static String getDisplayName(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return 'نقدًا';
      // case PaymentMethod.creditCard:
      //   return 'بطاقة ائتمان';
      // case PaymentMethod.bankTransfer:
      //   return 'تحويل بنكي';
      // case PaymentMethod.cheque:
      //   return 'شيك';
      // case PaymentMethod.wallet:
      //   return 'محفظة إلكترونية';
      case PaymentMethod.deferred:
        return 'آجل';
      // case PaymentMethod.other:
      //   return 'أخرى';
    }
  }

  static String getDisplayNameByCode(int code) {
    switch (code) {
      case 0:
        return 'نقدًا';
      // case PaymentMethod.creditCard:
      //   return 'بطاقة ائتمان';
      // case PaymentMethod.bankTransfer:
      //   return 'تحويل بنكي';
      // case PaymentMethod.cheque:
      //   return 'شيك';
      // case PaymentMethod.wallet:
      //   return 'محفظة إلكترونية';
      case 1:
        return 'آجل';
      default:
        return 'نقدًا';
    }
  }

  static bool getValueByName(String name) {
    switch (name) {
      case 'نقدًا':
        return false;
      // case PaymentMethod.creditCard:
      //   return 'بطاقة ائتمان';
      // case PaymentMethod.bankTransfer:
      //   return 'تحويل بنكي';
      // case PaymentMethod.cheque:
      //   return 'شيك';
      // case PaymentMethod.wallet:
      //   return 'محفظة إلكترونية';
      case 'آجل':
        return true;
      default:
        return false;
    }
  }

  static bool getValue(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return false;
      // case PaymentMethod.creditCard:
      //   return 'بطاقة ائتمان';
      // case PaymentMethod.bankTransfer:
      //   return 'تحويل بنكي';
      // case PaymentMethod.cheque:
      //   return 'شيك';
      // case PaymentMethod.wallet:
      //   return 'محفظة إلكترونية';
      case PaymentMethod.deferred:
        return true;
      // case PaymentMethod.other:
      //   return 'أخرى';
    }
  }

  static bool getValueByCode(int code) {
    switch (code) {
      case 0:
        return false;
      // case PaymentMethod.creditCard:
      //   return 'بطاقة ائتمان';
      // case PaymentMethod.bankTransfer:
      //   return 'تحويل بنكي';
      // case PaymentMethod.cheque:
      //   return 'شيك';
      // case PaymentMethod.wallet:
      //   return 'محفظة إلكترونية';
      case 1:
        return true;
      default:
        return false;
    }
  }

  /// أيقونة مناسبة لكل طريقة دفع
  static IconData getIcon(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return Icons.attach_money;
      // case PaymentMethod.creditCard:
      //   return Icons.credit_card;
      // case PaymentMethod.bankTransfer:
      //   return Icons.account_balance;
      // case PaymentMethod.cheque:
      //   return Icons.receipt_long;
      // case PaymentMethod.wallet:
      //   return Icons.account_balance_wallet;
      case PaymentMethod.deferred:
        return Icons.schedule;
      // case PaymentMethod.other:
      //   return Icons.more_horiz;
    }
  }

  /// تحويل الاسم إلى Enum
  static PaymentMethod fromString(String value) {
    switch (value) {
      case 'نقدًا':
        return PaymentMethod.cash;
      case 'آجل':
        return PaymentMethod.deferred;
      default:
        return PaymentMethod.cash;
    }
  }

  /// رقم خاص بكل طريقة دفع
  static int getCode(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.cash:
        return 0;
      // case PaymentMethod.creditCard:
      //   return 2;
      // case PaymentMethod.bankTransfer:
      //   return 3;
      // case PaymentMethod.cheque:
      //   return 4;
      // case PaymentMethod.wallet:
      // return 5;
      case PaymentMethod.deferred:
        return 1;
      // default:
      //   return 2;
      // case PaymentMethod.other:
      //   return 7;
    }
  }

  /// تحويل الكود إلى Enum
  static PaymentMethod fromCode(int code) {
    switch (code) {
      case 0:
        return PaymentMethod.cash;
      // case 2:
      //   return PaymentMethod.creditCard;
      // case 3:
      //   return PaymentMethod.bankTransfer;
      // case 4:
      //   return PaymentMethod.cheque;
      // case 5:
      //   return PaymentMethod.wallet;
      case 1:
        return PaymentMethod.deferred;
      // case 7:
      // default:
      //   return PaymentMethod.other;
      default:
        return PaymentMethod.cash;
    }
  }

  static PaymentMethod fromValue(bool value) {
    switch (value) {
      case false:
        return PaymentMethod.cash;
      // case 2:
      //   return PaymentMethod.creditCard;
      // case 3:
      //   return PaymentMethod.bankTransfer;
      // case 4:
      //   return PaymentMethod.cheque;
      // case 5:
      //   return PaymentMethod.wallet;
      case true:
        return PaymentMethod.deferred;
      // case 7:
      // default:
      //   return PaymentMethod.other;
      // default:
      //   return PaymentMethod.cash;
    }
  }

  /// دالة ذكية: تقبل الاسم أو الكود وترجع PaymentMethod
  static PaymentMethod parse(dynamic value) {
    if (value is int) {
      return fromCode(value);
    } else if (value is String) {
      return fromString(value);
    } else {
      return PaymentMethod.cash;
    }
  }

  /// جميع طرق الدفع
  static List<PaymentMethod> getAllMethods() {
    return PaymentMethod.values;
  }
}
