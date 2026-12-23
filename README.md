# IO Peripherals

A Flutter app that demonstrates the input and output peripherals of a mobile
device. It targets Android and iOS.

## Features

| Peripheral           | What the page does                                         | Package        |
| -------------------- | ---------------------------------------------------------- | -------------- |
| Accelerometer        | Live X/Y/Z acceleration, with and without gravity          | `sensors_plus` |
| Gyroscope            | Live X/Y/Z rotation rate                                   | `sensors_plus` |
| Magnetometer         | Live X/Y/Z magnetic field                                  | `sensors_plus` |
| Barometer            | Live atmospheric pressure in hPa                           | `sensors_plus` |
| Geolocator           | Current latitude and longitude                             | `geolocator`   |
| Torch                | Turns the camera flash on and off                          | `torch_light`  |
| Speaker              | Plays a bundled sound                                      | `audioplayers` |
| Local Authentication | Fingerprint, face or device lock, and biometrics detection | `local_auth`   |

A sensor page shows a message when the device doesn't have that sensor.

## Getting started

You need Flutter 3.29 or later (Dart 3.7 or later).

```sh
flutter pub get
flutter run
```

Use a physical device where possible: emulators and simulators lack or only
simulate much of this hardware.

## Project structure

```text
lib/
├── main.dart                    # Entry point
├── app.dart                     # Root MaterialApp
├── config/
│   ├── routes/app_router.dart   # go_router routes
│   └── theme/app_theme.dart     # Light and dark themes
├── core/
│   └── models/peripheral.dart   # Title, icon, route and text of each peripheral
├── features/                    # One folder per screen
│   ├── home/
│   ├── accelerometer/
│   ├── barometer/
│   ├── geolocator/              # Page and location service
│   ├── gyroscope/
│   ├── local_auth/
│   ├── magnetometer/
│   ├── not_found/
│   ├── speaker/
│   └── torch/
└── shared/
    └── widgets/                 # Widgets used by several features
test/                            # Widget tests
assets/                          # Animations, audio and the launcher icon
```

### Adding a peripheral

1. Create the page in `lib/features/<name>/<name>_page.dart`, using
   `PeripheralScaffold` for the layout. For a sensor stream, add a
   `SensorReadout`.
2. Add a value to the `Peripheral` enum. This creates its home entry and route.
3. Map the value to the page in `AppRouter`. The code doesn't compile until you
   do.

## Permissions

| Platform | Declared in                                | Used for                      |
| -------- | ------------------------------------------ | ----------------------------- |
| Android  | `android/app/src/main/AndroidManifest.xml` | Location, biometrics          |
| iOS      | `ios/Runner/Info.plist`                    | Location, Face ID             |

## Development

```sh
dart format lib test   # Format
flutter analyze        # Lint, using analysis_options.yaml
flutter test           # Run the tests
```

To regenerate the launcher icons from `assets/icons/ic_launcher.png`:

```sh
dart run flutter_launcher_icons
```
