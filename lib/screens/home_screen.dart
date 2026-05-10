import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/music_provider.dart';
import '../services/song_service.dart';
import '../widgets/song_tile.dart';
import 'player_screen.dart';
import 'favorite_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String search = '';

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final provider = Provider.of<MusicProvider>(context, listen: false);

      provider.setSongs(SongService.getSongs());
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MusicProvider>(context);

    final filteredSongs = provider.songs
        .where(
          (song) => song.title.toLowerCase().contains(search.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Music App'),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoriteScreen()),
              );
            },
            icon: const Icon(Icons.favorite, color: Colors.red),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Tìm bài hát...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredSongs.length,
              itemBuilder: (context, index) {
                final song = filteredSongs[index];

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
          ),
        ],
      ),
    );
  }
}
