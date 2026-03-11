import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../data/insight_data.dart';
import '../models/analytics_model.dart';
import '../widgets/app_logo.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const _metricIcons = <IconData>[
    Icons.attach_money_rounded, Icons.people_rounded, Icons.trending_up_rounded,
    Icons.timer_rounded, Icons.sync_rounded, Icons.star_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final metrics = InsightData.kpiCards;
    final revenue = InsightData.weeklyRevenue;
    final fmt = NumberFormat.compactCurrency(symbol: '\$');

    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 130,
          pinned: true,
          backgroundColor: AppTheme.primary,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              color: AppTheme.primary,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const AppLogo(size: 26, light: true),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                    child: Text(DateFormat('MMM d, yyyy').format(DateTime.now()), style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                  ),
                ]),
                const SizedBox(height: 8),
                const Text('Good morning, Alex', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
              ]),
            ),
          ),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Key Metrics', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: metrics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.6, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemBuilder: (_, i) => _MetricTile(metric: metrics[i], icon: _metricIcons[i], color: AppTheme.chartColors[i % AppTheme.chartColors.length]),
            ),
            const SizedBox(height: 24),
            const Text('Weekly Revenue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
            const SizedBox(height: 12),
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(16), boxShadow: [AppTheme.cardShadow]),
              child: LineChart(LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (_) => FlLine(color: AppTheme.divider, strokeWidth: 1)),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 42, getTitlesWidget: (v, _) => Text(fmt.format(v), style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary)))),
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                    final idx = v.toInt();
                    if (idx < 0 || idx >= days.length) return const SizedBox();
                    return Text(days[idx], style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary));
                  })),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [LineChartBarData(
                  spots: revenue.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.value)).toList(),
                  isCurved: true,
                  color: AppTheme.primary,
                  barWidth: 3,
                  dotData: FlDotData(show: true, getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(radius: 4, color: AppTheme.primary, strokeWidth: 2, strokeColor: Colors.white)),
                  belowBarData: BarAreaData(show: true, color: AppTheme.primary.withOpacity(0.08)),
                )],
              )),
            ),
            const SizedBox(height: 24),
            const Text('Traffic Sources', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
            const SizedBox(height: 12),
            _TrafficBreakdown(),
            const SizedBox(height: 80),
          ]),
        )),
      ]),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final MetricCard metric;
  final IconData icon;
  final Color color;
  const _MetricTile({required this.metric, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.divider),
        boxShadow: [AppTheme.cardShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: color, size: 18),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: metric.isPositive ? AppTheme.accent.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(metric.isPositive ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
                      size: 12, color: metric.isPositive ? AppTheme.accent : Colors.red),
                    Text(metric.change, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700,
                      color: metric.isPositive ? AppTheme.accent : Colors.red)),
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(metric.value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.textPrimary)),
              Text(metric.title, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrafficBreakdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sources = InsightData.trafficSources;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(16), boxShadow: [AppTheme.cardShadow]),
      child: Row(
        children: [
          SizedBox(
            width: 120, height: 120,
            child: PieChart(PieChartData(
              sections: sources.asMap().entries.map((e) => PieChartSectionData(
                value: e.value.value,
                color: AppTheme.chartColors[e.key % AppTheme.chartColors.length],
                radius: 20,
                title: '',
              )).toList(),
              sectionsSpace: 2,
              centerSpaceRadius: 30,
            )),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: sources.asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(width: 10, height: 10, decoration: BoxDecoration(
                      color: AppTheme.chartColors[e.key % AppTheme.chartColors.length], borderRadius: BorderRadius.circular(3))),
                    const SizedBox(width: 8),
                    Expanded(child: Text(e.value.label, style: const TextStyle(fontSize: 13, color: AppTheme.textPrimary))),
                    Text('${e.value.value.toInt()}%', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                  ],
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
