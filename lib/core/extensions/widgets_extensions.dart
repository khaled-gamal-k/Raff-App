import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension WidgetExtensions on Widget {
  Widget get center => Center(child: this);
  Widget paddingAll(double value) =>
      Padding(padding: .all(value.r), child: this);
  Widget paddingSym({double h = 0, double v = 0}) => Padding(
    padding: .symmetric(horizontal: h.w, vertical: v.h),
    child: this,
  );
  Widget paddingTop(double value) => Padding(
    padding: .only(top: value.h),
    child: this,
  );
  Widget paddingBottom(double value) => Padding(
    padding: .only(bottom: value.h),
    child: this,
  );
  Widget paddingRight(double value) => Padding(
    padding: .only(right: value.w),
    child: this,
  );
  Widget paddingLeft(double value) => Padding(
    padding: .only(left: value.w),
    child: this,
  );

  Widget onTap(VoidCallback onTap) => InkWell(onTap: onTap, child: this);
}

extension NumExtensions on num {
  SizedBox get height => SizedBox(height: toDouble().h);
  SizedBox get width => SizedBox(width: toDouble().w);
}
