import 'package:intl/intl.dart';

class DateConverter {
  // Static formatters for better performance
  static final DateFormat _dateFormatter = DateFormat('yyyy-MM-dd');
  static final DateFormat _timeFormatter = DateFormat('HH:mm:ss');
  static final DateFormat _dateTimeFormatter = DateFormat(
    'yyyy-MM-dd HH:mm:ss',
  );
  static final DateFormat _monthDayYearFormatter = DateFormat('dd MMM yyyy');
  static final DateFormat _slashDateFormatter = DateFormat('d/MM/y');
  static final DateFormat _hourMinuteFormatter = DateFormat('HH:mm');
  static final DateFormat _dayMonthYearFormatter = DateFormat('dd:MM:yy');
  static final DateFormat _dayMonthCommaYearFormatter = DateFormat(
    'dd MMM, yyyy',
  );
  static final DateFormat _fullDateTimeFormatter = DateFormat(
    'dd MMM yyyy, hh:mm a',
  );
  static final DateFormat _iso8601WithMillisFormatter = DateFormat(
    "yyyy-MM-ddTHH:mm:ss.SSS'Z'",
  );
  static final DateFormat _monthYearFormatter = DateFormat('d MMM, y');
  static final DateFormat _weekdayFormatter = DateFormat('EEEE');

  /// Formats DateTime to standard date string (yyyy-MM-dd)
  static String formatDate(DateTime dateTime) {
    return _dateFormatter.format(dateTime);
  }

  /// Formats DateTime to standard time string (HH:mm:ss)
  static String formatTime(DateTime dateTime) {
    return _timeFormatter.format(dateTime);
  }

  /// Formats DateTime to standard string (yyyy-MM-dd HH:mm:ss)
  static String formatDateTime(DateTime dateTime) {
    return _dateTimeFormatter.format(dateTime);
  }

  /// Formats to readable date (e.g., "15 Jul 2023")
  static String formatToReadableDate(DateTime dateTime) {
    return _monthDayYearFormatter.format(dateTime);
  }

  /// Parses ISO string to readable date string
  static String parseIsoToReadableDate(String isoString) {
    final date = _parseIsoString(isoString);
    return _monthDayYearFormatter.format(date);
  }

  /// Formats with slashes (e.g., "15/07/2023")
  static String formatToSlashDate(DateTime dateTime) {
    return _slashDateFormatter.format(dateTime);
  }

  /// Parses slash date string (e.g., "15/07/2023") to DateTime
  static DateTime parseSlashDate(String dateString) {
    return _slashDateFormatter.parse(dateString);
  }

  /// Flexible ISO 8601 parser with comprehensive error handling
  static DateTime parseFlexibleIso(String dateString) {
    try {
      // Handle various ISO formats
      if (dateString.contains(' ')) {
        return DateTime.parse(dateString.replaceFirst(' ', 'T'));
      } else if (dateString.contains('T') && !dateString.endsWith('Z')) {
        return DateTime.parse('${dateString}Z');
      }
      return DateTime.parse(dateString);
    } catch (e) {
      throw FormatException('Invalid date format: $dateString', e);
    }
  }

  /// Month-year format (e.g., "15 Jul, 2023")
  static String formatToMonthYear(DateTime dateTime) {
    return _monthYearFormatter.format(dateTime);
  }

  /// Converts UTC ISO to local DateTime
  static DateTime utcToLocal(String utcIso) {
    return _parseIsoString(utcIso).toLocal();
  }

  /// Formats local DateTime to readable with AM/PM
  static String formatLocalToAmPm(DateTime dateTime) {
    return _fullDateTimeFormatter.format(dateTime);
  }

  /// Extracts time from ISO string (e.g., "14:30")
  static String extractTime(String isoString) {
    return _hourMinuteFormatter.format(_parseIsoString(isoString));
  }

  /// Extracts date from ISO string (e.g., "15:07:2023")
  static String extractDate(String isoString) {
    return _dayMonthYearFormatter.format(_parseIsoString(isoString));
  }

