import 'package:flutter/material.dart';

import '../models/song.dart';

class SongTile extends StatelessWidget {
  final Song song;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const SongTile({
    super.key,
    required this.song,
    required this.onTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          song.imageUrl,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),
      ),

      title: Text(song.title),

      subtitle: Text(song.artist),

      trailing: IconButton(
        onPressed: onFavorite,
        icon: Icon(
          song.isFavorite ? Icons.favorite : Icons.favorite_border,
          color: Colors.red,
        ),
      ),

      onTap: onTap,
    );
  }
}
