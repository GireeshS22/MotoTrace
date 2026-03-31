import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' hide Path;
import '../../../core/models/telemetry_point.dart';
import '../../../core/theme/app_colors.dart';

/// Speed bracket thresholds (km/h) and their colours.
const _speedBrackets = [
  (max: 40.0, color: AppColors.faster),        // 0–40 km/h  green
  (max: 80.0, color: AppColors.caution),       // 40–80 km/h yellow
  (max: 120.0, color: Color(0xFFFF6D00)),      // 80–120 km/h orange
  (max: double.infinity, color: AppColors.slower), // 120+ km/h red
];

Color _colorForSpeed(double kmh) {
  for (final bracket in _speedBrackets) {
    if (kmh <= bracket.max) return bracket.color;
  }
  return AppColors.slower;
}

/// Full-height map showing the ride route with polyline segments
/// colour-coded by speed bracket.
class SpeedMap extends StatelessWidget {
  const SpeedMap({super.key, required this.telemetry});

  final List<TelemetryPoint> telemetry;

  @override
  Widget build(BuildContext context) {
    if (telemetry.isEmpty) {
      return const ColoredBox(
        color: AppColors.background,
        child: Center(
          child: Text(
            'No GPS data for this ride',
            style: TextStyle(color: AppColors.dataTextDim),
          ),
        ),
      );
    }

    final segments = _buildColoredSegments(telemetry);
    final bounds = _computeBounds(telemetry);
    final center = LatLng(
      (bounds.south + bounds.north) / 2,
      (bounds.west + bounds.east) / 2,
    );

    return FlutterMap(
      options: MapOptions(
        initialCenter: center,
        initialZoom: 14,
        initialCameraFit: CameraFit.bounds(
          bounds: bounds,
          padding: const EdgeInsets.all(32),
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.drivedata.app',
        ),
        PolylineLayer(polylines: segments),

        // Start / end markers
        MarkerLayer(
          markers: [
            _marker(telemetry.first.position.latitude,
                telemetry.first.position.longitude, AppColors.faster),
            _marker(telemetry.last.position.latitude,
                telemetry.last.position.longitude, AppColors.recording),
          ],
        ),
      ],
    );
  }

  static Marker _marker(double lat, double lng, Color color) {
    return Marker(
      point: LatLng(lat, lng),
      width: 14,
      height: 14,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(color: Colors.white, width: 2),
        ),
      ),
    );
  }

  static List<Polyline> _buildColoredSegments(List<TelemetryPoint> points) {
    if (points.length < 2) return [];

    final polylines = <Polyline>[];
    var segmentPoints = <LatLng>[
      LatLng(points.first.position.latitude, points.first.position.longitude),
    ];
    var segmentColor = _colorForSpeed(points.first.speedKmh);

    for (int i = 1; i < points.length; i++) {
      final pt = points[i];
      final ptLatLng = LatLng(pt.position.latitude, pt.position.longitude);
      final ptColor = _colorForSpeed(pt.speedKmh);

      if (ptColor == segmentColor) {
        segmentPoints.add(ptLatLng);
      } else {
        // Close out current segment and start a new one
        segmentPoints.add(ptLatLng); // share the junction point
        polylines.add(Polyline(
          points: segmentPoints,
          strokeWidth: 4.0,
          color: segmentColor.withOpacity(0.85),
        ));
        segmentPoints = [ptLatLng];
        segmentColor = ptColor;
      }
    }

    // Flush final segment
    if (segmentPoints.length > 1) {
      polylines.add(Polyline(
        points: segmentPoints,
        strokeWidth: 4.0,
        color: segmentColor.withOpacity(0.85),
      ));
    }

    return polylines;
  }

  static LatLngBounds _computeBounds(List<TelemetryPoint> points) {
    double minLat = points.first.position.latitude;
    double maxLat = minLat;
    double minLng = points.first.position.longitude;
    double maxLng = minLng;

    for (final p in points) {
      if (p.position.latitude < minLat) minLat = p.position.latitude;
      if (p.position.latitude > maxLat) maxLat = p.position.latitude;
      if (p.position.longitude < minLng) minLng = p.position.longitude;
      if (p.position.longitude > maxLng) maxLng = p.position.longitude;
    }

    return LatLngBounds(
      LatLng(minLat, minLng),
      LatLng(maxLat, maxLng),
    );
  }
}

/// Speed-bracket legend row for the ride detail screen.
class SpeedLegend extends StatelessWidget {
  const SpeedLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _LegendItem(color: AppColors.faster, label: '<40'),
        SizedBox(width: 12),
        _LegendItem(color: AppColors.caution, label: '40-80'),
        SizedBox(width: 12),
        _LegendItem(color: Color(0xFFFF6D00), label: '80-120'),
        SizedBox(width: 12),
        _LegendItem(color: AppColors.slower, label: '120+'),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 4,
          color: color,
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppColors.dataTextDim,
          ),
        ),
      ],
    );
  }
}
