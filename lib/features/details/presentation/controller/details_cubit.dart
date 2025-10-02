import 'package:anime_watcher/features/details/domain/entities/anime_details.dart';
import 'package:anime_watcher/features/details/domain/repositories/details_repository.dart';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'details_state.dart';

class DetailsCubit extends Cubit<DetailsState> {
  final DetailsRepository repository;

  DetailsCubit({required this.repository})
    : super(const DetailsState.initial());

  Future<void> loadDetails(String id) async {
    emit(state.copyWith(status: DetailsStatus.loading));
    try {
      final details = await repository.getDetails(id);
      emit(
        state.copyWith(
          status: DetailsStatus.success,
          details: details,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: DetailsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
