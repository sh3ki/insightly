import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../data/insight_data.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Insights', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        // Page Views
        const Text('Page Views', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        Container(
          height: 160,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(16), boxShadow: [AppTheme.cardShadow]),
          child: BarChart(BarChartData(
            alignment: BarChartAlignment.spaceAround,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                final i = v.toInt();
                if (i < 0 || i >= InsightData.pageViews.length) return const SizedBox();
                return Text(InsightData.pageViews[i].label, style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary));
              })),
              leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(show: false),
            barGroups: InsightData.pageViews.asMap().entries.map((e) => BarChartGroupData(
              x: e.key,
              barRods: [BarChartRodData(toY: e.value.value, color: AppTheme.accent, width: 30, borderRadius: const BorderRadius.vertical(top: Radius.circular(6)))],
            )).toList(),
          )),
        ),
        const SizedBox(height: 24),

        // Device breakdown
        const Text('Device Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(16), boxShadow: [AppTheme.cardShadow]),
          child: Column(
            children: InsightData.deviceBreakdown.asMap().entries.map((e) {
              final icons = [Icons.phone_android_rounded, Icons.desktop_windows_rounded, Icons.tablet_rounded];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(color: AppTheme.chartColors[e.key].withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                      child: Icon(icons[e.key], color: AppTheme.chartColors[e.key], size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Text(e.value.label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
                          Text('${e.value.value.toInt()}%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.chartColors[e.key])),
                        ]),
                        const SizedBox(height: 6),
                        Container(
                          height: 6,
                          decoration: BoxDecoration(color: AppTheme.divider, borderRadius: BorderRadius.circular(3)),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: e.value.value / 100,
                            child: Container(decoration: BoxDecoration(color: AppTheme.chartColors[e.key], borderRadius: BorderRadius.circular(3))),
                          ),
                        ),
                      ]),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 24),

        // Key Insights
        const Text('Key Insights', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        _InsightCard(icon: Icons.trending_up_rounded, color: AppTheme.accent, title: 'Revenue Growing', desc: 'Revenue increased 12.4% compared to last month.'),
        _InsightCard(icon: Icons.people_rounded, color: AppTheme.primary, title: 'User Base Expanding', desc: 'Active users crossed 12,800 milestone this month.'),
        _InsightCard(icon: Icons.warning_rounded, color: const Color(0xFFE17055), title: 'Conversion Dip', desc: 'Conversion rate dropped 0.4%. Review funnel performance.'),
        _InsightCard(icon: Icons.timer_rounded, color: const Color(0xFF6C5CE7), title: 'Engagement Up', desc: 'Average session duration improved by 18.2%.'),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String desc;
  const _InsightCard({required this.icon, required this.color, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.divider)),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
              const SizedBox(height: 2),
              Text(desc, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
            ]),
          ),
        ],
      ),
    );
  }
}
