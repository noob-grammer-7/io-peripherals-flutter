import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:io_peripherals/core/models/peripheral.dart';
import 'package:io_peripherals/shared/widgets/peripheral_scaffold.dart';

class SpeakerPage extends StatefulWidget {
  const SpeakerPage({super.key});

  @override
  State<SpeakerPage> createState() => _SpeakerPageState();
}

class _SpeakerPageState extends State<SpeakerPage> {
  final _source = AssetSource('audios/bird.mp3');
  final _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    // Keep the source loaded after playback has completed.
    unawaited(_player.setReleaseMode(ReleaseMode.stop));
  }

  Future<void> _playAudio() async {
    if (_player.state == PlayerState.playing) {
      await _player.stop();
    }
    await _player.play(_source, mode: PlayerMode.lowLatency);
  }

  @override
  void dispose() {
    unawaited(_player.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PeripheralScaffold(
      peripheral: Peripheral.speaker,
      children: [
        ElevatedButton(onPressed: _playAudio, child: const Text('Play Sound!')),
      ],
    );
  }
}
