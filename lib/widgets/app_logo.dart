import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool light;
  const AppLogo({super.key, this.size = 48, this.light = false});

  @override
  Widget build(BuildContext context) {
    final textColor = light ? Colors.white : AppTheme.primary;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Text('📊', style: TextStyle(fontSize: size * 0.7)),
      const SizedBox(width: 6),
      RichText(text: TextSpan(children: [
        TextSpan(text: 'In', style: TextStyle(fontSize: size * 0.5, fontWeight: FontWeight.w800, color: textColor)),
        TextSpan(text: 'sight', style: TextStyle(fontSize: size * 0.5, fontWeight: FontWeight.w800, color: AppTheme.secondary)),
        TextSpan(text: 'ly', style: TextStyle(fontSize: size * 0.5, fontWeight: FontWeight.w800, color: textColor)),
      ])),
    ]);
  }
}
