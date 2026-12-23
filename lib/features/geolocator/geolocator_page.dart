import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/features/geolocator/location_service.dart';
import 'package:io_peripherals/shared/widgets/custom_text.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';

class GeolocatorPage extends StatefulWidget {
  const GeolocatorPage({super.key});

  @override
  State<GeolocatorPage> createState() => _GeolocatorPageState();
}

class _GeolocatorPageState extends State<GeolocatorPage> {
  static const _locationService = LocationService();

  Position? _position;
  bool _isLoading = false;

  Future<void> _loadPosition() async {
    setState(() => _isLoading = true);

    String? errorMessage;
    try {
      _position = await _locationService.getCurrentPosition();
    } on LocationException catch (e) {
      errorMessage = e.message;
    } on Exception catch (e, stackTrace) {
      log('Could not get the location', error: e, stackTrace: stackTrace);
      errorMessage = 'Could not get the current location.';
    }

    if (!mounted) return;
    setState(() => _isLoading = false);
    if (errorMessage != null) await _showError(errorMessage);
  }

  Future<void> _showError(String message) {
    return showDialog<void>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const CustomText.bold('Location unavailable'),
            content: CustomText.small(message),
            actions: [
              OutlinedButton(
                onPressed: () => context.pop(),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PeripheralScaffold(
      peripheral: Peripheral.geolocator,
      children: [
        CustomText.regular('Latitude :: ${_position?.latitude ?? '-'}'),
        CustomText.regular('Longitude :: ${_position?.longitude ?? '-'}'),
        ElevatedButton(
          onPressed: _isLoading ? null : _loadPosition,
          child: const Text('Get current location'),
        ),
        if (_isLoading) const CircularProgressIndicator(),
      ],
    );
  }
}
