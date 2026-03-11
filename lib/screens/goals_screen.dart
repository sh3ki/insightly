import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/insight_data.dart';
import '../models/analytics_model.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  late List<Goal> _goals;

  @override
  void initState() {
    super.initState();
    _goals = List.from(InsightData.goals);
  }

  @override
  Widget build(BuildContext context) {
    final completed = _goals.where((g) => g.isCompleted).length;
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Goals', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        // Summary
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(16)),
          child: Row(
            children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Goal Progress', style: TextStyle(fontSize: 14, color: Colors.white70)),
                  const SizedBox(height: 4),
                  Text('$completed of ${_goals.length} completed', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
                ]),
              ),
              Container(
                width: 54, height: 54,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
                child: const Icon(Icons.track_changes_rounded, color: AppTheme.secondary, size: 28),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        ..._goals.asMap().entries.map((e) {
          final g = e.value;
          final goalIcons = [Icons.attach_money_rounded, Icons.people_rounded, Icons.sync_rounded, Icons.star_rounded, Icons.trending_up_rounded, Icons.download_rounded];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: g.isCompleted ? AppTheme.accent.withOpacity(0.06) : AppTheme.cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: g.isCompleted ? AppTheme.accent.withOpacity(0.2) : AppTheme.divider),
              boxShadow: [AppTheme.cardShadow],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                      child: Icon(goalIcons[e.key % goalIcons.length], color: AppTheme.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(g.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
                        Text('Due: ${g.deadline}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                      ]),
                    ),
                    GestureDetector(
                      onTap: () => setState(() {
                        _goals[e.key] = Goal(
                          id: g.id, title: g.title, target: g.target,
                          current: g.isCompleted ? g.current : g.target,
                          unit: g.unit, deadline: g.deadline,
                          isCompleted: !g.isCompleted,
                        );
                      }),
                      child: Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          color: g.isCompleted ? AppTheme.accent : AppTheme.divider,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(g.isCompleted ? Icons.check_rounded : Icons.circle_outlined,
                          color: g.isCompleted ? Colors.white : AppTheme.textSecondary, size: 18),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${g.current} / ${g.target} ${g.unit}', style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
                    Text('${(g.progress * 100).round()}%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: g.progress >= 0.8 ? AppTheme.accent : AppTheme.primary)),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  height: 6,
                  decoration: BoxDecoration(color: AppTheme.divider, borderRadius: BorderRadius.circular(3)),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: g.progress,
                    child: Container(decoration: BoxDecoration(
                      color: g.progress >= 0.8 ? AppTheme.accent : AppTheme.primary,
                      borderRadius: BorderRadius.circular(3),
                    )),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 80),
      ]),
    );
  }
}
