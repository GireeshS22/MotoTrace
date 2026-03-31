import 'package:flutter/material.dart';

/// All colors used in DriveData.
/// Color has meaning — never use these for decoration only.
///   green  = faster / better
///   red    = slower / worse / alert
///   purple = all-time personal best
///   yellow = caution / warning
///   amber  = night mode (preserves night vision)
abstract final class AppColors {
  // --- Background ---
  static const Color background = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFF141414);
  static const Color surfaceElevated = Color(0xFF1E1E1E);

  // --- Primary data ---
  static const Color dataText = Color(0xFFFFFFFF);
  static const Color dataTextDim = Color(0xFFAAAAAA);
  static const Color labelText = Color(0xFF666666);

  // --- Semantic colors ---
  static const Color faster = Color(0xFF00E676);      // green — split faster
  static const Color slower = Color(0xFFFF1744);      // red   — split slower
  static const Color personalBest = Color(0xFFD500F9); // purple — PB
  static const Color caution = Color(0xFFFFD600);     // yellow — warning

  // --- Gauge bands ---
  static const Color gaugeNormal = Color(0xFF00BCD4);   // cyan
  static const Color gaugeWarn = Color(0xFFFFD600);     // yellow
  static const Color gaugeDanger = Color(0xFFFF1744);   // red

  // --- Night mode (red/amber only) ---
  static const Color nightPrimary = Color(0xFFFF3D00);
  static const Color nightSecondary = Color(0xFFFF6D00);

  // --- Map overlay ---
  static const Color mapSpeedFast = Color(0xFF00E676);
  static const Color mapSpeedMedium = Color(0xFFFFD600);
  static const Color mapSpeedSlow = Color(0xFFFF1744);
  static const Color mapLeanDeep = Color(0xFFFF1744);
  static const Color mapLeanLight = Color(0xFF1565C0);

  // --- UI chrome ---
  static const Color divider = Color(0xFF2A2A2A);
  static const Color iconInactive = Color(0xFF444444);
  static const Color iconActive = Color(0xFFFFFFFF);

  // --- Status ---
  static const Color recording = Color(0xFFFF1744);
  static const Color stopped = Color(0xFF444444);
  static const Color gpsGood = Color(0xFF00E676);
  static const Color gpsWeak = Color(0xFFFFD600);
  static const Color gpsNone = Color(0xFFFF1744);
}
