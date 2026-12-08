# MYSTIC KHMER — Offline Functional Upgrade 1.1.0

A Flutter Android/iOS offline-first app foundation with expanded interactive workflows, Khmer/English/Chinese UI, local persistence, reading history, favorites and export.

## Added in 1.1.0
- Refactored source into models, services and UI entry point.
- Daily reflection changes by weekday and is localized.
- Searchable Discover catalogue for all eight topics.
- Category-specific input workflows for Five Elements, relationship reflection, Feng Shui space tips, palm observation notes and practical date planning.
- Chinese zodiac 12-year-cycle preview with an explicit Gregorian-year approximation warning around Lunar New Year.
- Birth-date-derived number theme for entertainment/reflection, not a prediction.
- Save readings, view full details, copy results, mark favorites, search history, and delete individual or all readings.
- Profile data and reading history stored locally using SharedPreferences.
- Export profile and history as JSON copied to the device clipboard.
- Local data reset with confirmation.
- Premium feature preview screen (no real billing).
- Expanded widget/unit tests for serialization, persistence, daily content, zodiac preview and app shell.

## Run on Windows / Android Studio
Open this folder in Android Studio, then run in Terminal:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

If `android/` or `ios/` folders are missing, create them once from the project root:

```powershell
flutter create --platforms=android,ios .
```

## Build Android release

```powershell
flutter build apk --release
flutter build appbundle --release
```

APK: `build/app/outputs/flutter-apk/app-release.apk`  
AAB: `build/app/outputs/bundle/release/app-release.aab`

## Current scope — important

This is an expanded **offline functional MVP**, not yet a production-ready fortune-telling platform.

The following remain unimplemented and require a separate verified development phase:
- Authentic Khmer astrology calculations, source references, rule tables, and expert review.
- Exact Chinese zodiac boundary handling using a maintained lunar calendar dataset (current display is only a Gregorian-year approximation and warns about Lunar New Year).
- Verified traditional Five Elements / Feng Shui / auspicious-date calculation engines.
- Backend API, PostgreSQL database, user accounts, authentication and cloud sync.
- AI-generated readings connected to a secured server API (never place secret API keys in the app).
- Actual voice/TTS playback, palm-image analysis, push notifications and admin dashboard.
- Google Play Billing / Apple In-App Purchase verification and subscription management.
- Privacy policy, terms, consent flows, production analytics, crash reporting and security review.

The app clearly labels reflective/entertainment content and does not present it as certain prediction or medical, financial or legal advice. Do not market the current results as verified Khmer fortune calculations.

## Data and privacy
Profile and reading history are stored on the device. JSON export copies the backup text to the clipboard. There is no cloud backup. Clearing app data or uninstalling may remove local records. The reset control permanently clears local SharedPreferences data.

## Dependencies
- Flutter SDK (Dart 3.3+)
- `shared_preferences`
- `intl`
- `cupertino_icons`
