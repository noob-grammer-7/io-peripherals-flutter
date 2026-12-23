import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/custom_text.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';
import 'package:local_auth/local_auth.dart';

class LocalAuthPage extends StatefulWidget {
  const LocalAuthPage({super.key});

  @override
  State<LocalAuthPage> createState() => _LocalAuthPageState();
}

class _LocalAuthPageState extends State<LocalAuthPage> {
  final _auth = LocalAuthentication();

  // Null until the platform has answered.
  bool? _isDeviceSupported;
  bool? _canCheckBiometrics;
  List<BiometricType>? _availableBiometrics;

  String _status = 'Not Authorized';
  bool _isAuthenticating = false;

  @override
  void initState() {
    super.initState();
    unawaited(_checkSupport());
  }

  Future<void> _checkSupport() async {
    var isDeviceSupported = false;
    var canCheckBiometrics = false;
    try {
      isDeviceSupported = await _auth.isDeviceSupported();
      canCheckBiometrics = await _auth.canCheckBiometrics;
    } on PlatformException catch (e) {
      log('Cannot check biometrics', error: e);
    }
    if (!mounted) return;

    setState(() {
      _isDeviceSupported = isDeviceSupported;
      _canCheckBiometrics = canCheckBiometrics;
    });
  }

  Future<void> _loadAvailableBiometrics() async {
    var availableBiometrics = <BiometricType>[];
    try {
      availableBiometrics = await _auth.getAvailableBiometrics();
    } on PlatformException catch (e) {
      log('Cannot list biometrics', error: e);
    }
    if (!mounted) return;

    setState(() => _availableBiometrics = availableBiometrics);
  }

  /// With [biometricOnly], a PIN, pattern or password is not accepted.
  Future<void> _authenticate({bool biometricOnly = false}) async {
    setState(() {
      _isAuthenticating = true;
      _status = 'Authenticating';
    });

    String status;
    try {
      final isAuthenticated = await _auth.authenticate(
        localizedReason:
            biometricOnly
                ? 'Scan your fingerprint or face to authenticate'
                : 'Authenticate to continue',
        options: AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: biometricOnly,
        ),
      );
      status = isAuthenticated ? 'Authorized' : 'Not Authorized';
    } on PlatformException catch (e) {
      log('Authentication failed', error: e);
      status = 'Error - ${e.message}';
    }
    if (!mounted) return;

    setState(() {
      _isAuthenticating = false;
      _status = status;
    });
  }

  Future<void> _cancelAuthentication() async {
    await _auth.stopAuthentication();
    if (!mounted) return;

    setState(() => _isAuthenticating = false);
  }

  @override
  Widget build(BuildContext context) {
    final biometrics = _availableBiometrics?.map((type) => type.name);

    return PeripheralScaffold(
      peripheral: Peripheral.localAuth,
      children: [
        switch (_isDeviceSupported) {
          null => const CircularProgressIndicator(),
          true => const CustomText.success('This device is supported'),
          false => const CustomText.error('This device is not supported'),
        },
        switch (_canCheckBiometrics) {
          null => const CircularProgressIndicator(),
          true => const CustomText.success('Can check biometrics'),
          false => const CustomText.error('Cannot check biometrics'),
        },
        Text('Available biometrics: ${biometrics?.join(', ') ?? '-'}'),
        ElevatedButton(
          onPressed: _loadAvailableBiometrics,
          child: const Text('Get available biometrics'),
        ),
        Text('Current state: $_status'),
        if (_isAuthenticating)
          ElevatedButton.icon(
            onPressed: _cancelAuthentication,
            icon: const Icon(Icons.cancel),
            label: const Text('Cancel authentication'),
          )
        else ...[
          ElevatedButton.icon(
            onPressed: _authenticate,
            icon: const Icon(Icons.perm_device_information),
            label: const Text('Authenticate'),
          ),
          ElevatedButton.icon(
            onPressed: () => _authenticate(biometricOnly: true),
            icon: const Icon(Icons.fingerprint),
            label: const Text('Authenticate: biometrics only'),
          ),
        ],
      ],
    );
  }
}
