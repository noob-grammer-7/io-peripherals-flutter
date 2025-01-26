import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:io_peripherals/features/accelerometer/accelerometer_page.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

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
              // accelerometer
              Card(
                child: ListTile(
                  onTap: () => context.push('/accelerometer'),
                  title: CustomText.bold("Accelerometer"),
                  subtitle: CustomText.small(
                      "Measures acceleration forces acting on the device."),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),

              // gyroscope
              Card(
                child: ListTile(
                  isThreeLine: true,
                  onTap: () => context.push('/gyroscope'),
                  title: CustomText.bold("Gyroscope"),
                  subtitle: CustomText.small(
                      "Measures the device's angular velocity or rotational movement."),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),

              // magnetometer
              Card(
                child: ListTile(
                  isThreeLine: true,
                  onTap: () => context.push('/magnetometer'),
                  title: CustomText.bold("Magnetometer"),
                  subtitle: CustomText.small(
                      "Measures the strength and direction of magnetic fields."),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),

              // barometer
              Card(
                child: ListTile(
                  onTap: () => context.push('/barometer'),
                  title: CustomText.bold("Barometer"),
                  subtitle: CustomText.small("Measures atmospheric pressure."),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),

              // geolocator
              Card(
                child: ListTile(
                  isThreeLine: true,
                  onTap: () => context.push('/geolocator'),
                  title: CustomText.bold("Geolocator"),
                  subtitle: CustomText.small(
                      "Determines geographic location of the device using GPS, Wi-Fi, or cellular networks."),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),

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
