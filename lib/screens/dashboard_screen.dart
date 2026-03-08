import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/analytics_model.dart';
import '../widgets/app_logo.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final metrics = MockData.kpiCards;
    final revenue = MockData.weeklyRevenue;
    final fmt = NumberFormat.compactCurrency(symbol: '\$');

    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 140,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(gradient: AppTheme.heroGradient),
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  const AppLogo(size: 26, light: true),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                    child: Text(DateFormat('MMM d, yyyy').format(DateTime.now()), style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                  ),
                ]),
                const SizedBox(height: 8),
                const Text('Good morning, Alex 👋', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
              ]),
            ),
          ),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Key Metrics', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: metrics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.6, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemBuilder: (_, i) => _MetricTile(metric: metrics[i]),
            ),
            const SizedBox(height: 24),
            const Text('Weekly Revenue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Container(
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
              child: LineChart(LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (_) => FlLine(color: AppTheme.primary.withOpacity(0.08), strokeWidth: 1)),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 42, getTitlesWidget: (v, _) => Text(fmt.format(v), style: TextStyle(fontSize: 10, color: Colors.grey.shade500)))),
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                    final idx = v.toInt();
                    if (idx < 0 || idx >= days.length) return const SizedBox();
                    return Text(days[idx], style: TextStyle(fontSize: 10, color: Colors.grey.shade500));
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
            const Text('Traffic Sources', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            _TrafficPie(),
            const SizedBox(height: 80),
          ]),
        )),
      ]),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final MetricCard metric;
  const _MetricTile({required this.metric});

  @override
  Widget build(BuildContext context) {
    final positive = metric.isPositive;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(metric.emoji, style: const TextStyle(fontSize: 20)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: positive ? Colors.green.shade50 : Colors.red.shade50, borderRadius: BorderRadius.circular(8)),
            child: Text(metric.change, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: positive ? Colors.green.shade700 : Colors.red.shade700)),
          ),
        ]),
        const Spacer(),
        Text(metric.value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        Text(metric.title, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
      ]),
    );
  }
}

class _TrafficPie extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sources = MockData.trafficSources;
    return Container(
      height: 180,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
      child: Row(children: [
        Expanded(child: PieChart(PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 40,
          sections: sources.asMap().entries.map((e) => PieChartSectionData(
            value: e.value.value,
            color: AppTheme.chartColors[e.key % AppTheme.chartColors.length],
            radius: 45,
            showTitle: false,
          )).toList(),
        ))),
        const SizedBox(width: 16),
        Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: sources.asMap().entries.map((e) => Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(children: [
            Container(width: 10, height: 10, decoration: BoxDecoration(color: AppTheme.chartColors[e.key % AppTheme.chartColors.length], shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Text('${e.value.label} ${e.value.value.toInt()}%', style: const TextStyle(fontSize: 12)),
          ]),
        )).toList()),
      ]),
    );
  }
}
