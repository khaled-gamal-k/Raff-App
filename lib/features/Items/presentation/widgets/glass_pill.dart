import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';

class GlassPill extends StatelessWidget {
  const GlassPill({
    super.key,
    this.horizontal = 10,
    this.radius = 10,
    this.vertical = 3,
    required this.child,
  });

  final double horizontal;
  final double radius;
  final double vertical;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .symmetric(horizontal: horizontal.w, vertical: vertical.h),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.8),
        borderRadius: .circular(radius.r),
      ),
      child: child,
    );
  }
}
