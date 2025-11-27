import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart' as intl;

class HomeDashboardPage extends StatelessWidget {
  HomeDashboardPage({Key? key}) : super(key: key);

  final List<FlSpot> spots = const [
    FlSpot(0, 180),
    FlSpot(1, 140),
    FlSpot(2, 250),
    FlSpot(3, 220),
    FlSpot(4, 100),
    FlSpot(5, 150),
    FlSpot(6, 110),
  ];

  final gradientTop = const Color(0xFF09325B);
  final gradientBottom = const Color(0xFF0E3A63);

  String formatCurrency(num value) {
    final f = intl.NumberFormat.decimalPattern('ar'); // Arabic grouping
    return f.format(value);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // Top blue gradient background with rounded bottom
            Container(
              height: 420,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [gradientTop, gradientBottom],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
            ),
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top bar: time icons profile
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.notifications_none,
                          color: Colors.white70,
                          size: 22,
                        ),
                        const SizedBox(width: 10),
                        const Icon(
                          Icons.notifications_none,
                          color: Colors.white70,
                          size: 22,
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            Text(
                              'مرحبا محمد',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'مرحباً بعودتك!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        CircleAvatar(
                          radius: 22,
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/300',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Chart container
                    Container(
                      height: 270,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(color: Colors.transparent),
                      child: Column(
                        children: [
                          Expanded(
                            child: Stack(
                              children: [
                                // Grid lines and vertical labels left (Arabic numbers)
                                Positioned.fill(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      right: 4.0,
                                      left: 30,
                                    ),
                                    child: LineChart(
                                      LineChartData(
                                        lineTouchData: LineTouchData(
                                          enabled: true,
                                        ),
                                        gridData: FlGridData(
                                          show: true,
                                          drawVerticalLine: false,
                                          horizontalInterval: 50,
                                          getDrawingHorizontalLine:
                                              (value) => FlLine(
                                                color: Colors.white.withOpacity(
                                                  0.08,
                                                ),
                                                strokeWidth: 1,
                                              ),
                                        ),
                                        titlesData: FlTitlesData(
                                          show: true,
                                          leftTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: true,
                                              interval: 50,
                                              getTitlesWidget: (value, meta) {
                                                final label =
                                                    '${value.toInt().toString()} الف';
                                                return Text(
                                                  label,
                                                  style: TextStyle(
                                                    color: Colors.white
                                                        .withOpacity(0.7),
                                                    fontSize: 12,
                                                  ),
                                                );
                                              },
                                              reservedSize: 50,
                                            ),
                                          ),
                                          rightTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: false,
                                            ),
                                          ),
                                          topTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: false,
                                            ),
                                          ),
                                          bottomTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: true,
                                              getTitlesWidget: (value, meta) {
                                                const days = [
                                                  'السبت',
                                                  'الاحد',
                                                  'الاثنين',
                                                  'الثلاثاء',
                                                  'الاربعاء',
                                                  'الخميس',
                                                  'الجمعة',
                                                ];
                                                final idx = value.toInt();
                                                if (idx < 0 ||
                                                    idx >= days.length)
                                                  return const SizedBox.shrink();
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 10,
                                                      ),
                                                  child: Text(
                                                    days[idx],
                                                    style: TextStyle(
                                                      color: Colors.white
                                                          .withOpacity(0.9),
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                );
                                              },
                                              interval: 1,
                                            ),
                                          ),
                                        ),
                                        borderData: FlBorderData(show: false),
                                        minX: 0,
                                        maxX: 6,
                                        minY: 50,
                                        maxY: 260,
                                        lineBarsData: [
                                          LineChartBarData(
                                            spots: spots,
                                            isCurved: true,
                                            color: Colors.white.withOpacity(
                                              0.95,
                                            ),
                                            barWidth: 3.2,
                                            dotData: FlDotData(
                                              show: true,
                                              getDotPainter:
                                                  (
                                                    spot,
                                                    percent,
                                                    barData,
                                                    index,
                                                  ) => FlDotCirclePainter(
                                                    radius: 5,
                                                    color: Colors.blueAccent,
                                                    strokeWidth: 0,
                                                    strokeColor:
                                                        Colors.transparent,
                                                  ),
                                            ),
                                            belowBarData: BarAreaData(
                                              show: true,
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.white.withOpacity(
                                                    0.18,
                                                  ),
                                                  Colors.white.withOpacity(
                                                    0.03,
                                                  ),
                                                ],
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                              ),
                                              cutOffY: 0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                // Highlighted point value box (center top)
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  top: 28,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.12),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          '251,540',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Cards row (two wide cards)
                    Row(
                      children: [
                        Expanded(
                          child: _infoCard(
                            title: 'اجمالي المبيعات',
                            value: 'ريال ${formatCurrency(298540)}',
                            trailing: null,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _infoCard(
                            title: '',
                            value: '0.12%  ↑',
                            trailing: null,
                            backgroundColor: Colors.white,
                            titleColor: Colors.green,
                            valueColor: Colors.green,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Icon buttons row
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _actionIconCard(
                            icon: FontAwesomeIcons.house,
                            label: 'نقطة البيع',
                          ),
                          _actionIconCard(
                            icon: FontAwesomeIcons.fileInvoiceDollar,
                            label: 'فاتورة بيع',
                          ),
                          _actionIconCard(
                            icon: FontAwesomeIcons.fileInvoice,
                            label: 'سند تحصيل',
                          ),
                          _actionIconCard(
                            icon: FontAwesomeIcons.boxOpen,
                            label: 'المزيد',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Recent operations header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'العمليات الحديثة',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'عرض الكل',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Recent cards list
                    Column(
                      children: [
                        _recentCard(
                          title: 'قاسم الرجال',
                          subtitle: 'فاتورة مبيعات',
                          amount: 'ريال ${formatCurrency(192520)}',
                          date: 'December 2, 2018',
                          up: true,
                        ),
                        const SizedBox(height: 12),
                        _recentCard(
                          title: 'قاسم النساء',
                          subtitle: 'فاتورة مردود',
                          amount: 'ريال ${formatCurrency(192520)}',
                          date: 'December 1, 2018',
                          up: false,
                        ),
                        const SizedBox(height: 80), // spacing for bottom nav
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Custom Bottom Bar (floating style)
            Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Left pill icon
                  _floatingSmallSquare(icon: Icons.swap_vert, onTap: () {}),
                  // Middle pill with three items
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.swap_vert),
                          color: Colors.black87,
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.settings),
                          color: Colors.black87,
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: gradientBottom,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: const Icon(Icons.home, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  // Right empty space (aligned)
                  _floatingSmallSquare(icon: Icons.swap_vert, onTap: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String value,
    Widget? trailing,
    Color backgroundColor = Colors.white,
    Color titleColor = const Color(0xFF2F4670),
    Color valueColor = const Color(0xFF2F4670),
  }) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          if (backgroundColor == Colors.white)
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Text(title, style: TextStyle(color: titleColor, fontSize: 14)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (trailing != null) trailing,
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionIconCard({required IconData icon, required String label}) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 28, color: const Color(0xFF2F4670)),
            const SizedBox(height: 10),
            Text(label, style: const TextStyle(color: Color(0xFF2F4670))),
          ],
        ),
      ),
    );
  }

  Widget _recentCard({
    required String title,
    required String subtitle,
    required String amount,
    required String date,
    required bool up,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: up ? Colors.blue.shade50 : Colors.red.shade50,
            child: Icon(
              up ? Icons.trending_up : Icons.trending_down,
              color: up ? Colors.blue : Colors.red,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  fontSize: 16,
                  color: up ? Colors.blue : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                date,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _floatingSmallSquare({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, color: const Color(0xFF2F4670)),
      ),
    );
  }
}
