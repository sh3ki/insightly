class MetricCard {
  final String id;
  final String title;
  final String value;
  final String change;
  final bool isPositive;
  final String unit;

  const MetricCard({
    required this.id,
    required this.title,
    required this.value,
    required this.change,
    required this.isPositive,
    this.unit = '',
  });
}

class DataPoint {
  final String label;
  final double value;

  const DataPoint(this.label, this.value);
}

class ReportItem {
  final String name;
  final double value;
  final double percentage;

  const ReportItem({
    required this.name,
    required this.value,
    required this.percentage,
  });
}

class Goal {
  final String id;
  final String title;
  final double target;
  final double current;
  final String unit;
  final String deadline;
  bool isCompleted;

  Goal({
    required this.id,
    required this.title,
    required this.target,
    required this.current,
    required this.unit,
    required this.deadline,
    this.isCompleted = false,
  });

  double get progress => (current / target).clamp(0.0, 1.0);
}
