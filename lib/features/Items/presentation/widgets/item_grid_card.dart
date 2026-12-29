import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/features/Items/data/models/items_model.dart';
import 'package:raff_app/features/Items/presentation/widgets/glass_pill.dart';

import '../../../../core/extensions/widgets_extensions.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_style.dart';

class ItemGridCard extends StatelessWidget {
  const ItemGridCard({super.key, this.onTap, required this._item});
  final ItemsModel _item;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemPoster(),
        8.height,
        Padding(
          padding: .symmetric(horizontal: 2.w),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                _item.title ?? "UNKWOUN",
                maxLines: 1,
                overflow: .ellipsis,
                style: AppTextStyles.itemTitle14ExBold,
              ),
              2.height,
              Text(
                '${_item.releaseDate?.split('-').firstOrNull ?? ""} - ${_item.genres?.firstOrNull ?? ""}',
                maxLines: 1,
                overflow: .ellipsis,
                style: AppTextStyles.caption12Muted,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildItemPoster() {
    return Expanded(
      child: Material(
        color: AppColors.surface,
        clipBehavior: .antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: .only(topLeft: .circular(18.r), topRight: .circular(18.r)),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
        child: InkWell(
          onTap: onTap,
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
              PositionedDirectional(top: 8.h, end: 8.w, child: _buildRating()),
              PositionedDirectional(bottom: 8.h, start: 8.w, child: _buildStatus()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRating() => GlassPill(
    horizontal: 9,
    vertical: 2,
    radius: 12,
    child: Row(
      mainAxisSize: .min,
      spacing: 4.w,
      children: [
        Icon(Icons.star_rounded, color: AppColors.rating, size: 14.r),
        Text(_item.rating?.toString() ?? '0', style: AppTextStyles.rating12ExBold),
      ],
    ),
  );

  Widget _buildStatus() => GlassPill(
    child: Row(
      mainAxisSize: .min,
      spacing: 6.w,
      children: [
        Container(
          width: 7.r,
          height: 7.r,
          decoration: const BoxDecoration(color: AppColors.rating, shape: BoxShape.circle),
        ),
        Text(_item.status ?? "UNKWOUN", style: AppTextStyles.badge11Bold),
      ],
    ),
  );
}
