import 'package:anime_watcher/features/details/data/data_source/details_mock_data_source.dart';
import 'package:anime_watcher/features/details/domain/entities/anime_details.dart';
import 'package:anime_watcher/features/details/domain/repositories/details_repository.dart';

class DetailsRepositoryImpl implements DetailsRepository {
  final DetailsDataSource dataSource;

  DetailsRepositoryImpl({required this.dataSource});

  @override
  Future<AnimeDetails> getDetails(String id) async {
    final model = await dataSource.fetchDetails(id);
    return model;
  }
}
