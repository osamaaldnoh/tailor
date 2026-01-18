import 'dart:typed_data';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:tailoring/src/core/constants/app_colors.dart';
import 'package:tailoring/src/core/constants/asset_constants.dart';
import 'package:tailoring/src/core/extensions/context_extensions.dart';
import 'package:tailoring/src/core/extensions/style_context.dart';
import 'package:tailoring/src/core/theme/app_theme.dart';
import 'package:tailoring/src/core/widgets/custom_icon_widget.dart';
import 'package:tailoring/src/features/main/presentation/widgets/fl_chart_widget.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  // قائمة العملاء الوهمية
  final List<Customer> _customers = [
    Customer(
      name: "أحمد محمد",
      email: "ahmed@example.com",
      phone: "+966 50 123 4567",
      backgroundColor: AppColorsLight.iconColors,
      avatarText: "أح",
    ),
    Customer(
      name: "فاطمة علي",
      email: "fatima@example.com",
      phone: "+966 55 987 6543",
      backgroundColor: AppColorsLight.iconColors,
      avatarText: "فا",
    ),
    Customer(
      name: "خالد عبدالله",
      email: "khaled@example.com",
      phone: "+966 54 555 8888",
      backgroundColor: AppColorsLight.iconColors,
      avatarText: "خا",
    ),
    Customer(
      name: "سارة أحمد",
      email: "sara@example.com",
      phone: "+966 53 111 2222",
      backgroundColor: AppColorsLight.iconColors,
      avatarText: "سا",
    ),
    Customer(
      name: "محمد سالم",
      email: "mohammed@example.com",
      phone: "+966 56 333 4444",
      backgroundColor: AppColorsLight.iconColors,
      avatarText: "مح",
    ),
    Customer(
      name: "نورة راشد",
      email: "nora@example.com",
      phone: "+966 57 666 7777",
      backgroundColor: AppColorsLight.iconColors,
      avatarText: "نو",
    ),
    Customer(
      name: "عبدالرحمن إبراهيم",
      email: "abdo@example.com",
      phone: "+966 58 999 0000",
      backgroundColor: AppColorsLight.iconColors,
      avatarText: "عب",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 15),
                DashboardHeader(userName: "Osama"),

                const SizedBox(height: 15),
                Row(
                  children: [
                    DashSummaryWidget(
                      title: "المبيعات",
                      label: "195,260.00",
                      symbol: "ر.ي",
                      icon: Icons.arrow_upward,
                      iconColor: context.successColor,
                    ),
                    const SizedBox(width: 16),
                    DashSummaryWidget(
                      title: "المصروفات",
                      label: "85,430.00",
                      symbol: "ر.ي",
                      icon: Icons.arrow_downward,
                      iconColor: context.errorColor,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    // color: context.background,
                    border: Border.all(color: context.outlineColor, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "صافي الأرباح",
                              style: context.subLabelLarge.apply(
                                color: context.lightIconColors,
                              ),
                            ),
                          ),
                          Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              // color: context.primaryColor.withOpacity(.1),
                              border: Border.all(color: context.outlineColor),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: CustomIconWidget(
                              icon: FontAwesomeIcons.layerGroup,
                              color: context.iconColors,
                              size: 15,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              spacing: 6,
                              children: [
                                Text("ر.ي", style: context.xsLabelSmall),
                                Text(
                                  "109,830.00",
                                  style: context.headlineMedium.apply(
                                    color: context.iconColors,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text("2025/02/25", style: context.subTitleSmall),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // خدمات التطبيق
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "الخدمات",
                      style: context.subLabelLarge.apply(
                        color: context.lightIconColors,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      // padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        // color: context.background,
                        // border: Border.all(
                        //   color: context.primaryColor.withOpacity(.09),
                        //   width: 1,
                        // ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final allServices = ServicesType.values;
                          final showMore = allServices.length > 4;

                          final items = [
                            ...allServices
                                .take(4)
                                .map(
                                  (service) => ServiceItemWidget(
                                    color: service.color,
                                    label: service.name,
                                    icon: service.icon,
                                    action: () => service.action(),
                                  ),
                                ),
                            if (showMore)
                              ServiceItemWidget(
                                color: Colors.grey,
                                label: 'المزيد',
                                icon: Icons.grid_view_rounded,
                                action: () {
                                  Get.bottomSheet(
                                    const MoreServicesSheetWidget(),
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(12),
                                        topRight: Radius.circular(12),
                                      ),
                                    ),
                                    backgroundColor: context.background,
                                  );
                                },
                              ),
                          ];

                          final count = items.length;
                          const spacing = 14.0;
                          final totalSpacing = spacing * (count - 1);
                          final itemWidth =
                              (constraints.maxWidth - totalSpacing) / count;

                          return Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: List.generate(count, (i) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  right: i == 0 ? 0 : spacing,
                                ),
                                child: SizedBox(
                                  width: itemWidth,
                                  child: items[i],
                                ),
                              );
                            }),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                // orderssExpensesChart(),
                FlChartWidget(),
                // قسم العملاء المضاف
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  // padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: context.background,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      // صف العنوان وعرض الكل
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "العملاء",
                            style: context.subLabelLarge.apply(
                              color: context.lightIconColors,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              // إجراء عند الضغط على عرض الكل
                              Get.snackbar(
                                "جميع العملاء",
                                "سيتم عرض قائمة كاملة بالعملاء",
                                backgroundColor: context.primaryColor,
                                colorText: Colors.white,
                              );
                            },
                            child: Text(
                              "عرض الكل",
                              style: context.titleSmall!.copyWith(
                                color: context.primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // قائمة العملاء مع Scroll
                      SingleChildScrollView(
                        physics: const ScrollPhysics(),
                        scrollDirection: Axis.horizontal,

                        child: Row(
                          children: List.generate(_customers.length, (index) {
                            final customer = _customers[index];
                            return Padding(
                              padding: EdgeInsets.only(
                                right: index == 0 ? 0 : 12,
                              ),
                              child: GestureDetector(
                                onTap:
                                    () => CustomerItemWidget(
                                      customer: customer,
                                    )._showCustomerOptions(context),
                                child: CustomerItemWidget(customer: customer),
                              ),
                            );
                          }),
                          // [
                          //   ListView.separated(
                          //     physics: const ScrollPhysics(),
                          //     scrollDirection: Axis.horizontal,
                          //     itemCount: _customers.length,
                          //     shrinkWrap: true,
                          //     separatorBuilder:
                          //         (context, index) => const SizedBox(width: 12),
                          //     itemBuilder: (context, index) {
                          //       final customer = _customers[index];
                          //       return CustomerItemWidget(customer: customer);
                          //     },
                          //   ),
                          // ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DashboardHeader extends StatelessWidget {
  final String userName;
  final Uint8List? image;
  const DashboardHeader({super.key, required this.userName, this.image});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 24, // Set the radius to 24
          backgroundColor: Colors.grey.shade200, // Optional: Background color
          child: ClipOval(
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image:
                      image != null && image!.isNotEmpty
                          ? MemoryImage(image!)
                          : const AssetImage(AssetConstants.user),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "مرحبا بعودتك",
              style: context.titleSmall.apply(color: context.lightIconColors),
            ),
            const SizedBox(height: 2),
            Text(
              userName,
              // 'Era',
              style: context.headlineSmall.apply(color: context.iconColors),
            ),
          ],
        ),

        const Spacer(),
        Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.transparent,
            border: Border.all(color: context.lightIconColors.withOpacity(.3)),
          ),
          child: FaIcon(
            Icons.notifications_outlined,
            color: context.iconColors,
            size: 24,
          ),
        ),
      ],
    );
  }
}

