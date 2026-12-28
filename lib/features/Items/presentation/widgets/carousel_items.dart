import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/utils/app_constants.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../core/theme/colors.dart';
import 'carousel_card.dart';

class CarouselItems extends StatefulWidget {
  const CarouselItems({super.key});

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
    return Column(
      spacing: 10.h,
      children: [
        SizedBox(
          child: CarouselSlider.builder(
            carouselController: _carouselSliderController,
            itemCount: 5,
            itemBuilder: ((_, index, _) => const CarouselCard(
              title: 'Ember Keep',
              meta: 'PC · Action RPG',
              rating: '4.8',
              image: AssetImage(AppConstants.moviesCardBg),
            )),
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
            count: 5,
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
