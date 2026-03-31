import 'dart:math' as math;

/// Pure math helpers used across sensor fusion and feature calculations.
abstract final class MathUtils {
  // --- Angle helpers ---

  static double degToRad(double degrees) => degrees * math.pi / 180.0;
  static double radToDeg(double radians) => radians * 180.0 / math.pi;

  /// Clamp angle to [-180, 180].
  static double normalizeAngle(double degrees) {
    double result = degrees % 360;
    if (result > 180) result -= 360;
    if (result < -180) result += 360;
    return result;
  }

  // --- GPS-based lean angle ---
  /// Estimate lean angle from speed and turn radius.
  /// v in m/s, r in meters.
  static double leanAngleFromSpeedRadius(double vMs, double radiusM) {
    if (radiusM.isInfinite || radiusM == 0) return 0.0;
    return radToDeg(math.atan((vMs * vMs) / (radiusM * 9.81)));
  }

  /// Turn radius from GPS heading change rate.
  /// speedMs: speed in m/s, headingRateDegS: heading change deg/s.
  static double turnRadius(double speedMs, double headingRateDegS) {
    if (headingRateDegS.abs() < 0.5) return double.infinity;
    final rateRad = degToRad(headingRateDegS.abs());
    return speedMs / rateRad;
  }

  // --- Filtering ---

  /// Shortest angular delta from [from] to [to], in degrees. Result: [-180, 180].
  static double headingDelta(double from, double to) {
    double delta = (to - from) % 360;
    if (delta > 180) delta -= 360;
    if (delta < -180) delta += 360;
    return delta;
  }

  /// Single-pole low-pass filter (exponential moving average).
  /// alpha close to 1 = fast response; alpha close to 0 = heavy smoothing.
  static double lowPass({
    required double current,
    required double previous,
    required double alpha,
  }) {
    return alpha * current + (1.0 - alpha) * previous;
  }

  /// Compute alpha for a low-pass filter given a sample rate and cutoff frequency.
  /// sampleRateHz: sensor sample rate.
  /// cutoffHz: desired cutoff frequency.
  static double lpfAlpha(double sampleRateHz, double cutoffHz) {
    final dt = 1.0 / sampleRateHz;
    final rc = 1.0 / (2.0 * math.pi * cutoffHz);
    return dt / (dt + rc);
  }

  // --- RMS ---

  static double rms(List<double> values) {
    if (values.isEmpty) return 0.0;
    final sumSq = values.fold(0.0, (sum, v) => sum + v * v);
    return math.sqrt(sumSq / values.length);
  }

  // --- Clamp ---

  static double clamp(double value, double min, double max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  // --- Interpolation ---

  static double lerp(double a, double b, double t) => a + (b - a) * t;

  // --- Statistics ---

  static double mean(List<double> values) {
    if (values.isEmpty) return 0.0;
    return values.reduce((a, b) => a + b) / values.length;
  }

  static double stdDev(List<double> values) {
    if (values.length < 2) return 0.0;
    final m = mean(values);
    final variance = values.fold(0.0, (sum, v) => sum + (v - m) * (v - m)) /
        (values.length - 1);
    return math.sqrt(variance);
  }
}
