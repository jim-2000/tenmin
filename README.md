# Notice 101

A single-screen Flutter notice board for students. Unread notices stand out. Tapping a notice opens it in place and marks it read straight away. The read state is kept after the app restarts.

## Screenshots

| Notices (light) | Notices (dark) | Expanded notice | Settings |
| :---: | :---: | :---: | :---: |
| ![](docs/screenshots/notices_light.png) | ![](docs/screenshots/notices_dark.png) | ![](docs/screenshots/notice_expanded.png) | ![](docs/screenshots/settings.png) |

| Loading | Empty | Error | Bangla |
| :---: | :---: | :---: | :---: |
| ![](docs/screenshots/loading.png) | ![](docs/screenshots/empty.png) | ![](docs/screenshots/error.png) | ![](docs/screenshots/bangla.png) |

 
## Features

1. **Notice feed:**
   - 12 mock notices.
   - Unread notices have a "New" pill, a bold title, a tinted card and a semantics label, so colour is never the only signal.
2. **Tap to expand:** the card opens in place and is marked read optimistically.
3. **Mark all read:** optimistic, like single reads.
4. **Kind rollback:** if a save fails, only the affected cards go back to unread, and a snackbar offers **Retry**.
5. **Double-tap guard:** a notice whose save is still in flight cannot be marked again.
6. **States:**
   - A skeleton while loading (5 s mock delay).
   - An Empty view.
   - An Error view with Retry.
7. **Filters and refresh:**
   - Pull to refresh.
   - Filter chips: All, Unread, Exams, Classes, General.
   - An unread count badge in the app bar.
8. **Language and theme:**
   - English and Bangla through easy_localization; numbers and dates follow the language.
   - Light, dark and system theme.
9. **Developer switches:** shown in Settings when `Env.isDev` is true.
   - Fail the next load.
   - Fail the next save.
   - Return an empty list on the next load.

## Architecture & Code Structure

Feature-first clean architecture. Each feature has `data`, `domain` and `presentation` layers. Screens never import the data layer. The domain declares the providers, and `main.dart` plugs in the data implementations through overrides.

```
lib/
├── main.dart                     # Bootstraps localization, Hive and ProviderScope overrides
├── app.dart                      # MaterialApp.router with theme and locale
├── env.dart                      # appName, appDescription, isDev
├── core/
│   ├── localization/             # AppString keys, locales, relative time
│   ├── network/
│   │   ├── url_container.dart    # Every API path in one place
│   │   └── dio_factory.dart      # Dio setup with interceptors
│   ├── router/                   # go_router routes: / and /settings
│   ├── storage/                  # Hive box for read flags
│   ├── theme/                    # AppColors, AppDimension, light/dark themes, theme mode
│   └── widgets/                  # Skeleton, StateView (shared UI)
├── mock_server/
│   ├── fake_notice_api.dart      # Plain fake backend with delays and fail-once switches
│   ├── fake_notice_interceptor.dart  # Routes Dio requests to the fake API
│   └── fake_api_exception.dart
└── features/
    ├── notices/
    │   ├── data/
    │   │   ├── sources/          # Remote (Dio) and local (Hive) sources
    │   │   ├── notice_repository_impl.dart  # Merges local read flags, maps errors
    │   │   └── notice_data_module.dart      # Provider overrides for main.dart
    │   ├── domain/
    │   │   ├── entities/         # Notice, NoticeFeed, LocalizedText (freezed)
    │   │   ├── notice_repository.dart       # Contract + provider
    │   │   ├── notice_failure.dart
    │   │   └── mock_api_switch.dart         # Contract for dev switches
    │   └── presentation/
    │       ├── controllers/      # NoticesController, filters, expanded id, save failures
    │       ├── screens/          # NoticesScreen
    │       └── widgets/          # app_bar, card, filters, list, states
    └── settings/
        └── presentation/         # Settings page, option sheet, dev switches
```

### Architectural Highlights

