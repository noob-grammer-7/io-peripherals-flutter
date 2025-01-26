import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class PageNotFound extends StatelessWidget {
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width / 2,
              child: Lottie.asset('assets/animations/ghost.json'),
            ),
            Opacity(
              opacity: 0.6,
              child: Text(
                "Page Not Found!",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 18.0),
            OutlinedButton(
              onPressed: () => context.pop(),
              child: const Text("Go Back"),
            ),
          ],
        ),
      ),
    );
  }
}
