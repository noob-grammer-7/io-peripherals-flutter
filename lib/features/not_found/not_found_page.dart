import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: MediaQuery.sizeOf(context).width / 2,
              child: Lottie.asset('assets/animations/ghost.json'),
            ),
            Opacity(
              opacity: 0.6,
              child: Text(
                'Page Not Found!',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton(
              // There is nothing to pop when the app was opened on a bad link.
              onPressed:
                  () => context.canPop() ? context.pop() : context.go('/'),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
