import '../../model/artists/artist.dart';

class ArtistDto {
  static const String idKey = 'id';
  static const String genreKey = 'genre';
  static const String imageUrlKey = 'imageUrl'; 
  static const String nameKey = 'name'; 

  static Artist fromJson(String id, Map<String, dynamic> json) {
    // assert(json[idKey] is String);
    assert(json[genreKey] is String);
    assert(json[imageUrlKey] is String);
    assert(json[nameKey] is String);

    return Artist(
      id: id,
      genre: json[genreKey],
      imageUrl: Uri.parse(json[imageUrlKey]),
      name: json[nameKey],
    );
  }

  /// Convert Song to JSON
  Map<String, dynamic> toJson(Artist artist) {
    return {
      idKey: artist.id,
      genreKey: artist.genre,
      imageUrlKey: artist.imageUrl.toString(),
      nameKey: artist.name,
      
    };
  }
}
