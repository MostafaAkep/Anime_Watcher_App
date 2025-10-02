import 'package:anime_watcher/features/details/domain/entities/anime_details.dart';

abstract class DetailsRepository {
  Future<AnimeDetails> getDetails(String id);
}
