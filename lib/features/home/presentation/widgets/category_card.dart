import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/app_constants.dart';
import '../../data/models/category.dart';
import 'card_overlay.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, this.category});
  final Category? category;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      height: 220.h,
      alignment: .bottomCenter,
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: category?.categoryImage != null
              ? CachedNetworkImageProvider(category?.categoryImage ?? "")
              : const AssetImage(AppConstants.gamesCardBg),
          fit: .cover,
        ),
        borderRadius: .circular(22.r),
      ),
      child: CardOverlay(category: category),
    ).onTap(() {
      //! Navigate to category details screen
      context.showSnackBar(message: 'Navigate to category details screen', isError: false);
    });
  }
}
