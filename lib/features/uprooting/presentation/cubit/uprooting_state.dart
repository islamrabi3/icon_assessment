part of 'uprooting_cubit.dart';

abstract class UprootingState {}

class UprootingInitial extends UprootingState {}

class UprootingLoading extends UprootingState {}

class UprootingPaginationLoading extends UprootingState {}

class UprootingLoaded extends UprootingState {
  final List<UprootingNotificationEntity> notifications;

  UprootingLoaded({required this.notifications});
}

class UprootingDetailsLoaded extends UprootingState {
  final UprootingNotificationEntity notification;

  UprootingDetailsLoaded({required this.notification});
}

class UprootingFilterChanged extends UprootingState {}

class UprootingError extends UprootingState {
  final String message;

  UprootingError(this.message);
}
