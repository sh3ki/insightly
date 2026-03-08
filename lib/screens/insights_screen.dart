import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final monthly = MockData.monthlyUsers;
    final devices = MockData.deviceBreakdown;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: false,
        flexibleSpace: Container(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Monthly Active Users', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Container(
          height: 220,
          padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
          child: LineChart(LineChartData(
            gridData: FlGridData(show: true, drawVerticalLine: false, getDrawingHorizontalLine: (_) => FlLine(color: Colors.grey.shade200, strokeWidth: 1)),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 44, getTitlesWidget: (v, _) => Text('${(v / 1000).toStringAsFixed(0)}K', style: TextStyle(fontSize: 10, color: Colors.grey.shade500)))),
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                const months = ['J', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'];
                final idx = v.toInt();
                if (idx < 0 || idx >= months.length) return const SizedBox();
                return Text(months[idx], style: TextStyle(fontSize: 10, color: Colors.grey.shade500));
              })),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            borderData: FlBorderData(show: false),
            lineBarsData: [LineChartBarData(
              spots: monthly.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.value)).toList(),
              isCurved: true,
              color: AppTheme.secondary,
              barWidth: 3,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(show: true, gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppTheme.secondary.withOpacity(0.2), AppTheme.secondary.withOpacity(0)])),
            )],
          )),
        ),
        const SizedBox(height: 24),
        const Text('Device Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Row(children: devices.asMap().entries.map((e) => Expanded(child: Padding(
          padding: EdgeInsets.only(left: e.key == 0 ? 0 : 8),
          child: _DeviceCard(label: e.value.label, pct: e.value.value, color: AppTheme.chartColors[e.key]),
        ))).toList()),
        const SizedBox(height: 24),
        const Text('Key Insights', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        ..._InsightData.all.map((ins) => _InsightCard(insight: ins)),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _DeviceCard extends StatelessWidget {
  final String label;
  final double pct;
  final Color color;
  const _DeviceCard({required this.label, required this.pct, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
      child: Column(children: [
        Icon(_icon(label), color: color, size: 28),
        const SizedBox(height: 8),
        Text('${pct.toInt()}%', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: color)),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
      ]),
    );
  }

  IconData _icon(String l) {
    if (l == 'Mobile') return Icons.smartphone;
    if (l == 'Desktop') return Icons.computer;
    return Icons.tablet;
  }
}

class _InsightData {
  final String icon, title, body;
  const _InsightData(this.icon, this.title, this.body);

  static const all = [
    _InsightData('📈', 'Revenue up 18%', 'Week-over-week revenue grew significantly, driven by mobile conversions.'),
    _InsightData('🔥', 'Peak Day: Friday', 'Traffic peaks on Fridays — ideal time for campaigns and promotions.'),
    _InsightData('📱', 'Mobile-first audience', '68% of sessions come from mobile. Prioritize mobile UX improvements.'),
    _InsightData('🎯', '4 of 6 goals on track', 'Email Subs and Video Views goals need attention this week.'),
  ];
}

class _InsightCard extends StatelessWidget {
  final _InsightData insight;
  const _InsightCard({required this.insight});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(insight.icon, style: const TextStyle(fontSize: 28)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(insight.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(insight.body, style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.4)),
        ])),
      ]),
    );
  }
}
