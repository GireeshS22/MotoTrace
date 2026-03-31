# DriveData - Updates to MVP

> Implementation plan for transforming the current in-ride dashboard into a complete ride companion app.
> Each section is a self-contained feature with clear scope, files to create/modify, and acceptance criteria.

---

## Current State (as of 2026-03-29)

The app has a fully functional **in-ride dashboard** (speedometer, lean angle, G-force, splits, map) but drops the user directly into it. There is no onboarding, no ride history, no background recording, and no way to review past rides. The ride lifecycle (start/pause/stop) exists but lives entirely inside the dashboard view.

### Architecture Quick Reference

| Layer | Tech |
|-------|------|
| State | flutter_riverpod + riverpod_generator |
| DB | Drift (SQLite) — tables: `RideSessions`, `TelemetryPoints` |
| Maps | flutter_map (OpenStreetMap) |
| Sensors | geolocator (GPS) + sensors_plus (IMU) |
| Routing | go_router |

---

## Feature 1: Onboarding & Safety Disclaimer

### What
Two full-screen pages shown on first app launch. The user must tap through both before reaching the home screen. Once completed, never shown again.

### Screen 1 — Welcome
- App logo / name at top
- Greeting: "Welcome to DriveData"
- Brief tagline: "Your motorcycle ride companion"
- What the app does in 2-3 bullet points (tracks speed, lean, G-force, splits, maps your rides)
- **[Next]** button at bottom

### Screen 2 — Safety Disclaimer
- Warning icon at top (shield or helmet icon)
- Title: "Ride Safe"
- Body text (large, readable):
  - "Always wear a helmet and adequate safety gear before every ride."
  - "Do not interact with your phone while riding. Mount your device securely."
  - "This app is for informational purposes only. Ride within your limits and obey all traffic laws."
  - "By proceeding, you acknowledge these safety guidelines."
