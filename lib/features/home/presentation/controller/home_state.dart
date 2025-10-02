part of 'home_cubit.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<Anime> animes;
  final String? errorMessage;

  const HomeState({
    required this.status,
    required this.animes,
    this.errorMessage,
  });

  const HomeState.initial()
      : status = HomeStatus.initial,
        animes = const <Anime>[],
        errorMessage = null;

  HomeState copyWith({
    HomeStatus? status,
    List<Anime>? animes,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      animes: animes ?? this.animes,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, animes, errorMessage];
}
