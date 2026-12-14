# NOURISH 0.7.0 — Apple integration setup

## 1. Install on iPhone and iPad
Open https://shootermcgavin0021.github.io/Nourish/ in Safari. Share → Add to Home Screen → enable Open as Web App if available → Add. Use the same installation for your logs. A separate Safari tab or installed web app can have a separate storage container; check with sample data first. Do not clear site data. Export a local backup before upgrading and an encrypted Wellness backup separately.

## 2. Launcher and Command Center
Import NOURISH-Launcher.cherri into your Cherri compiler, compile and install the resulting shortcut on each device. It uses the same menu/openURL syntax as the previous launcher; it has not been compiled or signed here. If an older NOURISH shortcut already exists, rename it as a backup or replace it deliberately. Add Run Shortcut → NOURISH to your existing Command Center. Keep existing Action Button and Back Tap assignments unchanged. For an individual shortcut without Cherri, create a shortcut, add URL (one of the links below), then Open URLs. Give it a descriptive name. Add to Home Screen or invoke via Siri. A web link may open Safari rather than the installed PWA depending on the device; verify data consistency first.

- Today's meals: https://shootermcgavin0021.github.io/Nourish/#today
- Tonight's recipe: https://shootermcgavin0021.github.io/Nourish/#tonight
- Workout: https://shootermcgavin0021.github.io/Nourish/#fitness-today
- Quick water: https://shootermcgavin0021.github.io/Nourish/#quick-water
- Quick grocery: https://shootermcgavin0021.github.io/Nourish/#quick-grocery
- Briefing: https://shootermcgavin0021.github.io/Nourish/#briefing
- Health: https://shootermcgavin0021.github.io/Nourish/#health
- Apple Center: https://shootermcgavin0021.github.io/Nourish/#apple

Opening a quick link never automatically changes data. Confirm each entry inside the app. Household changes still need manual synchronization.

## 3. Optional Apple Health water shortcut
On an Apple device with Health and the Log Health Sample action, create a separate shortcut named **NOURISH - Water**. Add a confirmation (Choose from Menu or Show Alert with cancel). On confirmation: Log Health Sample → Water → 16.9 US fl oz (or about 500 mL if only mL is available) → current date/time. Then URL → the quick-water URL above → Open URLs. Grant write permission only if you want the shortcut to log in Health. On the webpage tap Confirm +1 bottle for the same bottle. If the Health step fails or permission is denied, the webpage does not know. Verify Health and avoid rerunning for the same bottle. There is no automatic reconciliation. On Watch some actions may require iPhone or be unavailable; do not assume direct PWA or Health access.

## 4. Daily briefing
Open the briefing route → Copy briefing. Create another Shortcut with Get Clipboard → Speak Text. Select your preferred voice; on devices where available use English (South Africa), Voice 1, rate midpoint, pitch maximum and Wait Until Finished. This reads whatever text is in your clipboard; use it only after copying today's briefing. It is not a background data fetch. Add optional time-of-day automations that open the relevant URL (breakfast, lunch, dinner, gym etc.) using the Shortcuts app; configure times and Run Immediately/confirmation settings as available. The app cannot schedule native alarms itself.

## 5. Calendar
Apple Center → select start date and meal times → Download 7-day calendar. Open the .ics file in an app supporting calendar import (e.g. Calendar on Mac; on iPhone/iPad import support varies by file-opening path). Review the events and choose a private or shared family calendar. These are floating local times and one-time snapshots. Reimport may duplicate events. No background edits or automatic synchronization.

## 6. Optional private health snapshots (sample data only)
Direct HealthKit access requires native capabilities and permissions; the PWA cannot query Health or Apple Watch. You can manually enter values. Alternatively, on your device use Find Health Samples in Shortcuts, filter to the relevant date, select the intended measurement and explicitly convert to the required unit. Construct Text or Dictionary JSON and copy it. In NOURISH, unlock the appropriate local vault → Daily → select the matching date → paste into the snapshot field → Review and fill form → verify → Save this day. This is a single-day form helper, not a full Health export or automatic import. No data is saved before explicit review. Avoid copying private values on shared devices; clear the clipboard after use. Never place values in links.

Example (fictional): `{"date":"2026-12-14","measurements":{"weight":150,"pulse":70,"sleep":7.5,"oxygen":98,"water":60}}`

Allowed fields and units: weight lb, pulse bpm (resting), sleep hours, oxygen percent (98 not 0.98), water US fl oz (daily total), waist inches, fat percent. Do not combine conflicting samples without reviewing; no BP import here. The existing form supports manual BP. Keep using sample data pending security review. A snapshot will not change existing saved records until the form is saved.

## 7. Limits
No automatic Apple Health or Watch sync, native notifications, native widget, direct iCloud sync, or secure audit. Supabase setup remains required for household sync. This build does not include live retailer pricing. The source ZIP never contains actual health data. Health vaults remain local and separate from ordinary backups.
