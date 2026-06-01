# Islamic Lifestyle App

Flutter MVP foundation for an Islamic lifestyle mobile application based on the BRD dated 01-Jun-2026.

## Implemented mobile foundation

- Prayer dashboard with AlAdhan prayer times API, next prayer, countdown, calculation method, Asr method support, and Athan reminder toggles.
- Quran screen with surah browsing, Quran API loading, Arabic reading view, font sizing, bookmarks, and audio-player placeholder.
- Qibla screen with manual location, Qibla bearing calculation, distance to Makkah, and compass-style UI.
- Azkar and Dua categories with Arabic text, translations, repetition counts, and completed state.
- Tasbih counter with selectable dhikr phrase, target count, count action, and reset.
- Hijri calendar/events screen with major Islamic event reminders represented in the UI.
- Settings screen for guest profile preferences, language, dark mode, prayer settings, and privacy/account placeholders.

## Run

```powershell
flutter pub get
flutter run
```

For Chrome:

```powershell
flutter run -d chrome
```

## Verify

```powershell
flutter analyze
flutter test
```

## Next BRD implementation steps

- Add persistent storage for settings, bookmarks, Tasbih history, and cached prayer times.
- Add GPS permissions, location lookup, and compass sensor integration.
- Add local notifications and Athan audio scheduling.
- Add licensed Quran translation/audio sources and background playback.
- Add authentication, backend API, admin panel, analytics, and content management.
