part of 'details_cubit.dart';

enum DetailsStatus { initial, loading, success, failure }

class DetailsState extends Equatable {
  final DetailsStatus status;
  final AnimeDetails? details;
  final String? errorMessage;

  const DetailsState({
    required this.status,
    this.details,
    this.errorMessage,
  });

  const DetailsState.initial()
      : status = DetailsStatus.initial,
        details = null,
        errorMessage = null;

  DetailsState copyWith({
    DetailsStatus? status,
    AnimeDetails? details,
    String? errorMessage,
  }) {
    return DetailsState(
      status: status ?? this.status,
      details: details ?? this.details,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, details, errorMessage];
}
