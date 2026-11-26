import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Inter is the Latin design face; Noto Sans Devanagari covers Nepali glyphs.
abstract final class AppTypography {
  static const _latin = 'Inter';
  static const _nepali = 'Noto Sans Devanagari';

  static const heading = TextStyle(
    fontFamily: _latin,
    fontFamilyFallback: [_nepali],
    fontSize: 34,
    fontWeight: FontWeight.w700,
    height: 1.35,
    color: AppColors.brand,
  );

  static const body = TextStyle(
    fontFamily: _latin,
    fontFamilyFallback: [_nepali],
    fontSize: 24,
    fontWeight: FontWeight.w400,
    height: 1.35,
    color: AppColors.textPrimary,
  );

  static const button = TextStyle(
    fontFamily: _latin,
    fontFamilyFallback: [_nepali],
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.35,
    color: AppColors.textPrimary,
  );

  static const fieldLabel = TextStyle(
    fontFamily: _latin,
    fontFamilyFallback: [_nepali],
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.brand,
  );

  static const fieldValue = TextStyle(
    fontFamily: _latin,
    fontFamilyFallback: [_nepali],
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const textTheme = TextTheme(
    displaySmall: heading,
    headlineMedium: heading,
    titleLarge: heading,
    bodyLarge: body,
    bodyMedium: fieldValue,
    labelLarge: button,
    labelMedium: fieldLabel,
  );
}
