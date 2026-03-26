import 'package:flutter/material.dart';
import 'package:music_app/data/repositories/artists/artist_repository.dart';
import 'package:music_app/data/repositories/songs/song_repository.dart';
import 'package:music_app/model/artists/artist.dart';
import 'package:music_app/model/songs/song.dart';
import 'package:music_app/ui/states/player_state.dart';
import 'package:music_app/ui/utils/async_value.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;
  final ArtistRepository artistRepository;

  AsyncValue<List<Song>> songsValue = AsyncValue.loading();
  Map<String, Artist> _artistsById = {};

  LibraryViewModel({required this.songRepository, required this.playerState, required this.artistRepository}) {
    playerState.addListener(notifyListeners);

    // init
    _init();
  }

  @override
  void dispose() {
    playerState.removeListener(notifyListeners);
    super.dispose();
  }

  void _init() async {
    fetchSong();
  }

  void fetchSong() async {
    // 1- Loading state
    songsValue = AsyncValue.loading();
    notifyListeners();

    try {
      final songs = await songRepository.fetchSongs();
      final artists = await artistRepository.fetchArtists();

      _artistsById = {for (final artist in artists) artist.id: artist};

      songsValue = AsyncValue.success(songs);
    } catch (e) {
      // 3- Fetch is unsucessfull
      songsValue = AsyncValue.error(e);
    }
    notifyListeners();
  }

  bool isSongPlaying(Song song) => playerState.currentSong == song;

  Artist? artistForSong(Song song) => _artistsById[song.artistId];

  void start(Song song) => playerState.start(song);
  void stop(Song song) => playerState.stop();
}
