import 'package:music_app/data/repositories/songs/song_repository.dart';
import 'package:music_app/data/repositories/songs/song_repository_firebase.dart';
import 'package:music_app/model/songs/song.dart';

void main() async {
  //   Instantiate the  song_repository_mock
  SongRepository songRepository = SongRepositoryFirebase();

  List<Song> songs = await songRepository.fetchSongs();

  for (var song in songs) {
    print(song);
  }
}
