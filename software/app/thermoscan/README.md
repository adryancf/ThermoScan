# ThermoScan (`thermoscan`)

Flutter mobile client for ThermoScan.

## Structure

```text
lib/
├── core/       # API config, Dio client, GoRouter guards, secure storage, theme, shared widgets
├── features/
│   ├── auth/       # Splash, login, mandatory password change, session state
│   ├── companies/  # System Admin company & Manager management
│   ├── modules/    # Modules list, installation wizard, overview, thermal/electrical tabs, cleanings, PDF report
│   ├── profile/    # Own profile & password management
│   └── users/      # Manager user & client administration
└── main.dart
```

## Development Commands

```bash
flutter pub get       # Install dependencies
flutter analyze       # Static analysis
flutter test          # Run tests
flutter run           # Run on connected device / emulator
```

To override the backend URL:

```bash
flutter run --dart-define=API_BASE_URL=http://<HOST_IP>:8080/api/v1
```

## Building & Serving APK (`Makefile`)

Run `make help` in this directory for shortcuts:

- `make apk` — Build release APK (all ABIs).
- `make apk-arm64` — Faster release APK for ARM64 Android devices.
- `make run-apk-arm64` — Build ARM64 APK and start a local HTTP server to download it on a phone.
