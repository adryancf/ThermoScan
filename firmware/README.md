# ThermoScan Firmware

ESP32 firmware (PlatformIO / C++17) for automated thermal inspection of photovoltaic panels, hotspot confirmation, safety-interlocked localized water cleaning, and cloud synchronization with the Go backend.

## Architecture & Structure

Built with a decoupled **Domain + HAL** layout so core logic runs natively on PC without hardware:

```text
firmware/
├── platformio.ini        # Environments: esp32dev, native, native_e2e, pin_scanner
├── include/
│   ├── pinout.h          # Centralized GPIO pins, I2C addresses, and physical constants
│   └── hal/              # Hardware abstraction interfaces
├── src/
│   ├── main.cpp          # Entrypoint and driver wiring
│   ├── app/              # Main state machine (ThermoscanApp)
│   ├── domain/           # Pure C++ logic (thermal analyzer, cleaning state machine, solar & panel geometry)
│   ├── hal_esp32/        # ESP32 drivers (MLX90640, INA228, DRV8825, pump/servo, water sensor, NVS, HTTP)
│   ├── diagnostics/      # Interactive serial & web bench diagnostics (see diagnostics/README.md)
│   └── lab/              # Isolated bench sketches excluded from main build (see lab/README.md)
└── test/                 # Native unit tests and E2E integration tests
```

## Hardware & Pinout

All pins and physical constants are centralized in [`include/pinout.h`](include/pinout.h) (overridable via build flags):

- **I2C (`SDA=21`, `SCL=22`):** MLX90640 thermal camera (`0x33`) and INA228 power monitors (`0x40`–`0x42`).
- **Motion (DRV8825):** `STEP=19`, `DIR=18`, `EN=5`, NC limit switch `GPIO 23`.
- **Cleaning & Water:** Capacitive water sensor (`GPIO 34`), pump MOSFET (`GPIO 25`, forced `LOW` on boot), nozzle servo (`GPIO 26`).

## Key Safety & Persistence Rules

- **Hotspot Confirmation:** Confirmed locally when a candidate ($\ge \text{baseline} + 10^\circ\text{C}$) overlaps across consecutive frames.
- **Cleaning Interlocks:** Refuses spray if baseline $> 60^\circ\text{C}$ or water is unavailable; caps at 3 attempts per anomaly; waits 30 minutes before post-cleaning verification.
- **Persistence:** Uses ESP32 internal NVS Flash (`<Preferences.h>`) to store credentials, config, and cleaning state safely across reboots.

## Building, Uploading & Testing

Requires [PlatformIO](https://platformio.org/):

```bash
cd firmware

# Run native unit tests on PC (no hardware needed)
pio test -e native

# Build ESP32 firmware
pio run -e esp32dev

# Upload and open serial monitor
pio run -e esp32dev -t upload
pio device monitor -b 115200
```
