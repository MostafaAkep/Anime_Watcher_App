import 'package:anime_watcher/features/home/domain/entities/anime.dart';
import 'package:anime_watcher/features/home/domain/repositories/home_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;

  HomeCubit({required this.repository})
    : super(const HomeState.initial());

  Future<void> loadAnimes() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final animes = await repository.getAnimes();
      emit(
        state.copyWith(status: HomeStatus.success, animes: animes),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: HomeStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
