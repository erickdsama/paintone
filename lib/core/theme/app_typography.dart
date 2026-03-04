import 'package:flutter/material.dart';
import 'package:paintone/core/theme/app_colors.dart';

/// PaintOne typography — SPEC.md §3.1
///
/// All text in the app is in Spanish.
/// Headings use Montserrat, body text uses Open Sans.
class AppTypography {
  AppTypography._();

  // ── Headings (Montserrat) ──

  /// Screen titles — 28px Bold
  static const TextStyle screenTitle = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textDark,
  );

  /// Card labels — 18px SemiBold
  static const TextStyle cardLabel = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  /// Button labels — 16px SemiBold
  static const TextStyle buttonLabel = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  // ── Body (Open Sans) ──

  /// Body text — 16px Regular
  static const TextStyle body = TextStyle(
    fontFamily: 'OpenSans',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textDark,
  );

  /// Caption text — 12px Regular
  static const TextStyle caption = TextStyle(
    fontFamily: 'OpenSans',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textLight,
  );
}
