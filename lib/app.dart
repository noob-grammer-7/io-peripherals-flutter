import 'package:flutter/material.dart';
import 'package:io_peripherals/config/routes/app_route.dart';
import 'package:io_peripherals/config/theme/theme_constants.dart';

class IoPeripheralsApp extends StatelessWidget {
  const IoPeripheralsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: "IO Peripherals App",
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: lightThemeData,
      darkTheme: darkThemeData,
    );
  }
}
