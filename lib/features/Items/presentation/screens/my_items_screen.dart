import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';
import 'package:raff_app/core/shared/widgets/gradient_bg.dart';
import 'package:raff_app/core/theme/colors.dart';
import 'package:raff_app/core/theme/text_style.dart';

import '../../../../core/routers/routers_constants.dart';
import '../../../../core/utils/helper.dart';
import '../../data/models/items_model.dart';
import '../widgets/carousel_items.dart';

class MyItemsScreen extends StatelessWidget {
  const MyItemsScreen({super.key, required this.itemType, required this.categoryID});
  final ItemType itemType;
  final String categoryID;

  @override
  Widget build(BuildContext context) {
    String itemCategory = Helper.categoryTypeLocalisationHelper(itemType, context);

    return Scaffold(
      body: GradientBG(
        child: CustomScrollView(
          slivers: [
            _buildItemAppbar(context, itemCategory, '10'),
            SliverToBoxAdapter(child: const CarouselItems().paddingSym(v: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildItemAppbar(BuildContext context, String title, String countText) =>
      SliverToBoxAdapter(
        child: Row(
          spacing: 12.w,
          children: [
            _buildBackbutton(context),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(title, style: AppTextStyles.title28ExBold),
                  Text(
                    Helper.categoryCountLocalisationHelper(itemType, context, 1),
                    style: AppTextStyles.caption13Muted,
                  ),
                ],
              ),
            ),
          ],
        ).paddingSym(h: 13),
      );

  Widget _buildBackbutton(BuildContext context) {
    return Material(
      color: AppColors.background.withValues(alpha: .7),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(14.r),
        side: BorderSide(color: Colors.white.withValues(alpha: .08)),
      ),
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: () => context.canPop() ? context.pop() : context.go(Routers.home),
        child: SizedBox.square(
          dimension: 44.r,
          child: Icon(Icons.arrow_back_ios_new_rounded, size: 18.r),
        ),
      ),
    );
  }
}
