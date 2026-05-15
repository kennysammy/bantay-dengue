# BANTAY-DENGUE

**Tagline:** Learn. Prevent. Protect.

BANTAY-DENGUE is a Flutter + Firebase mobile app for dengue awareness, prevention, sanitation tracking, symptom monitoring, and community engagement in the Philippines.

![UI Preview](docs/ui_preview_screenshot.png)

## Implemented stack
- Flutter (Clean Architecture + feature-based MVVM with Riverpod)
- Firebase Auth (Email/Password + Google Sign-In)
- Cloud Firestore + Firebase Storage + Firebase Cloud Messaging
- Google Maps (`--dart-define=MAPS_API_KEY=...`)
- SharedPreferences local cache
- fl_chart + Lottie
- Multilingual: English, Filipino, Hiligaynon

## Firebase project and app IDs
- Firebase project id: `bantay-dengue`
- Android applicationId: `ph.panalipod.bantaydengue`
- iOS bundle id: `ph.panalipod.bantaydengue`

## Quick setup
1. Install Flutter stable.
2. Run `flutter pub get`.
3. Configure Firebase with FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure --project=bantay-dengue --android-package-name=ph.panalipod.bantaydengue --ios-bundle-id=ph.panalipod.bantaydengue
   ```
4. Add `android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist`.
5. Run:
   ```bash
   flutter run --dart-define=MAPS_API_KEY=YOUR_KEY
   ```

### Maps key wiring
- Dart: `const mapsApiKey = String.fromEnvironment('MAPS_API_KEY')`
- Android: `AndroidManifest.xml` uses `${MAPS_API_KEY}` meta-data and `android/app/build.gradle` manifest placeholder.
- iOS: `AppDelegate.swift` reads `MAPS_API_KEY` environment variable and calls `GMSServices.provideAPIKey(...)`.

## Feature modules
- Splash (animated mosquito shield + tagline + auth redirect)
- Auth (login/register/forgot password)
- Home Dashboard (profile, points, awareness level, weather service stub, tips, alerts)
- Lifestyle Risk Evaluation (stepper, scoring, recommendations, save to Firestore)
- Health Symptom Assessment (disclaimer, severe alerts, emergency actions, photo upload)
- Mosquito-Prone Area Mitigation (cleanup checklist, before/after uploads, points, badges)
- Dengue Awareness Campaign (facts, myth vs fact, trivia, posters)
- Notifications (FCM + Firestore feed + topic subscription)
- Maps (hospitals, health centers, hotspots, flood-prone areas via Firestore)
- In-app Admin dashboard (role-gated via Firestore user role or custom claims)

## Firestore collections
- `users`
- `assessments`
- `symptoms`
- `cleanup_tasks`
- `leaderboard`
- `notifications`
- `trivia`
- `badges`
- `barangays`

## Security
- Firestore rules: `firebase/firestore.rules`
- Storage rules: `firebase/storage.rules`
- Includes user isolation, admin role enforcement, public read collections, upload type/size/path constraints.
- Basic anti-spam/throttling: client-side `ActionThrottler` utility + rules pattern extension points.

## Emulator/dev flow
```bash
firebase emulators:start --only auth,firestore,storage
flutter run --dart-define=MAPS_API_KEY=TEST_KEY
```

## Deployment
- Android: `flutter build appbundle --dart-define=MAPS_API_KEY=YOUR_KEY`
- iOS: `flutter build ios --dart-define=MAPS_API_KEY=YOUR_KEY`

## Notes
- Medical disclaimer is shown in Health Symptom Assessment:
  > This application does not diagnose dengue. Please seek professional medical assistance.
- Weather card uses a service abstraction with mock/stub data and TODO for real API integration.
- Lottie file in `assets/lottie/mosquito_shield.json` is a minimal placeholder animation.
