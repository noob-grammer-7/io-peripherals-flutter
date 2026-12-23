import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/custom_text.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';
import 'package:torch_light/torch_light.dart';

class TorchPage extends StatefulWidget {
  const TorchPage({super.key});

  @override
  State<TorchPage> createState() => _TorchPageState();
}

class _TorchPageState extends State<TorchPage> {
  bool _isOn = false;
  String? _errorMessage;

  /// Switches the torch and returns an error message if that failed.
  static Future<String?> _setTorch({required bool on}) async {
    try {
      await (on ? TorchLight.enableTorch() : TorchLight.disableTorch());
      return null;
    } on EnableTorchNotAvailableException {
      return "Your device doesn't have a torch.";
    } on EnableTorchExistentUserException {
      return 'The camera is in use by another app.';
    } on DisableTorchExistentUserException {
      return 'The camera is in use by another app.';
    } on Exception catch (e) {
      log('Could not switch the torch', error: e);
      return 'Could not switch the torch.';
    }
  }

  Future<void> _toggleTorch() async {
    final turnOn = !_isOn;
    final errorMessage = await _setTorch(on: turnOn);
    if (!mounted) return;

    setState(() {
      _errorMessage = errorMessage;
      if (errorMessage == null) _isOn = turnOn;
    });
  }

  @override
  void dispose() {
    // Always sent, as a request to turn the torch on may still be pending.
    unawaited(_setTorch(on: false));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PeripheralScaffold(
      peripheral: Peripheral.torch,
      children: [
        if (_errorMessage case final message?) CustomText.error(message),
        ElevatedButton(
          onPressed: _toggleTorch,
          child: Text(_isOn ? 'Turn Off' : 'Turn On'),
        ),
      ],
    );
  }
}
