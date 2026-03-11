import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/app_logo.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const SizedBox(height: 8),
        // Avatar
        Center(
          child: Container(
            width: 88, height: 88,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(44),
              border: Border.all(color: AppTheme.primary, width: 3),
              boxShadow: [BoxShadow(color: AppTheme.primary.withOpacity(0.18), blurRadius: 16, offset: const Offset(0, 6))],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(41),
              child: Image.network(
                'https://randomuser.me/api/portraits/men/32.jpg',
                width: 82, height: 82,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppTheme.primary,
                  child: const Center(child: Icon(Icons.person_rounded, size: 40, color: Colors.white)),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Center(child: Text('Alex Kovacs', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textPrimary))),
        const Center(child: Text('Analytics Manager', style: TextStyle(fontSize: 14, color: AppTheme.textSecondary))),
        const SizedBox(height: 24),

        // Stats
        Row(
          children: [
            _StatTile(label: 'Reports', value: '24'),
            const SizedBox(width: 10),
            _StatTile(label: 'Goals', value: '8'),
            const SizedBox(width: 10),
            _StatTile(label: 'Insights', value: '156'),
          ],
        ),
        const SizedBox(height: 24),

        // Settings section
        const Text('Settings', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textPrimary)),
        const SizedBox(height: 12),
        _SettingTile(icon: Icons.notifications_rounded, label: 'Push Notifications', hasToggle: true),
        _SettingTile(icon: Icons.dark_mode_rounded, label: 'Dark Mode', hasToggle: true),
        _SettingTile(icon: Icons.language_rounded, label: 'Language', trailing: 'English'),
        _SettingTile(icon: Icons.lock_rounded, label: 'Privacy'),
        _SettingTile(icon: Icons.help_outline_rounded, label: 'Help & Support'),
        _SettingTile(icon: Icons.info_outline_rounded, label: 'About'),
        const SizedBox(height: 24),

        // Logout
        Container(
          decoration: BoxDecoration(color: const Color(0xFFE17055).withOpacity(0.08), borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            leading: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: const Color(0xFFE17055).withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.logout_rounded, color: Color(0xFFE17055), size: 18),
            ),
            title: const Text('Log Out', style: TextStyle(color: Color(0xFFE17055), fontWeight: FontWeight.w600)),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 32),

        // App logo footer
        Center(
          child: Column(children: [
            const AppLogo(size: 36),
            const SizedBox(height: 8),
            Text('Insightly v1.0.0', style: TextStyle(fontSize: 12, color: AppTheme.textSecondary.withOpacity(0.6))),
          ]),
        ),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(14), boxShadow: [AppTheme.cardShadow]),
        child: Column(children: [
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.primary)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
        ]),
      ),
    );
  }
}

class _SettingTile extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool hasToggle;
  final String? trailing;
  const _SettingTile({required this.icon, required this.label, this.hasToggle = false, this.trailing});

  @override
  State<_SettingTile> createState() => _SettingTileState();
}

class _SettingTileState extends State<_SettingTile> {
  bool _toggled = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: AppTheme.cardBg, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.divider)),
      child: ListTile(
        leading: Container(
          width: 36, height: 36,
          decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(widget.icon, color: AppTheme.primary, size: 18),
        ),
        title: Text(widget.label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
        trailing: widget.hasToggle
            ? Switch(value: _toggled, activeColor: AppTheme.primary, onChanged: (v) => setState(() => _toggled = v))
            : widget.trailing != null
                ? Text(widget.trailing!, style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary))
                : const Icon(Icons.chevron_right_rounded, color: AppTheme.textSecondary),
        onTap: widget.hasToggle ? null : () {},
      ),
    );
  }
}
