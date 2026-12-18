import 'package:flutter/material.dart';
import 'package:raff_app/core/theme/colors.dart';

class GradientBG extends StatelessWidget {
  const GradientBG({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.76),
            radius: 0.95,
            colors: [
              AppColors.primary.withValues(alpha: 0.45),
              AppColors.primary.withValues(alpha: 0),
            ],
          ),
        ),
        child: SizedBox.expand(child: SafeArea(child: child)),
      ),
    );
  }
}
