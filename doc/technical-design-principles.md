# DriveData - Technical Design Principles

> Foundational rules that govern every technical decision in this project.
> Every feature, component, and line of code must pass these principles.

---

## 1. Lightweight by Default

- **Small APK/IPA size.** No bloated dependencies. Every package must justify its inclusion.
- **Low memory footprint.** Sensor data is processed in rolling windows, not accumulated unbounded in memory. Old samples are flushed to storage or discarded.
- **Lazy loading.** Screens, assets, and heavy modules load only when the user navigates to them — never at app startup.
- **No background bloat.** When a ride is not active, sensor listeners are fully stopped — not paused, stopped.
- **Minimal layers.** Prefer direct platform APIs over wrapper-on-wrapper abstractions. One layer between the app and the OS sensor/GPS/storage API, maximum.

---

## 2. Phone-Only, Zero Data Transfer

- **No network calls. Ever.** No analytics, no crash reporting services, no telemetry, no "phone home." The app works identically in airplane mode.
- **No accounts, no login, no cloud sync.** The user's data lives on their phone and nowhere else.
- **All maps are offline-capable.** Map tiles are downloadable for offline use. The app must not break without internet.
- **Export is explicit and user-initiated.** GPX/CSV export goes to the phone's file system. The user decides what to do with it. The app never sends data anywhere on its own.
- **No third-party SDKs that phone home.** Every dependency must be auditable. No Firebase, no Sentry, no Amplitude, no Mixpanel. If a library makes network calls, it is not allowed.

---

## 3. Standard Components, No Reinventing

- **Use platform conventions.** Follow Flutter/Material Design and iOS Human Interface Guidelines where applicable. Standard navigation patterns, standard gestures, standard lifecycle handling.
- **Use proven packages.** Prefer well-maintained, widely-used packages over building from scratch. A package with 10,000+ pub.dev likes and active maintenance is better than a hand-rolled version.
- **Standard data formats.** SQLite for structured data (via Drift ORM). SharedPreferences for key-value settings. GPX/CSV/KML for export. No custom binary formats.
- **Standard sensor APIs.** Use platform-provided sensor fusion (Android `TYPE_GAME_ROTATION_VECTOR`, iOS `CMMotionManager`) before rolling custom filters. Only build custom sensor fusion (Madgwick) when platform APIs are insufficient for a specific measurement.
- **Standard project structure.** Feature-based folder organization. Consistent naming. No one-off patterns that only apply to a single screen.

---

## 4. Zero Technical Debt by Design

- **Every component must have a clear boundary.** Inputs, outputs, and responsibilities are defined. No component "reaches into" another's internals.
- **No God objects.** No single class/file that knows about everything. If a class has more than one reason to change, split it.
- **No hardcoded magic numbers.** Sensor thresholds, timing constants, and UI dimensions are named constants or configuration, not scattered literals.
- **Interfaces before implementations.** Sensor sources, storage backends, and data processors are accessed through abstract interfaces. Swapping a GPS provider or storage engine should not require changes in 50 files.
- **New features plug in, old features don't break.** Adding screen #96 should require: one new widget, one registration entry. It should touch zero existing screens.
- **No "temporary" workarounds.** If something can't be done right now, it waits. A clean gap is better than a hack that will live forever.
- **Deprecation over mutation.** When changing a data schema or API, migrate — don't silently change the shape and hope nothing breaks.

---

## 5. Modular Architecture

### 5.1 Feature Modules
Each feature category (speedometer, splits, lean angle, etc.) is a self-contained module:
```
features/
  speedometer/
    models/        — data classes for this feature
    services/      — business logic (calculations, algorithms)
    widgets/       — UI components
    providers/     — state management (Riverpod providers)
  splits/
    models/
    services/
    widgets/
    providers/
```
A module can depend on `core/` but never on another feature module directly. Cross-feature communication goes through shared state or events.

### 5.2 Core Layer
Shared infrastructure that all features use:
```
core/
  sensors/         — sensor abstraction (GPS, IMU, barometer)
  storage/         — database, file I/O
  models/          — shared data models (RideSession, GeoPoint, etc.)
  utils/           — math helpers, unit conversions, formatters
  theme/           — colors, text styles, gauge styles
  widgets/         — reusable UI primitives (gauge base, data card, etc.)
```

### 5.3 Dependency Rule
```
widgets → providers → services → models
              ↓
            core/
```
Arrows mean "depends on." Nothing points backwards. Services never import widgets. Models never import anything from the app.

---

## 6. Sensor Data Pipeline

A standardized pipeline that every sensor-based feature follows:

