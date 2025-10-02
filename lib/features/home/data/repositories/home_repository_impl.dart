import 'package:anime_watcher/features/home/data/data_source/home_mock_data_source.dart';
import 'package:anime_watcher/features/home/domain/entities/anime.dart';
import 'package:anime_watcher/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeDataSource dataSource;

  HomeRepositoryImpl({required this.dataSource});

  @override
  Future<List<Anime>> getAnimes() async {
    final models = await dataSource.fetchAnimes();
    return models;
  }
}
