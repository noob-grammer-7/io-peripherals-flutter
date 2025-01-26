import 'package:go_router/go_router.dart';
import 'package:io_peripherals/features/home_page.dart';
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
    ],
    errorBuilder: (context, state) => PageNotFound(),
  );
}
