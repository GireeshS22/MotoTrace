/// Display formatters for DriveData.
/// All formatting logic lives here — no formatting in widgets.
abstract final class Formatters {
  // --- Speed ---

  /// Format speed for the main display (no decimals at high speed).
  static String speed(double kmh) {
    if (kmh < 10) return kmh.toStringAsFixed(1);
    return kmh.toStringAsFixed(0);
  }

  static String speedWithUnit(double kmh, {bool useMph = false}) {
    if (useMph) {
      return '${speed(kmh * 0.621371)} mph';
    }
    return '${speed(kmh)} km/h';
  }

  // --- Distance ---

  static String distanceKm(double meters) {
    final km = meters / 1000.0;
    if (km < 10) return km.toStringAsFixed(2);
    if (km < 100) return km.toStringAsFixed(1);
    return km.toStringAsFixed(0);
  }

  static String distanceM(double meters) {
    if (meters < 1000) return '${meters.toStringAsFixed(0)}m';
    return '${distanceKm(meters)}km';
  }

  // --- Time ---

  /// Format duration for split display: "1:23.4"
  static String splitTime(int milliseconds) {
    final ms = milliseconds;
    final minutes = ms ~/ 60000;
    final seconds = (ms % 60000) / 1000.0;
    if (minutes > 0) {
      return '$minutes:${seconds.toStringAsFixed(1).padLeft(4, '0')}';
    }
    return seconds.toStringAsFixed(1);
  }

  /// Format duration as HH:MM:SS for ride timer.
  static String rideTimer(int totalSeconds) {
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:'
          '${m.toString().padLeft(2, '0')}:'
          '${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:'
        '${s.toString().padLeft(2, '0')}';
  }

  // --- Angle ---

  static String angle(double degrees) => '${degrees.abs().toStringAsFixed(1)}°';

  static String leanAngle(double degrees) {
    final side = degrees >= 0 ? 'R' : 'L';
    return '${degrees.abs().toStringAsFixed(1)}° $side';
  }

  // --- G-Force ---

  static String gForce(double g) => '${g.toStringAsFixed(2)}g';

  // --- Split delta ---

  /// Format split delta with sign: "+2.3s" or "-1.8s"
  static String splitDelta(int deltaMs) {
    final sign = deltaMs > 0 ? '+' : '';
    final seconds = deltaMs / 1000.0;
    return '$sign${seconds.toStringAsFixed(1)}s';
  }

  // --- Altitude ---

  static String altitude(double meters) => '${meters.toStringAsFixed(0)}m';

  // --- Pressure ---

  static String pressure(double hPa) => '${hPa.toStringAsFixed(0)} hPa';

  // --- Grade ---

  static String grade(double percent) {
    final sign = percent >= 0 ? '+' : '';
    return '$sign${percent.toStringAsFixed(1)}%';
  }

  // --- Pace (min/km) ---

  static String pace(double secondsPerKm) {
    final minutes = secondsPerKm ~/ 60;
    final seconds = secondsPerKm % 60;
    return "$minutes'${seconds.toStringAsFixed(0).padLeft(2, '0')}\"";
  }
}
