part of 'notification_cubit.dart';

abstract class NotificationState {}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationLoaded extends NotificationState {}

class NotificationError extends NotificationState {
  final String msg;
  NotificationError(this.msg);
}

class NotificationEmpty extends NotificationState {}
