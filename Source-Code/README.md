# SCORELY

A Flutter mobile application built with Dart (Android target).

## Project Structure

```text
lib/
├── main.dart                     # App entry point & service initialization
├── app.dart                      # ScorelyApp root widget & navigation shell
├── core/
│   ├── constants/
│   │   └── app_constants.dart    # App name, version, DB & storage keys
│   ├── theme/
│   │   └── app_theme.dart        # Material 3 light & dark themes
│   └── utils/
│       └── formatters.dart       # Shared formatting utilities
├── models/                       # Data models (upcoming phases)
├── providers/
│   └── app_state_provider.dart   # App-level state (navigation, theme mode)
├── repositories/                 # Data repositories (upcoming phases)
├── services/
│   ├── database_service.dart     # SQLite database initialization (sqflite)
│   └── preferences_service.dart  # SharedPreferences wrapper
├── screens/
│   ├── home_screen.dart          # Home tab
│   ├── scores_screen.dart        # Scores tab
│   ├── analytics_screen.dart     # Analytics tab
│   └── settings_screen.dart      # Settings tab (theme mode selector)
└── widgets/
    └── empty_state_view.dart     # Reusable empty-state widget
```

## Dependencies

- `provider` — state management
- `shared_preferences` — key-value local settings persistence
- `sqflite` & `path` — local SQLite database
- `intl` — date and number formatting
- `uuid` — unique record IDs
- `fl_chart` — charts and analytics
- `flutter_launcher_icons` *(dev)* — optional app icon generation from `../assets/icon.png`

## Common Commands

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