class Customer {
  final String name;
  final String email;
  final String phone;
  final Color backgroundColor;
  final String avatarText;

  Customer({
    required this.name,
    required this.email,
    required this.phone,
    required this.backgroundColor,
    required this.avatarText,
  });
}

class CustomerItemWidget extends StatelessWidget {
  final Customer customer;

  const CustomerItemWidget({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 280,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        // gradient: LinearGradient(
        //   begin: Alignment.topLeft,
        //   end: Alignment.bottomRight,
        //   colors: [
        //     customer.backgroundColor.withOpacity(0.1),
        //     customer.backgroundColor.withOpacity(0.05),
        //   ],
        // ),
        borderRadius: BorderRadius.circular(8),
        // color: customer.backgroundColor.withOpacity(.1),
        border: Border.all(color: customer.backgroundColor.withOpacity(0.2)),
      ),
      child: Text(
        customer.name,
        style: context.xsLabelSmall.apply(color: customer.backgroundColor),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  void _showCustomerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("خيارات العميل", style: context.headlineMedium),
              const SizedBox(height: 16),
              ListTile(
                leading: Icon(
                  Icons.remove_red_eye,
                  color: context.primaryColor,
                ),
                title: Text("عرض التفاصيل"),
                onTap: () {
                  Get.back();
                  _showCustomerDetails(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.edit, color: Colors.blue),
                title: Text("تعديل البيانات"),
                onTap: () {
                  Get.back();
                  Get.snackbar(
                    "تعديل البيانات",
                    "سيتم تعديل بيانات ${customer.name}",
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: Text("حذف العميل"),
                onTap: () {
                  Get.back();
                  _showDeleteConfirmation(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCustomerDetails(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: context.background,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text("تفاصيل العميل"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: customer.backgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        customer.avatarText,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text("الاسم: ${customer.name}"),
                Text("البريد: ${customer.email}"),
                Text("الهاتف: ${customer.phone}"),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Get.back(), child: Text("إغلاق")),
            ],
          ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: context.background,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text("تأكيد الحذف"),
            content: Text("هل أنت متأكد من حذف العميل ${customer.name}؟"),
            actions: [
              TextButton(onPressed: () => Get.back(), child: Text("إلغاء")),
              TextButton(
                onPressed: () {
                  Get.back();
                  Get.snackbar(
                    "تم الحذف",
                    "تم حذف العميل ${customer.name}",
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                },
                child: Text("حذف", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
    );
  }
}

class DashSummaryWidget extends StatelessWidget {
  final String title;
  final String label;
  final IconData icon;
  final Color? iconColor;
  final String symbol;
  DashSummaryWidget({
    super.key,
    required this.title,
    required this.label,
    required this.icon,
    this.iconColor,
    required this.symbol,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(23),
        decoration: BoxDecoration(
          // color: context.background,
          border: Border.all(color: context.outlineColor, width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: context.subLabelLarge.apply(
                color: context.lightIconColors,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(symbol, style: context.xsLabelSmall),

                SizedBox(width: 3),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.none,
                    child: Text(
                      label,
                      style: context.headlineMedium.apply(
                        color: context.iconColors,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),
                CustomIconWidget(icon: icon, color: iconColor, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceItemWidget extends StatelessWidget {
  const ServiceItemWidget({
    super.key,
    required this.color,
    required this.action,
    required this.label,
    required this.icon,
  });
  final Color color;
  final String label;
  final VoidCallback action;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => action(),
      child: Column(
        children: [
          Container(
            height: context.width / 6.6,
            width: context.width / 6.6,
            decoration: BoxDecoration(
              // shape: BoxShape.circle,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(.2)),
              // color: color.withOpacity(0.07),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 6),
          SizedBox(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                textAlign: TextAlign.center,
                overflow: TextOverflow.fade,
                style: context.subLabelSmall,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MoreServicesSheetWidget extends StatelessWidget {
  const MoreServicesSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final remainingServices =
        ServicesType.values.length > 4
            ? ServicesType.values.skip(4).toList()
            : <ServicesType>[];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "المزيد من الخدمات",
            style: context.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          if (remainingServices.isEmpty)
            const Text("لا توجد خدمات إضافية حالياً")
          else
            GridView.builder(
              shrinkWrap: true,
              itemCount: remainingServices.length,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 0,
                mainAxisSpacing: 0,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final service = remainingServices[index];
                return ServiceItemWidget(
                  color: service.color,
                  action: () {
                    Get.back();
                    service.action();
                  },
                  label: service.name,
                  icon: service.icon,
                );
              },
            ),
        ],
      ),
    );
  }
}

enum ServicesType { add, edit, deleted, reports, archive, export }

extension CustomIconExtension on ServicesType {
  String get name {
    switch (this) {
      case ServicesType.add:
        return 'إضافة';
      case ServicesType.edit:
        return 'تعديل';
      case ServicesType.deleted:
        return 'حذف';
      case ServicesType.reports:
        return 'التقارير';
      case ServicesType.archive:
        return 'أرشيف';
      case ServicesType.export:
        return 'تصدير';
    }
  }

  IconData get icon {
    switch (this) {
      case ServicesType.add:
        return FontAwesomeIcons.plus;
      case ServicesType.edit:
        return FontAwesomeIcons.edit;
      case ServicesType.deleted:
        return FontAwesomeIcons.trashCan;
      case ServicesType.reports:
        return FontAwesomeIcons.solidFilePdf;
      case ServicesType.archive:
        return FontAwesomeIcons.boxArchive;
      case ServicesType.export:
        return FontAwesomeIcons.fileExport;
    }
  }

  Color get color {
    switch (this) {
      case ServicesType.add:
        return AppColorsLight.iconColors;
      case ServicesType.edit:
        return AppColorsLight.iconColors;
      case ServicesType.deleted:
        return AppColorsLight.iconColors;
      case ServicesType.reports:
        return AppColorsLight.iconColors;
      case ServicesType.archive:
        return AppColorsLight.iconColors;
      case ServicesType.export:
        return AppColorsLight.iconColors;
    }
  }

  Function get action {
    switch (this) {
      case ServicesType.add:
        return () => print("تنفيذ إضافة");
      case ServicesType.edit:
        return () => print("تنفيذ تعديل");
      case ServicesType.deleted:
        return () => print("تنفيذ حذف");
      case ServicesType.reports:
        return () => print("تنفيذ تقارير");
      case ServicesType.archive:
        return () => print("تنفيذ أرشيف");
      case ServicesType.export:
        return () => print("تنفيذ تصدير");
    }
  }
}

class orderssExpensesChart extends StatelessWidget {
  const orderssExpensesChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('تقرير المبيعات والمصروفات', style: context.bodyLarge),
        const SizedBox(height: 20),
        AspectRatio(
          aspectRatio: 2.2,
          child: BarChart(
            BarChartData(
              barGroups: _barGroups,
              alignment: BarChartAlignment.spaceEvenly,
              gridData: FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: _bottomTitles,
                  ),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 25,
                    interval: 60,
                    getTitlesWidget:
                        (value, _) => Text(
                          value.toInt().toString(),
                          style: context.bodySmall,
                        ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _Legend(color: context.successColor, label: 'المبيعات'),
            SizedBox(width: 20),
            _Legend(color: context.errorColor, label: 'المصروفات'),
          ],
        ),
      ],
    );
  }

  List<BarChartGroupData> get _barGroups {
    final orderss = [210.0, 190, 170, 200, 230, 220];
    final expenses = [110.0, 130, 100, 120, 160, 140];

    return List.generate(orderss.length, (i) {
      return BarChartGroupData(
        x: i,
        barRods: [
          BarChartRodData(
            toY: orderss[i].toDouble(),
            width: 15,
            color: Get.context!.successColor,
            borderRadius: BorderRadius.circular(8),
          ),
          BarChartRodData(
            toY: expenses[i].toDouble(),
            width: 15,
            color: Get.context!.errorColor,
            borderRadius: BorderRadius.circular(8),
          ),
        ],
      );
    });
  }

  Widget _bottomTitles(double value, TitleMeta meta) {
    const days = ['10/6', '11/6', '12/6', '13/6', '14/6', '15/6'];
    return SideTitleWidget(
      meta: meta,
      child: Text(
        days[value.toInt()],
        style: Get.context!.bodySmall!.apply(color: Get.context!.textSecondary),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;

  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 14, height: 14, color: color),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}
