import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:raff_app/core/theme/colors.dart';

abstract class AppTextStyles {
  static TextStyle _style(
    double fontSize,
    FontWeight fontWeight,
    Color color,
  ) => GoogleFonts.cairo(
    textStyle: TextStyle(
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
    ),
  );

  // Display and titles
  static TextStyle get display46ExBold =>
      _style(46, FontWeight.w800, AppColors.textPrimary); //* Splash name
  static TextStyle get headline36ExBold =>
      _style(36, FontWeight.w800, AppColors.textPrimary); //* Login title
  static TextStyle get title28ExBold =>
      _style(28, FontWeight.w800, AppColors.textPrimary); //* Sign-up title
  static TextStyle get title26ExBold =>
      _style(26, FontWeight.w800, AppColors.textPrimary); //* Screen titles
  static TextStyle get title24ExBold =>
      _style(24, FontWeight.w800, AppColors.textPrimary); //* Card titles
  static TextStyle get title20ExBold =>
      _style(20, FontWeight.w800, AppColors.textPrimary); //* Profile name
  static TextStyle get number22ExBold =>
      _style(22, FontWeight.w800, AppColors.textPrimary); //* Status counts

  // Buttons and labels
  static TextStyle get button16Bold =>
      _style(16, FontWeight.w700, Colors.white);
  static TextStyle get label14SemiBold =>
      _style(14, FontWeight.w600, AppColors.textPrimary); //* Field labels
  static TextStyle get link14Bold =>
      _style(14, FontWeight.w700, AppColors.accent); //* Text links

  // Body
  static TextStyle get body15Regular =>
      _style(15, FontWeight.w400, AppColors.textPrimary);
  static TextStyle get body15Muted =>
      _style(15, FontWeight.w400, AppColors.textMuted); //* Subtitles
  static TextStyle get body14Muted =>
      _style(14, FontWeight.w400, AppColors.textMuted); //* Email, hints

  // Small text
  static TextStyle get itemTitle13Bold =>
      _style(13, FontWeight.w700, AppColors.textPrimary); //* Grid titles
  static TextStyle get caption12Muted =>
      _style(12, FontWeight.w400, AppColors.textMuted); //* Captions, nav labels
}
