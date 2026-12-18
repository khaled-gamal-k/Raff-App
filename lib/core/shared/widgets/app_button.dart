import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/extensions/context_extensions.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';
import 'package:raff_app/core/theme/colors.dart';
import 'package:raff_app/core/theme/text_style.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.bgColor,
  });
  final String label;
  final VoidCallback onTap;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: .antiAlias,
      alignment: .center,
      width: context.width,
      decoration: BoxDecoration(
        borderRadius: .circular(14.r),
        color: bgColor,
        gradient: bgColor == null ? AppColors.primaryGradient : null,
      ),
      child: Text(label, style: AppTextStyles.button16Bold).paddingSym(v: 18),
    ).onTap(onTap);
  }
}
