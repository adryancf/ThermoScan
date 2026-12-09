# ThermoScan Mobile App

Flutter mobile client for ThermoScan, located in [`thermoscan/`](thermoscan/).

## Overview

Role-based mobile application supporting:
- **System Admin:** company registration and Manager password resets.
- **Manager:** company users/clients management, module access control, and monitoring.
- **Technician:** 5-step module installation wizard, calibration/configuration, manual scans/cleanings, and monitoring.
- **Client:** module monitoring, thermal/electrical (INA228) history, cleaning logs, PDF reports, and alert preferences.

## Stack

- **Flutter / Dart** (`Material 3`)
- **State:** `flutter_riverpod`
- **Routing:** `go_router`
- **HTTP:** `dio` (with automatic JWT injection and refresh rotation)
- **Storage:** `flutter_secure_storage`

## Quick Start

A prebuilt Android APK is available at `dist/thermoscan.apk` (at the repository root). To point the installed app to a local backend, open the **Login** screen, tap the **Server Connection Settings** icon in the top-right corner, and set `http://<PC_IP>:8080/api/v1`.

To run from source:

```bash
cd software/app/thermoscan
flutter pub get
flutter run
```

By default, the app connects to `http://10.0.2.2:8080/api/v1` on Android Emulator and `http://localhost:8080/api/v1` on Desktop/Web/iOS Simulator. To point to another backend:

```bash
flutter run --dart-define=API_BASE_URL=http://<HOST_IP>:8080/api/v1
```

See [`thermoscan/README.md`](thermoscan/README.md) for APK build and test commands.
