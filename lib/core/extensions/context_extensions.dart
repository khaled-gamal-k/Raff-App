import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:raff_app/generated/l10n.dart';

import '../theme/colors.dart';
import '../theme/text_style.dart';

extension ContextExtensions on BuildContext {
  // MediaQuery
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;

  // Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;

  // Localization
  S get l10n => S.of(this);
  Locale get locale => Localizations.localeOf(this);

  // Navigation
  void pop() => GoRouter.of(this).pop();
  void go(String route) => GoRouter.of(this).go(route);
  void push(String route) => GoRouter.of(this).push(route);
  void pushReplacement(String route) =>
      GoRouter.of(this).pushReplacement(route);

  // SnackBar
  void showSnackBar({required String message, bool isError = true}) {
    final color = isError ? AppColors.error : AppColors.success;

    ScaffoldMessenger.of(this)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          behavior: .floating,
          duration: Duration(seconds: isError ? 4 : 3),
          margin: const .fromLTRB(20, 0, 20, 20),
          backgroundColor: AppColors.surface,
          elevation: 0,
          showCloseIcon: true,
          shape: RoundedRectangleBorder(
            borderRadius: .circular(14.r),
            side: BorderSide(color: color.withValues(alpha: 0.5)),
          ),
          closeIconColor: AppColors.textMuted,
          content: Row(
            spacing: 12,
            children: [
              Icon(
                isError ? Icons.error_outline : Icons.check_circle_outline,
                color: color,
              ),
              Expanded(
                child: Text(message, style: AppTextStyles.label14SemiBold),
              ),
            ],
          ),
        ),
      );
  }
}
