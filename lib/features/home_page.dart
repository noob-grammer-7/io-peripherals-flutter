import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:io_peripherals/core/constants/constants.dart';
import 'package:io_peripherals/core/functions/functions.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Io Peripherals"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            spacing: 6.0,
            children: [
              ...AppConstants.sensors.map((sensor) {
                bool isThreeLine = true;

                if (sensor['title'] == "barometer" ||
                    sensor['title'] == "speaker" ||
                    sensor['title'] == "local_auth") {
                  isThreeLine = false;
                }

                var iconData = Icons.home;

                if (sensor['title'] == 'accelerometer') {
                  iconData = Icons.speed;
                } else if (sensor['title'] == 'gyroscope') {
                  iconData = Icons.balance_outlined;
                } else if (sensor['title'] == 'magnetometer') {
                  iconData = FontAwesomeIcons.magnet;
                } else if (sensor['title'] == 'barometer') {
                  iconData = Icons.punch_clock_rounded;
                } else if (sensor['title'] == 'geolocator') {
                  iconData = FontAwesomeIcons.map;
                } else if (sensor['title'] == 'torch') {
                  iconData = Icons.flashlight_on_outlined;
                } else if (sensor['title'] == 'speaker') {
                  iconData = Icons.speaker_outlined;
                } else if (sensor['title'] == 'local_auth') {
                  iconData = Icons.fingerprint;
                }

                return Card(
                  child: ListTile(
                    isThreeLine: isThreeLine,
                    leading: CircleAvatar(
                      backgroundColor: Colors.transparent,
                      foregroundColor: Theme.of(context).colorScheme.primary,
                      child: Icon(iconData),
                    ),
                    onTap: () =>
                        context.push('/${sensor['title']!.toLowerCase()}'),
                    title: CustomText.bold(
                        AppFunctions.pascalCaseString(sensor['title'])),
                    subtitle: CustomText.small(sensor['summary'].toString()),
                    trailing: Icon(Icons.keyboard_arrow_right_rounded),
                  ),
                );
              }),

              // error page
              OutlinedButton(
                onPressed: () => context.push('/error'),
                child: const Text("Error page"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
