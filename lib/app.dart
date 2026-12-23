import 'package:flutter/material.dart';
import 'package:io_peripherals/config/routes/app_router.dart';
import 'package:io_peripherals/config/theme/app_theme.dart';

class IoPeripheralsApp extends StatelessWidget {
  const IoPeripheralsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: 'IO Peripherals App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
    );
  }
}
