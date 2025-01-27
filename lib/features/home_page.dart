import 'package:flutter/material.dart';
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
            spacing: 16.0,
            children: [
              ...AppConstants.sensors.map((sensor) {
                bool isThreeLine = true;

                if (sensor['title'] == "accelerometer" ||
                    sensor['title'] == "magnetometer" ||
                    sensor['title'] == "barometer" ||
                    sensor['title'] == "torch" ||
                    sensor['title'] == "speaker") {
                  isThreeLine = false;
                }

                return Card(
                  child: ListTile(
                    isThreeLine: isThreeLine,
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
