import 'package:anime_watcher/features/details/domain/entities/anime_details.dart';

class AnimeDetailsModel extends AnimeDetails {
  const AnimeDetailsModel({
    required super.id,
    required super.title,
    required super.tags,
    required super.description,
    required super.backgroundImagePath,
    required super.titleImagePath,
    required super.viewsText,
    required super.clapsText,
    required super.seasonsText,
  });

  factory AnimeDetailsModel.fromMap(Map<String, dynamic> map) {
    return AnimeDetailsModel(
      id: map['id'] as String,
      title: map['title'] as String,
      tags: List<String>.from(map['tags'] as List<dynamic>),
      description: map['description'] as String,
      backgroundImagePath: map['backgroundImagePath'] as String,
      titleImagePath: map['titleImagePath'] as String,
      viewsText: map['viewsText'] as String,
      clapsText: map['clapsText'] as String,
      seasonsText: map['seasonsText'] as String,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'tags': tags,
    'description': description,
    'backgroundImagePath': backgroundImagePath,
    'titleImagePath': titleImagePath,
    'viewsText': viewsText,
    'clapsText': clapsText,
    'seasonsText': seasonsText,
  };
}
