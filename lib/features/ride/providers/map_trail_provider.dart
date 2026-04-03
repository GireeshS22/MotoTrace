import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

/// Keeps the GPS breadcrumb trail alive across MapPanel rebuilds.
///
/// Without this, switching layout modes (e.g. full-data → split) would
/// recreate MapPanel and lose the trail.
final mapTrailProvider =
    NotifierProvider<MapTrailNotifier, List<LatLng>>(MapTrailNotifier.new);

class MapTrailNotifier extends Notifier<List<LatLng>> {
  static const int maxPoints = 500;

  @override
  List<LatLng> build() => const [];

  void addPoint(LatLng point) {
    if (state.isNotEmpty && state.last == point) return;
    final updated = [...state, point];
    if (updated.length > maxPoints) {
      state = updated.sublist(updated.length - maxPoints);
    } else {
      state = updated;
    }
  }

  void reset() => state = const [];
}
