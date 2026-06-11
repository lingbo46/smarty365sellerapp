# Smarty365 Mobile

Production-oriented Flutter app for Smarty365 Android and iOS.

The existing `../app` folder is the high-fidelity UI prototype and should stay
as a product/API reference. This folder is the new app codebase.

## Structure

```text
lib/
├── main.dart
├── app/                  # App root, environment, router, shell
├── core/                 # Theme tokens and shared widgets
├── data/
│   ├── api/              # Dio, token storage, interceptors
│   ├── models/           # Plain Dart domain models
│   └── repositories/     # Mock/real business repositories
├── features/
│   ├── auth/
│   ├── workbench/
│   ├── shipment/
│   ├── copilot/
│   ├── service_center/
│   ├── scanner/
│   └── settings/
└── l10n/                 # ARB translation files
```

## Current capabilities

- Riverpod 3 state management.
- go_router route shell and protected login flow.
- Dio API client with bearer-token interceptor.
- flutter_secure_storage token store.
- local_auth entry point for Face ID / Touch ID.
- mobile_scanner route for QR/barcode scanning.
- Shipment list with repository-backed filters:
  carrier, carrier-dependent service, sender country, recipient country.
- Printer settings page with editable default printer, paper, copies, and
  routing preferences.
- Android camera permission and iOS camera / Face ID usage descriptions.

## Run

```sh
flutter pub get
flutter run
```

The app currently uses mock repositories. When the API is ready, replace the
repository implementations under `lib/data/repositories/` or switch them through
`AppEnvironment.current`.

## Verified

```sh
dart analyze
flutter test --no-pub
```

Android debug build is blocked in this workspace by local Java/Gradle path
resolution around the parent folder name. Dart and widget tests pass; run a
native build from an ASCII-only checkout path or a configured Android Studio
environment.
