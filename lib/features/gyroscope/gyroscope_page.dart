import 'package:flutter/material.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';
import 'package:io_peripherals/shared/widgets/sensor_readout.dart';
import 'package:sensors_plus/sensors_plus.dart';

class GyroscopePage extends StatelessWidget {
  const GyroscopePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PeripheralScaffold(
      peripheral: Peripheral.gyroscope,
      children: [
        SensorReadout<GyroscopeEvent>(
          sensorName: 'a gyroscope sensor',
          createStream: gyroscopeEventStream,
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
