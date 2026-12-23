import 'package:flutter/material.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/custom_text.dart';

/// Common page layout: app bar, peripheral description, then [children].
class PeripheralScaffold extends StatelessWidget {
  const PeripheralScaffold({
    required this.peripheral,
    required this.children,
    super.key,
  });

  final Peripheral peripheral;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(peripheral.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [CustomText.regular(peripheral.description), ...children],
        ),
      ),
    );
  }
}
