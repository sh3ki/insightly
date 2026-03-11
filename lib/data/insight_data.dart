import 'package:flutter/material.dart';
import '../models/analytics_model.dart';

class InsightData {
  InsightData._();

  static final List<MetricCard> kpiCards = [
    const MetricCard(id: 'm1', title: 'Revenue', value: '\$48.2K', change: '+12.4%', isPositive: true, unit: 'this month'),
    const MetricCard(id: 'm2', title: 'Users', value: '12,847', change: '+8.7%', isPositive: true, unit: 'active'),
    const MetricCard(id: 'm3', title: 'Conversion', value: '3.8%', change: '-0.4%', isPositive: false, unit: 'rate'),
    const MetricCard(id: 'm4', title: 'Avg. Session', value: '4m 32s', change: '+18.2%', isPositive: true, unit: 'duration'),
    const MetricCard(id: 'm5', title: 'Churn Rate', value: '2.1%', change: '-0.9%', isPositive: true, unit: 'monthly'),
    const MetricCard(id: 'm6', title: 'NPS Score', value: '72', change: '+5', isPositive: true, unit: 'points'),
  ];

  static final List<DataPoint> weeklyRevenue = [
    const DataPoint('Mon', 6200),
    const DataPoint('Tue', 7800),
    const DataPoint('Wed', 5900),
    const DataPoint('Thu', 9100),
    const DataPoint('Fri', 11200),
    const DataPoint('Sat', 8400),
    const DataPoint('Sun', 6800),
  ];

  static final List<DataPoint> monthlyUsers = [
    const DataPoint('Jan', 8200),
    const DataPoint('Feb', 8900),
    const DataPoint('Mar', 9400),
    const DataPoint('Apr', 10100),
    const DataPoint('May', 10800),
    const DataPoint('Jun', 11500),
    const DataPoint('Jul', 12100),
    const DataPoint('Aug', 11800),
    const DataPoint('Sep', 12400),
    const DataPoint('Oct', 12847),
    const DataPoint('Nov', 0),
    const DataPoint('Dec', 0),
  ];

  static final List<DataPoint> trafficSources = [
    const DataPoint('Organic', 42),
    const DataPoint('Paid', 28),
    const DataPoint('Social', 18),
    const DataPoint('Direct', 12),
  ];

  static final List<ReportItem> topProducts = [
    const ReportItem(name: 'Pro Plan', value: 18400, percentage: 0.38),
    const ReportItem(name: 'Enterprise', value: 14200, percentage: 0.30),
    const ReportItem(name: 'Starter Pack', value: 9600, percentage: 0.20),
    const ReportItem(name: 'Add-ons', value: 4800, percentage: 0.10),
    const ReportItem(name: 'Other', value: 1200, percentage: 0.02),
  ];

  static final List<ReportItem> topChannels = [
    const ReportItem(name: 'Google Ads', value: 4821, percentage: 0.37),
    const ReportItem(name: 'Instagram', value: 3412, percentage: 0.27),
    const ReportItem(name: 'Newsletter', value: 2100, percentage: 0.16),
    const ReportItem(name: 'LinkedIn', value: 1540, percentage: 0.12),
    const ReportItem(name: 'Referral', value: 974, percentage: 0.08),
  ];

  static final List<Goal> goals = [
    Goal(id: 'g1', title: 'Monthly Revenue', target: 60000, current: 48200, unit: '\$', deadline: 'Dec 31'),
    Goal(id: 'g2', title: 'New Users', target: 15000, current: 12847, unit: 'users', deadline: 'Dec 31'),
    Goal(id: 'g3', title: 'Reduce Churn', target: 1.5, current: 2.1, unit: '%', deadline: 'Q4'),
    Goal(id: 'g4', title: 'NPS Score', target: 80, current: 72, unit: 'points', deadline: 'Dec 31'),
    Goal(id: 'g5', title: 'Conversion Rate', target: 5.0, current: 3.8, unit: '%', deadline: 'Q1 2025'),
    Goal(id: 'g6', title: 'App Downloads', target: 50000, current: 42300, unit: 'downloads', deadline: 'Jan 2025'),
  ];

  static final List<DataPoint> pageViews = [
    const DataPoint('Week 1', 18400),
    const DataPoint('Week 2', 22100),
    const DataPoint('Week 3', 19800),
    const DataPoint('Week 4', 24600),
  ];

  static final List<DataPoint> deviceBreakdown = [
    const DataPoint('Mobile', 58),
    const DataPoint('Desktop', 30),
    const DataPoint('Tablet', 12),
  ];

  static const List<IconData> metricIcons = [
    // Revenue, Users, Conversion, Avg Session, Churn, NPS
  ];
}
