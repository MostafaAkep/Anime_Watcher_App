import 'package:equatable/equatable.dart';

class Anime extends Equatable {
  final String id;
  final String title;
  final String genre;
  final String imagePath;
  final double rating;
  final String newsTitle;
  final String newsSubtitle;
  final String newsDate;

  const Anime({
    required this.id,
    required this.title,
    required this.genre,
    required this.imagePath,
    required this.rating,
    required this.newsTitle,
    required this.newsSubtitle,
    required this.newsDate,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    genre,
    imagePath,
    rating,
    newsTitle,
    newsSubtitle,
    newsDate,
  ];
}
