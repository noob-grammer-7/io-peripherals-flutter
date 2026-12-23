import 'dart:async';

import 'package:flutter/material.dart';
import 'package:io_peripherals/shared/widgets/custom_text.dart';

/// Subscribes to a sensor stream and shows its latest values.
class SensorReadout<T extends Object> extends StatefulWidget {
  const SensorReadout({
    required this.sensorName,
    required this.createStream,
    required this.timestampOf,
    required this.readings,
    this.unit = '',
    super.key,
  });

  /// Used in the message shown when the device lacks the sensor.
  final String sensorName;

  /// Called once, when the widget is first inserted.
  final Stream<T> Function() createStream;

  final DateTime Function(T event) timestampOf;

  /// Label of each reading, mapped to how it is extracted from an event.
  final Map<String, double Function(T event)> readings;

  final String unit;

  @override
  State<SensorReadout<T>> createState() => _SensorReadoutState<T>();
}

class _SensorReadoutState<T extends Object> extends State<SensorReadout<T>> {
  /// Shorter gaps between events are not reported as an interval.
  static const _ignoreDuration = Duration(milliseconds: 20);

  late final StreamSubscription<T> _subscription;
  T? _event;
  int? _lastInterval;
  bool _isAvailable = true;

  @override
  void initState() {
    super.initState();
    _subscription = widget.createStream().listen(
      _onEvent,
      onError: (Object _) => setState(() => _isAvailable = false),
      cancelOnError: true,
    );
  }

  void _onEvent(T event) {
    final previous = _event;
    setState(() {
      if (previous != null) {
        final interval = widget
            .timestampOf(event)
            .difference(widget.timestampOf(previous));
        if (interval > _ignoreDuration) {
          _lastInterval = interval.inMilliseconds;
        }
      }
      _event = event;
    });
  }

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }

  String _format(double Function(T event) read) {
    final event = _event;
    return event == null ? '-' : read(event).toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!_isAvailable)
          CustomText.error("Your device doesn't have ${widget.sensorName}."),
        for (final MapEntry(key: label, value: read) in widget.readings.entries)
          CustomText.regular('$label :: ${_format(read)}${widget.unit}'),
        CustomText.regular('Last interval :: ${_lastInterval ?? '-'} ms'),
      ],
    );
  }
}
