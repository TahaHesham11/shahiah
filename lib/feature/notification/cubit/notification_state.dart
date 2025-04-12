part of 'notification_cubit.dart';

class NotificationState {}

class NotificationInitial extends NotificationState {}

class GetAllNotificationLoading extends NotificationState {}

class GetAllNotificationSuccess extends NotificationState {}

class GetAllNotificationFailed extends NotificationState {
  final String error;

  GetAllNotificationFailed(this.error);
}

class ReadNotificationLoading extends NotificationState {}

class ReadNotificationSuccess extends NotificationState {
  final String message;

  ReadNotificationSuccess(this.message);
}

class ReadNotificationFailed extends NotificationState {
  final String error;

  ReadNotificationFailed(this.error);
}
