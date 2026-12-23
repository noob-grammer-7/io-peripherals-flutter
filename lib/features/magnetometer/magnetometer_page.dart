import 'package:flutter/material.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';
import 'package:io_peripherals/shared/widgets/sensor_readout.dart';
import 'package:sensors_plus/sensors_plus.dart';

class MagnetometerPage extends StatelessWidget {
  const MagnetometerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PeripheralScaffold(
      peripheral: Peripheral.magnetometer,
      children: [
        SensorReadout<MagnetometerEvent>(
          sensorName: 'a magnetometer sensor',
          createStream: magnetometerEventStream,
          timestampOf: (event) => event.timestamp,
          readings: {
            'X': (event) => event.x,
            'Y': (event) => event.y,
            'Z': (event) => event.z,
          },
        ),
      ],
    );
  }
}