- **Optimistic updates with per-id rollback:**
  - `NoticesController` flips `isRead` first and saves after.
  - On failure it reverts only the ids that it changed.
  - A `_pending` set blocks double taps while a save is in flight.
- **One-shot failure events:** `SaveFailureEvents` uses identity equality, so two identical failures still show two snackbars. The screen listens with `ref.listen`.
- **Read state survives restart:** read flags live in a Hive `Box<bool>` keyed by notice id. They are merged over the server value when the feed loads.
- **Realistic mock:**
  - All calls go through Dio.
  - `FakeNoticeInterceptor` answers requests from `FakeNoticeApi`, so swapping in a real backend only means removing the interceptor.
- **No nested widgets:** the UI is split into small, single-purpose widget classes.

## Quick Start: How to Run the App

Requires Flutter 3.47+ / Dart 3.13+.

### 1. Install and generate code

```bash
flutter pub get
dart run build_runner build -d
```

### 2. Run

```bash
flutter run
```

To hide the developer switches, set `isDev` to `false` in `lib/env.dart`.

### 3. Analyze

```bash
flutter analyze
```

## Packages Used

| Package | Version | Purpose |
| --- | --- | --- |
| flutter_riverpod / riverpod_annotation | ^3.5.0 / ^4.0.8 | State management with code generation |
| go_router | ^18.2.0 | Routing (notices and settings) |
| dio | ^5.11.1 | HTTP client; the mock server plugs in as an interceptor |
| freezed / json_serializable | ^4.0.3 / ^6.15.2 | Immutable entities and JSON parsing |
| hive_ce / hive_ce_flutter | ^2.25.0 / ^2.6.2 | Local storage for read flags |
| easy_localization | ^3.0.8 | English and Bangla translations |
| intl | ^0.20.3 | Localized numbers and dates |

## Known Limitations & Assumptions

1. **Mock backend only:** there is no real server. The data comes from `assets/mock/notices.json`, and changes are kept in memory for the current session.
2. **Optimistic read state wins:** a notice marked read on the device stays read, even if a later server response says it is unread.
3. **Attachments:** links are shown as a tile but not opened (no `url_launcher`).
4. **With more time:**
   - Pagination.
   - Unit and widget tests for the controller and the screen.
   - A real API with sync of offline reads.
   - Golden tests for both themes.
   - Integration tests on a device.

## AI Prompt Log

The whole project was built with Claude Code (Claude Opus) as a pair programmer. I set the requirements and design rules, reviewed every change, and committed manually step by step.

| # | Prompt (summary) | Result |
| --- | --- | --- |
| 1 | Shared the assessment brief PDF: "build the whole system with AI with proper system design." | Read the brief and proposed a clean architecture plan and folder structure |
| 2 | 12 notices (add 7), 5 s delay, ISO `published_at`, `env.dart` (appName, appDescription, isDev), Hive storage, `UrlContainer` for all URLs, no nested widgets, single-line comments | Built the data, domain and presentation layers, the mock API and the Hive persistence |
| 3 | "Dark theme looks bad. Settings as a page, not a bottom sheet. Rename LocaleKeys → AppString, app_spacing → AppDimension, remove app_palette. Why is mock inside data?" | Hand-built light/dark color schemes, a Settings route, the renames, and the mock moved out of data |
| 4 | "Remove DTOs, use `lib/mock_server/`." | Entities parse JSON directly; the fake backend lives in `lib/mock_server/` |
| 5 | "Make the notice card more attractive, add more padding." | New card design: "New" pill, category icon, meta line, attachment tile |
| 6 | Shared a reference screenshot: "Make the Settings screen like this." | Grouped "Preferences" card with icon rows, values and chevrons; dev switch group |
| 7 | "Give me 15 commits in sequence with working time." | A commit plan, replayed in a temp worktree to check that `flutter analyze` is clean at every step |

Every step was checked with `flutter analyze` and visual previews in light and dark mode.
