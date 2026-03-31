# DriveData - Complete Data Screen Catalog

> Motorcycle dashboard app with MotoGP-style rider screens.
> Research-backed catalog derived from MotoGP Magneti Marelli dashboards, existing apps
> (DMD2, RaceChrono, Harry's LapTimer, Diablo Super Biker, SpeedAngle, Calimoto, Rever,
> TrackAddict, Detecht, MotoSema, Ulysse Speedometer, DigiHUD), dedicated hardware
> (AIM Solo 2, PUSH SmartGauge, Garmin Zumo, TomTom Rider), and phone sensor research papers.

---

## Table of Contents

1. [Speedometer & Core](#1-speedometer--core)
2. [KM Splits & Pace](#2-km-splits--pace)
3. [Lap Timer & Track Day](#3-lap-timer--track-day)
4. [G-Force & Acceleration](#4-g-force--acceleration)
5. [Lean Angle & Cornering](#5-lean-angle--cornering)
6. [Wheelie & Stunt Detection](#6-wheelie--stunt-detection)
7. [Elevation & Terrain](#7-elevation--terrain)
8. [Map-Derived Intelligence](#8-map-derived-intelligence)
9. [MotoGP-Style HUD Screens](#9-motogp-style-hud-screens)
10. [Safety & Alerts](#10-safety--alerts)
11. [Road Surface & Environment](#11-road-surface--environment)
12. [Trip Analytics & Post-Ride](#12-trip-analytics--post-ride)
13. [Fuel & Range Estimation](#13-fuel--range-estimation)
14. [Group Ride (No Server)](#14-group-ride-no-server)
15. [Future-Ready (OBD2 / External Sensors)](#15-future-ready-obd2--external-sensors)
16. [Layout System](#16-layout-system)
17. [Sensor Accuracy Reference](#17-sensor-accuracy-reference)
18. [Market Gap Analysis](#18-market-gap-analysis)
19. [Technical Notes](#19-technical-notes)

---

## 1. Speedometer & Core

| #    | Screen                    | Data Points                                                                                  | Sensor       | Notes                                                        |
| ---- | ------------------------- | -------------------------------------------------------------------------------------------- | ------------ | ------------------------------------------------------------ |
| 1.1  | Digital Speedometer       | Current speed (large font), unit toggle km/h - mph, speed trend arrow (accel/decel/steady)   | GPS          | GPS speed is +/- 0.5 km/h accurate                          |
| 1.2  | Analog Arc Gauge          | MotoGP-style arc/sweep gauge with color bands per speed zone                                 | GPS          | Mimics rev-counter style from Magneti Marelli Marvel         |
| 1.3  | HUD Mirror Mode           | Speed displayed mirrored for windshield reflection projection                                | GPS          | From DigiHUD - ultra-minimal, high contrast                  |
| 1.4  | Odometer                  | Trip A, Trip B (dual simultaneous), total lifetime distance                                  | GPS          | Dual trip from Garmin Zumo pattern                           |
| 1.5  | Ride Timer                | Moving time, stopped time, total time - separate counters                                    | GPS          | Key metric users expect from GPS units                       |
| 1.6  | Max Speed                 | Session peak, all-time peak, time + location of peak                                         | GPS          | Plottable as pin on map                                      |
| 1.7  | Average Speed             | Moving avg, overall avg (incl. stops), rolling 5-min avg                                     | GPS          |                                                              |
| 1.8  | Speed Band Histogram      | Time spent in 20 km/h bands as bar chart                                                     | GPS          | Post-ride analytics                                          |
| 1.9  | Speed Limit Warning       | Configurable limit + visual flash + haptic when exceeded                                     | GPS          | #1 user-requested feature in motorcycle app reviews          |
| 1.10 | Speed Trap Log            | Log top speed at specific GPS points (like MotoGP speed traps on straights)                  | GPS          | Inspired by MotoGP broadcast overlays                        |

---

## 2. KM Splits & Pace

> **This is the core differentiator. No existing motorcycle app offers distance-based split timing.**
> Only running/cycling apps (Strava, Nike Run Club) have this feature.

| #   | Screen                 | Data Points                                                                                            | Sensor | Notes                                                                               |
| --- | ---------------------- | ------------------------------------------------------------------------------------------------------ | ------ | ----------------------------------------------------------------------------------- |
| 2.1 | 1 KM Split             | Time for last 1 KM, delta vs previous 1 KM (+/- seconds), flash green/red for 10 seconds              | GPS    | **No motorcycle app does this** - only running/cycling apps                         |
| 2.2 | 5 KM Split             | Same for 5 KM intervals                                                                               | GPS    |                                                                                     |
| 2.3 | Custom Distance Split   | User-configurable: 500m, 2KM, 10KM, or any custom distance                                           | GPS    |                                                                                     |
| 2.4 | Pace (min/km)          | Current pace, average pace, best pace in session                                                       | GPS    |                                                                                     |
| 2.5 | Segment Delta          | MotoGP-style +/- time vs personal best for same route, color coded                                    | GPS    | MotoGP TV uses purple = all-time best, green = personal best, yellow = slower       |
| 2.6 | Predicted Finish       | If target distance set, projected completion time from current pace                                    | GPS    |                                                                                     |
| 2.7 | Split History Strip    | Last 10 splits as mini bar chart - instant trend visualization                                         | GPS    |                                                                                     |
| 2.8 | Distance Countdown     | Set target distance, shows remaining + progress bar + ETA                                              | GPS    |                                                                                     |
| 2.9 | Split Consistency Score | Standard deviation of split times - lower = more consistent pace                                      | GPS    | Derived from racing data analysis techniques                                        |

### Split Flash Behavior

When a KM split completes:
1. Flash the split delta on screen for 10 seconds
2. Green background if faster than previous split
3. Red background if slower than previous split
4. Show the delta in seconds (e.g., "+2.3s" or "-1.8s")
5. Optional haptic feedback (short buzz for faster, double buzz for slower)

---

## 3. Lap Timer & Track Day

| #   | Screen                   | Data Points                                                                                    | Sensor | Notes                                                                    |
| --- | ------------------------ | ---------------------------------------------------------------------------------------------- | ------ | ------------------------------------------------------------------------ |
| 3.1 | Lap Timer                | Current lap, best lap, last lap, delta to best, lap count                                      | GPS    | Gate-line crossing with interpolation for +/- 0.05s accuracy at 10Hz GPS |
| 3.2 | Sector Times             | Auto-divide into sectors, per-sector time, best sector, delta                                  | GPS    | MotoGP uses 4 sectors, color-coded                                       |
| 3.3 | Theoretical Best Lap     | Combine best individual sector times = fastest possible lap                                    | GPS    | From RaceChrono - a killer feature riders love                           |
| 3.4 | Predictive Lap Time      | Real-time projected lap time based on current pace through sectors                             | GPS    | From Harry's LapTimer - shows what your lap WILL be before you finish    |
| 3.5 | Speed Trace              | Plot speed over distance (not time) - the standard in racing data analysis                     | GPS    | How pros compare laps; reveals exactly where time is gained/lost         |
| 3.6 | Lap Comparison Overlay   | Select two laps, overlay speed traces + map lines                                              | GPS    |                                                                          |
| 3.7 | Session Summary          | Total laps, best/mean lap, consistency %, improvement trend                                    | GPS    |                                                                          |
| 3.8 | Lap Time Distribution    | Histogram of all lap times in session - see clustering and outliers                            | GPS    |                                                                          |
| 3.9 | Automatic Track Detection | Auto-detect when at a known circuit via GPS geofence                                          | GPS    | Most-requested feature in RaceChrono/Harry's reviews                     |

---

## 4. G-Force & Acceleration

| #    | Screen                        | Data Points                                                                                       | Sensor       | Notes                                                              |
| ---- | ----------------------------- | ------------------------------------------------------------------------------------------------- | ------------ | ------------------------------------------------------------------ |
| 4.1  | G-Force Meter                 | Real-time longitudinal + lateral G as moving dot on X-Y plot                                      | Accel        | +/- 0.1g accuracy achievable                                      |
| 4.2  | Traction Circle               | Scatter plot of lateral G vs longitudinal G - shows total grip usage envelope                     | Accel        | Pro racing tool - shows if rider uses combined braking+cornering   |
| 4.3  | G-Force Trace                 | Rolling 60-second graph of G-forces - MotoGP telemetry strip style                               | Accel        |                                                                    |
| 4.4  | Sprint Timer                  | 0-60, 0-100, 0-120 km/h with auto launch detection                                              | GPS + Accel  |                                                                    |
| 4.5  | 0-to-Distance Timer           | 0-100m, 0-200m, 0-400m (quarter mile) with trap speed                                           | GPS          | Drag-race style                                                    |
| 4.6  | Braking Performance           | 100-0, 60-0 distance and time, max braking G                                                    | GPS + Accel  |                                                                    |
| 4.7  | Braking Zones on Map          | Red segments where deceleration exceeds threshold                                                | GPS + Accel  | From SpeedAngle APEX                                               |
| 4.8  | Acceleration Zones on Map     | Green segments where hard acceleration detected                                                  | GPS + Accel  |                                                                    |
| 4.9  | Braking Profile               | Plot G vs time during each braking event: initial application rate, peak decel, release pattern   | Accel        | Pro-level data - reveals braking technique                         |
| 4.10 | Throttle-On Point             | Detect where acceleration begins after corner apex, mark on map                                  | GPS + Accel  | Key performance metric in racing                                   |
| 4.11 | % Time at Throttle/Brake/Coast | Pie chart: fraction of ride accelerating vs braking vs neutral                                   | GPS + Accel  | MotoGP pit wall metric                                             |

---

## 5. Lean Angle & Cornering

| #    | Screen                          | Data Points                                                                                  | Sensor          | Notes                                                                         |
| ---- | ------------------------------- | -------------------------------------------------------------------------------------------- | --------------- | ----------------------------------------------------------------------------- |
| 5.1  | Live Lean Angle                 | Real-time L/R as horizon indicator or arc gauge                                              | Gyro+GPS+Accel  | Madgwick/Mahony AHRS filter; +/- 2-3 deg steady, +/- 5 deg in transitions    |
| 5.2  | Max Lean                        | Session max lean L/R, location + speed at max                                                | Gyro + GPS      |                                                                               |
| 5.3  | Lean Angle History              | Graph over time synced with route                                                            | Gyro            |                                                                               |
| 5.4  | Corner Analysis                 | Per-corner: entry speed, apex speed, exit speed, max lean, corner radius                     | GPS + Gyro      | Inspired by SpeedAngle APEX                                                   |
| 5.5  | V-Min Analysis                  | Minimum speed through each corner across multiple laps - key racing metric                   | GPS             | Standard in professional racing data analysis                                 |
| 5.6  | Corner Classification           | Auto-classify: tight (<25m radius), medium (25-75m), sweeping (>75m)                        | GPS             | From GPS heading change rate                                                  |
| 5.7  | Corner-by-Corner Comparison     | Same corner across laps/rides - track improvement                                            | GPS + Gyro      | Only in expensive hardware (AIM Solo 2, SpeedAngle)                           |
| 5.8  | Racing Line on Map              | GPS trace colored by speed or lean angle                                                     | GPS + Gyro      | Consumer GPS = 2-3m accuracy; dual-freq phones get sub-meter                  |
| 5.9  | Lean Angle Heatmap              | Map overlay: red = deep lean, blue = upright                                                 | GPS + Gyro      |                                                                               |
| 5.10 | Tire Contact Patch Visualization | Show which tire tread zones used (left edge - center - right edge) from lean distribution   | Gyro            | From Pirelli Diablo Super Biker                                               |
| 5.11 | Cornering G                     | Lateral G in corners combined with lean angle                                                | Accel + Gyro    |                                                                               |
| 5.12 | Slide Detection                 | Yaw rate anomaly vs expected - rear oversteer or front understeer detection                  | Gyro + GPS      | rear slide = yaw > expected, front = yaw < expected                           |

### Lean Angle Calculation Methods

**Method A - GPS-Based (primary, what most apps use):**
```
lean_angle = atan(v^2 / (r * g))
where: v = GPS velocity, r = turn radius from GPS heading change, g = 9.81
```

**Method B - Sensor Fusion (most accurate):**
Uses Madgwick or Mahony AHRS filter combining accelerometer + gyroscope + magnetometer + GPS.
- During straight-line: trust accelerometer heavily (true gravity reference)
- During turns: trust gyroscope heavily (accelerometer corrupted by centripetal force)
- Use GPS as independent sanity check

**Method C - Post-Ride Processing (best accuracy):**
Forward-backward filtering (non-causal) after ride ends. This is what Pirelli Diablo uses.

---

## 6. Wheelie & Stunt Detection

| #   | Screen              | Data Points                                                                                            | Sensor       | Notes                                                          |
| --- | ------------------- | ------------------------------------------------------------------------------------------------------ | ------------ | -------------------------------------------------------------- |
| 6.1 | Wheelie Detection   | Detect front wheel lift: pitch rate >15 deg/s + sustained pitch >10-15 deg for >0.3s                  | Gyro + Accel | State machine: NORMAL -> CANDIDATE -> CONFIRMED                |
| 6.2 | Wheelie Angle       | Max pitch angle during wheelie, duration, speed at initiation                                          | Gyro         | From pitch gyro integration                                    |
| 6.3 | Stoppie Detection   | Negative pitch + braking G >0.8g + rear unweighting detected                                          | Gyro + Accel | Mirror of wheelie detection in reverse pitch                   |
| 6.4 | Wheelie/Stoppie Log | Every event: timestamp, location, speed, angle, duration - reviewable on map                           | All          | Pins on map showing where stunts happened                      |

### Detection Algorithm (State Machine)

```
NORMAL -> WHEELIE_CANDIDATE  (pitch_rate > 15 deg/s AND speed > 10 km/h)
WHEELIE_CANDIDATE -> WHEELIE (sustained pitch > 10 deg for > 0.3s)
WHEELIE -> NORMAL            (pitch returns to baseline)

Hysteresis to avoid chattering between states.
Debounce time: 200-500ms.
```

---

## 7. Elevation & Terrain

| #   | Screen                  | Data Points                                                                              | Sensor      | Notes                                                       |
| --- | ----------------------- | ---------------------------------------------------------------------------------------- | ----------- | ----------------------------------------------------------- |
| 7.1 | Altimeter               | Current altitude (barometer + GPS fusion for +/- 1-2m relative accuracy)                 | Baro + GPS  | Barometer: 8cm resolution; GPS alone: +/- 10-20m           |
| 7.2 | Elevation Profile       | Graph of altitude over distance                                                          | Baro + GPS  |                                                             |
| 7.3 | Grade / Incline         | Current road gradient % and angle, colored indicator                                     | Baro + GPS  | `grade = (dAltitude/dt) / ground_speed`; accurate to ~0.5-1% |
| 7.4 | Total Ascent / Descent  | Cumulative climbing and descending meters in trip                                        | Baro + GPS  |                                                             |
| 7.5 | Hill Climb Mode         | Vertical meters gained, avg gradient, climb time, climb ranking                          | Baro + GPS  | For mountain pass / ghat riding                             |
| 7.6 | Grade-Adjusted Speed    | Speed normalized for gradient - compare flat riding to uphill fairly                     | GPS + Baro  | Adjusts acceleration data for uphills/downhills             |
| 7.7 | Altitude vs Speed       | Plot how speed changes with elevation - pattern analysis for mountain rides              | GPS + Baro  |                                                             |

### Altitude Fusion Algorithm

```
altitude = alpha * gps_altitude + (1 - alpha) * (baro_altitude + offset)
where: alpha is small (e.g., 0.01), offset is periodically updated from GPS
```

Barometer gives excellent short-term relative accuracy (+/- 1m).
GPS gives long-term absolute reference (+/- 10-20m consumer, +/- 2-5m dual-frequency).
Fusing both gives the best of both worlds.

---

## 8. Map-Derived Intelligence

| #    | Screen                    | Data Points                                                                      | Sensor      | Notes                                                         |
| ---- | ------------------------- | -------------------------------------------------------------------------------- | ----------- | ------------------------------------------------------------- |
| 8.1  | Speed Heatmap             | Map colored by speed - instantly see fastest/slowest zones                       | GPS         |                                                               |
| 8.2  | Route Replay              | Animated replay with all telemetry synced                                        | All         |                                                               |
| 8.3  | Compass / Heading         | Digital compass, bearing, cardinal direction                                     | GPS + Mag   |                                                               |
| 8.4  | Route Progress            | Distance remaining, ETA, % complete (if destination set)                         | GPS         |                                                               |
| 8.5  | Breadcrumb Trail          | Drop pins/markers at interesting points                                          | GPS         |                                                               |
| 8.6  | Road Curviness Score      | Rate road by twistiness (1-10 scale) from map geometry                           | Map data    | From Calimoto - their #1 feature                              |
| 8.7  | Curviness-Colored Map     | Roads colored by twistiness: red = very curvy, blue = straight                   | Map data    | Visual road selection tool                                    |
| 8.8  | Nearby POI                | Gas stations, rest stops, hospitals from offline data                             | Map data    |                                                               |
| 8.9  | Road Curvature Preview    | Analyze next 1-5 km of road - how twisty is what's coming                        | Map + GPS   |                                                               |
| 8.10 | Parking Location Memory   | Auto-save where you parked with timestamp                                        | GPS         | From Ulysse Speedometer                                       |
| 8.11 | Ride Corridor             | "Tube" around route showing consistency across multiple rides of same route       | GPS         |                                                               |

---

## 9. MotoGP-Style HUD Screens

These screens are inspired by the actual Magneti Marelli Marvel dashboard used in MotoGP,
MotoGP TV broadcast telemetry overlays, and pit wall displays.

| #   | Screen                     | Data Points                                                                                 | Sensor | Notes                                                                  |
| --- | -------------------------- | ------------------------------------------------------------------------------------------- | ------ | ---------------------------------------------------------------------- |
| 9.1 | Race Dashboard             | Speed + lean + G-force + lap/split all-in-one compact dark layout                           | All    |                                                                        |
| 9.2 | Telemetry Strip            | Rolling stacked graph: speed + lean + G-force, last 30-60s                                  | All    | Like MotoGP TV broadcast overlay                                       |
| 9.3 | Pit Board                  | Giant text: gap, laps remaining, position - readable at a glance at speed                   | GPS    | MotoGP teams send "BOX", "+0.3", "RAIN" to rider dashboard            |
| 9.4 | MotoGP TV Overlay          | Speed + lean angle indicator + throttle/brake bars - mimics broadcast graphic               | All    | Includes sector color coding (purple/green/yellow)                     |
| 9.5 | Context-Adaptive Display   | Auto-switches based on riding state                                                         | All    | Real MotoGP dashboards change between pit lane and track               |
| 9.6 | Night Mode                 | Ultra-dark red/amber only - preserves night vision, auto-activates                          | Light  |                                                                        |
| 9.7 | Minimal HUD                | Speed only, giant font, semi-transparent                                                    | GPS    |                                                                        |
| 9.8 | Multi-Page Scroll          | 8-10 configurable pages scrollable via button/swipe                                         | All    | Magneti Marelli Marvel supports this; riders scroll via handlebar btns |
| 9.9 | Shift Light Bar            | LED-style bar at top filling green-yellow-red based on speed zones (or RPM if OBD2)        | GPS    | Mimics physical shift light LEDs on MotoGP dashboards                  |

### Context-Adaptive Display States

| State     | Trigger                        | Display Priority                                     |
| --------- | ------------------------------ | ---------------------------------------------------- |
| Stopped   | GPS speed = 0 for > 10s       | Trip summary, fuel estimate, next destination        |
| Cruising  | Steady speed, low G-force      | Navigation, speed, ETA, elevation, weather           |
| Spirited  | High G-force, lean angle > 20  | Lean angle, G-force, split delta, braking zones      |
| Track     | Lap timer active               | Lap time, delta, sector times, predictive timing     |
| Emergency | Crash detected                 | Emergency info card, SOS countdown                   |

This mirrors how real MotoGP Magneti Marelli dashboards show different info in pit lane
(suspension, oil temp, brake pressure) vs on track (gear, rev counter, lap time, gaps).

---

## 10. Safety & Alerts

| #    | Screen                  | Data Points                                                                                      | Sensor          | Notes                                                                     |
| ---- | ----------------------- | ------------------------------------------------------------------------------------------------ | --------------- | ------------------------------------------------------------------------- |
| 10.1 | Crash Detection         | Rapid decel + tumbling + non-movement = auto-alert with GPS to emergency contacts               | Accel+Gyro+GPS  | 60-second cancel countdown before alert sent                              |
| 10.2 | Crash Sensitivity Tuning | Sensitivity slider (paranoid - relaxed) to balance false positives                              | Config          | False positives from: phone drop, speed bumps, aggressive riding          |
| 10.3 | Fatigue Timer           | Ride duration, configurable break reminders (every 1hr/2hr), escalating warnings                | Clock           |                                                                           |
| 10.4 | Emergency Info Card     | Blood type, allergies, emergency contacts, insurance - accessible from lock screen              | Local           |                                                                           |
| 10.5 | Hard Braking Log        | Every event above threshold: location, speed, G-force                                           | Accel + GPS     |                                                                           |
| 10.6 | Riding Style Score      | Smoothness index from G-force variance + traction circle utilization                            | Accel           |                                                                           |
| 10.7 | Pothole Detection       | Sharp vertical accel spikes >2-3g, characteristic double spike pattern                          | Accel           | Can be crowd-sourced hazard data over time                                |
| 10.8 | Road Hazard Map         | Aggregated pothole/rough-surface pins on map from your own rides                                | Accel + GPS     | Build your own hazard database over time                                  |
| 10.9 | Overspeed Alert         | Configurable limit + visual flash + haptic                                                      | GPS             |                                                                           |

### Crash Detection Algorithm

```
Stage 1 - Trigger Detection (real-time):
  total_g = sqrt(ax^2 + ay^2 + az^2)
  if total_g > 4-8g: enter CANDIDATE state

Stage 2 - Pattern Confirmation (within 1-5 seconds):
  - Sustained acceleration anomaly (RMS > 2g for > 500ms)
  - Angular rate exceeding 200+ deg/s
  - GPS speed rapidly decreasing
  - Final orientation significantly different from pre-event

Stage 3 - Post-Event Verification (5-30 seconds):
  - Vehicle stationary (GPS speed near zero for > 10s)
  - No user interaction with phone
  - Abnormal final orientation (bike on side: ~90 degree roll)

Stage 4 - Alert (30-60 seconds):
  - Sound alarm
  - If no user cancellation -> send emergency alert with GPS coordinates
```

**False Positive Mitigation:**
- Phone dropped: high G but no GPS speed change
- Speed bumps: brief spike but normal riding resumes immediately
- Aggressive riding: wheelies/stoppies hit 3-4g but coherent orientation post-event
- Parking/kickstand: bike tipping at rest, GPS speed was near zero

---

## 11. Road Surface & Environment

| #    | Screen                    | Data Points                                                                              | Sensor      | Notes                                                                  |
| ---- | ------------------------- | ---------------------------------------------------------------------------------------- | ----------- | ---------------------------------------------------------------------- |
| 11.1 | Road Surface Quality      | IRI estimation from vertical acceleration spectral analysis (5-40Hz), speed-normalized   | Accel       | Classify: smooth/moderate/rough; requires rigid phone mount            |
| 11.2 | Surface Quality on Map    | Color road segments by roughness                                                         | Accel + GPS | Green = smooth, yellow = moderate, red = rough                         |
| 11.3 | Temperature               | Ambient from phone sensor                                                                | Thermometer | Approximate                                                            |
| 11.4 | Sunrise / Sunset          | Calculated for current GPS position, time until sunset, golden hour                      | GPS + Clock |                                                                        |
| 11.5 | Barometric Pressure Trend | Rising (clearing) vs falling (storm incoming) - weather prediction                       | Barometer   | Useful for long rides                                                  |
| 11.6 | Humidity                  | From phone sensor if available                                                           | Humidity    |                                                                        |
| 11.7 | Light Level               | Auto night-mode trigger, detect tunnel entries                                           | Light       |                                                                        |

### Road Surface Quality - Technical Details

**Frequency analysis of vertical accelerometer:**
- 0-5 Hz: Vehicle body motion (not useful for surface quality)
- 5-20 Hz: Large irregularities (potholes, expansion joints, speed bumps)
- 20-100 Hz: Road texture and roughness (aggregate quality, cracks, ruts)

**Speed normalization is critical:**
```
normalized_roughness = rms_vertical_accel / f(speed)
```
Same road produces higher RMS at higher speed. Must normalize.

**Pothole signature:** Characteristic double spike (front wheel enters then exits, or front then rear wheel).
Duration: 50-200ms depending on speed.

---

## 12. Trip Analytics & Post-Ride

| #    | Screen                     | Data Points                                                                         | Sensor  | Notes                                                           |
| ---- | -------------------------- | ----------------------------------------------------------------------------------- | ------- | --------------------------------------------------------------- |
| 12.1 | Trip Summary Card          | Distance, time, avg/max speed, max lean, elevation, ride score - shareable image    | All     |                                                                 |
| 12.2 | Ride vs Ride Comparison    | Two saved rides, all metrics side by side                                           | Storage |                                                                 |
| 12.3 | Personal Records           | All-time bests: max speed, max lean, best lap, longest ride, highest altitude       | Storage |                                                                 |
| 12.4 | Ride Calendar              | Monthly view with ride days, distance per day, streak counter                       | Storage |                                                                 |
| 12.5 | Ride Journal               | Auto-generated log with map thumbnail, stats, user notes/photos                     | Storage |                                                                 |
| 12.6 | Export                     | GPX, CSV, KML export for Google Earth / other tools                                 | Storage |                                                                 |
| 12.7 | Video Overlay              | Record video with telemetry burned in: speed, lean, G-force, map position           | Camera  | From Harry's LapTimer / TrackAddict                             |
| 12.8 | Maintenance Tracker        | Service reminders by distance: oil change, chain lube, tire check at configurable intervals | Storage | Top user request: "no app does nav + telemetry + maintenance"   |
| 12.9 | Ride Statistics Dashboard  | Total lifetime: km ridden, hours, rides count, states visited, longest streak       | Storage | Gamification element                                            |

---

## 13. Fuel & Range Estimation

| #    | Screen                    | Data Points                                                                               | Sensor         | Notes                                                         |
| ---- | ------------------------- | ----------------------------------------------------------------------------------------- | -------------- | ------------------------------------------------------------- |
| 13.1 | Fuel Estimator            | User inputs bike model + tank size + last fill -> estimates remaining range from style     | GPS + Input    |                                                               |
| 13.2 | Range Ring on Map         | Circle showing estimated remaining range                                                  | GPS            |                                                               |
| 13.3 | Fuel Stop Finder          | Nearest gas stations when range is low                                                    | Map data       |                                                               |
| 13.4 | Consumption by Terrain    | Adjust estimate for uphill/downhill/aggressive riding                                     | GPS+Baro+Accel | Higher altitude = less oxygen = worse mileage                 |
| 13.5 | Fuel Cost Calculator      | Cost per km/trip based on local fuel price input                                          | Input + GPS    | Requested in app reviews                                      |

---

## 14. Group Ride (No Server)

All group features work via Bluetooth / WiFi Direct peer-to-peer - no server required.

| #    | Screen              | Data Points                                                                           | Sensor       | Notes                                                           |
| ---- | ------------------- | ------------------------------------------------------------------------------------- | ------------ | --------------------------------------------------------------- |
| 14.1 | Group Ride Map      | See riding buddies on map via Bluetooth/WiFi Direct P2P                               | BT/WiFi+GPS  | No server needed; DMD2 uses cloud, we do P2P for nearby riders  |
| 14.2 | Convoy Distance     | Distance to rider ahead and behind in group                                           | BT + GPS     |                                                                 |
| 14.3 | Pit Board Messages  | Send short text to other riders: "STOP", "FUEL", "SLOW"                              | BT/WiFi      | Like MotoGP team-to-rider messages                              |
| 14.4 | Group Leaderboard   | Compare session stats: max speed, max lean, best split                                | Local share  |                                                                 |

---

## 15. Future-Ready (OBD2 / External Sensors)

These are not in MVP but the architecture should accommodate them as plug-in data sources.

| #    | Screen                | Data Points                                                    | Source          | Notes                                                             |
| ---- | --------------------- | -------------------------------------------------------------- | --------------- | ----------------------------------------------------------------- |
| 15.1 | RPM Gauge + Shift Light | Engine RPM with configurable shift point alerts              | OBD2            |                                                                   |
| 15.2 | Gear Indicator        | Current gear from RPM / speed ratio, or direct OBD2           | OBD2/Calculated | Can approximate from GPS speed + known gear ratios per bike model |
| 15.3 | Engine Temperature    | Coolant/oil with overheat warning                              | OBD2            |                                                                   |
| 15.4 | Throttle Position     | TPS % as bar                                                   | OBD2            |                                                                   |
| 15.5 | Battery Voltage       | Low-voltage alert                                              | OBD2            |                                                                   |
| 15.6 | Tire Pressure (TPMS)  | Front/rear PSI via BT TPMS dongle                             | BT TPMS         | DMD2 supports this already                                        |
| 15.7 | DTC Reader            | Read and clear diagnostic fault codes                          | OBD2            | Top user request: "no app does nav + telemetry + fault codes"     |
| 15.8 | Air-Fuel Ratio        | Lambda/O2 sensor readings                                      | OBD2            | For tuning enthusiasts                                            |
| 15.9 | Fuel Injection Data   | Injector pulse width, real fuel consumption rate               | OBD2            | Replaces estimation with real data                                |

### OBD2 Motorcycle Compatibility Notes

- Many bikes use K-Line (ISO 9141/KWP2000), not standard CAN bus OBD2
- Older bikes need bike-specific adapters (not generic ELM327)
- Kawasaki, Suzuki, Yamaha, Honda each have proprietary protocols
- Ducati uses CAN bus and has better third-party support
- BMW uses specific CAN protocols (GS-911 diagnostic tool)
- Bikes after 2018 more likely to support standard OBD2

---

## 16. Layout System

### Primary Layouts

| Layout               | Description                                                                |
| -------------------- | -------------------------------------------------------------------------- |
| Split 65:35          | Map (65%) + scrollable data panel (35%) - primary layout                   |
| Split 60:40          | More room for data widgets                                                 |
| 100% Map             | Data as floating pills/badges on map edges                                 |
| 100% Data            | Full dashboard grid, no map                                                |
| Widget Grid          | User selects 2/4/6/9 widgets to arrange (DMD2 approach)                   |
| Carousel             | Swipe between full-screen data pages in data panel                         |
| Context-Adaptive     | Auto-switch: stopped -> summary, cruising -> nav, spirited -> telemetry    |
| Multi-Page (MotoGP)  | 8-10 pages, tap zones to scroll through                                    |
| Portrait + Landscape | Both orientations supported, layout reflows                                |

### UI Design Principles (from DMD2 research)

- **Glove-friendly**: Big tap targets (min 48dp, prefer 64dp), no swipe gestures that require precision
- **Sunlight readable**: High contrast, dark backgrounds, bright text/gauges
- **Night-safe**: Auto red/amber mode after sunset to preserve night vision
- **Minimal cognitive load**: Show only what matters for current riding context
- **Speed of information**: Large numbers, no labels needed for frequently-viewed data

---

## 17. Sensor Accuracy Reference

### What Phone Sensors Can Actually Achieve

| Capability                | Accuracy            | Primary Sensor      | Rigid Mount Required? |
| ------------------------- | ------------------- | ------------------- | --------------------- |
| Speed                     | +/- 0.5 km/h       | GPS                 | No                    |
| Lean angle (steady state) | +/- 2-3 degrees     | GPS+Accel+Gyro      | Yes                   |
| Lean angle (transitions)  | +/- 5 degrees       | Gyroscope           | Yes                   |
| Longitudinal G-force      | +/- 0.1g            | Accelerometer       | Yes                   |
| Lateral G-force           | +/- 0.1g            | Accelerometer       | Yes                   |
| Wheelie detection         | Good                | Gyro+Accel          | Yes                   |
| Lap timing                | +/- 0.05s at 10Hz   | GPS                 | No                    |
| Altitude (relative)       | +/- 1-2m            | Barometer+GPS       | No                    |
| Road roughness            | Smooth/moderate/rough | Accelerometer     | **Critical**          |
| Crash detection           | Good (some false +) | Accel+Gyro+GPS      | Yes                   |
| Racing line position      | +/- 2-3m            | GPS (consumer)      | No                    |
| Racing line position      | +/- 0.5-1m          | GPS (dual-freq)     | No                    |
| Corner analysis           | Good                | GPS                 | No                    |
| Grade/slope               | +/- 0.5-1%          | Barometer+GPS       | No                    |

### Phone Sensor Specifications (Typical Modern Phone)

| Sensor         | Chip Example  | Key Spec                               |
| -------------- | ------------- | -------------------------------------- |
| Accelerometer  | Bosch BMI260  | Noise: 120-180 ug/sqrt(Hz), range: 8-16g |
| Gyroscope      | Bosch BMI260  | Noise: 0.004-0.008 dps/sqrt(Hz), drift: 1-10 deg/s |
| Barometer      | Bosch BMP380  | Resolution: 0.01 hPa (~8cm altitude), relative accuracy: +/- 0.12 hPa (~1m) |
| GPS            | Qualcomm/MTK  | Consumer: 2-3m CEP, dual-freq: sub-meter |
| Magnetometer   | AKM/Bosch     | Useful for heading, corrupted by motorcycle magnetic fields |

### Critical Requirement: Phone Mounting

**All IMU-based measurements degrade severely with poor mounting.**

- RAM mount or similar rigid clamp to handlebar/frame is essential
- Any vibration isolation (soft mount, pocket, tank bag) destroys high-frequency data
- Phone coordinate axes must be mapped to motorcycle axes via calibration
- Calibration: user performs a short straight ride, system auto-detects orientation

---

## 18. Market Gap Analysis

Based on research into user reviews, existing app features, and competitor analysis.

### What No Existing App Does Well

| Gap                                          | Who Has Part of It           | What's Missing                     |
| -------------------------------------------- | ---------------------------- | ---------------------------------- |
| KM split deltas for motorcycles              | Strava (running/cycling)     | Zero motorcycle apps have this     |
| Navigation + telemetry in one app            | DMD2 (nav), RaceChrono (tel) | Nobody combines both well          |
| Context-adaptive display                     | MotoGP bikes only            | No app does this                   |
| Road curviness + telemetry together          | Calimoto (curvy), RaceChrono | Nobody has both                    |
| Offline group ride without server            | DMD2 (cloud-based)           | P2P Bluetooth/WiFi rare            |
| Theoretical best lap / predictive timing     | AIM Solo 2 hardware          | Only expensive hardware or pro apps |
| Road surface quality mapping                 | Academic research only        | Largely unexplored in apps         |
| Glove-friendly UI                            | DMD2                          | Most apps ignore this              |
| Single app: nav + telemetry + maintenance    | None                          | #1 user complaint across all apps  |
| Corner-by-corner comparison across rides     | SpeedAngle, AIM hardware     | Not available in phone apps        |

### Top User Complaints in Existing App Reviews

1. **Battery drain** - universal complaint across all motorcycle apps
2. **No single all-in-one app** - navigation + telemetry + dashcam + maintenance
3. **Lean angle inaccurate** without perfect phone mounting
4. **No Apple CarPlay / Android Auto support**
5. **Offline maps are limited or expensive**
6. **OBD2 motorcycle support is poor** - many bikes use non-standard protocols
7. **Video processing is too slow / crashes**
8. **No real-time coaching** ("brake earlier", "get on throttle sooner")
9. **No integration with Sena/Cardo** for audio alerts
10. **App not updated** - many motorcycle apps abandoned by developers

---

## 19. Technical Notes

### MotoGP Magneti Marelli Marvel Dashboard Reference

The spec dashboard used by all MotoGP teams since 2016:

**Hardware:**
- Full-color TFT display (~5 inches, high brightness for sunlight)
- Shift light LED bar across top (configurable colors and RPM thresholds per gear)
- Connected to Magneti Marelli Marvel ECU via CAN bus
- Up to 8-10 configurable display pages

**Data channels available from ECU:**
- Engine RPM, throttle position, gear position
- Vehicle speed (wheel speed sensors + GPS)
- Lean angle, pitch angle, yaw rate (6-axis IMU)
- Longitudinal + lateral acceleration
- Coolant temp, oil temp, oil pressure, intake air temp
- Brake pressure (front + rear)
- Suspension position (front fork + rear shock)
- TC intervention level, anti-wheelie intervention, engine brake control
- Lap number, lap time, sector times, best lap, gap data
- Fuel used / remaining
- Ride height device status
- Battery voltage, atmospheric pressure, lambda

**Team-to-rider messaging:**
Teams can send short messages to rider's dashboard: "BOX", "+0.3" (gap), "RAIN", penalty info.

**Key insight for app design:**
Riders can only glance at the dashboard for a fraction of a second at 350 km/h on straights.
The display is deliberately minimal with the gear indicator being the largest, most prominent element.
This same principle should guide our app: **the most important data should be readable in < 0.5 seconds**.

### Sensor Fusion References

- **Madgwick Filter**: "An efficient orientation filter for inertial and inertial/magnetic sensor arrays" (Sebastian Madgwick, 2010, University of Bristol)
- **Android**: `TYPE_ROTATION_VECTOR` and `TYPE_GAME_ROTATION_VECTOR` virtual sensors implement hardware-vendor sensor fusion
- **iOS**: `CMMotionManager` provides fused attitude data using Apple's proprietary sensor fusion
- **Road roughness**: "Nericell" project (Microsoft Research India) - smartphone-based road surface monitoring

### Data Freshness and Not From Web (confirmed via web search)

Research sources (verified March 2026):
- paddock-gp.com - MotoGP dashboard technical breakdown
- motogp.com - Official electronics documentation
- cycleworld.com - Dashboard messaging feature
- autoevolution.com - Flag alert system
- drivemodedashboard.com - DMD2 features and OBD2 plugin
- racechrono.com - Lap timer features
- speedangle.com - Cornering analysis system
- sentiance.com - Mobile crash detection for motorcycles
- realrider.com - Crash detection app
- detechtapp.com - Motorcycle navigation with crash detection
- getmotobit.com - Motorcycle app comparison 2026
- motorcyclistonline.com - PUSH SmartGauge telemetry
- motorift.com - GPS data logger
- aimshop.com - AIM Solo 2 hardware specs
- goprotelemetryextractor.com - Video telemetry overlay

---

## Total Screen Count: ~95 unique data screens/widgets across 15 categories

| Category                    | Count |
| --------------------------- | ----- |
| Speedometer & Core          | 10    |
| KM Splits & Pace            | 9     |
| Lap Timer & Track Day       | 9     |
| G-Force & Acceleration      | 11    |
| Lean Angle & Cornering      | 12    |
| Wheelie & Stunt Detection   | 4     |
| Elevation & Terrain         | 7     |
| Map-Derived Intelligence    | 11    |
| MotoGP-Style HUD            | 9     |
| Safety & Alerts             | 9     |
| Road Surface & Environment  | 7     |
| Trip Analytics & Post-Ride  | 9     |
| Fuel & Range                | 5     |
| Group Ride                  | 4     |
| Future-Ready (OBD2)         | 9     |
| **Total**                   | **~95** |
