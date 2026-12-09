# ThermoScan Backend

Go REST API for ThermoScan, managing authentication, multi-tenant company access control, photovoltaic module configuration, device telemetry (MLX90640 + INA228), and cleaning history.

## Stack

- **Language:** Go (`1.27` in Docker)
- **Router:** Chi (`v5`)
- **Database:** PostgreSQL `16` (`pgx/v5` + `sqlc`)
- **Auth:** JWT access tokens (`HS256`, 2h TTL) + rotating refresh tokens (30d TTL) + `bcrypt`

## Structure

```text
software/backend/
├── cmd/api/            # Entrypoint and HTTP server startup
├── db/                 # schema.sql, migrations/, queries/, seed_local.sql, clean.sql
├── internal/
│   ├── auth/           # Login, JWT/refresh tokens, password change, middleware
│   ├── bootstrap/      # Auto-migrations and initial System Admin creation
│   ├── company/        # System Admin company & default Manager management
│   ├── config/         # Environment variable loader
│   ├── db/             # sqlc-generated queries
│   ├── httpapi/        # Chi router setup and integration tests
│   ├── httpjson/       # JSON response/error helpers
│   ├── module/         # Modules, inspections, telemetry, power readings, cleanings, alerts
│   └── user/           # Company users & clients management
└── Makefile            # Local build, Docker, DB seed/clean, and test commands
```

## Main API Groups (`/api/v1`)

- **Health:** `GET /health`
- **Auth & Profile:** `/api/v1/auth/*` (login, refresh, logout, change-password, me)
- **Companies (`system_admin`):** `/api/v1/companies/*`
- **Users (`manager`):** `/api/v1/users/*`
- **Modules & Telemetry (app):** `/api/v1/modules/*`, `/api/v1/alerts`
- **Device Ingestion (ESP32):** `/api/v1/devices/*` (claim, ping, configuration, telemetry, power readings, cleanings, finalize)

## Running Locally (Recommended)

From the **repository root** (only Docker and `make` required):

```bash
make up       # Starts PostgreSQL, API (:8080) and Mailpit (:8025)
make seed     # (Optional) Seeds base company, users and admin@thermoscan.local (password: teste123)
make logs     # Follow logs
make down     # Stop containers (keeps database volume)
```

## Running Without Docker / Tests

From `software/backend/`:

```bash
make db-up    # Start PostgreSQL only
make dev      # Run API with go run
make test     # Run Go test suite
make help     # List all backend commands
```

## Environment Variables

All variables have local defaults in `docker-compose.yml` (no `.env` file is required to run `make up`):

| Variable | Description | Default (Docker local) |
| :--- | :--- | :--- |
| `API_PORT` | HTTP server port | `8080` |
| `DATABASE_URL` | PostgreSQL connection string | Set by Compose |
| `JWT_SECRET` | Secret for signing JWTs | Dev default in Compose |
| `BOOTSTRAP_ADMIN_NAME` | Initial System Admin display name | `System Admin` |
| `BOOTSTRAP_ADMIN_EMAIL` | Initial System Admin email (generates temporary password on first boot) | `admin@thermoscan.local` |
| `DEVICE_PING_INTERVAL_SECONDS` | Expected ESP32 heartbeat interval | `5` |
| `SMTP_HOST` / `SMTP_PORT` / `SMTP_FROM` | Outgoing email config (uses Mailpit locally) | `mailpit` / `1025` / `no-reply@thermoscan.local` |
