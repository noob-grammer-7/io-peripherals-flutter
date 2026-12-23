import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Every peripheral demonstrated by the app.
///
/// The home list and the router are both generated from [values], so adding a
/// peripheral means adding a value here and its page in `app_router.dart`.
enum Peripheral {
  accelerometer(
    path: '/accelerometer',
    title: 'Accelerometer',
    icon: Icons.speed,
    summary: 'Measures acceleration forces acting on the device.',
    description:
        'Measures acceleration forces acting on the device. These forces can '
        'be due to motion (e.g., shaking or tilting) or gravity. It detects '
        'changes in velocity and orientation.',
  ),
  gyroscope(
    path: '/gyroscope',
    title: 'Gyroscope',
    icon: Icons.balance_outlined,
    summary: "Measures the device's angular velocity or rotational movement.",
    description:
        "Measures the device's angular velocity or rotational movement. It "
        'detects changes in orientation, helping to track precise motion, such '
        'as turning or tilting, along multiple axes.',
  ),
  magnetometer(
    path: '/magnetometer',
    title: 'Magnetometer',
    icon: FontAwesomeIcons.magnet,
    summary: 'Measures the strength and direction of magnetic fields.',
    description:
        'A magnetometer in a mobile device measures the strength and direction '
        'of magnetic fields. It is primarily used to determine the '
        "device's orientation relative to the Earth's magnetic field, making "
        'it essential for features like the digital compass. Additionally, it '
        'enhances navigation apps by providing directional data and can even '
        'detect nearby metallic objects through magnetic field changes.',
  ),
  barometer(
    path: '/barometer',
    title: 'Barometer',
    icon: Icons.punch_clock_rounded,
    summary: 'Measures atmospheric pressure.',
    description:
        'A barometer is a sensor that measures atmospheric pressure. It is '
        'commonly used in mobile devices to determine altitude changes, such '
        'as when climbing stairs or hiking, making it useful for fitness '
        'tracking. It also improves GPS accuracy by providing elevation data '
        'and aids in weather forecasting by monitoring pressure changes to '
        'predict conditions like storms or clear skies.',
  ),
  geolocator(
    path: '/geolocator',
    title: 'Geolocator',
    icon: FontAwesomeIcons.map,
    summary:
        'Determines geographic location of the device using GPS, Wi-Fi, or '
        'cellular networks.',
    description:
        'The geolocator is responsible for determining the geographic location '
        'of the device using GPS, Wi-Fi, or cellular networks. It is widely '
        "used in navigation apps to track the device's real-time position, in "
        'location-based services like ride-sharing or delivery apps, and in '
        'fitness apps to record routes and distances traveled.',
  ),
  torch(
    path: '/torch',
    title: 'Torch',
    icon: Icons.flashlight_on_outlined,
    summary: "Uses the device's camera flash LED as a flashlight.",
    description:
        "The mobile torch utilizes the camera's LED flash to emit continuous "
        "light. It's commonly activated through quick settings, widgets, or "
        'apps and is essential for everyday tasks like finding objects or '
        'navigating in the dark.',
  ),
  speaker(
    path: '/speaker',
    title: 'Speaker',
    icon: Icons.speaker_outlined,
    summary: 'Simply play sound.',
    description: 'Simply play a sound.',
  ),
  localAuth(
    path: '/local_auth',
    title: 'Local Authentication',
    icon: Icons.fingerprint,
    summary: 'Fingerprint, face or device lock.',
    description:
        'Performs local, on-device authentication of the user. On supported '
        'devices, this includes authentication with biometrics such as '
        'fingerprint or facial recognition.',
  );

  const Peripheral({
    required this.path,
    required this.title,
    required this.icon,
    required this.summary,
    required this.description,
  });

  final String path;
  final String title;
  final IconData icon;
  final String summary;
  final String description;
}
