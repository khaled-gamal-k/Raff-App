import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';
import 'package:raff_app/features/home/presentation/widgets/category_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (ctx, idx) {
          return CategoryCard();
        },
      ).paddingSym(h: 20.w),
    );
  }
}
