import 'dart:convert';

import 'package:anime_watcher/features/details/data/models/anime_details_model.dart';
import 'package:flutter/services.dart' show rootBundle;

abstract class DetailsDataSource {
  Future<AnimeDetailsModel> fetchDetails(String id);
}

class DetailsMockDataSource implements DetailsDataSource {
  @override
  Future<AnimeDetailsModel> fetchDetails(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final String jsonString = await rootBundle.loadString(
      'assets/mock_data/anime.json',
    );
    final List<dynamic> jsonList =
        json.decode(jsonString) as List<dynamic>;
    final Map<String, dynamic> map = jsonList
        .cast<Map<String, dynamic>>()
        .firstWhere(
          (m) => m['id'] == id,
          orElse: () => jsonList.first as Map<String, dynamic>,
        );
    return AnimeDetailsModel.fromMap(map);
  }
}
