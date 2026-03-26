import 'package:music_app/model/artists/artist.dart';

abstract class ArtistRepository {
  Future<List<Artist>> fetchArtists();
  Future<Artist?> fetchArtistById();
}
