import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/custom_text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IO Peripherals'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          spacing: 6,
          children: [
            for (final peripheral in Peripheral.values)
              _PeripheralCard(peripheral),

            // Deliberately opens an unknown route to show the error page.
            OutlinedButton(
              onPressed: () => context.push('/error'),
              child: const Text('Error page'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PeripheralCard extends StatelessWidget {
  const _PeripheralCard(this.peripheral);

  final Peripheral peripheral;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.transparent,
          foregroundColor: Theme.of(context).colorScheme.primary,
          child: Icon(peripheral.icon),
        ),
        title: CustomText.bold(peripheral.title),
        subtitle: CustomText.small(peripheral.summary),
        trailing: const Icon(Icons.keyboard_arrow_right_rounded),
        onTap: () => context.push(peripheral.path),
      ),
    );
  }
}
