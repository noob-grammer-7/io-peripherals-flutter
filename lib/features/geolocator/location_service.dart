import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

/// A location failure with a [message] that can be shown to the user.
class LocationException implements Exception {
  const LocationException(this.message);

  final String message;

  @override
  String toString() => 'LocationException: $message';
}

class LocationService {
  const LocationService();

  /// Returns the current position, asking for permission when needed.
  ///
  /// Throws a [LocationException] if the location service is turned off or
  /// permission is denied.
  Future<Position> getCurrentPosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationException(
        'Please turn on the location service and try again.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw const LocationException('Location permission was denied.');
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(
        'Location permission is permanently denied. '
        'Enable it in the system settings.',
      );
    }

    return Geolocator.getCurrentPosition();
  }

  /// Emits a position each time the device moves 100 metres.
  // Not used by the UI yet.
  Stream<Position> watchPosition() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 100,
      ),
    );
  }

  /// Opens the coordinates in Google Maps; returns whether it launched.
  // Not used by the UI yet.
  Future<bool> openInMaps({
    required double latitude,
    required double longitude,
  }) {
    return launchUrl(
      Uri.https('www.google.com', '/maps/search/', {
        'api': '1',
        'query': '$latitude,$longitude',
      }),
    );
  }
}
