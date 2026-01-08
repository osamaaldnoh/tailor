import 'package:flutter/material.dart';
import 'package:tailoring/src/features/main/presentation/pages/home_dashbord_page.dart';
import 'package:tailoring/src/features/main/presentation/pages/pages.dart';
import 'package:tailoring/src/features/sale/presentation/pages/pages.dart';
import 'package:tailoring/src/features/tailoring_core/presentation/pages/pages.dart';

class AppList {
  static List<Map<String, dynamic>> bottomNavBarRootList = [
    {'page': DashboardPage(), 'title': 'Main', 'icon': Icons.home_outlined},
    {
      'page': TailoringCorePage(),
      'title': 'Scaffold',
      'icon': Icons.category_outlined,
    },

    {
      'page': SalePage(),
      'title': 'Settings',
      'icon': Icons.swap_horiz_outlined,
    },
  ];
}
