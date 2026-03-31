import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/ride_session.dart';
import '../../../core/storage/storage_service.dart';
import '../../ride/providers/ride_provider.dart';

/// Stream of all completed ride sessions, newest first.
final rideHistoryProvider = StreamProvider.autoDispose<List<RideSession>>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return storage.watchAllSessions();
});

/// Delete a session and all its telemetry.
Future<void> deleteRide(WidgetRef ref, String sessionId) async {
  final storage = ref.read(storageServiceProvider);
  await storage.deleteSession(sessionId);
}
