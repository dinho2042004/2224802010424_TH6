import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/music_provider.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MusicProvider>(context);

    final song = provider.currentSong;

    if (song == null) {
      return const Scaffold(body: Center(child: Text('No song')));
    }

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                song.imageUrl,
                height: 300,
                width: 300,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              song.title,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            Text(song.artist, style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 30),

            StreamBuilder(
              stream: provider.player.positionStream,
              builder: (context, snapshot) {
                final position = snapshot.data ?? Duration.zero;

                final duration = provider.player.duration ?? Duration.zero;

                return Slider(
                  value: position.inSeconds.toDouble(),
                  max: duration.inSeconds == 0
                      ? 1
                      : duration.inSeconds.toDouble(),
                  onChanged: (value) {
                    provider.player.seek(Duration(seconds: value.toInt()));
                  },
                );
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: provider.previousSong,
                  icon: const Icon(Icons.skip_previous, size: 45),
                ),

                IconButton(
                  onPressed: () {
                    if (provider.player.playing) {
                      provider.pause();
                    } else {
                      provider.resume();
                    }
                  },
                  icon: Icon(
                    provider.player.playing
                        ? Icons.pause_circle
                        : Icons.play_circle,
                    size: 70,
                  ),
                ),

                IconButton(
                  onPressed: provider.nextSong,
                  icon: const Icon(Icons.skip_next, size: 45),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
