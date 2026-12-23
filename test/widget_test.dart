import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:io_peripherals/app.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/features/not_found/not_found_page.dart';
import 'package:io_peripherals/shared/widgets/sensor_readout.dart';

typedef _Event = ({DateTime time, double value});

void main() {
  testWidgets('home lists every peripheral and opens its page', (tester) async {
    await tester.pumpWidget(const IoPeripheralsApp());

    for (final peripheral in Peripheral.values) {
      expect(find.text(peripheral.title), findsOneWidget);
    }

    final geolocator = find.text(Peripheral.geolocator.title);
    await tester.ensureVisible(geolocator);
    await tester.tap(geolocator);
    await tester.pumpAndSettle();
    expect(find.text(Peripheral.geolocator.description), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
  });

  testWidgets('unknown route shows the error page and goes back', (
    tester,
  ) async {
    await tester.pumpWidget(const IoPeripheralsApp());

    final errorButton = find.text('Error page');
    await tester.ensureVisible(errorButton);
    await tester.tap(errorButton);
    // The error page loops an animation, so pumpAndSettle would never finish.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(NotFoundPage), findsOneWidget);

    await tester.tap(find.text('Go Back'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(NotFoundPage), findsNothing);
  });

  group('SensorReadout', () {
    late StreamController<_Event> controller;

    setUp(() => controller = StreamController<_Event>());

    Future<void> pumpReadout(WidgetTester tester) => tester.pumpWidget(
      MaterialApp(
        home: SensorReadout<_Event>(
          sensorName: 'a test sensor',
          createStream: () => controller.stream,
          timestampOf: (event) => event.time,
          readings: {'Value': (event) => event.value},
          unit: ' u',
        ),
      ),
    );

    testWidgets('shows the latest value and interval', (tester) async {
      await pumpReadout(tester);
      expect(find.text('Value :: - u'), findsOneWidget);

      final start = DateTime(2025);
      controller
        ..add((time: start, value: 1))
        ..add((
          time: start.add(const Duration(milliseconds: 200)),
          value: 2.34,
        ));
      await tester.pump();
      await tester.pump();

      expect(find.text('Value :: 2.3 u'), findsOneWidget);
      expect(find.text('Last interval :: 200 ms'), findsOneWidget);
    });

    testWidgets('reports a missing sensor', (tester) async {
      await pumpReadout(tester);

      controller.addError(Exception('no sensor'));
      await tester.pump();
      await tester.pump();

      expect(find.text("Your device doesn't have a test sensor."), findsOne);
    });

    testWidgets('cancels its subscription when removed', (tester) async {
      await pumpReadout(tester);
      expect(controller.hasListener, isTrue);

      await tester.pumpWidget(const SizedBox());
      expect(controller.hasListener, isFalse);
    });
  });
}
