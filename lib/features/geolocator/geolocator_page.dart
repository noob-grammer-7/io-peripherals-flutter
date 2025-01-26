import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';
import 'package:url_launcher/url_launcher_string.dart';

// getting current location
Future<Position> _getCurrentLocation() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return Future.error('Location services are disabled');
  }

  LocationPermission permission = await Geolocator.requestPermission();

  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error("Local permissions are denied");
    }
  }

  if (permission == LocationPermission.deniedForever) {
    return Future.error(
        "Location permission are permanently denies, we cannot request further");
  }

  return await Geolocator.getCurrentPosition();
}

class GeolocatorPage extends StatefulWidget {
  const GeolocatorPage({super.key});

  @override
  State<GeolocatorPage> createState() => _GeolocatorPageState();
}

class _GeolocatorPageState extends State<GeolocatorPage> {
  // longitude
  String long = "";

  // latitude
  String lat = "";

  // listen to location updates
  void _liveLocation() {
    LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 100,
    );

    Geolocator.getPositionStream(locationSettings: locationSettings)
        .listen((Position position) {
      setState(() {
        long = position.longitude.toString();
        lat = position.latitude.toString();
      });

      log("Longitude :: $long");
      log("Latitude :: $lat");
    });
  }

  // open google map
  Future<void> _openMap(lat, long) async {
    String googleMapUrl =
        'https://www.google.com/maps/search/?api=1&query=$lat,$long';

    try {
      await canLaunchUrlString(googleMapUrl)
          ? await launchUrlString(googleMapUrl).catchError((e) {
              log("Error :: $e");
            })
          : throw 'Could not launch $googleMapUrl';
    } catch (e) {
      log("Error :: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Geo Locator")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 20.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText.small(
                  "The geolocator is responsible for determining the geographic location of the device using GPS, Wi-Fi, or cellular networks. It is widely used in navigation apps to track the device's real-time position, in location-based services like ride-sharing or delivery apps, and in fitness apps to record routes and distances traveled."),
              CustomText.regular("Latitude :: $lat"),
              CustomText.regular("Longitude :: $long"),
              ElevatedButton(
                onPressed: () {
                  _getCurrentLocation().then((value) {
                    if (!mounted) return;
                    setState(() {
                      lat = value.latitude.toString();
                      long = value.longitude.toString();
                    });

                    _liveLocation();
                  });
                },
                child: const Text("Get current location"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
