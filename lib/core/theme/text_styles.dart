import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography system for DriveData.
///
/// Hierarchy:
///   display  — the primary data value on a screen (speed, lean angle)
///   heading  — section label, screen title
///   value    — secondary data value
///   label    — descriptor under a value ("km/h", "MAX LEAN")
///   caption  — timestamps, fine print
///
/// All fonts are high-contrast, monospaced-style where numbers are used.
abstract final class AppTextStyles {
  // Monospace font for numbers — digits never jump in width
  static TextStyle get _mono => GoogleFonts.jetBrainsMono(
        color: AppColors.dataText,
        fontFeatures: [const FontFeature.tabularFigures()],
      );

  static TextStyle get _label => GoogleFonts.rajdhani(
        color: AppColors.labelText,
        letterSpacing: 1.5,
      );

  // --- Display: primary data value, readable at a glance ---
  static TextStyle get displayXL => _mono.copyWith(
        fontSize: 96,
        fontWeight: FontWeight.w700,
        height: 1.0,
      );

  static TextStyle get displayL => _mono.copyWith(
        fontSize: 72,
        fontWeight: FontWeight.w700,
        height: 1.0,
      );

  static TextStyle get displayM => _mono.copyWith(
        fontSize: 48,
        fontWeight: FontWeight.w600,
        height: 1.0,
      );

  static TextStyle get displayS => _mono.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 1.1,
      );

  // --- Heading: screen/section titles ---
  static TextStyle get headingL => _label.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.dataText,
        letterSpacing: 2.0,
      );

  static TextStyle get headingM => _label.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.dataText,
        letterSpacing: 1.8,
      );

  // --- Value: secondary data numbers ---
  static TextStyle get valueL => _mono.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get valueM => _mono.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w500,
      );

  static TextStyle get valueS => _mono.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      );

  // --- Label: descriptor below a value ---
  static TextStyle get labelL => _label.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get labelM => _label.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get labelS => _label.copyWith(
        fontSize: 10,
        fontWeight: FontWeight.w500,
      );

  // --- Caption: timestamps, fine print ---
  static TextStyle get caption => _label.copyWith(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        color: AppColors.labelText,
        letterSpacing: 1.0,
      );

  // --- Delta: +/- split delta display ---
  static TextStyle get deltaPositive => _mono.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.faster,
      );

  static TextStyle get deltaNegative => _mono.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.slower,
      );
}
