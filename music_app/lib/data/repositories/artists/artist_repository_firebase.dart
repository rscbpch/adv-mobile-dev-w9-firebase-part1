import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:music_app/data/dtos/artist_dto.dart';
import 'package:music_app/data/repositories/artists/artist_repository.dart';
import 'package:music_app/model/artists/artist.dart';

class ArtistRepositoryFirebase extends ArtistRepository {
  static final Uri artistsUri = Uri.https(
    'first-firebase-6dab1-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/artists.json'
  );

  @override
  Future<List<Artist>> fetchArtists() async {
    final http.Response response = await http.get(artistsUri);
    
    if (response.statusCode == 200) {
      Map<String, dynamic> songJson = json.decode(response.body);
      List<Artist> result = [];

      for (var iterable in songJson.entries) {
        result.add(ArtistDto.fromJson(iterable.key, iterable.value));
      }

      return result;
    } else {
      throw Exception('Failed to load posts');
    }
  }

  @override
  Future<Artist?> fetchArtistById() async {
    throw UnimplementedError();
  }
}
