import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/theme/text_style.dart';
import 'package:raff_app/features/Items/data/models/items_model.dart';

import 'item_grid_card.dart';

class MyItemsGrid extends StatelessWidget {
  const MyItemsGrid({super.key, required this._items});
  final List<ItemsModel> _items;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: .fromLTRB(13.w, 0, 13.w, 100.h),
      sliver: _items.isEmpty
          ? SliverToBoxAdapter(
              child: Center(
                child: Text('You didn\'t add any items yet', style: AppTextStyles.title24ExBold),
              ),
            )
          : SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: .65,
                mainAxisSpacing: 14.h,
                crossAxisSpacing: 14.w,
              ),
              itemCount: _items.length,
              itemBuilder: (context, idx) => ItemGridCard(item: _items[idx]),
            ),
    );
  }
}
