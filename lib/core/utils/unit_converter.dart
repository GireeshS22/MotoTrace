import 'dart:math' as math;

/// Unit conversions. All internal calculations use SI units (m/s, meters).
/// Convert at the UI boundary only.
abstract final class UnitConverter {
  // --- Speed ---
  static double kmhToMs(double kmh) => kmh / 3.6;
  static double msToKmh(double ms) => ms * 3.6;
  static double kmhToMph(double kmh) => kmh * 0.621371;
  static double mphToKmh(double mph) => mph / 0.621371;

  // --- Distance ---
  static double metersToKm(double m) => m / 1000.0;
  static double metersToMiles(double m) => m * 0.000621371;
  static double kmToMeters(double km) => km * 1000.0;

  // --- Altitude ---
  static double metersToFeet(double m) => m * 3.28084;
  static double feetToMeters(double ft) => ft / 3.28084;

  // --- Pressure ---
  static double hPaToInHg(double hPa) => hPa * 0.02953;

  /// Estimate altitude from barometric pressure using the barometric formula.
  /// Accurate to ~1m for typical riding altitudes (0–3000m).
  static double altitudeFromPressure(
    double hPa, {
    double seaLevelHPa = 1013.25,
  }) {
    return 44330.0 * (1.0 - math.pow(hPa / seaLevelHPa, 0.1903));
  }

  // --- Temperature ---
  static double celsiusToFahrenheit(double c) => c * 9 / 5 + 32;
}
