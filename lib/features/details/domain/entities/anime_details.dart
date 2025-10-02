import 'package:equatable/equatable.dart';

class AnimeDetails extends Equatable {
  final String id;
  final String title;
  final List<String> tags;
  final String description;
  final String backgroundImagePath;
  final String titleImagePath;
  final String viewsText;
  final String clapsText;
  final String seasonsText;

  const AnimeDetails({
    required this.id,
    required this.title,
    required this.tags,
    required this.description,
    required this.backgroundImagePath,
    required this.titleImagePath,
    required this.viewsText,
    required this.clapsText,
    required this.seasonsText,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        tags,
        description,
        backgroundImagePath,
        titleImagePath,
        viewsText,
        clapsText,
        seasonsText,
      ];
}
