import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/theme/colors.dart';
import 'package:raff_app/core/theme/text_style.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/helper.dart';
import '../../data/models/category.dart';

class CardOverlay extends StatelessWidget {
  const CardOverlay({super.key, this.category});
  final Category? category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .symmetric(horizontal: 12.w, vertical: 8.h),
      width: .infinity,
      decoration: BoxDecoration(
        color: AppColors.overLay.withValues(alpha: .78),
        borderRadius: .directional(bottomEnd: .circular(22.r), bottomStart: .circular(22.r)),
      ),
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .start,
        mainAxisAlignment: .center,
        children: [
          Text(
            Helper.categoryNameLocalisationHelper(
              category?.categoryName ?? 'games',
              context.locale,
            ),
            style: AppTextStyles.title24ExBold,
          ),
          Text(
            '${category?.backlogCount ?? 15} in backlog · ${category?.inProgressCount ?? 22} playing',
            style: AppTextStyles.body14Muted,
          ),
        ],
      ),
    );
  }
}
