import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';
import 'package:raff_app/core/theme/text_style.dart';
import 'package:raff_app/features/Items/data/models/items_model.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/colors.dart';
import 'glass_pill.dart';

class CarouselCard extends StatelessWidget {
  const CarouselCard({super.key, required this._item, this.onPlay});

  final ItemsModel _item;
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(borderRadius: .circular(22.r)),
      child: Stack(
        fit: .expand,
        children: [
          CachedNetworkImage(
            imageUrl: _item.posterUrl ?? "",
            fit: .cover,
            memCacheWidth: 400,
            placeholder: (context, url) => const ColoredBox(color: AppColors.surface),
            errorWidget: (context, url, error) => ColoredBox(
              color: AppColors.surface,
              child: Icon(Icons.movie_outlined, color: AppColors.textMuted, size: 28.r),
            ),
          ),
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
      GlassPill(child: Text(context.l10n.up_next, style: AppTextStyles.tag11ExBold)),
      GlassPill(
        horizontal: 9,
        vertical: 2,
        radius: 12,
        child: Row(
          mainAxisSize: .min,
          spacing: 4,
          children: [
            Icon(Icons.star_rounded, color: AppColors.rating, size: 14.r),
            Text(_item.rating?.toString() ?? "", style: AppTextStyles.rating12ExBold),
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
            Text(
              _item.title ?? "",
              maxLines: 1,
              overflow: .ellipsis,
              style: AppTextStyles.title19ExBold,
            ),
            Text(
              '${_item.releaseDate?.split('-').firstOrNull ?? ""} - ${_item.genres?.firstOrNull ?? ""}',
              style: AppTextStyles.caption13Muted,
            ),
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
}
