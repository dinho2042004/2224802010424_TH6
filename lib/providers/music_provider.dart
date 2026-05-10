import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../models/song.dart';

class MusicProvider extends ChangeNotifier {
  final AudioPlayer player = AudioPlayer();

  List<Song> songs = [];

  int currentIndex = 0;

  Song? get currentSong => songs.isNotEmpty ? songs[currentIndex] : null;

  List<Song> get favoriteSongs =>
      songs.where((song) => song.isFavorite).toList();

  Future<void> setSongs(List<Song> data) async {
    songs = data;
    notifyListeners();
  }

  Future<void> playSong(int index) async {
    currentIndex = index;

    await player.setAsset(songs[index].audioUrl);

    await player.play();

    notifyListeners();
  }

  void pause() {
    player.pause();
    notifyListeners();
  }

  void resume() {
    player.play();
    notifyListeners();
  }

  void nextSong() {
    if (currentIndex < songs.length - 1) {
      playSong(currentIndex + 1);
    }
  }

  void previousSong() {
    if (currentIndex > 0) {
      playSong(currentIndex - 1);
    }
  }

  void toggleFavorite(Song song) {
    song.isFavorite = !song.isFavorite;

    notifyListeners();
  }
}
