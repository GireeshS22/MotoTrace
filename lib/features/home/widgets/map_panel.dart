import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart' hide Path;
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../ride/providers/sensor_provider.dart';

/// Map panel using flutter_map with OpenStreetMap tiles.
/// Shows live position + breadcrumb trail.
class MapPanel extends ConsumerStatefulWidget {
  const MapPanel({super.key});

  @override
  ConsumerState<MapPanel> createState() => _MapPanelState();
}

class _MapPanelState extends ConsumerState<MapPanel> {
  final MapController _mapController = MapController();
  final List<LatLng> _trail = [];
  static const int _maxTrailPoints = 500;
  bool _followUser = true;

  @override
  Widget build(BuildContext context) {
    final fusedAsync = ref.watch(fusedReadingProvider);

    return fusedAsync.when(
      data: (fused) {
        if (fused.isGpsValid) {
          final pos = LatLng(fused.latitude, fused.longitude);

          // Append to trail
          if (_trail.isEmpty || _trail.last != pos) {
            _trail.add(pos);
            if (_trail.length > _maxTrailPoints) _trail.removeAt(0);
          }

          // Follow user
          if (_followUser) {
            _mapController.move(pos, _mapController.camera.zoom);
          }
        }

        final currentPos = fused.isGpsValid
            ? LatLng(fused.latitude, fused.longitude)
            : null;

        return Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: currentPos ?? const LatLng(0, 0),
                initialZoom: 16,
                onPositionChanged: (_, hasGesture) {
                  if (hasGesture) setState(() => _followUser = false);
                },
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.drivedata.app',
                  // Falls back gracefully when offline — tiles cached by OS
                ),
                if (_trail.length > 1)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: _trail,
                        strokeWidth: 3.0,
                        color: AppColors.gaugeNormal.withOpacity(0.8),
                      ),
                    ],
                  ),
                if (currentPos != null)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: currentPos,
                        width: 20,
                        height: 20,
                        child: _PositionDot(
                          heading: fused.headingDeg,
                        ),
                      ),
                    ],
                  ),
              ],
            ),

            // Re-center button (shows when user panned away)
            if (!_followUser)
              Positioned(
                bottom: 12,
                right: 12,
                child: _RecenterButton(
                  onTap: () {
                    setState(() => _followUser = true);
                    if (_trail.isNotEmpty) {
                      _mapController.move(
                        _trail.last,
                        _mapController.camera.zoom,
                      );
                    }
                  },
                ),
              ),

            // GPS status indicator
            Positioned(
              top: 8,
              left: 8,
              child: _GpsStatusBadge(isValid: fused.isGpsValid),
            ),
          ],
        );
      },
      loading: () => const _MapLoadingState(),
      error: (_, __) => const _MapErrorState(),
    );
  }
}

class _PositionDot extends StatelessWidget {
  const _PositionDot({required this.heading});
  final double heading;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: heading * 3.14159 / 180,
      child: CustomPaint(
        size: const Size(20, 20),
        painter: _ArrowPainter(),
      ),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.gaugeNormal
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width / 2, size.height * 0.7)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => false;
}

class _GpsStatusBadge extends StatelessWidget {
  const _GpsStatusBadge({required this.isValid});
  final bool isValid;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.8),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isValid ? AppColors.gpsGood : AppColors.gpsNone,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            isValid ? 'GPS' : 'NO GPS',
            style: AppTextStyles.labelS,
          ),
        ],
      ),
    );
  }
}

class _RecenterButton extends StatelessWidget {
  const _RecenterButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.divider),
        ),
        child: const Icon(Icons.my_location, color: AppColors.iconActive, size: 22),
      ),
    );
  }
}

class _MapLoadingState extends StatelessWidget {
  const _MapLoadingState();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.background,
      child: Center(
        child: CircularProgressIndicator(color: AppColors.gaugeNormal),
      ),
    );
  }
}

class _MapErrorState extends StatelessWidget {
  const _MapErrorState();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: Center(
        child: Text('GPS unavailable', style: AppTextStyles.labelL),
      ),
    );
  }
}
