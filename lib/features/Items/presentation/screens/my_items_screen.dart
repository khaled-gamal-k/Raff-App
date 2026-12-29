import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';
import 'package:raff_app/core/shared/widgets/gradient_bg.dart';
import 'package:raff_app/core/theme/colors.dart';
import 'package:raff_app/core/theme/text_style.dart';

import '../../../../core/routers/routers_constants.dart';
import '../../../../core/shared/widgets/app_error_widget.dart';
import '../../../../core/shared/widgets/app_loader.dart';
import '../../../../core/utils/helper.dart';
import '../../data/models/items_model.dart';
import '../cubit/items_cubit.dart';
import '../widgets/carousel_items.dart';
import '../widgets/my_items_grid.dart';

class MyItemsScreen extends StatelessWidget {
  const MyItemsScreen({super.key, required this.itemType, required this.categoryID});
  final ItemType itemType;
  final String categoryID;

  @override
  Widget build(BuildContext context) {
    String itemCategory = Helper.categoryTypeLocalisationHelper(itemType, context);

    return Scaffold(
      body: GradientBG(
        child: BlocBuilder<ItemsCubit, ItemsState>(
          builder: (context, state) => state.maybeWhen(
            loading: () => const Center(child: AppLoader()),
            error: (message) => Center(
              child: AppErrorWidget(
                message: message,
                onRetry: () => context.read<ItemsCubit>()..fetchMyItems(categoryID),
              ),
            ),
            orElse: () => const SizedBox.shrink(),
            loadedMyItems: ((items) => CustomScrollView(
              slivers: [
                _buildItemAppbar(context, itemCategory, items.length),
                SliverToBoxAdapter(child: CarouselItems(items: items).paddingSym(v: 10)),
                MyItemsGrid(items: items),
              ],
            )),
          ),
        ),
      ),
    );
  }

  Widget _buildItemAppbar(BuildContext context, String title, int countText) => SliverToBoxAdapter(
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
                Helper.categoryCountLocalisationHelper(itemType, context, countText),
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
