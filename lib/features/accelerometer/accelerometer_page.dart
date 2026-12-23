import 'package:flutter/material.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/custom_text.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';
import 'package:io_peripherals/shared/widgets/sensor_readout.dart';
import 'package:sensors_plus/sensors_plus.dart';

class AccelerometerPage extends StatelessWidget {
  const AccelerometerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PeripheralScaffold(
      peripheral: Peripheral.accelerometer,
      children: [
        // Acceleration without gravity.
        const CustomText.bold('User Accelerometer'),
        SensorReadout<UserAccelerometerEvent>(
          sensorName: 'a user accelerometer sensor',
          createStream: userAccelerometerEventStream,
          timestampOf: (event) => event.timestamp,
          readings: {
            'X': (event) => event.x,
            'Y': (event) => event.y,
            'Z': (event) => event.z,
          },
        ),
        const SizedBox(),

        // Acceleration including gravity.
        const CustomText.bold('Accelerometer'),
        SensorReadout<AccelerometerEvent>(
          sensorName: 'an accelerometer sensor',
          createStream: accelerometerEventStream,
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
