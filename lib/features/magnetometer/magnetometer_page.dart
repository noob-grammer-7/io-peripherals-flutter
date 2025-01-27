import 'dart:async';
import 'package:flutter/material.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../../core/constants/constants.dart';
import '../../core/functions/functions.dart';

class MagnetometerPage extends StatefulWidget {
  const MagnetometerPage({super.key});

  @override
  State<MagnetometerPage> createState() => _MagnetometerPageState();
}

class _MagnetometerPageState extends State<MagnetometerPage> {
  // variables
  final title = "magnetometer";
  bool hasMagnetometerSensor = true;
  static const Duration _ignoreDuration = Duration(milliseconds: 20);

  MagnetometerEvent? _magnetometerEvent;

  DateTime? _magnetometerUpdateTime;

  int? _magnetometerLastInterval;
  int? _userMagnetometerLastInterval;

  // subscription
  final _streamSubscriptions = <StreamSubscription<dynamic>>[];

  Duration sensorInterval = SensorInterval.normalInterval;

  @override
  void initState() {
    _streamSubscriptions.add(
      magnetometerEventStream(samplingPeriod: sensorInterval).listen(
        (MagnetometerEvent event) {
          final now = event.timestamp;
          setState(() {
            _magnetometerEvent = event;
            if (_magnetometerUpdateTime != null) {
              final interval = now.difference(_magnetometerUpdateTime!);
              if (interval > _ignoreDuration) {
                _magnetometerLastInterval = interval.inMilliseconds;
              }
            }
          });
          _magnetometerUpdateTime = now;
        },
        onError: (e) {
          if (!mounted) return;
          hasMagnetometerSensor = false;
          setState(() {});
        },
        cancelOnError: true,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    for (final subscription in _streamSubscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Magnetometer")),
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

              // error
              if (!hasMagnetometerSensor)
                CustomText.error(
                    "Your device doesn't have magnetometer sensor."),

              // results
              CustomText.regular(
                  "X :: ${_magnetometerEvent?.x.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Y :: ${_magnetometerEvent?.y.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Z :: ${_magnetometerEvent?.z.toStringAsFixed(1)}"),
              CustomText.regular(
                  "Interval :: ${_magnetometerLastInterval.toString() ?? '?'} ms"),
            ],
          ),
        ),
      ),
    );
  }
}
