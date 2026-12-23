import 'package:flutter/material.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';
import 'package:io_peripherals/shared/widgets/sensor_readout.dart';
import 'package:sensors_plus/sensors_plus.dart';

class BarometerPage extends StatelessWidget {
  const BarometerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PeripheralScaffold(
      peripheral: Peripheral.barometer,
      children: [
        SensorReadout<BarometerEvent>(
          sensorName: 'a barometer sensor',
          createStream: barometerEventStream,
          timestampOf: (event) => event.timestamp,
          readings: {'Pressure': (event) => event.pressure},
          unit: ' hPa',
        ),
      ],
    );
  }
}
