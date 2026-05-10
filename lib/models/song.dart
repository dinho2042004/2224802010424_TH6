class Song {
  final String title;
  final String artist;
  final String imageUrl;
  final String audioUrl;

  bool isFavorite;

  Song({
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.audioUrl,
    this.isFavorite = false,
  });
}
