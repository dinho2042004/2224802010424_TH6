import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/music_provider.dart';
import '../widgets/song_tile.dart';
import 'player_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MusicProvider>(context);

    final favorites = provider.favoriteSongs;

    return Scaffold(
      appBar: AppBar(title: const Text('Bài hát yêu thích')),
      body: favorites.isEmpty
          ? const Center(child: Text('Chưa có bài hát yêu thích'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final song = favorites[index];

                return SongTile(
                  song: song,

                  onTap: () async {
                    final realIndex = provider.songs.indexOf(song);

                    await provider.playSong(realIndex);

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PlayerScreen()),
                    );
                  },

                  onFavorite: () {
                    provider.toggleFavorite(song);
                  },
                );
              },
            ),
    );
  }
}
