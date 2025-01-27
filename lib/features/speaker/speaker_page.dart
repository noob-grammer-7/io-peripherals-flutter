import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:io_peripherals/core/constants/constants.dart';
import 'package:io_peripherals/core/functions/functions.dart';
import 'package:io_peripherals/shared/widgets/custom_text_widget.dart';

class SpeakerPage extends StatefulWidget {
  const SpeakerPage({super.key});

  @override
  State<SpeakerPage> createState() => _SpeakerPageState();
}

class _SpeakerPageState extends State<SpeakerPage> {
  // variables
  final String title = "speaker";

  // asset source
  final assetSource = AssetSource('audios/bird.mp3');

  // player
  late AudioPlayer player;

  // function
  _playAudio() async {
    if (player.state == PlayerState.playing) {
      await player.stop();
    }
    await player.play(assetSource, mode: PlayerMode.lowLatency);
  }

  @override
  void initState() {
    // create an audio player
    player = AudioPlayer();

    // set the release mode to keep the source after playback has completed
    player.setReleaseMode(ReleaseMode.stop);

    // Start the player as soon as the app is displayed.
    // WidgetsBinding.instance.addPostFrameCallback((_) async {
    //   await player.setSource(assetSource);
    //   await player.resume();
    // });

    super.initState();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Speaker"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 20.0,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //   description
              CustomText.regular(
                AppFunctions.getDescriptionByTitleFromList(
                  list: AppConstants.sensors,
                  title: title,
                  key: 'description',
                ),
              ),

              //   play a sound
              ElevatedButton(
                onPressed: _playAudio,
                child: const Text("Play Sound!"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
