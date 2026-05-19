# Play Store Listing — MotoTrace

Copy/paste sources for the Play Console "Main store listing" page. Update before submission as needed.

## App name (max 30 chars)

```
MotoTrace
```

## Short description (max 80 chars)

```
MotoGP-style ride dashboard. Speed, lean, splits, route map. All on-device.
```

(78 chars)

## Full description (max 4000 chars)

```
MotoTrace turns your phone into a motorcycle ride dashboard inspired by MotoGP rider screens. Mount it on your bike and get a clean, race-style view of every ride.

WHAT YOU SEE WHILE RIDING

• Live speedometer with max and average
• Lean-angle gauge with left and right peak hold
• G-force display — longitudinal (accel/brake) and lateral (turn)
• Distance and trip timer
• Configurable split times — 500 m, 1 km, 2 km, 5 km, or 10 km
• Live delta vs. previous split, flashing for ten seconds
• OpenStreetMap with your live GPS trail

TAGGED ROUTES

Save a regular route — your daily commute, a favorite hill loop — and MotoTrace will compare today's splits against your average for that route, in real time.

RIDE HISTORY

Every ride is saved automatically. Open any past ride to see:
• Full route on a map, color-coded by speed
• Distance, duration, max and average speed
• Maximum lean angles
• Maximum G-force
• Speed graph over the whole ride
• Per-kilometer split times

PRIVATE BY DESIGN

• Everything stays on your phone. No accounts, no cloud sync, no analytics.
• No advertising. No tracking SDKs.
• Uninstall to permanently delete all ride data.

REQUIREMENTS

• Android 5.0 or newer
• GPS-capable phone (almost all modern phones)
• Mount your phone securely before riding — never operate it in motion

MotoTrace is a tool for riders who want to understand their riding. It is not a substitute for safe riding practices. Always wear adequate gear and ride within your limits.
```

## What's new (release notes for v1.0.0)

```
First release of MotoTrace.

• Live ride dashboard with speed, lean angle, G-force, and splits
• OpenStreetMap with live GPS trail
• Tagged routes with split comparison against your average
• Full ride history with speed-colored route maps
• 100% on-device — no accounts, no cloud, no tracking
```

## App category

Auto & Vehicles  ·  (Alternative: Sports / Health & Fitness — Auto & Vehicles is the best fit)

## Content rating

Tap "Start questionnaire" in Play Console; expected outcome: **Everyone**. The app contains no violence, sexual content, profanity, gambling, or user-generated content.

## Tags / search keywords (Play Console "Tags" field)

motorcycle, riding, dashboard, GPS tracker, speedometer, lean angle, splits

## Contact details

- **Email:** sun.gireesh@gmail.com
- **Privacy policy URL:** https://gireeshs22.github.io/MotoTrace/privacy_policy.html  *(enable GitHub Pages on the MotoTrace repo, source = `docs/` folder on `main` or `develop` branch)*
- **Website:** (optional) leave blank or use the GitHub repo URL

## Data Safety form — answers

| Question | Answer |
|---|---|
| Does your app collect or share any of the required user data types? | Yes |
| What data is collected? | **Location** → Precise location (and Approximate location, since precise implies it) |
| Why is location collected? | App functionality (recording the ride) |
| Is location data shared with third parties? | No |
| Is data collected encrypted in transit? | N/A — data is not transmitted off the device |
| Can users request data deletion? | Yes — uninstalling the app deletes all data |
| Do you collect any other data? | No |

> Note: MotoTrace does NOT request `ACCESS_BACKGROUND_LOCATION`. Recording during a locked screen is handled via a foreground service with a visible notification, which does not trigger Google's separate background-location review.

## Required graphic assets to upload

- **App icon:** 512×512 PNG (already at `assets/icon/icon.png` — verify it's 512×512 before upload)
- **Feature graphic:** 1024×500 PNG/JPG (you need to create this — a banner showing the dashboard or a stylized brand image)
- **Phone screenshots:** at least 2, recommended 4–8, 16:9 or 9:16, min 320 px on the short side. Capture during a real ride: home hub, active dashboard, map, ride detail, splits page.
- **(Optional) 7-inch tablet screenshots, 10-inch tablet screenshots** — only if you want tablet placement
- **(Optional) Promo video** — YouTube URL

## Release tracks (recommended order)

1. **Internal testing** — invite 2-3 people, ride for a few days
2. **Closed testing** — wider group of riders if you have one
3. **Open testing** (or skip to Production)
4. **Production**
