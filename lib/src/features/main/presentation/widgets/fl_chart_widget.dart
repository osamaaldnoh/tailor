import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart' as intl;
import 'package:tailoring/src/core/extensions/context_extensions.dart';

class FlChartWidget extends StatelessWidget {
  const FlChartWidget({super.key});
  final List<FlSpot> spots = const [
    FlSpot(0, 180),
    FlSpot(1, 140),
    FlSpot(2, 250),
    FlSpot(3, 220),
    FlSpot(4, 100),
    FlSpot(5, 150),
    FlSpot(6, 110),
  ];

  // final gradientTop = const Color(0xFF09325B);
  // final gradientBottom = const Color(0xFF0E3A63);

  String formatCurrency(num value) {
    final f = intl.NumberFormat.decimalPattern('ar'); // Arabic grouping
    return f.format(value);
  }

  @override
  Widget build(BuildContext context) {
    return // Chart container
    Container(
      height: 280,
      width: double.infinity,
      // padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: context.transparent),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                // Grid lines and vertical labels left (Arabic numbers)
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 6.0),
                    child: LineChart(
                      LineChartData(
                        lineTouchData: LineTouchData(enabled: true),
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: 50,
                          getDrawingHorizontalLine:
                              (value) => FlLine(
                                color: context.primaryColor.withOpacity(0.08),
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
                                final label = '${value.toInt().toString()} الف';
                                return Text(
                                  label,
                                  style: TextStyle(
                                    color: context.lightIconColors,
                                    fontSize: 12,
                                  ),
                                );
                              },
                              reservedSize: 50,
                            ),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              // reservedSize: 30,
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
                                if (idx < 0 || idx >= days.length) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(
                                    days[idx],
                                    style: TextStyle(
                                      color: context.lightIconColors,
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
                            color: context.primaryColor.withOpacity(0.1),
                            barWidth: 3.2,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter:
                                  (spot, percent, barData, index) =>
                                      FlDotCirclePainter(
                                        radius: 5,
                                        color: context.primaryColor,
                                        strokeWidth: 0,
                                        strokeColor: Colors.transparent,
                                      ),
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                colors: [
                                  context.primaryColor.withOpacity(0.18),
                                  context.primaryColor.withOpacity(0.03),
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
                          // color: context.primaryColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '251,540',
                          style: TextStyle(
                            color: context.primaryColor,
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
    );
  }
}
