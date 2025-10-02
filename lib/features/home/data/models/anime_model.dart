import 'package:anime_watcher/features/home/domain/entities/anime.dart';

class AnimeModel extends Anime {
  const AnimeModel({
    required super.id,
    required super.title,
    required super.genre,
    required super.imagePath,
    required super.rating,
    required super.newsTitle,
    required super.newsSubtitle,
    required super.newsDate,
  });

  factory AnimeModel.fromMap(Map<String, dynamic> map) {
    return AnimeModel(
      id: map['id'] as String,
      title: map['title'] as String,
      genre: map['genre'] as String,
      imagePath: map['imagePath'] as String,
      rating: (map['rating'] as num).toDouble(),
      newsTitle: map['newsTitle'] as String,
      newsSubtitle: map['newsSubtitle'] as String,
      newsDate: map['newsDate'] as String,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'genre': genre,
    'imagePath': imagePath,
    'rating': rating,
    'newsTitle': newsTitle,
    'newsSubtitle': newsSubtitle,
    'newsDate': newsDate,
  };
}
