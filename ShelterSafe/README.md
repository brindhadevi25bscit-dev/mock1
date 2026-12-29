# ShelterSafe

**ShelterSafe** is a modern, offline-first **Flutter** mobile application (Android & Web) built with Material 3 for disaster safety, emergency shelter awareness, interactive learning, quizzes, checklists, and verified India emergency contacts.

## Features

- **Welcome Screen & Custom Artwork**: Features the custom ShelterSafe logo emblem (`assets/images/app_logo.jpg`), shelter welcome illustration (`assets/images/welcome_hero.jpg`), offline-ready badge, and light/dark theme toggle.
- **User Registration & Login**: Offline-first accounts with salted SHA-256 password hashing (`crypto` + `shared_preferences`), input validation, region selection, guest emergency access, and sign out.
- **Modern Home Dashboard**: SOS quick-call strip (`112`), animated Preparedness Readiness Ring, quick access tiles, disaster safety categories grid, daily safety tip, and quiz stats card.
- **Shelter Information Page**: Why emergency shelters matter, 6 shelter types, 8 basic facilities, 72-hour emergency kit preparation guide, shelter Do's & Don'ts, and practical real-life examples.
- **5 Disaster Safety Guides** *(with custom vector illustrations & Before / During / After tabs)*:
  - Flood Safety Guide
  - Earthquake Safety Guide
  - Cyclone Safety Guide
  - Fire Safety Guide
  - Landslide Safety Guide
- **Topic-wise Learning Hub**: 7 structured modules with core lessons, practical examples, Important Points, Key Takeaways, bookmarks, and completion tracking.
- **Interactive MCQ Quiz**: 36 questions across all categories plus a full mixed challenge, instant feedback explanations, **Correct Answers / Incorrect Answers / Total Score** summary, answer review, and persisted history.
- **Quick Reference & Checklists**: Golden Rules at a glance and 5 interactive emergency checklists with progress tracking, Reset option, and Add/Delete Custom Items.
- **About & Verified Emergency Contacts**: Official India helplines (`112`, `1078`, `1070`, `1077`, `101`, `108`, `100`, NDRF, NDMA, `1098`, `181`, `1033`, `139`) with state/region selector, category filter, one-tap call, and copy-to-clipboard.
- **Responsive Design**: Adaptive `NavigationBar` on phones and `NavigationRail` on tablet/desktop web, with Light & Dark Material 3 themes.

## Getting Started (Requires Flutter SDK 3.33+)

```powershell
cd ShelterSafe
flutter create . --platforms=android,web   # Generates default launcher icons/Gradle wrapper if needed
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080      # Web preview
flutter run                                # Connected Android device / emulator
flutter build apk --release                # Release APK
```

> **Note:** Flutter SDK was not installed in the authoring environment, so `flutter pub get`, `flutter analyze`, and `flutter test` have not been executed yet. Run them on a machine with Flutter SDK 3.33+ installed.

## Project Structure

```text
ShelterSafe/
├── assets/images/          # Generated app logo & welcome hero illustration
├── android/                # Android platform configuration
├── web/                    # Web PWA configuration
├── lib/
│   ├── main.dart           # Entry point & splash/session routing
│   ├── theme/              # Material 3 light & dark themes + responsive helper
│   ├── models/             # Strongly typed data models
│   ├── data/               # Verified disaster guides, shelters, lessons, MCQs, contacts
│   ├── services/           # Offline-first AppState (SharedPreferences + salted SHA-256)
│   ├── utils/              # Safe dialer, clipboard & URL launcher helpers
│   ├── widgets/            # CustomPainter vector illustrations, logo, progress ring
│   └── screens/            # All application screens
└── test/widget_test.dart   # Data integrity, auth flow, and welcome screen tests
```

## Official Safety Sources Referenced

- **NDMA India** — https://ndma.gov.in
- **SACHET Alert Portal** — https://sachet.ndma.gov.in
- **ERSS 112 India** — https://112.gov.in
- **NIDM India** — https://nidm.gov.in
