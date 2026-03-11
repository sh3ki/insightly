import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'dashboard_screen.dart';
import 'reports_screen.dart';
import 'goals_screen.dart';
import 'insights_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _idx = 0;
  final _screens = const [DashboardScreen(), ReportsScreen(), GoalsScreen(), InsightsScreen(), ProfileScreen()];

  static const _items = [
    _NavDef(icon: Icons.dashboard_rounded, label: 'Home'),
    _NavDef(icon: Icons.assessment_rounded, label: 'Reports'),
    _NavDef(icon: Icons.track_changes_rounded, label: 'Goals'),
    _NavDef(icon: Icons.lightbulb_rounded, label: 'Insights'),
    _NavDef(icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _screens[_idx],
      bottomNavigationBar: _InsightlyNavBar(
        items: _items,
        activeIndex: _idx,
        onTap: (i) => setState(() => _idx = i),
      ),
    );
  }
}

class _NavDef {
  final IconData icon;
  final String label;
  const _NavDef({required this.icon, required this.label});
}

// ── Floating pill nav bar ─────────────────────────────────────────────────────

class _InsightlyNavBar extends StatelessWidget {
  final List<_NavDef> items;
  final int activeIndex;
  final ValueChanged<int> onTap;

  const _InsightlyNavBar({
    required this.items,
    required this.activeIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Container(
          height: 64,
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary.withOpacity(0.45),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final active = i == activeIndex;
              return _NavTile(
                def: items[i],
                active: active,
                onTap: () => onTap(i),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ── Single nav tile ───────────────────────────────────────────────────────────

class _NavTile extends StatelessWidget {
  final _NavDef def;
  final bool active;
  final VoidCallback onTap;

  const _NavTile({required this.def, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: active ? 14 : 10, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppTheme.secondary.withOpacity(0.18) : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Signal-bar indicator stacked under icon when active
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  def.icon,
                  size: 22,
                  color: active ? AppTheme.secondary : Colors.white.withOpacity(0.45),
                ),
                const SizedBox(height: 3),
                _SignalBars(active: active),
              ],
            ),
            // Animated label slides in when active
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeInOut,
              child: active
                  ? Padding(
                      padding: const EdgeInsets.only(left: 7),
                      child: Text(
                        def.label,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.secondary,
                          letterSpacing: 0.2,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

// ── 3-bar "signal / data" indicator ──────────────────────────────────────────

class _SignalBars extends StatelessWidget {
  final bool active;
  const _SignalBars({required this.active});

  @override
  Widget build(BuildContext context) {
    const heights = [3.0, 5.0, 7.0];
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(3, (i) {
        return AnimatedContainer(
          duration: Duration(milliseconds: 220 + i * 60),
          curve: Curves.easeOut,
          width: 3,
          height: active ? heights[i] : 3,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          decoration: BoxDecoration(
            color: active
                ? AppTheme.secondary.withOpacity(0.55 + i * 0.15)
                : Colors.white.withOpacity(0.0),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}
