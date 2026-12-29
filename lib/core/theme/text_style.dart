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
  static TextStyle get title28ExBold => _style(
    28,
    FontWeight.w800,
    AppColors.textPrimary,
  ); //* Sign-up title, list header
  static TextStyle get title26ExBold => _style(
    26,
    FontWeight.w800,
    AppColors.textPrimary,
  ); //* Screen titles, details title
  static TextStyle get title24ExBold =>
      _style(24, FontWeight.w800, AppColors.textPrimary); //* Card titles
  static TextStyle get title20ExBold =>
      _style(20, FontWeight.w800, AppColors.textPrimary); //* Profile name
  static TextStyle get title19ExBold => _style(
    19,
    FontWeight.w800,
    AppColors.textPrimary,
  ); //* Carousel card title
  static TextStyle get section17ExBold => _style(
    17,
    FontWeight.w800,
    AppColors.textPrimary,
  ); //* Discover section headings
  static TextStyle get number22ExBold =>
      _style(22, FontWeight.w800, AppColors.textPrimary); //* Status counts
  static TextStyle get stat18ExBold =>
      _style(18, FontWeight.w800, AppColors.textPrimary); //* Details stat value
  static TextStyle get statRating18ExBold =>
      _style(18, FontWeight.w800, AppColors.rating); //* Details rating value

  // Buttons and labels
  static TextStyle get button16Bold =>
      _style(16, FontWeight.w700, Colors.white);
  static TextStyle get label14ExBold =>
      _style(14, FontWeight.w800, AppColors.textPrimary); //* "Status" label
  static TextStyle get label14SemiBold => _style(
    14,
    FontWeight.w600,
    AppColors.textPrimary,
  ); //* Field labels, snackbar text
  static TextStyle get label13Bold => _style(
    13,
    FontWeight.w700,
    AppColors.textPrimary,
  ); //* List sort row title
  static TextStyle get link14Bold =>
      _style(14, FontWeight.w700, AppColors.accent); //* Text links

  // Tabs, chips and badges
  static TextStyle get tab12Bold => _style(
    12,
    FontWeight.w700,
    AppColors.textMuted,
  ); //* Status tab, not selected
  static TextStyle get tabSelected12Bold =>
      _style(12, FontWeight.w700, Colors.white); //* Status tab, selected
  static TextStyle get chip12Bold => _style(
    12,
    FontWeight.w700,
    AppColors.textPrimary,
  ); //* Genre and platform chips
  static TextStyle get tag11ExBold =>
      _style(11, FontWeight.w800, AppColors.accent); //* "Up next" tag
  static TextStyle get badge11Bold =>
      _style(11, FontWeight.w700, Colors.white); //* Status pill on posters
  static TextStyle get badgeAccent11Bold =>
      _style(11, FontWeight.w700, AppColors.accent); //* "In your list" badge
  static TextStyle get rating12ExBold =>
      _style(12, FontWeight.w800, AppColors.rating); //* Rating chip on posters
  static TextStyle get rating14Bold =>
      _style(14, FontWeight.w700, AppColors.rating); //* Rating slider value

  // Body
  static TextStyle get body15Regular =>
      _style(15, FontWeight.w400, AppColors.textPrimary);
  static TextStyle get body15Muted =>
      _style(15, FontWeight.w400, AppColors.textMuted); //* Subtitles
  static TextStyle get body14Muted =>
      _style(14, FontWeight.w400, AppColors.textMuted); //* Email, hints
  static TextStyle get body14Soft => _style(
    14,
    FontWeight.w400,
    AppColors.textPrimary.withValues(alpha: 0.85),
  ); //* Descriptions

  // Small text
  static TextStyle get itemTitle14ExBold =>
      _style(14, FontWeight.w800, AppColors.textPrimary); //* List grid titles
  static TextStyle get itemTitle13ExBold => _style(
    13,
    FontWeight.w800,
    AppColors.textPrimary,
  ); //* Discover poster titles
  static TextStyle get itemTitle13Bold => _style(
    13,
    FontWeight.w700,
    AppColors.textPrimary,
  ); //* Grid titles (older)
  static TextStyle get caption13Muted => _style(
    13,
    FontWeight.w400,
    AppColors.textMuted,
  ); //* Counts, greeting, sort
  static TextStyle get caption12Muted => _style(
    12,
    FontWeight.w400,
    AppColors.textMuted,
  ); //* Captions, poster details
}
