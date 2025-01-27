import 'dart:async';
import 'package:flutter/material.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../core/constants/constants.dart';
import '../../core/functions/functions.dart';

class GyroscopePage extends StatefulWidget {
  const GyroscopePage({super.key});

  @override
  State<GyroscopePage> createState() => _GyroscopePageState();
}

class _GyroscopePageState extends State<GyroscopePage> {
  // variables
  final String title = "gyroscope";
  bool hasGyroscopeSensor = true;
  static const Duration _ignoreDuration = Duration(milliseconds: 20);

  GyroscopeEvent? _gyroscopeEvent;

  DateTime? _userAccelerometerUpdateTime;
  DateTime? _gyroscopeUpdateTime;

  int? _userGyroscopeLastInterval;
  int? _gyroscopeLastInterval;

  // subscription
  final _streamSubscriptions = <StreamSubscription<dynamic>>[];

  Duration sensorInterval = SensorInterval.normalInterval;

  @override
  void initState() {
    super.initState();
    _streamSubscriptions.add(
      gyroscopeEventStream(samplingPeriod: sensorInterval).listen(
        (GyroscopeEvent event) {
          final now = event.timestamp;
          setState(() {
            _gyroscopeEvent = event;
            if (_gyroscopeUpdateTime != null) {
              final interval = now.difference(_gyroscopeUpdateTime!);
              if (interval > _ignoreDuration) {
                _gyroscopeLastInterval = interval.inMilliseconds;
              }
            }
          });
          _gyroscopeUpdateTime = now;
        },
        onError: (e) {
          hasGyroscopeSensor = false;
          if (!mounted) return;
          setState(() {});
        },
        cancelOnError: true,
      ),
    );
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
      appBar: AppBar(title: const Text("Gyroscope")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // description
              // description
              CustomText.regular(
                AppFunctions.getDescriptionByTitleFromList(
                  list: AppConstants.sensors,
                  title: title,
                  key: 'description',
                ),
              ),

              // error
              if (!hasGyroscopeSensor)
                CustomText.error("Your device doesn't have gyroscope sensor."),

              // results
              CustomText.regular(
                  "X :: ${_gyroscopeEvent?.x.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Y :: ${_gyroscopeEvent?.y.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Z :: ${_gyroscopeEvent?.z.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Interval :: ${_gyroscopeLastInterval?.toString() ?? '?'} ms"),
            ],
          ),
        ),
      ),
    );
  }
}
