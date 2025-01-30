part of 'notification_bloc.dart';

sealed class NotificationState {}

final class NotificationInitial extends NotificationState {}
final class NotificationLoading extends NotificationState {}
final class NotificationEmpty extends NotificationState {}
final class NotificationError extends NotificationState {
  final String errorMessage;
  NotificationError(this.errorMessage);
}
final class NotificationLoaded extends NotificationState {
  final List<NotificationEntity> notifications;
  NotificationLoaded(this.notifications);
}
