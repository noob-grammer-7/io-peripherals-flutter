import 'dart:async';
import 'package:flutter/material.dart';
import 'package:io_peripherals/core/constants/constants.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../core/functions/functions.dart';

class AccelerometerPage extends StatefulWidget {
  const AccelerometerPage({super.key});

  @override
  State<AccelerometerPage> createState() => _AccelerometerPageState();
}

class _AccelerometerPageState extends State<AccelerometerPage> {
  // variables
  final String title = "accelerometer";
  bool hasAccelerometerSensor = true;
  bool hasUserAccelerometerSensor = true;

  static const Duration _ignoreDuration = Duration(milliseconds: 20);

  UserAccelerometerEvent? _userAccelerometerEvent;
  AccelerometerEvent? _accelerometerEvent;

  DateTime? _userAccelerometerUpdateTime;
  DateTime? _accelerometerUpdateTime;

  int? _userAccelerometerLastInterval;
  int? _accelerometerLastInterval;

  // subscription
  final _streamSubscriptions = <StreamSubscription<dynamic>>[];

  Duration sensorInterval = SensorInterval.normalInterval;

  @override
  void initState() {
    super.initState();

    // user accelerometer
    _streamSubscriptions.add(
      userAccelerometerEventStream(samplingPeriod: sensorInterval).listen(
        (UserAccelerometerEvent event) {
          final now = event.timestamp;
          setState(() {
            _userAccelerometerEvent = event;
            if (_userAccelerometerUpdateTime != null) {
              final interval = now.difference(_userAccelerometerUpdateTime!);
              if (interval > _ignoreDuration) {
                _userAccelerometerLastInterval = interval.inMilliseconds;
              }
            }
          });
          _userAccelerometerUpdateTime = now;
        },
        onError: (e) {
          hasUserAccelerometerSensor = false;
          if (!mounted) return;
          setState(() {});
        },
        cancelOnError: true,
      ),
    );

    //   accelerometer
    _streamSubscriptions.add(
      accelerometerEventStream(samplingPeriod: sensorInterval).listen(
        (AccelerometerEvent event) {
          final now = event.timestamp;
          setState(() {
            _accelerometerEvent = event;
            if (_accelerometerUpdateTime != null) {
              final interval = now.difference(_accelerometerUpdateTime!);
              if (interval > _ignoreDuration) {
                _accelerometerLastInterval = interval.inMilliseconds;
              }
            }
          });
          _accelerometerUpdateTime = now;
        },
        onError: (e) {
          if (!mounted) return;
          hasAccelerometerSensor = false;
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
      appBar: AppBar(title: const Text("Accelerometer")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 16.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // description
              CustomText.regular(
                AppFunctions.getDescriptionByTitleFromList(
                  list: AppConstants.sensors,
                  title: title,
                  key: 'description',
                ),
              ),

              // error message
              if (!hasUserAccelerometerSensor)
                CustomText.error(
                    "Your device doesn't have user accelerometer sensor."),

              // user accelerometer
              CustomText.bold('User Accelerometer'),
              CustomText.regular(
                  "X :: ${_userAccelerometerEvent?.x.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Y :: ${_userAccelerometerEvent?.y.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Z :: ${_userAccelerometerEvent?.z.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Last interval :: ${_userAccelerometerLastInterval?.toString() ?? '-'} ms"),

              const SizedBox(),

              // Accelerometer
              if (!hasAccelerometerSensor)
                CustomText.error(
                    "Your device doesn't have accelerometer sensor."),
              CustomText.bold('Accelerometer'),
              CustomText.regular(
                  "X :: ${_accelerometerEvent?.x.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Y :: ${_accelerometerEvent?.y.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Z :: ${_accelerometerEvent?.z.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Last Interval :: ${_accelerometerLastInterval?.toString()} ms"),
            ],
          ),
        ),
      ),
    );
  }
}
