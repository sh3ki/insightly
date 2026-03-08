import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(gradient: AppTheme.heroGradient),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const SizedBox(height: 40),
                Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: AppTheme.softShadow),
                  child: const Center(child: Text('📊', style: TextStyle(fontSize: 40))),
                ),
                const SizedBox(height: 10),
                const Text('Alex Analyst', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                const Text('Data Strategist', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ]),
            ),
          ),
          foregroundColor: Colors.white,
          title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w800)),
        ),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            _StatsRow(),
            const SizedBox(height: 24),
            const Align(alignment: Alignment.centerLeft, child: Text('Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700))),
            const SizedBox(height: 12),
            _SettingsTile(icon: Icons.notifications_outlined, label: 'Notifications', trailing: Switch(value: true, onChanged: (_) {}, activeColor: AppTheme.primary)),
            _SettingsTile(icon: Icons.dark_mode_outlined, label: 'Dark Mode', trailing: Switch(value: false, onChanged: (_) {}, activeColor: AppTheme.primary)),
            const SizedBox(height: 24),
            const Align(alignment: Alignment.centerLeft, child: Text('Account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700))),
            const SizedBox(height: 12),
            _MenuItem(icon: Icons.person_outline, label: 'Edit Profile', color: AppTheme.primary),
            _MenuItem(icon: Icons.lock_outline, label: 'Privacy & Security', color: AppTheme.primary),
            _MenuItem(icon: Icons.help_outline, label: 'Help & Support', color: AppTheme.primary),
            _MenuItem(icon: Icons.info_outline, label: 'About Insightly', color: AppTheme.primary),
            _MenuItem(icon: Icons.logout, label: 'Log Out', color: Colors.red.shade600),
            const SizedBox(height: 80),
          ]),
        )),
      ]),
    );
  }
}

class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final goals = MockData.goals;
    final kpis = MockData.kpiCards;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.cardShadow),
      child: Row(children: [
        _Stat('${kpis.length}', 'KPIs'),
        _Divider(),
        _Stat('${goals.length}', 'Goals'),
        _Divider(),
        _Stat('${goals.where((g) => g.isCompleted).length}', 'Done'),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) => Expanded(child: Column(children: [
    Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.primary)),
    Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
  ]));
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(width: 1, height: 36, color: Colors.grey.shade200);
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;
  const _SettingsTile({required this.icon, required this.label, required this.trailing});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: AppTheme.softShadow),
      child: Row(children: [
        Icon(icon, color: AppTheme.primary, size: 22),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500))),
        trailing,
      ]),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _MenuItem({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: AppTheme.softShadow),
      child: ListTile(leading: Icon(icon, color: color), title: Text(label, style: TextStyle(fontWeight: FontWeight.w500, color: color == Colors.red.shade600 ? Colors.red.shade600 : Colors.black87)), trailing: Icon(Icons.chevron_right, color: Colors.grey.shade400)),
    );
  }
}
