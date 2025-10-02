import 'package:anime_watcher/features/home/domain/entities/anime.dart';

abstract class HomeRepository {
  Future<List<Anime>> getAnimes();
}
