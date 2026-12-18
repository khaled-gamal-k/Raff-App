import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/theme/colors.dart';

class AppLoader extends StatefulWidget {
  const AppLoader({
    super.key,
    this.dotSize = 10,
    this.color = AppColors.accent,
    this.withBackground = false,
  });

  final double dotSize;
  final Color color;

  /// Wraps the dots in a rounded surface card, useful over other content.
  final bool withBackground;

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 0..1 wave for dot [index], each one slightly behind the previous.
  double _wave(int index) {
    final phase = _controller.value - index * 0.18;
    return (math.sin(2 * math.pi * phase) + 1) / 2;
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.dotSize.r;

    final dots = AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Row(
        mainAxisSize: .min,
        spacing: size * 0.8,
        children: List.generate(3, (i) {
          final v = _wave(i);
          return Opacity(
            opacity: 0.35 + 0.65 * v,
            child: Transform.scale(
              scale: 0.6 + 0.4 * v,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(color: widget.color, shape: .circle),
              ),
            ),
          );
        }),
      ),
    );

    if (!widget.withBackground) return dots;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 18.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(16.r),
        border: .all(color: AppColors.border),
      ),
      child: dots,
    );
  }
}
