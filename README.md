# Accenture Mobile Challenge

A task management mobile application built with Flutter, following Clean Architecture principles.

## Overview

This app allows users to create, organize, and manage tasks grouped by categories. It supports dark mode, feature flags via Firebase Remote Config, and is built for both Android and iOS.

## Architecture

The project follows **Clean Architecture** with four well-defined layers:

```
lib/
├── domain/          # Entities, value objects, gateway interfaces
├── application/     # Use cases (business logic)
├── infrastructure/  # Gateway implementations, mappers, local DB (SQLite)
└── ui/              # Pages, controllers (ChangeNotifier), helpers
```

## Tech Stack

- **Flutter** — cross-platform UI framework
- **SQLite** (sqflite) — local persistence
- **Firebase Remote Config** — feature flags
- **Provider** — state management
- **Clean Architecture** + **Gitflow** — project structure and branching strategy

## Getting Started

### Prerequisites

- Flutter SDK `>=3.12.2`
- Android Studio / Xcode for device builds
- A Firebase project (free Spark plan is enough)

### Firebase setup

Firebase config files are excluded from version control (they contain API keys). You need to add them before building.

**1. Copy the example files**

```bash
cp android/app/google-services.json.example android/app/google-services.json
cp ios/Runner/GoogleService-Info.plist.example ios/Runner/GoogleService-Info.plist
cp lib/firebase_options.dart.example lib/firebase_options.dart
```

**2. Replace placeholder values with your own**

Go to the [Firebase console](https://console.firebase.google.com), create or select a project, register an Android app (`com.example.accentureMobileChallenge`) and an iOS app (`com.example.accentureMobileChallenge`), then download the config files and overwrite the copies above. For `firebase_options.dart`, copy the values from those files (or re-run `flutterfire configure`).

### Run locally

```bash
flutter pub get
flutter run
```

### Run tests

```bash
flutter test --no-pub
```

### Build artifacts

Pre-built artifacts for testing are available in the [`packages/`](packages/) directory:

| Platform | File | Type |
|----------|------|------|
| Android  | `packages/app-debug.apk` | Debug APK |
| iOS      | `packages/Runner.ipa` | IPA (development signed) |

## CI / CD

GitHub Actions pipeline defined in [`.github/workflows/ci.yml`](.github/workflows/ci.yml).

Triggers on all Gitflow branches (`feature/**`, `develop`, `release/**`, `hotfix/**`, `main`) and on pull requests to integration branches. Each run:

1. Verifies code formatting (`dart format`)
2. Runs static analysis (`flutter analyze`)
3. Runs the full unit test suite (`flutter test`)

---

## Technical Questions

### What were the main challenges?

The main challenge was being expected to work with Ionic instead of Flutter, since Ionic is not as mature or developer-friendly a platform as Flutter. Flutter offers a richer ecosystem, better tooling, and a more consistent development experience, which made it the right choice to deliver a quality result within the time constraints of this challenge.

### What performance optimization techniques did you apply and why?

Two key decisions were made to optimize performance:

1. **Pagination** — tasks are loaded in pages (default page size: 20) rather than fetching the entire list at once. This keeps memory usage low and ensures the UI remains responsive regardless of how many tasks exist in the database.

2. **Flutter as the development platform** — beyond UI rendering performance (60/120 fps via Skia/Impeller), choosing Flutter reduced development time significantly and will lower the long-term maintenance cost compared to a hybrid web-based approach.

### How did you ensure code quality and maintainability?

Two complementary practices were applied:

1. **Unit tests** — 190 tests covering domain entities, value objects, infrastructure mappers, all use cases, UI helpers, and controllers. Tests use manual fake gateway implementations (no mocking framework needed) to keep the test suite fast and dependency-free.

2. **GitHub Actions CI pipeline** — every push and pull request on any Gitflow branch automatically runs formatting checks, static analysis, and the full test suite, ensuring broken code can never reach a protected branch undetected.
