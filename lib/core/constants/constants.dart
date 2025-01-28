class AppConstants {
  static final List<Map<String, dynamic>> sensors = [
    {
      'title': 'accelerometer',
      'summary': 'Measures acceleration forces acting on the device.',
      'description':
          "Measures acceleration forces acting on the device. These forces can be due to motion (e.g., shaking or tilting) or gravity. It detects changes in velocity and orientation.",
    },
    {
      'title': 'gyroscope',
      'summary':
          'Measures the device\'s angular velocity or rotational movement.',
      'description':
          "Measures the device's angular velocity or rotational movement. It detects changes in orientation, helping to track precise motion, such as turning or tilting, along multiple axes.",
    },
    {
      'title': 'magnetometer',
      'summary': 'Measures acceleration forces acting on the device.',
      'description':
          "A magnetometer in a mobile device measures the strength and direction of magnetic fields. It is primarily used to determine the device's orientation relative to the Earth's magnetic field, making it essential for features like the digital compass. Additionally, it enhances navigation apps by providing directional data and can even detect nearby metallic objects through magnetic field changes.",
    },
    {
      'title': 'barometer',
      'summary': 'Measures atmospheric pressure.',
      'description':
          "A barometer is a sensor that measures atmospheric pressure. It is commonly used in mobile devices to determine altitude changes, such as when climbing stairs or hiking, making it useful for fitness tracking. It also improves GPS accuracy by providing elevation data and aids in weather forecasting by monitoring pressure changes to predict conditions like storms or clear skies.",
    },
    {
      'title': 'geolocator',
      'summary':
          'Determines geographic location of the device using GPS, Wi-Fi, or cellular networks.',
      'description':
          "The geolocator is responsible for determining the geographic location of the device using GPS, Wi-Fi, or cellular networks. It is widely used in navigation apps to track the device's real-time position, in location-based services like ride-sharing or delivery apps, and in fitness apps to record routes and distances traveled."
    },
    {
      'title': 'torch',
      'summary': "Uses the device's camera flash LED as a flashlight.",
      'description':
          "The mobile torch utilizes the camera's LED flash to emit continuous light. It's commonly activated through quick settings, widgets, or apps and is essential for everyday tasks like finding objects or navigating in the dark.",
    },
    {
      'title': 'speaker',
      'summary': "Simply play sound",
      'description': "Simple play a sound.",
    },
    {
      'title': 'local_auth',
      'summary': "Local authentication.",
      'description':
          "This Flutter plugin provides means to perform local, on-device authentication of the user. On supported devices, this includes authentication with biometrics such as fingerprint or facial recognition.",
    },
  ];
}
