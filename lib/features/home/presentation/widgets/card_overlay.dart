import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/theme/colors.dart';
import 'package:raff_app/core/theme/text_style.dart';

class CardOverlay extends StatelessWidget {
  const CardOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .symmetric(horizontal: 12.w, vertical: 8.h),
      width: .infinity,
      decoration: BoxDecoration(
        color: AppColors.overLay.withValues(alpha: .78),
        borderRadius: .directional(
          bottomEnd: .circular(22.r),
          bottomStart: .circular(22.r),
        ),
      ),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        mainAxisAlignment: .center,
        children: [
          Text('Games', style: AppTextStyles.title24ExBold),
          Text('12 in backlog · 2 playing', style: AppTextStyles.body14Muted),
        ],
      ),
    );
  }
}
