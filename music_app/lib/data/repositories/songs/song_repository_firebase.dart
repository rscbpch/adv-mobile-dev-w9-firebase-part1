import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:music_app/data/dtos/song_dto.dart';
import 'package:music_app/data/repositories/songs/song_repository.dart';
import 'package:music_app/model/songs/song.dart';


class SongRepositoryFirebase extends SongRepository {
  static final Uri songsUri = Uri.https(
    'first-firebase-6dab1-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/songs.json'
  );

  @override
  Future<List<Song>> fetchSongs() async {
    final http.Response response = await http.get(songsUri);

    if (response.statusCode == 200) {
      // 1 - Send the retrieved list of songs
      Map<String, dynamic> songJson = json.decode(response.body);
      List<Song> result = [];

      for (var iterable in songJson.entries) {
        result.add(SongDto.fromJson(iterable.key, iterable.value));
      }

      return result;
    } else {
      // 2- Throw expcetion if any issue
      throw Exception('Failed to load posts');
    }
  }

  @override
  Future<Song?> fetchSongById(String id) async {
    throw UnimplementedError();
  }
}
