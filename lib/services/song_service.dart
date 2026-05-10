import '../models/song.dart';

class SongService {
  static List<Song> getSongs() {
    return [
      Song(
        title: 'Nơi Này Có Anh',
        artist: 'Sơn Tùng M-TP',
        imageUrl: 'assets/images/noinaycoanh.jpg',
        audioUrl: 'assets/audio/noinaycoanh.mp3',
      ),

      Song(
        title: 'See Tình',
        artist: 'Hoàng Thùy Linh',
        imageUrl: 'assets/images/seetinh.jpg',
        audioUrl: 'assets/audio/seetinh.mp3',
      ),
    ];
  }
}
