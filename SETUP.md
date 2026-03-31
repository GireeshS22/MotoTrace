# DriveData — Setup & Build Guide

All app source code is written. Follow these steps to get it running on your phone.

---

## Step 1: Install Flutter

1. Go to https://docs.flutter.dev/get-started/install/windows/mobile
2. Download the Flutter SDK zip for Windows
3. Extract to `C:\flutter` (or any path **without spaces**)
4. Add `C:\flutter\bin` to your Windows PATH:
   - Search "Environment Variables" in Start
   - Edit `Path` under User Variables
   - Add `C:\flutter\bin`
5. Open a **new** terminal and run:
   ```
   flutter doctor
   ```

---

## Step 2: Install Android Studio

1. Download from https://developer.android.com/studio
2. Install with default options (include Android SDK)
3. Open Android Studio → More Actions → SDK Manager
4. Under **SDK Tools**, check: Android SDK Build-Tools, Android Emulator, Android SDK Platform-Tools
5. Accept licenses in terminal:
   ```
   flutter doctor --android-licenses
   ```

---

## Step 3: Connect your phone

1. Enable **Developer Options** on your Android phone:
   - Settings → About Phone → tap "Build Number" 7 times
2. Enable **USB Debugging** in Developer Options
3. Connect phone via USB
4. Accept the "Allow USB debugging" prompt on your phone
5. Verify connection:
   ```
   flutter devices
   ```
   You should see your phone listed.

---

## Step 4: Create the Flutter project scaffold

The source code is already written in `C:\projects\drive-data\lib\`.
Now generate the Android/iOS boilerplate that Flutter needs:

```bash
cd C:\projects\drive-data
flutter create . --org com.drivedata --project-name drive_data --platforms android,ios
```

> This will create the `android/` and `ios/` folders and a default `lib/main.dart`.
> When asked to overwrite `lib/main.dart` or `pubspec.yaml` — **choose NO / keep existing**.

---

## Step 5: Install dependencies

```bash
cd C:\projects\drive-data
flutter pub get
```

---

## Step 6: Generate code (Drift DB + Riverpod)

```bash
dart run build_runner build --delete-conflicting-outputs
```

This generates the `.g.dart` files for:
- Drift database (`app_database.g.dart`, `ride_dao.g.dart`, `telemetry_dao.g.dart`)
- Riverpod providers (any `*.g.dart` for annotated providers)

---

## Step 7: Add Android permissions

Open `android/app/src/main/AndroidManifest.xml` and add inside `<manifest>`:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
<uses-permission android:name="android.permission.WAKE_LOCK" />
<uses-permission android:name="android.permission.INTERNET" />
```

---

## Step 8: Build and run

### Run on connected phone (with hot reload):
```bash
flutter run
```

### Build release APK:
```bash
flutter build apk --release
```
APK location: `build/app/outputs/flutter-apk/app-release.apk`

Transfer to phone via USB or email and install.

---

## Daily development workflow

```bash
# Run with hot reload (fastest iteration)
flutter run

# While running: press 'r' to hot reload, 'R' to full restart, 'q' to quit

# After changing pubspec.yaml or adding packages:
flutter pub get

# After changing database schema or adding @riverpod annotations:
dart run build_runner build --delete-conflicting-outputs
```

---

## Project structure

```
lib/
  main.dart              ← app entry point
  app.dart               ← MaterialApp + routing
  core/
    theme/               ← colors, text styles, app theme
    models/              ← data classes (GeoPoint, RideSession, TelemetryPoint, SplitResult)
    sensors/             ← GPS service, IMU service, sensor fusion
    storage/             ← Drift SQLite database + DAOs
    utils/               ← formatters, math, unit conversion
    widgets/             ← reusable gauge, data tile, metric value
  features/
    ride/                ← ride lifecycle (start, stop, record)
    speedometer/         ← speed display, arc gauge
    splits/              ← 1KM/5KM split timing (key differentiator)
    gforce/              ← G-force meter, traction circle
    lean/                ← lean angle gauge
    trip/                ← odometer, timer, trip stats
    home/                ← split-screen layout (map + data panel)
    dashboard/           ← full-screen configurable widget pages
    settings/            ← all local settings
```

---

## Troubleshooting

**`flutter doctor` shows issues:**
- Run `flutter doctor -v` for details
- Most common: missing Android SDK licenses → run `flutter doctor --android-licenses`

**`build_runner` errors:**
- Delete `.dart_tool/` folder and re-run
- Make sure `pubspec.yaml` has matching versions for drift/drift_dev and riverpod/riverpod_generator

**App crashes on launch:**
- Check that AndroidManifest.xml has the required permissions
- Run `flutter run` (not the APK) to see error logs in terminal

**GPS not working in emulator:**
- Use a real phone for GPS/sensor testing
- Emulator can simulate location but not IMU sensors
