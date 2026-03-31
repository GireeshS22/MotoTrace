import 'dart:math' as math;

/// Immutable geographic coordinate.
class GeoPoint {
  const GeoPoint({
    required this.latitude,
    required this.longitude,
    this.altitude = 0.0,
  });

  final double latitude;
  final double longitude;
  final double altitude;

  /// Haversine distance in meters between two points.
  double distanceTo(GeoPoint other) {
    const double earthRadius = 6371000; // meters
    final double lat1 = latitude * math.pi / 180;
    final double lat2 = other.latitude * math.pi / 180;
    final double dLat = (other.latitude - latitude) * math.pi / 180;
    final double dLon = (other.longitude - longitude) * math.pi / 180;

    final double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) *
            math.cos(lat2) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);
    final double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadius * c;
  }

  /// Bearing in degrees (0 = north) from this point to [other].
  double bearingTo(GeoPoint other) {
    final double lat1 = latitude * math.pi / 180;
    final double lat2 = other.latitude * math.pi / 180;
    final double dLon = (other.longitude - longitude) * math.pi / 180;
    final double y = math.sin(dLon) * math.cos(lat2);
    final double x = math.cos(lat1) * math.sin(lat2) -
        math.sin(lat1) * math.cos(lat2) * math.cos(dLon);
    return (math.atan2(y, x) * 180 / math.pi + 360) % 360;
  }

  @override
  String toString() =>
      'GeoPoint(${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}, alt: ${altitude.toStringAsFixed(1)}m)';

  @override
  bool operator ==(Object other) =>
      other is GeoPoint &&
      other.latitude == latitude &&
      other.longitude == longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);
}
