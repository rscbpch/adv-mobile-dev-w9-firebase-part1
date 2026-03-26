import 'package:flutter/material.dart';
import 'package:music_app/model/artists/artist.dart';
import 'package:music_app/model/songs/song.dart';

class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.artist,
    required this.isPlaying,
    required this.onTap,
  });

  final Song song;
  final Artist? artist;
  final bool isPlaying;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15)
        ),
        child: ListTile(
          onTap: onTap,
          title: Text(song.title),
          subtitle: Row(
            children: [
              Text('${song.duration.inMinutes} mins'),
              const SizedBox(width: 12),
              if (artist != null)
                Text('${artist!.name} – ${artist!.genre}')
            ],
          ),
          leading: CircleAvatar(
            backgroundImage: NetworkImage(song.imageUrl.toString()),
          ),
          trailing: Text(
            isPlaying ? "Playing" : "",
            style: TextStyle(color: Colors.amber),
          ),
        ),
      ),
    );
  }
}