- **[I Understand, Let's Ride]** button at bottom (prominent, full-width)

### Technical Approach

**New package:** `shared_preferences` (to persist first-launch flag)

**New files:**
| File | Purpose |
|------|---------|
| `lib/features/onboarding/screens/onboarding_screen.dart` | PageView with 2 pages, dot indicators, Next / Proceed buttons |
| `lib/features/onboarding/widgets/welcome_page.dart` | Welcome content layout |
| `lib/features/onboarding/widgets/disclaimer_page.dart` | Safety disclaimer content layout |
| `lib/features/onboarding/providers/onboarding_provider.dart` | Riverpod provider wrapping SharedPreferences to check/set `hasCompletedOnboarding` |

**Modified files:**
| File | Change |
|------|--------|
| `lib/app.dart` | Add `/onboarding` route. Set `redirect` logic in GoRouter: if `!hasCompletedOnboarding` → redirect all routes to `/onboarding`. After completion, redirect to `/home`. |
| `pubspec.yaml` | Add `shared_preferences` dependency |

**Key behaviors:**
- `SharedPreferences` key: `onboarding_completed` (bool, default false)
- On "I Understand" tap: set key to `true`, then `context.go('/home')`
- PageView with `PageController`, smooth animated transitions
- Dot indicator below PageView showing current page (1 of 2)
- Back button disabled on page 1; on page 2 allow swipe back to page 1
- No skip button — both pages must be seen

### Acceptance Criteria
- [ ] First launch shows onboarding, cannot bypass
- [ ] Second launch goes straight to home screen
- [ ] "Next" advances to page 2, "I Understand" goes to home
- [ ] Swipe gestures work between pages
- [ ] Dark theme consistent with rest of app

---

## Feature 2: Home Screen (Pre-Ride Hub)

### What
Replace the current home screen with a **pre-ride hub** that shows device readiness and provides navigation to start a ride or view history. The current split-layout dashboard becomes the **active ride screen** (shown only during a ride).

### Layout (top to bottom)

```
+----------------------------------+
|         DRIVEDATA logo           |
|         (small, top center)      |
+----------------------------------+
|                                  |
|     SENSOR STATUS CARDS          |
|     +-----------+-----------+    |
|     | GPS       | Accel     |    |
|     | [dot] ... | [check]   |    |
|     +-----------+-----------+    |
|     | Gyroscope | Magneto   |    |
|     | [check]   | [check]   |    |
|     +-----------+-----------+    |
|                                  |
+----------------------------------+
|                                  |
|      [ START RIDE ]              |
|      (large, prominent,          |
|       green button)              |
|                                  |
|      [ PREVIOUS RIDES ]          |
|      (outlined / secondary       |
|       button below)              |
|                                  |
+----------------------------------+
|           Settings gear          |
+----------------------------------+
```

### Sensor Status Cards
Each card shows:
- **Sensor name** (GPS, Accelerometer, Gyroscope, Magnetometer)
- **Status icon:**
  - Checkmark (green) = available and working
  - X (red) = not available on this device
  - For **GPS specifically:**
    - Orange blinking dot = acquiring signal / connecting
    - Green solid dot = fix acquired (accuracy < 20m)
    - Red dot = permission denied or location services off
- **Optional subtitle** for GPS: "Searching..." / "Locked (±8m)" / "Disabled"

### Technical Approach

**New files:**
| File | Purpose |
|------|---------|
| `lib/features/home/screens/home_hub_screen.dart` | New home hub layout with sensor cards and action buttons |
| `lib/features/home/widgets/sensor_status_card.dart` | Reusable card widget showing sensor name + status indicator |
| `lib/features/home/widgets/gps_status_indicator.dart` | Animated blinking dot for GPS states (orange pulse / green solid / red) |
| `lib/features/home/providers/sensor_availability_provider.dart` | Provider that checks which sensors are available via `sensors_plus` and GPS permission status |
| `lib/features/ride/screens/active_ride_screen.dart` | Moved: current HomeScreen content (split layout, map, data panel, ride controls) becomes the active ride screen |
| `lib/features/history/screens/ride_history_screen.dart` | Stub screen (implemented in Feature 4) |

**Modified files:**
| File | Change |
|------|--------|
| `lib/app.dart` | Routes: `/home` → HomeHubScreen, `/ride` → ActiveRideScreen, `/history` → RideHistoryScreen. Default route changes from `/` to `/home`. |
| `lib/features/home/screens/home_screen.dart` | Rename/refactor to `active_ride_screen.dart` or keep and re-route. The split layout + ride controls move under `/ride`. |
| `lib/features/ride/providers/ride_provider.dart` | On `startRide()`: after starting, navigate to `/ride`. On `stopRide()`: navigate back to `/home` (or to a summary). |

**GPS blinking animation:**
- Use `AnimationController` with repeating animation (0.8s period)
- Orange dot: opacity oscillates 0.3 → 1.0 → 0.3
- Green dot: static, no animation
- Listen to `geolocator` position stream; first valid fix with accuracy < 20m → switch from orange to green

**Sensor availability check:**
- `sensors_plus` package already included — use `accelerometerEventStream()`, `gyroscopeEventStream()`, `magnetometerEventStream()` with a brief listen to confirm availability
- Wrap in a `FutureProvider` that returns a `SensorAvailability` record `{bool accelerometer, bool gyroscope, bool magnetometer, GpsStatus gps}`

### Acceptance Criteria
- [ ] Home screen shows 4 sensor status cards with correct availability
- [ ] GPS indicator blinks orange while searching, turns solid green on fix
- [ ] "Start Ride" button navigates to the active ride screen (current dashboard)
- [ ] "Previous Rides" button navigates to ride history screen
- [ ] Settings gear icon still accessible
- [ ] Current dashboard/split-layout only appears during an active ride

---

## Feature 3: Ride Lifecycle (Pause, Stop, Save)

### What
Refine the ride lifecycle so that pausing and stopping a ride have clear UX flows, and stopping a ride saves it properly and returns the user to the home hub (with an optional ride summary).

### Ride Flow

```
Home Hub → [Start Ride] → Active Ride Screen (recording)
                              ↓
                         [Pause] → Paused overlay (Resume / Stop)
                              ↓
                         [Stop] → Confirmation dialog
                              ↓
                         Ride saved → Ride Summary Sheet → Home Hub
```

### Pause State
- When paused, show a **semi-transparent overlay** on the active ride screen
- Overlay content:
  - "RIDE PAUSED" text (large)
  - Elapsed time (still visible)
  - Distance so far
  - **[Resume]** button (green)
  - **[End Ride]** button (red/outlined)
- Sensors and GPS stop updating (already implemented in ride_provider)
- Timer pauses (already implemented)

### Stop Ride & Summary
- Tapping "End Ride" (from pause overlay) or long-pressing the control button shows a **confirmation dialog**: "End this ride? Your data will be saved."
- On confirm:
  1. `rideProvider.stopRide()` finalizes and saves to DB (already implemented)
  2. Show a **bottom sheet summary** with key stats:
     - Duration (moving time / total time)
     - Distance
     - Max speed / Avg speed
     - Max lean angle
     - Max G-force
  3. **[View Details]** button → navigates to ride detail screen (Feature 4)
  4. **[Done]** button → navigates to home hub
- If user presses Android back button during an active ride → show "End ride first" snackbar (prevent accidental exit)

### Technical Approach

**New files:**
| File | Purpose |
|------|---------|
| `lib/features/ride/widgets/pause_overlay.dart` | Semi-transparent overlay shown when ride is paused |
| `lib/features/ride/widgets/ride_summary_sheet.dart` | Bottom sheet showing post-ride stats |

**Modified files:**
| File | Change |
|------|--------|
| `lib/features/ride/screens/active_ride_screen.dart` | Add `Stack` layer for pause overlay. Show overlay when `rideState.status == paused`. Add `WillPopScope` / `PopScope` to intercept back button during active ride. |
| `lib/features/home/widgets/ride_control_bar.dart` | Ensure pause button transitions to overlay. Keep long-press stop behavior. |
| `lib/features/ride/providers/ride_provider.dart` | `stopRide()` should return the finalized `RideSession` object so the summary sheet can display it. |
| `lib/app.dart` | After ride stop, route to `/home`. Add route guard: if ride is active and user navigates away, warn or block. |

### Acceptance Criteria
- [ ] Pausing shows overlay with Resume and End Ride options
- [ ] Sensors and timer stop during pause
- [ ] Stopping shows confirmation dialog
- [ ] After stop, bottom sheet summary appears with ride stats
- [ ] Ride is persisted in database after stop
- [ ] Back button during active ride shows warning, does not exit
- [ ] "View Details" navigates to ride detail (Feature 4)
- [ ] "Done" returns to home hub

---

## Feature 4: Ride History & Map Playback

### What
A screen listing all past rides, and a detail screen that replays the ride on a map with speed/telemetry data overlaid.

### Ride History List Screen (`/history`)

```
+----------------------------------+
|  ← Previous Rides               |
+----------------------------------+
|                                  |
|  [ Ride Card ]                   |
|  Mar 29, 2026 • 45 min          |
|  32.4 km • Max 124 km/h         |
|  Mini map preview (static)       |
|                                  |
|  [ Ride Card ]                   |
|  Mar 27, 2026 • 1h 12min        |
|  67.8 km • Max 148 km/h         |
|  Mini map preview (static)       |
|                                  |
|  ...                             |
+----------------------------------+
```

- List sorted by date (newest first) — already supported by `watchAllSessions` in ride_dao
- Each card shows: date, duration, distance, max speed
- Mini map thumbnail: static polyline of the route on a small map widget (or a placeholder if no GPS data)
- Tap → navigates to ride detail screen
- Swipe to delete (with confirmation)
- Empty state: "No rides yet. Start your first ride!" with illustration

### Ride Detail Screen (`/history/:id`)

```
+----------------------------------+
|  ← Ride Detail       [Export]    |
+----------------------------------+
|                                  |
|  Full-width map                  |
|  (route polyline, color-coded    |
|   by speed: green→yellow→red)    |
|                                  |
+----------------------------------+
|  Stats Grid                      |
|  Distance    | Duration          |
|  Max Speed   | Avg Speed         |
|  Max Lean L  | Max Lean R        |
|  Max G       | Elevation Gain    |
+----------------------------------+
|                                  |
|  Speed Chart (line graph)        |
|  X = time/distance               |
|  Y = speed km/h                  |
|                                  |
+----------------------------------+
|  Split Times                     |
|  KM 1: 0:42  KM 2: 0:38  ...    |
+----------------------------------+
```

### Speed-Colored Route on Map
- Load all `TelemetryPoints` for the ride
- Convert to a list of `LatLng` + speed pairs
- Draw polyline segments color-coded by speed:
  - 0–40 km/h → green
  - 40–80 km/h → yellow
  - 80–120 km/h → orange
  - 120+ km/h → red
- Use `flutter_map` `PolylineLayer` with multiple colored segments
- Show start (green circle) and end (checkered flag / red circle) markers

### Speed Chart
- Simple line chart: speed over time (or distance)
- Use `fl_chart` package (lightweight, no native dependencies)
- X-axis: elapsed time (mm:ss) or distance (km)
- Y-axis: speed (km/h)
- Touch to scrub: show tooltip with exact speed + highlight corresponding point on the map

### Technical Approach

**New package:** `fl_chart` (for speed line chart)

**New files:**
| File | Purpose |
|------|---------|
| `lib/features/history/screens/ride_history_screen.dart` | ListView of ride cards, pull from `watchAllSessions` |
| `lib/features/history/screens/ride_detail_screen.dart` | Map + stats + chart for a single ride |
| `lib/features/history/widgets/ride_card.dart` | Card widget for list: date, stats, mini map |
| `lib/features/history/widgets/speed_map.dart` | flutter_map with speed-colored polyline |
| `lib/features/history/widgets/speed_chart.dart` | fl_chart line chart of speed over time |
| `lib/features/history/widgets/stats_grid.dart` | Grid of key ride statistics |
| `lib/features/history/widgets/mini_route_map.dart` | Small static map showing route polyline (for list cards) |
| `lib/features/history/providers/ride_history_provider.dart` | Provider that watches all sessions stream |
| `lib/features/history/providers/ride_detail_provider.dart` | Provider that loads a single session + its telemetry points |

**Modified files:**
| File | Change |
|------|--------|
| `lib/app.dart` | Add routes: `/history` → RideHistoryScreen, `/history/:id` → RideDetailScreen |
| `lib/core/storage/telemetry_dao.dart` | Add `getTelemetryForSession(String sessionId)` query that returns all telemetry points for a ride, ordered by timestamp |
| `lib/core/storage/ride_dao.dart` | Add `deleteSession(String id)` if not already present (for swipe-to-delete) |
| `pubspec.yaml` | Add `fl_chart` dependency |

**Map data for speed overlay:**
- Query: `SELECT * FROM telemetry_points WHERE session_id = ? ORDER BY timestamp ASC`
- Group consecutive points into segments by speed bracket
- Each segment becomes a `Polyline` with the bracket's color
- Fit map bounds to the route using `LatLngBounds`

### Acceptance Criteria
- [ ] History screen lists all past rides, newest first
- [ ] Each ride card shows date, duration, distance, max speed, and mini map
- [ ] Tapping a card opens the detail screen
- [ ] Detail screen shows full route on map, color-coded by speed
- [ ] Stats grid shows all key metrics
- [ ] Speed chart renders with correct data
- [ ] Swipe-to-delete works with confirmation
- [ ] Empty state shown when no rides exist
- [ ] Back navigation returns to home hub from history, and to history from detail

---

## Feature 5: Background Recording, Lock Screen & Notifications

### What
When a ride is active, the app must continue capturing GPS and sensor data even when:
- The phone screen is locked
- The app is in the background (user switches to another app)
- The phone is in a pocket / mounted with screen off

Additionally, show a persistent notification during an active ride, and useful info on the lock screen.

### Persistent Notification (during active ride)

```
+----------------------------------+
| DriveData - Recording            |
| 🏍 23.4 km • 00:32:15 • 67 km/h |
| [Pause]              [Stop]      |
+----------------------------------+
```

- Shown as an **ongoing/foreground notification** (non-dismissible while ride is active)
- Updates every 2-3 seconds with: distance, elapsed time, current speed
- Action buttons: **Pause** and **Stop** (trigger same logic as in-app buttons)
- On tap: opens app to the active ride screen
- This notification also appears on the **lock screen** (Android default for foreground service notifications)
- When ride is paused: notification text changes to "Ride Paused" with a **Resume** button

### Background GPS & Sensor Capture
- Use `flutter_background_service` package to run a Dart isolate that keeps GPS alive
- Android: registers as a **foreground service** (required for background GPS on Android 8+)
- The foreground service is what keeps the app alive and shows the persistent notification
- GPS stream continues in background via the service
- IMU sensors: `sensors_plus` may not work in background isolates — **acceptable trade-off**: only GPS data is captured in background; lean angle and G-force require the app to be in foreground. Document this limitation.

### Wake Lock
- Already implemented: `WakelockPlus` keeps screen on during ride
- **Change:** Make wake lock optional via a setting ("Keep screen on during ride" toggle)
- Default: ON (screen stays on)
- If OFF: screen can lock, but ride continues via background service

### Technical Approach

**New packages:**
- `flutter_background_service` — Dart isolate-based background execution with foreground service
- `flutter_local_notifications` — for building and updating the persistent notification

**New files:**
| File | Purpose |
|------|---------|
| `lib/core/services/background_ride_service.dart` | Initializes `flutter_background_service`, configures foreground service notification, handles start/stop/pause commands, runs GPS capture in background isolate |
| `lib/core/services/ride_notification_service.dart` | Builds and updates the persistent notification with ride stats, handles action button callbacks (pause/stop/resume) |

**Modified files:**
| File | Change |
|------|--------|
| `lib/features/ride/providers/ride_provider.dart` | On `startRide()`: also start background service + show notification. On `stopRide()`: stop background service + dismiss notification. On `pauseRide()` / `resumeRide()`: update notification text and actions. |
| `lib/features/settings/screens/settings_screen.dart` | Add "Keep screen on" toggle (default: on). Wire to a Riverpod provider that controls `WakelockPlus`. |
| `android/app/src/main/AndroidManifest.xml` | Add `FOREGROUND_SERVICE` permission, `FOREGROUND_SERVICE_LOCATION` permission (Android 14+), `ACCESS_BACKGROUND_LOCATION` permission, and foreground service declaration. |
| `pubspec.yaml` | Add `flutter_background_service`, `flutter_local_notifications` |

**Android Manifest additions:**
```xml
<uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
<uses-permission android:name="android.permission.FOREGROUND_SERVICE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />

<service
    android:name="id.flutter.flutter_background_service.BackgroundService"
    android:foregroundServiceType="location" />
```

**Background service flow:**
1. `startRide()` → `FlutterBackgroundService.startService()`
2. Background isolate initializes GPS stream via `geolocator`
3. Every position update → write to Drift DB (background isolate gets its own DB connection)
4. Every 2-3 seconds → update notification via `flutter_local_notifications`
5. `stopRide()` → `FlutterBackgroundService.invoke('stop')` → isolate cleans up and exits
6. Notification dismissed automatically when service stops

**Lock screen behavior:**
- On Android, foreground service notifications appear on the lock screen by default (notification channel importance: HIGH)
- The notification shows ride stats (distance, time, speed) — this IS the lock screen display
- No separate lock screen widget needed; the notification serves this purpose
- Tapping the notification unlocks and opens the app

**iOS considerations:**
- iOS does not support foreground services the same way
- Use `geolocator` with `allowBackgroundLocationUpdates: true` in `Info.plist`
- Add `location` to `UIBackgroundModes` in `Info.plist`
- Notification shown via `flutter_local_notifications` but without action buttons (iOS limitation for ongoing notifications)
- Acceptable MVP trade-off: iOS background recording works but with less control than Android

### Acceptance Criteria
- [ ] Starting a ride shows a persistent notification with distance, time, speed
- [ ] Notification updates every 2-3 seconds during active ride
- [ ] Notification Pause/Stop buttons work correctly
- [ ] Tapping notification opens the active ride screen
- [ ] Locking the phone screen does not stop GPS recording
- [ ] Switching to another app does not stop GPS recording
- [ ] Ride data is complete (no gaps) after a background recording session
- [ ] Stopping the ride dismisses the notification
- [ ] Pausing updates the notification to show "Paused" with Resume button
- [ ] "Keep screen on" setting works as toggle
- [ ] Lock screen shows ride info via the notification

---

## Implementation Order

Features should be implemented in this order due to dependencies:

```
Feature 1 (Onboarding)          ← No dependencies, standalone
    ↓
Feature 2 (Home Hub)            ← Restructures navigation, must come before 3
    ↓
Feature 3 (Ride Lifecycle)      ← Depends on new screen structure from 2
    ↓
Feature 4 (Ride History)        ← Depends on ride saving from 3
    ↓
Feature 5 (Background Service)  ← Depends on ride lifecycle from 3, most complex
```

### New Dependencies Summary

| Package | Version | Purpose |
|---------|---------|---------|
| `shared_preferences` | ^2.2.0 | Onboarding completion flag |
| `fl_chart` | ^0.70.0 | Speed chart in ride detail |
| `flutter_background_service` | ^5.0.0 | Background GPS capture + foreground service |
| `flutter_local_notifications` | ^18.0.0 | Persistent ride notification |

### Files Overview

**New files (19):**
- `lib/features/onboarding/screens/onboarding_screen.dart`
- `lib/features/onboarding/widgets/welcome_page.dart`
- `lib/features/onboarding/widgets/disclaimer_page.dart`
- `lib/features/onboarding/providers/onboarding_provider.dart`
- `lib/features/home/screens/home_hub_screen.dart`
- `lib/features/home/widgets/sensor_status_card.dart`
- `lib/features/home/widgets/gps_status_indicator.dart`
- `lib/features/home/providers/sensor_availability_provider.dart`
- `lib/features/ride/screens/active_ride_screen.dart`
- `lib/features/ride/widgets/pause_overlay.dart`
- `lib/features/ride/widgets/ride_summary_sheet.dart`
- `lib/features/history/screens/ride_history_screen.dart`
- `lib/features/history/screens/ride_detail_screen.dart`
- `lib/features/history/widgets/ride_card.dart`
- `lib/features/history/widgets/speed_map.dart`
- `lib/features/history/widgets/speed_chart.dart`
- `lib/features/history/widgets/stats_grid.dart`
- `lib/features/history/widgets/mini_route_map.dart`
- `lib/features/history/providers/ride_history_provider.dart`
- `lib/features/history/providers/ride_detail_provider.dart`
- `lib/core/services/background_ride_service.dart`
- `lib/core/services/ride_notification_service.dart`

**Modified files (10):**
- `lib/app.dart` (routing overhaul)
- `lib/features/home/screens/home_screen.dart` (refactor to active ride screen)
- `lib/features/ride/providers/ride_provider.dart` (background service integration)
- `lib/features/home/widgets/ride_control_bar.dart` (pause overlay trigger)
- `lib/features/settings/screens/settings_screen.dart` (wake lock toggle)
- `lib/core/storage/telemetry_dao.dart` (new query)
- `lib/core/storage/ride_dao.dart` (delete method)
- `android/app/src/main/AndroidManifest.xml` (permissions + service)
- `ios/Runner/Info.plist` (background modes)
- `pubspec.yaml` (new dependencies)

---

## Known Limitations & Trade-offs

1. **IMU in background:** Accelerometer/gyroscope data (lean angle, G-force) is NOT captured when the app is in the background. Only GPS data survives. This is a platform limitation — acceptable for MVP.

2. **iOS background:** iOS is more restrictive with background execution. GPS updates may be less frequent in background. The notification won't have action buttons. This is acceptable for MVP.

3. **Mini map on ride cards:** Rendering many small maps in a list can be expensive. Consider lazy loading or rendering a static image snapshot instead of a live map widget. If performance is an issue, replace with a simple route icon or no map.

4. **Chart scrub → map sync:** The speed chart scrubbing linked to map highlight is a nice-to-have. If complex, ship without it and add later.

5. **No GPX/CSV export yet:** The ride detail screen has an [Export] button placeholder. Export is a post-MVP feature — the button can be shown but disabled with "Coming soon" tooltip.
