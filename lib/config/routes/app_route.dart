import 'package:go_router/go_router.dart';
import 'package:io_peripherals/features/accelerometer/accelerometer_page.dart';
import 'package:io_peripherals/features/barometer/barometer_page.dart';
import 'package:io_peripherals/features/geolocator/geolocator_page.dart';
import 'package:io_peripherals/features/gyroscope/gyroscope_page.dart';
import 'package:io_peripherals/features/home_page.dart';
import 'package:io_peripherals/features/magnetometer/magnetometer_page.dart';
import 'package:io_peripherals/features/page_not_found.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // home
      GoRoute(
        path: '/',
        builder: (context, state) => HomePage(),
      ),

      //   accelerometer
      GoRoute(
        path: '/accelerometer',
        builder: (context, state) => AccelerometerPage(),
      ),

      //   gyroscope
      GoRoute(
        path: '/gyroscope',
        builder: (context, state) => GyroscopePage(),
      ),

      //   magnetometer
      GoRoute(
        path: '/magnetometer',
        builder: (context, state) => MagnetometerPage(),
      ),

      //   barometer
      GoRoute(
        path: '/barometer',
        builder: (context, state) => BarometerPage(),
      ),

      //   geolocator
      GoRoute(
        path: '/geolocator',
        builder: (context, state) => GeolocatorPage(),
      ),
    ],
    errorBuilder: (context, state) => PageNotFound(),
  );
}
