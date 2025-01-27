import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:io_peripherals/core/constants/constants.dart';
import 'package:io_peripherals/core/functions/functions.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';
import 'package:torch_light/torch_light.dart';

class TorchPage extends StatefulWidget {
  const TorchPage({super.key});

  @override
  State<TorchPage> createState() => _TorchPageState();
}

class _TorchPageState extends State<TorchPage> {
  // title
  bool torchAvailable = true;
  bool torchOn = false;
  final title = "torch";

  // check torch availability
  Future<bool> _isTorchAvailable(BuildContext context) async {
    try {
      return await TorchLight.isTorchAvailable();
    } on Exception catch (_) {
      setState(() {
        torchAvailable = true;
      });
      rethrow;
    }
  }

// enable torch
  Future<void> _enableTorch(BuildContext context) async {
    // Enable torch and manage all kind of errors
    try {
      await TorchLight.enableTorch();
    } on EnableTorchExistentUserException catch (e) {
      // The camera is in use
    } on EnableTorchNotAvailableException catch (e) {
      // Torch was not detected
    } on EnableTorchException catch (e) {
      // Torch could not be enabled due to another error
    }
  }

// disable torch
  Future<void> _disableTorch(BuildContext context) async {
    // Disable torch and manage all kind of errors
    try {
      await TorchLight.disableTorch();
    } on DisableTorchExistentUserException catch (e) {
      // The camera is in use
    } on DisableTorchNotAvailableException catch (e) {
      // Torch was not detected
    } on DisableTorchException catch (e) {
      // Torch could not be disabled due to another error
    }
  }

  // function
  _toggleTorch() async {
    torchOn ? await _disableTorch(context) : _enableTorch(context);
    torchOn = !torchOn;
    setState(() {});
  }

  @override
  void dispose() {
    _disableTorch(context);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Torch")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 20.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //   description
              CustomText.regular(
                AppFunctions.getDescriptionByTitleFromList(
                    list: AppConstants.sensors,
                    title: title,
                    key: 'description'),
              ),

              // toggle torch
              ElevatedButton(
                onPressed: () async {
                  await _toggleTorch();
                },
                child: torchOn ? Text("Turn Off") : Text("Turn On"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