  /// Wallet bonus format (e.g., "15 Jul, 2023")
  static String formatWalletDate(String isoString) {
    return _dayMonthCommaYearFormatter.format(_parseIsoString(isoString));
  }

  /// Full date-time with AM/PM (e.g., "15 Jul 2023, 02:30 PM")
  static String formatFullDateTime(String isoString) {
    return _fullDateTimeFormatter.format(_parseIsoString(isoString));
  }

  /// Human-readable relative time (e.g., "2 hours ago")
  static String toRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    final localDate = date.toLocal();

    if (difference < const Duration(minutes: 1)) {
      return 'just now';
    } else if (difference < const Duration(hours: 1)) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'min' : 'mins'} ago';
    } else if (difference < const Duration(days: 1)) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference < const Duration(days: 2)) {
      return 'yesterday';
    } else if (difference < const Duration(days: 7)) {
      return _weekdayFormatter.format(localDate);
    } else {
      return _monthDayYearFormatter.format(localDate);
    }
  }

  /// Converts to UTC ISO with milliseconds
  static String toUtcIso(DateTime dateTime) {
    return _iso8601WithMillisFormatter.format(dateTime.toUtc());
  }

  /// Checks if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Checks if date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.year == tomorrow.year &&
        date.month == tomorrow.month &&
        date.day == tomorrow.day;
  }

  /// Checks if date is in the past
  static bool isPast(DateTime date) {
    return date.isBefore(DateTime.now());
  }

  // Helper method for consistent ISO parsing
  static DateTime _parseIsoString(String isoString) {
    try {
      return DateTime.parse(isoString);
    } catch (e) {
      throw FormatException('Invalid ISO format: $isoString', e);
    }
  }
}
// import 'package:intl/intl.dart';

// class DateConverter {
//   static String formatDate(DateTime dateTime) {
//     return DateFormat('yyyy-MM-dd hh:mm:ss').format(dateTime);
//   }

//   static String estimatedDate(DateTime dateTime) {
//     return DateFormat('dd MMM yyyy').format(dateTime);
//   }

//   static String estimatedString(String dateTime) {
//     final date = DateTime.parse(dateTime);
//     return DateFormat('dd MMM yyyy').format(date);
//   }

//   static String convertStringToDatetimeSlash(DateTime dateTime) {
//     return DateFormat('d/MM/y').format(dateTime);
//   }

//   static DateTime convertStringToDateTime(String dateString) {
//     return DateFormat('d/MM/y').parse(dateString);
//   }

//   static DateTime convertStringToDatetime(String dateTime) {
//     try {
//       // تحويل المسافة إلى 'T' لإنشاء تنسيق ISO 8601
//       return DateTime.parse(dateTime.replaceAll(' ', 'T'));
//     } catch (e) {
//       return DateTime.now(); // قيمة افتراضية عند الفشل
//     }
//   }
//   // static DateTime convertStringToDatetime(String dateTime) {
//   //   print("dateTime::::::$dateTime");
//   //   try {
//   //     print("dateTime::::::$dateTime");

//   //     // Updated format to include microseconds (6 decimal digits)
//   //     return DateFormat('yyyy-MM-dd HH:mm:ss.SSSSSS').parse(dateTime);
//   //   } catch (e) {
//   //     print("Failed to parse date: $dateTime. Error: $e");
//   //     return DateTime.now(); // Fallback on parse failure
//   //   }
//   // }

//   static String dateStringMonthYear(DateTime? dateTime) {
//     return DateFormat('d MMM,y').format(dateTime!);
//   }

//   static DateTime isoStringToLocalDate(String dateTime) {
//     return DateFormat('yyyy-MM-ddTHH:mm:ss').parse(dateTime).toLocal();
//   }

//   static String localDateToIsoStringAMPMOrder(DateTime dateTime) {
//     return DateFormat('dd MMM yyyy, h:mm a ').format(dateTime.toLocal());
//   }

//   static String isoStringToLocalTimeOnly(String dateTime) {
//     return DateFormat('HH:mm').format(isoStringToLocalDate(dateTime));
//   }

