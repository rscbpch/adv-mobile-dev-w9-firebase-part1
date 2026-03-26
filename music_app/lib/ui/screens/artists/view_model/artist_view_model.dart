import 'package:flutter/material.dart';
import 'package:music_app/data/repositories/artists/artist_repository.dart';
import 'package:music_app/model/artists/artist.dart';
import 'package:music_app/ui/utils/async_value.dart';

class ArtistViewModel extends ChangeNotifier {
  final ArtistRepository artistRepository;

  AsyncValue<List<Artist>> artistsValue = AsyncValue.loading();

  ArtistViewModel({required this.artistRepository}) {
    _init();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _init() async {
    fetchArtist();
  }

  void fetchArtist() async {
    artistsValue = AsyncValue.loading();
    notifyListeners();

    try {
      List<Artist> artists = await artistRepository.fetchArtists();
      artistsValue = AsyncValue.success(artists);
    } catch (e) {
      artistsValue = AsyncValue.error(e);
    }
    notifyListeners();
  }
}
