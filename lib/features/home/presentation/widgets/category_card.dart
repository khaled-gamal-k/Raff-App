import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'card_overlay.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      height: 220.h,
      alignment: .bottomCenter,
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: CachedNetworkImageProvider(
            'https://pastposters.com/cdn/shop/files/horizontal-lieutenant-cinema-quad-movie-poster-_1.jpg?v=1730037868',
          ),
        ),
        borderRadius: .circular(22.r),
      ),
      child: CardOverlay(),
    );
  }
}
