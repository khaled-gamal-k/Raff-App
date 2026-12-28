import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';
import 'package:raff_app/core/theme/text_style.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/colors.dart';

class CarouselCard extends StatelessWidget {
  const CarouselCard({
    super.key,
    required this.title,
    required this.meta,
    required this.rating,
    required this.image,
    this.onPlay,
  });

  final String title, meta, rating;
  final ImageProvider image;
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(borderRadius: .circular(22.r)),
      child: Stack(
        fit: .expand,
        children: [
          Image(image: image, fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: .topCenter,
                end: .bottomCenter,
                stops: const [0.35, 1],
                colors: [Colors.transparent, AppColors.background.withValues(alpha: 0.92)],
              ),
            ),
          ),
          Column(
            mainAxisAlignment: .spaceBetween,
            children: [_topRow(context), _bottomRow()],
          ).paddingAll(14),
        ],
      ),
    );
  }

  Widget _topRow(BuildContext context) => Row(
    mainAxisAlignment: .spaceBetween,
    children: [
      _glassPill(child: Text(context.l10n.up_next, style: AppTextStyles.tag11ExBold)),
      _glassPill(
        horizontal: 9,
        vertical: 2,
        radius: 12,
        child: Row(
          mainAxisSize: .min,
          spacing: 4,
          children: [
            Icon(Icons.star_rounded, color: AppColors.rating, size: 14.r),
            Text(rating, style: AppTextStyles.rating12ExBold),
          ],
        ),
      ),
    ],
  );

  Widget _bottomRow() => Row(
    crossAxisAlignment: .end,
    spacing: 10,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(title, maxLines: 1, overflow: .ellipsis, style: AppTextStyles.title19ExBold),
            Text(meta, style: AppTextStyles.caption13Muted),
          ],
        ),
      ),
      _playButton(onTap: onPlay),
    ],
  );

  Widget _playButton({VoidCallback? onTap}) => Container(
    width: 44.r,
    height: 44.r,
    decoration: BoxDecoration(
      shape: .circle,
      gradient: AppColors.primaryGradient,
      boxShadow: [
        BoxShadow(
          color: AppColors.primary.withValues(alpha: 0.5),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Material(
      type: .transparency,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 26.r),
      ),
    ),
  );

  Widget _glassPill({
    required Widget child,
    double horizontal = 10,
    double vertical = 3,
    double radius = 10,
  }) => Container(
    padding: .symmetric(horizontal: horizontal.w, vertical: vertical.h),
    decoration: BoxDecoration(
      color: AppColors.background.withValues(alpha: 0.8),
      borderRadius: .circular(radius.r),
    ),
    child: child,
  );
}
