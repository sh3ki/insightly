import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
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
    _goals = List.from(MockData.goals);
  }

  @override
  Widget build(BuildContext context) {
    final completed = _goals.where((g) => g.isCompleted).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Goals', style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: false,
        flexibleSpace: Container(decoration: BoxDecoration(gradient: AppTheme.heroGradient)),
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _SummaryBanner(completed: completed, total: _goals.length),
        const SizedBox(height: 16),
        ..._goals.asMap().entries.map((e) => _GoalCard(
          goal: e.value,
          onToggle: () => setState(() => _goals[e.key] = Goal(
            id: e.value.id,
            title: e.value.title,
            emoji: e.value.emoji,
            current: e.value.isCompleted ? e.value.current - 1 : e.value.target,
            target: e.value.target,
            unit: e.value.unit,
            deadline: e.value.deadline,
          )),
        )),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _SummaryBanner extends StatelessWidget {
  final int completed, total;
  const _SummaryBanner({required this.completed, required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(gradient: AppTheme.orangeGradient, borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('$completed of $total Goals Achieved', style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Keep pushing — you are on track!', style: const TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: completed / total, minHeight: 8, backgroundColor: Colors.white30, color: Colors.white),
          ),
        ])),
        const SizedBox(width: 16),
        const Text('🎯', style: TextStyle(fontSize: 40)),
      ]),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final Goal goal;
  final VoidCallback onToggle;
  const _GoalCard({required this.goal, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final pct = (goal.progress * 100).toInt();
    final doneColor = goal.isCompleted ? Colors.green.shade600 : AppTheme.primary;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(goal.emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(goal.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            Text('Due: ${goal.deadline}', style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
          ])),
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 28, height: 28,
              decoration: BoxDecoration(
                color: goal.isCompleted ? Colors.green.shade50 : Colors.grey.shade100,
                shape: BoxShape.circle,
                border: Border.all(color: goal.isCompleted ? Colors.green : Colors.grey.shade300),
              ),
              child: Icon(goal.isCompleted ? Icons.check : Icons.radio_button_unchecked, size: 16, color: goal.isCompleted ? Colors.green : Colors.grey),
            ),
          ),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(value: goal.progress, minHeight: 8, backgroundColor: doneColor.withOpacity(0.1), color: doneColor),
          )),
          const SizedBox(width: 12),
          Text('$pct%', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: doneColor)),
        ]),
        const SizedBox(height: 6),
        Text('${goal.current.toStringAsFixed(0)} / ${goal.target.toStringAsFixed(0)} ${goal.unit}', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
      ]),
    );
  }
}
