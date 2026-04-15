# CalcuMate

A multi-purpose calculator app built with Flutter, designed for quick everyday calculations across home improvement and math/science domains.

![Flutter](https://img.shields.io/badge/Flutter-3.29-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.7-0175C2?logo=dart)
![Build](https://github.com/johann1472/calcumate/actions/workflows/build.yml/badge.svg)
![License](https://img.shields.io/badge/license-MIT-green)

---

## Features

### Home & DIY

| Calculator | What it does |
|---|---|
| **Paint** | Estimates litres and tins needed for a room based on dimensions and coat count |
| **Flooring** | Calculates total area including a configurable waste allowance |
| **Wallpaper** | Determines rolls needed from room perimeter, wall height, and roll dimensions |
| **Tiles** | Counts tiles required for a given area with waste percentage |

### Math & Science

| Calculator | What it does |
|---|---|
| **Free Fall** | Time and final velocity for an object dropped from a given height |
| **Projectile** | Range, max height, and flight time from launch velocity and angle |
| **Ohm's Law** | Solves for voltage, current, resistance, and power — provide any two |
| **Temperature** | Converts between Celsius, Fahrenheit, and Kelvin |
| **Quadratic** | Finds roots of ax² + bx + c = 0, including complex solutions |

---

## Screenshots

> *Coming soon — run the app locally or download the APK from the latest [Actions build](https://github.com/johann1472/calcumate/actions).*

---

## Tech Stack

- **Framework:** Flutter 3.29 / Dart 3.7
- **State management:** Riverpod
- **Navigation:** go_router
- **Typography:** Google Fonts (Poppins)
- **Animations:** flutter_animate
- **Architecture:** Feature-first folder structure

```
lib/
├── core/
│   ├── router/        # GoRouter configuration
│   ├── theme/         # Light & dark Material 3 themes
│   └── widgets/       # Shared UI components
├── features/
│   ├── home_diy/
│   │   ├── data/      # Calculation logic
│   │   └── presentation/
│   └── math_science/
│       ├── data/      # Calculation logic
│       └── presentation/
└── main.dart
```

---

## Getting Started

### Prerequisites

- Flutter 3.29+ ([install guide](https://docs.flutter.dev/get-started/install))
- Android SDK / Xcode for platform builds
- Java 17 (for Android builds)

### Run locally

```bash
git clone https://github.com/johann1472/calcumate.git
cd calcumate
flutter pub get
flutter run
```

### Build a debug APK

```bash
flutter build apk --debug
```

The APK will be at `build/app/outputs/flutter-apk/app-debug.apk`.

---

## CI / CD

Every push to `master` triggers a GitHub Actions workflow that:

1. Sets up Java 17 and Flutter 3.29
2. Runs `flutter pub get`
3. Runs `flutter analyze`
4. Builds a debug APK
5. Uploads the APK as a build artifact

Download the latest APK from the **Actions** tab → most recent successful run → **Artifacts**.

---

## Contributing

1. Fork the repo
2. Create a feature branch (`git checkout -b feature/my-calculator`)
3. Commit your changes (`git commit -m 'Add new calculator'`)
4. Push to the branch (`git push origin feature/my-calculator`)
5. Open a Pull Request

### Adding a new calculator

1. Create a static method in the appropriate `data/*_calc.dart` file that returns `Map<String, String>`
2. Add the UI tab/segment in the corresponding screen
3. Wire the inputs and call your method on "Calculate"

---

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
