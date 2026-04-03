import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart' hide Path;
import '../../../core/models/ride_session.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';

/// List item card for a completed ride session.
class RideCard extends StatelessWidget {
  const RideCard({super.key, required this.session, required this.onTap});

  final RideSession session;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('MMM d, yyyy').format(session.startedAt);
    final time = DateFormat('HH:mm').format(session.startedAt);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            // Mini route map
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(9),
              ),
              child: SizedBox(
                width: 100,
                height: 96,
                child: _MiniRouteMap(session: session),
              ),
            ),

            // Stats
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(date, style: AppTextStyles.labelM),
                        const Spacer(),
                        if (session.tag != null)
                          Container(
                            margin: const EdgeInsets.only(right: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.gaugeNormal.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              session.tag!,
                              style: AppTextStyles.labelS.copyWith(
                                  color: AppColors.gaugeNormal),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        Text(time, style: AppTextStyles.caption),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _Stat(
                          label: 'DIST',
                          value:
                              '${Formatters.distanceKm(session.distanceMeters)} km',
                        ),
                        const SizedBox(width: 20),
                        _Stat(
                          label: 'TIME',
                          value: Formatters.rideTimer(
                            session.movingTimeSeconds,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        _Stat(
                          label: 'MAX',
                          value:
                              '${Formatters.speed(session.maxSpeedKmh)} km/h',
                        ),
                        const SizedBox(width: 20),
                        _Stat(
                          label: 'AVG',
                          value:
                              '${Formatters.speed(session.avgSpeedKmh)} km/h',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(
                Icons.chevron_right,
                color: AppColors.iconInactive,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.caption),
        Text(value, style: AppTextStyles.valueS),
      ],
    );
  }
}

/// Renders a mini static map showing the ride route polyline.
/// Uses a dark background with no tiles to avoid expensive tile loading in a list.
class _MiniRouteMap extends StatelessWidget {
  const _MiniRouteMap({required this.session});
  final RideSession session;

  @override
  Widget build(BuildContext context) {
    final start = session.startPosition;
    final end = session.endPosition;

    if (start == null) {
      return const ColoredBox(
        color: AppColors.background,
        child: Center(
          child: Icon(Icons.map, color: AppColors.iconInactive, size: 28),
        ),
      );
    }

    final center = end != null
        ? LatLng(
            (start.latitude + end.latitude) / 2,
            (start.longitude + end.longitude) / 2,
          )
        : LatLng(start.latitude, start.longitude);

    return FlutterMap(
      options: MapOptions(
        initialCenter: center,
        initialZoom: 12,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.none,
        ),
      ),
      children: [
        // Dark background
        ColoredBox(color: AppColors.background, child: Container()),
        // Route endpoint markers
        MarkerLayer(
          markers: [
            if (start != null)
              Marker(
                point: LatLng(start.latitude, start.longitude),
                width: 10,
                height: 10,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.faster,
                  ),
                ),
              ),
            if (end != null)
              Marker(
                point: LatLng(end.latitude, end.longitude),
                width: 10,
                height: 10,
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.recording,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
