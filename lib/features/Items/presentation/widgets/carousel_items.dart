import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../core/theme/colors.dart';
import '../../data/models/items_model.dart';
import 'carousel_card.dart';

class CarouselItems extends StatefulWidget {
  const CarouselItems({super.key, required this._items});
  final List<ItemsModel> _items;

  @override
  State<CarouselItems> createState() => _CarouselItemsState();
}

class _CarouselItemsState extends State<CarouselItems> {
  final ValueNotifier<int> _activeIDX = ValueNotifier(0);
  final _carouselSliderController = CarouselSliderController();

  @override
  void dispose() {
    _activeIDX.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int length = widget._items.length > 5 ? 5 : widget._items.length;
    return Column(
      spacing: 10.h,
      children: [
        SizedBox(
          child: CarouselSlider.builder(
            carouselController: _carouselSliderController,
            itemCount: length,
            itemBuilder: (_, idx, _) => CarouselCard(item: widget._items[idx]),
            options: CarouselOptions(
              height: 184.h,
              viewportFraction: 0.7,
              enlargeCenterPage: true,
              enlargeFactor: 0.2,
              enableInfiniteScroll: false,
              autoPlay: true,
              onPageChanged: (index, _) => _activeIDX.value = index,
            ),
          ),
        ),

        ValueListenableBuilder(
          valueListenable: _activeIDX,
          builder: (_, value, _) => AnimatedSmoothIndicator(
            activeIndex: value,
            count: length,
            onDotClicked: (index) => _carouselSliderController.animateToPage(index),
            effect: ExpandingDotsEffect(
              dotWidth: 6.w,
              dotHeight: 6.h,
              spacing: 6.w,
              expansionFactor: 3,
              radius: 3.r,
              dotColor: AppColors.border,
              activeDotColor: AppColors.accent,
            ),
          ),
        ),
      ],
    );
  }
}
