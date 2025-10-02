import 'dart:convert';

import 'package:anime_watcher/features/home/data/models/anime_model.dart';
import 'package:flutter/services.dart' show rootBundle;

abstract class HomeDataSource {
  Future<List<AnimeModel>> fetchAnimes();
}

class HomeMockDataSource implements HomeDataSource {
  @override
  Future<List<AnimeModel>> fetchAnimes() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final String jsonString = await rootBundle.loadString(
      'assets/mock_data/anime.json',
    );
    final List<dynamic> jsonList =
        json.decode(jsonString) as List<dynamic>;
    return jsonList.map((e) {
      final map = e as Map<String, dynamic>;
      return AnimeModel(
        id: map['id'] as String,
        title: map['title'] as String,
        genre: (map['tags'] as List<dynamic>).isNotEmpty
            ? (map['tags'] as List<dynamic>)[0] as String
            : '',
        imagePath: map['backgroundImagePath'] as String,
        rating: 5.0,
        newsTitle: map['title'] as String,
        newsSubtitle: map['viewsText'] as String,
        newsDate: map['seasonsText'] as String,
      );
    }).toList();
  }
}
