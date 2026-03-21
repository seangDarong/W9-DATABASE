import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:w9_firebase/data/dtos/artist_dto.dart';
import 'package:w9_firebase/data/repositories/artists/artist_repository.dart';
import 'package:w9_firebase/model/artists/artist.dart';

class ArtistRepositoryFirebase implements ArtistRepository {
  final Uri artistsUri = Uri.https(
    'w9-database-d7259-default-rtdb.asia-southeast1.firebasedatabase.app',
    '/artists.json',
  );
  @override
  Future<List<Artist>> fetchArtist() async {
    final http.Response response = await http.get(artistsUri);

    if (response.statusCode == 200) {
      Map<String, dynamic> artistJson = json.decode(response.body);
      return artistJson.entries
          .map((artist) => ArtistDto.fromJson(artist.key, artist.value))
          .toList();
    }else{
      throw Exception('Failed to load artists');
    }
  }

  @override
  Future<Artist> fetchArtistById(String id) {
    throw UnimplementedError();
  }
}

