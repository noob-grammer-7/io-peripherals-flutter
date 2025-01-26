import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../shared/widgets/custom_text_widget.dart';

class BarometerPage extends StatefulWidget {
  const BarometerPage({super.key});

  @override
  State<BarometerPage> createState() => _BarometerPageState();
}

class _BarometerPageState extends State<BarometerPage> {
  // variables
  bool hasBarometerSensor = true;
  static const Duration _ignoreDuration = Duration(milliseconds: 20);

  BarometerEvent? _barometerEvent;

  DateTime? _barometerUpdateTime;

  int? _barometerLastInterval;

  // subscription
  final _streamSubscriptions = <StreamSubscription<dynamic>>[];

  Duration sensorInterval = SensorInterval.normalInterval;

  @override
  void initState() {
    _streamSubscriptions.add(
      barometerEventStream(samplingPeriod: sensorInterval).listen(
        (BarometerEvent event) {
          final now = event.timestamp;
          setState(() {
            _barometerEvent = event;
            if (_barometerUpdateTime != null) {
              final interval = now.difference(_barometerUpdateTime!);
              if (interval > _ignoreDuration) {
                _barometerLastInterval = interval.inMilliseconds;
              }
            }
          });
          _barometerUpdateTime = now;
        },
        onError: (e) {
          if (!mounted) return;
          hasBarometerSensor = false;
          setState(() {});
        },
        cancelOnError: true,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    for (final subscription in _streamSubscriptions) {
      subscription.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Barometer")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            spacing: 16.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText.small(
                  "A barometer is a sensor that measures atmospheric pressure. It is commonly used in mobile devices to determine altitude changes, such as when climbing stairs or hiking, making it useful for fitness tracking. It also improves GPS accuracy by providing elevation data and aids in weather forecasting by monitoring pressure changes to predict conditions like storms or clear skies."),
              if (!hasBarometerSensor)
                CustomText.error(
                    "Your device doesn't have accelerometer sensor."),
              CustomText.regular(
                  "Pressure :: ${_barometerEvent?.pressure.toStringAsFixed(1)} hPa"),
              CustomText.regular(
                  "Last interval :: ${_barometerLastInterval?.toString()} ms"),
            ],
          ),
        ),
      ),
    );
  }
}
