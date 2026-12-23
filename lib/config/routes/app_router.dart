import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/features/accelerometer/accelerometer_page.dart';
import 'package:io_peripherals/features/barometer/barometer_page.dart';
import 'package:io_peripherals/features/geolocator/geolocator_page.dart';
import 'package:io_peripherals/features/gyroscope/gyroscope_page.dart';
import 'package:io_peripherals/features/home/home_page.dart';
import 'package:io_peripherals/features/local_auth/local_auth_page.dart';
import 'package:io_peripherals/features/magnetometer/magnetometer_page.dart';
import 'package:io_peripherals/features/not_found/not_found_page.dart';
import 'package:io_peripherals/features/speaker/speaker_page.dart';
import 'package:io_peripherals/features/torch/torch_page.dart';

abstract final class AppRouter {
  static const home = '/';

  static final router = GoRouter(
    initialLocation: home,
    routes: [
      GoRoute(path: home, builder: (_, _) => const HomePage()),
      for (final peripheral in Peripheral.values)
        GoRoute(path: peripheral.path, builder: (_, _) => _pageFor(peripheral)),
    ],
    errorBuilder: (_, _) => const NotFoundPage(),
  );

  static Widget _pageFor(Peripheral peripheral) => switch (peripheral) {
    Peripheral.accelerometer => const AccelerometerPage(),
    Peripheral.gyroscope => const GyroscopePage(),
    Peripheral.magnetometer => const MagnetometerPage(),
    Peripheral.barometer => const BarometerPage(),
    Peripheral.geolocator => const GeolocatorPage(),
    Peripheral.torch => const TorchPage(),
    Peripheral.speaker => const SpeakerPage(),
    Peripheral.localAuth => const LocalAuthPage(),
  };
}
