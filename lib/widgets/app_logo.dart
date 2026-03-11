import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool light;
  const AppLogo({super.key, this.size = 28, this.light = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(size * 0.25),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/images/insightly logo.png',
            width: size,
            height: size,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: size * 0.25),
        Text('Insightly',
          style: TextStyle(
            fontSize: size * 0.65,
            fontWeight: FontWeight.w800,
            color: light ? Colors.white : AppTheme.textPrimary,
          )),
      ],
    );
  }
}
