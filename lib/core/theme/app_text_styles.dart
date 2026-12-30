import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

/// Typography styles extracted from the Stylish Figma file.
///
/// No colors are hardcoded inside text styles so colors are resolved
/// automatically from `Theme.of(context)` for light and dark themes.
/// Letter spacing is 0 across all styles to support Arabic and English cleanly.
abstract final class AppTextStyles {
  static const String fontFamily = 'Montserrat';
  static const List<String> fontFamilyFallback = ['IBMPlexSansArabic'];
  static const String logoFontFamily = 'LibreCaslonText';

  static TextStyle get brandLogo40 => TextStyle(
    fontFamily: logoFontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 40.sp,
    fontWeight: FontWeight.w700,
    height: 48 / 40,
    letterSpacing: 0,
  );

  static TextStyle get brandLogo18 => TextStyle(
    fontFamily: logoFontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    height: 22 / 18,
    letterSpacing: 0,
  );

  static TextStyle get bold36 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 36.sp,
    fontWeight: FontWeight.w700,
    height: 43 / 36,
    letterSpacing: 0,
  );

  static TextStyle get semiBold34 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 34.sp,
    fontWeight: FontWeight.w600,
    height: 42 / 34,
    letterSpacing: 0,
  );

  static TextStyle get extraBold24 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 24.sp,
    fontWeight: FontWeight.w800,
    height: 30 / 24,
    letterSpacing: 0,
  );

  static TextStyle get semiBold23 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 23.sp,
    fontWeight: FontWeight.w600,
    height: 28 / 23,
    letterSpacing: 0,
  );

  static TextStyle get bold22 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 22.sp,
    fontWeight: FontWeight.w700,
    height: 26 / 22,
    letterSpacing: 0,
  );

  static TextStyle get semiBold21 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 21.sp,
    fontWeight: FontWeight.w600,
    height: 24 / 21,
    letterSpacing: 0,
  );

  static TextStyle get bold20 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    height: 22 / 20,
    letterSpacing: 0,
  );

  static TextStyle get semiBold20 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    height: 24 / 20,
    letterSpacing: 0,
  );

  static TextStyle get medium20 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
    height: 22 / 20,
    letterSpacing: 0,
  );

  static TextStyle get semiBold18 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    height: 22 / 18,
    letterSpacing: 0,
  );

  static TextStyle get medium18 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    height: 24 / 18,
    letterSpacing: 0,
  );

  static TextStyle get bold16 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    height: 20 / 16,
    letterSpacing: 0,
  );

  static TextStyle get semiBold16 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
  );

  static TextStyle get medium16 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    height: 20 / 16,
    letterSpacing: 0,
  );

  static TextStyle get regular16 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 20 / 16,
    letterSpacing: 0,
  );

  static TextStyle get semiBold15 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    height: 24 / 15,
    letterSpacing: 0,
  );

  static TextStyle get medium15 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
    height: 22 / 15,
    letterSpacing: 0,
  );

  static TextStyle get semiBold14 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 22 / 14,
    letterSpacing: 0,
  );

  static TextStyle get semiBold14Relaxed => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    height: 24 / 14,
    letterSpacing: 0,
  );

  static TextStyle get medium14 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    height: 18 / 14,
    letterSpacing: 0,
  );

  static TextStyle get regular14 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
  );

  static TextStyle get regular14Relaxed => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.54,
    letterSpacing: 0,
  );

  static TextStyle get semiBold12 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get medium12 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get regular12 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get light12 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 12.sp,
    fontWeight: FontWeight.w300,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get medium10 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    height: 16 / 10,
    letterSpacing: 0,
  );

  static TextStyle get regular10 => TextStyle(
    fontFamily: fontFamily,
    fontFamilyFallback: fontFamilyFallback,
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    height: 16 / 10,
    letterSpacing: 0,
  );

  static TextTheme get textTheme => TextTheme(
    displayLarge: bold36,
    displayMedium: semiBold34,
    headlineLarge: extraBold24,
    headlineMedium: bold20,
    titleLarge: semiBold20,
    titleMedium: semiBold18,
    titleSmall: semiBold16,
    bodyLarge: regular16,
    bodyMedium: regular14,
    bodySmall: regular12,
    labelLarge: medium16,
    labelMedium: semiBold12,
    labelSmall: medium10,
  );
}
