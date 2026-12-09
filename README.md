# ThermoScan

ThermoScan is a system for monitoring photovoltaic panels and detecting thermal hotspots. It uses a thermal sensor to scan the panel, measures electrical data, and aims to clean affected areas automatically with a targeted water jet.

A mobile app lets users view measurements and monitor the system. The embedded device sends data to cloud services for storage and access through the app.

## Repository structure

- `software/backend/` — Go REST API and PostgreSQL schema/migrations.
- `software/app/` — Flutter mobile application.
- `firmware/` — ESP32 firmware for sensors, hotspot detection, and cleaning control.
- `hardware/` — Electrical schematics, PCB files, and 3D models.
- `docs/` — Requirements, Postman collections, context, and technical report.
- `dist/` — Prebuilt Android APK (`dist/thermoscan.apk`).

## Running the Backend Locally

You only need **Docker** (with Docker Compose) and `make` installed — no local Go or PostgreSQL installation is required.

```bash
# 1. Start PostgreSQL, API (:8080) and Mailpit (:8025)
make up

# 2. (Optional) Populate the database with base users + System Admin
make seed
```

`make up` does **not** seed or reset the database automatically, so your existing data is preserved across restarts. When you run `make seed` (which executes `software/backend/db/seed_local.sql`), the following local accounts are created/configured with password **`teste123`**:

| Role | Email | Password |
| --- | --- | --- |
| System Admin | `admin@thermoscan.local` | `teste123` |
| Manager | `manager@test.local` | `teste123` |
| Technician | `tech@test.local` | `teste123` |
| Client | `client@test.local` | `teste123` |

Other useful commands from the repository root (`make help` for the full list):

- `make down` — Stop the local containers (keeps the database volume).
- `make logs` — Follow container logs.
- `make status` — Check container status.
- `make reset-db` — Wipe operational data/companies and re-apply the local seed.

## Mobile App (Android APK)

A prebuilt Android APK is available at [`dist/thermoscan.apk`](dist/thermoscan.apk).

To connect the app to your local backend:
1. Install `dist/thermoscan.apk` on an Android device on the **same Wi-Fi/LAN** as the PC running `make up`.
2. On the **Login** screen, tap the **Server Connection Settings** icon in the top-right corner.
3. Set the Server Address to `http://<PC_IP>:8080/api/v1` (replace `<PC_IP>` with your PC's local IP, e.g. `http://192.168.1.100:8080/api/v1`) and save.
