import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../data/insight_data.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat.compactCurrency(symbol: '\$');
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Reports', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Monthly Users chart
          const Text('Monthly Users', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
          const SizedBox(height: 12),
          Container(
            height: 200,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(16), boxShadow: [AppTheme.cardShadow]),
            child: BarChart(BarChartData(
              alignment: BarChartAlignment.spaceAround,
              barTouchData: BarTouchData(enabled: false),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                  const months = ['J', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'];
                  final i = v.toInt();
                  if (i < 0 || i >= months.length) return const SizedBox();
                  return Text(months[i], style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary));
                })),
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 36, getTitlesWidget: (v, _) => Text(NumberFormat.compact().format(v), style: const TextStyle(fontSize: 9, color: AppTheme.textSecondary)))),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (_) => const FlLine(color: AppTheme.divider, strokeWidth: 1)),
              borderData: FlBorderData(show: false),
              barGroups: InsightData.monthlyUsers.asMap().entries.map((e) => BarChartGroupData(
                x: e.key,
                barRods: [BarChartRodData(toY: e.value.value, color: e.value.value > 0 ? AppTheme.primary : AppTheme.divider, width: 14, borderRadius: const BorderRadius.vertical(top: Radius.circular(4)))],
              )).toList(),
            )),
          ),
          const SizedBox(height: 24),

          // Top Products
          const Text('Revenue by Product', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
          const SizedBox(height: 12),
          ...InsightData.topProducts.asMap().entries.map((e) {
            final p = e.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.divider)),
              child: Row(
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(color: AppTheme.chartColors[e.key % AppTheme.chartColors.length].withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                    child: Icon(Icons.inventory_2_rounded, color: AppTheme.chartColors[e.key % AppTheme.chartColors.length], size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                        const SizedBox(height: 4),
                        Container(
                          height: 5,
                          decoration: BoxDecoration(color: AppTheme.divider, borderRadius: BorderRadius.circular(3)),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: p.percentage,
                            child: Container(decoration: BoxDecoration(color: AppTheme.chartColors[e.key % AppTheme.chartColors.length], borderRadius: BorderRadius.circular(3))),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(fmt.format(p.value), style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                ],
              ),
            );
          }),
          const SizedBox(height: 24),

          // Top Channels
          const Text('Top Channels', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
          const SizedBox(height: 12),
          ...InsightData.topChannels.asMap().entries.map((e) {
            final c = e.value;
            final icons = [Icons.search_rounded, Icons.photo_camera_rounded, Icons.email_rounded, Icons.work_rounded, Icons.people_rounded];
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.divider)),
              child: Row(
                children: [
                  Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: Icon(icons[e.key % icons.length], color: AppTheme.primary, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(c.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary))),
                  Text('${(c.percentage * 100).round()}%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.chartColors[e.key % AppTheme.chartColors.length])),
                ],
              ),
            );
          }),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
