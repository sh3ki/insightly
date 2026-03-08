import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/analytics_model.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = MockData.topProducts;
    final channels = MockData.topChannels;
    final pageViews = MockData.pageViews;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: false,
        flexibleSpace: Container(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Top Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
          child: Column(children: products.map((p) => _ProductRow(product: p)).toList()),
        ),
        const SizedBox(height: 24),
        const Text('Page Views', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
          child: BarChart(BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: pageViews.map((d) => d.value).reduce((a, b) => a > b ? a : b) * 1.2,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40, getTitlesWidget: (v, _) => Text(v.toInt().toString(), style: TextStyle(fontSize: 10, color: Colors.grey.shade500)))),
              bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
                final idx = v.toInt();
                if (idx < 0 || idx >= pageViews.length) return const SizedBox();
                return Text(pageViews[idx].label, style: TextStyle(fontSize: 10, color: Colors.grey.shade600));
              })),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            borderData: FlBorderData(show: false),
            gridData: FlGridData(show: true, drawVerticalLine: false),
            barGroups: pageViews.asMap().entries.map((e) => BarChartGroupData(x: e.key, barRods: [BarChartRodData(toY: e.value.value, color: AppTheme.chartColors[e.key % AppTheme.chartColors.length], width: 28, borderRadius: BorderRadius.circular(6))])).toList(),
          )),
        ),
        const SizedBox(height: 24),
        const Text('Acquisition Channels', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
          child: Column(children: channels.asMap().entries.map((e) => _ChannelRow(channel: e.value, color: AppTheme.chartColors[e.key % AppTheme.chartColors.length])).toList()),
        ),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _ProductRow extends StatelessWidget {
  final ReportItem product;
  const _ProductRow({required this.product});

  @override
  Widget build(BuildContext context) {
    final maxRevenue = MockData.topProducts.map((p) => p.value).reduce((a, b) => a > b ? a : b);
    final ratio = product.value / maxRevenue;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(product.emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Expanded(child: Text(product.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
          Text('\$${product.value.toStringAsFixed(0)}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.primary)),
        ]),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(value: ratio, minHeight: 6, backgroundColor: AppTheme.primary.withOpacity(0.1), color: AppTheme.primary),
        ),
      ]),
    );
  }
}

class _ChannelRow extends StatelessWidget {
  final ReportItem channel;
  final Color color;
  const _ChannelRow({required this.channel, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Expanded(child: Text(channel.name, style: const TextStyle(fontSize: 14))),
        Text('${channel.percentage.toStringAsFixed(1)}%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
        const SizedBox(width: 12),
        SizedBox(width: 80, child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(value: channel.percentage / 100, minHeight: 6, backgroundColor: color.withOpacity(0.1), color: color),
        )),
      ]),
    );
  }
}
