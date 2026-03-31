import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/ride_session.dart';
import '../../../core/models/telemetry_point.dart';
import '../../../core/storage/storage_service.dart';
import '../../ride/providers/ride_provider.dart';

/// Combined data loaded for a single ride's detail screen.
class RideDetail {
  const RideDetail({required this.session, required this.telemetry});
  final RideSession session;
  final List<TelemetryPoint> telemetry;
}

/// Loads session summary + full telemetry for a single ride by ID.
final rideDetailProvider =
    FutureProvider.autoDispose.family<RideDetail?, String>((ref, sessionId) async {
  final storage = ref.read(storageServiceProvider);
  final session = await storage.getSessionById(sessionId);
  if (session == null) return null;
  final telemetry = await storage.getTelemetryForSession(sessionId);
  return RideDetail(session: session, telemetry: telemetry);
});