```
Phone Sensor → Raw Stream → Filter/Calibrate → Derived Metric → UI
                                    ↓
                              Storage (if recording)
```

- **Raw Stream:** Platform sensor API delivers samples at hardware rate.
- **Filter/Calibrate:** Low-pass filter, bias removal, coordinate alignment. Happens in an isolate (background thread) — never on the UI thread.
- **Derived Metric:** The useful value (lean angle, G-force, speed, split time). Emitted as a typed stream that any widget can subscribe to.
- **Storage:** When a ride is active, derived metrics are batched and written to SQLite at a configurable interval (default: 1 second for most, 10Hz for telemetry).
- **UI:** Widgets subscribe to the metric stream they need. They receive pre-processed, ready-to-display values. No widget ever reads raw sensor data.

---

## 7. UI Principles

- **Glove-friendly.** Minimum tap target: 48dp, preferred: 64dp. No pinch-to-zoom. No precision swipes. Large, obvious touch areas.
- **Readable at a glance.** The primary data value on any screen must be readable in under 0.5 seconds — this is how long a rider can look at a dashboard at speed.
- **High contrast always.** Dark background, bright data. No light themes. No subtle grays. Sunlight readability is non-negotiable.
- **No decorative elements.** Every pixel serves a purpose. No drop shadows, no gradients-for-style, no rounded-corner cards that waste space. MotoGP dashboards are brutally functional — so is this app.
- **Consistent data placement.** Speed is always at the top. Contextual data in the middle. Trip/session info at the bottom. A user should never hunt for data.
- **Color has meaning.** Green = faster/better. Red = slower/worse. Purple = all-time best. Yellow = caution. Never use color for decoration.

---

## 8. Performance Budgets

| Metric | Target | Hard Limit |
|---|---|---|
| App cold start | < 2 seconds | 3 seconds |
| Sensor → screen latency | < 100ms | 200ms |
| Frame rate during ride | 60 fps | Never below 30 fps |
| Memory during active ride | < 150 MB | 200 MB |
| Battery drain (GPS + sensors) | < 10%/hour | 15%/hour |
| SQLite write latency | < 5ms | 10ms |
| Screen transition | < 300ms | 500ms |

If a feature cannot meet these budgets, it must be redesigned — not shipped with a "we'll optimize later" note.

---

## 9. Data & Storage

- **One ride = one session record + time-series telemetry.** Sessions table stores summary (start, end, distance, max speed). Telemetry table stores the time-series (timestamp, lat, lng, speed, lean, g_force, altitude).
- **Storage is append-only during a ride.** No updates to telemetry rows mid-ride. Write once, read many.
- **Aggregations are computed, not stored.** Max speed, average lean, split times — all computed from telemetry at read time or at ride-end. No redundant summary columns that can drift out of sync.
- **Old rides are never modified.** Post-ride, a session is immutable. New analysis features apply to old data by reading it fresh, not by migrating/patching old records.
- **Schema migrations are mandatory.** Every schema change gets a versioned migration. Drift ORM handles this, but we never skip it.

---

## 10. Testing & Reliability

- **Sensor algorithms get unit tests.** Split time calculation, lean angle math, crash detection state machine, G-force filtering — these are pure functions and must have tests with known inputs and expected outputs.
- **Sensor data can be replayed.** A recorded ride can be fed back through the processing pipeline for testing and debugging. This is critical for tuning algorithms without riding.
- **UI widgets are visually testable.** Each gauge/widget can render in isolation with mock data. No widget requires a live sensor to develop or test.
- **Fail safe, not fail loud.** If GPS drops out mid-ride, the app continues with last known data and a visible indicator — it does not crash or show an error dialog while the user is riding at 150 km/h.

---

## 11. Expansion-Ready Constraints

These rules ensure the architecture accommodates future features (OBD2, group ride, video overlay) without rework:

- **Sensor sources are pluggable.** GPS, accelerometer, OBD2, and external BT sensors all implement the same `DataSource` interface. Adding OBD2 later means writing one new `DataSource` — not touching existing code.
- **Screens are self-registering.** A screen declares its metadata (name, category, required sensors, default size) and registers itself. The layout system discovers available screens — it doesn't maintain a hardcoded list.
- **Communication is event-based.** Components communicate through typed event streams, not direct method calls. This allows group ride P2P to plug in later as just another event source.
- **The widget grid is data-agnostic.** A grid cell receives a widget and a data stream. It doesn't care if the data comes from GPS, OBD2, or a Bluetooth sensor. This is how new data sources power existing widgets without modification.