//   static String isoStringToLocalDateOnly(String dateTime) {
//     return DateFormat('dd:MM:yy').format(isoStringToLocalDate(dateTime));
//   }

//   static String localDateToIsoString(DateTime dateTime) {
//     return DateFormat('yyyy-MMTdd hh:mm:ss').format(dateTime.toLocal());
//   }

//   static String localDateToIsoStringAMPM(DateTime dateTime) {
//     return DateFormat(
//       '${_timeFormatter()} | dd-MMM-yyyy ',
//     ).format(dateTime.toLocal());
//   }

//   static String isoStringToLocalDateAndTime(String dateTime) {
//     return DateFormat(
//       'MMM yyyy ddThh:mm a',
//     ).format(isoStringToLocalDate(dateTime));
//   }

//   static String dateFormatForWalletBonus(String dateTime) {
//     return DateFormat('dd MMM, yyyy').format(isoStringToLocalDate(dateTime));
//   }

//   static String dateTimeStringToDateTime(String dateTime) {
//     return DateFormat(
//       'dd MMM, yyyy hh:mm',
//     ).format(DateFormat('yyyy-MM-ddTHH:mm:ss').parse(dateTime));
//   }

//   static String dateTimeStringToDateAndTime(String dateTime) {
//     return DateFormat(
//       'HH:mm a, dd MMM yyyy',
//     ).format(DateFormat('yyyy-MM-ddTHH:mm:ss').parse(dateTime));
//   }

//   static String isoStringToDateTimeString(String dateTime) {
//     return DateFormat(
//       'dd MMM yyyy  ${_timeFormatter()}',
//     ).format(isoStringToLocalDate(dateTime));
//   }

//   static String estimatedDateYear(String dateTime) {
//     final date = DateTime.parse(dateTime);
//     return DateFormat('dd-MM-yyyy').format(date);
//   }

//   static String _timeFormatter() {
//     return 'hh:mm a';
//     // return Get.find<SplashController>().configModel.timeformat == '24' ? 'HH:mm' : 'hh:mm a';
//   }

//   static String customTime(DateTime dateTime) {
//     DateTime now = DateTime.now();
//     DateTime justNow = now.subtract(const Duration(minutes: 1));
//     DateTime localDateTime = dateTime.toLocal();

//     if (!localDateTime.difference(justNow).isNegative) {
//       return 'just now';
//     }

//     String roughTimeString = DateFormat('jm').format(dateTime);

//     if (localDateTime.day == now.day &&
//         localDateTime.month == now.month &&
//         localDateTime.year == now.year) {
//       return roughTimeString;
//     }

//     DateTime yesterday = now.subtract(const Duration(days: 1));

//     if (localDateTime.day == yesterday.day &&
//         localDateTime.month == now.month &&
//         localDateTime.year == now.year) {
//       return 'yesterday';
//     }

//     if (now.difference(localDateTime).inDays < 4) {
//       String weekday = DateFormat('EEEE').format(dateTime.toLocal());

//       return weekday;
//     }

//     return localDateToIsoStringAMPM(dateTime);
//   }

//   static String formatDateTimeToUtc(DateTime dateTime) {
//     // Convert to UTC
//     DateTime utcDateTime = dateTime.toUtc();

//     // Format DateTime to match the desired format "yyyy-MM-ddTHH:mm:ss.SSSZ"
//     String formattedDate = DateFormat(
//       "yyyy-MM-ddTHH:mm:ss.SSS'Z'",
//     ).format(utcDateTime);
//     return formattedDate;
//   }

//   static bool isToday(DateTime date) {
//     final now = DateTime.now();
//     return date.year == now.year &&
//         date.month == now.month &&
//         date.day == now.day;
//   }

//   static bool isTomorrow(DateTime date) {
//     final tomorrow = DateTime.now().add(const Duration(days: 1));
//     return date.year == tomorrow.year &&
//         date.month == tomorrow.month &&
//         date.day == tomorrow.day;
//   }

//   static bool isPast(DateTime date) {
//     return date.isBefore(DateTime.now());
//   }
// }
