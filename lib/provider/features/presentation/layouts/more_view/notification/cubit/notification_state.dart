part of 'notification_cubit.dart';

class NotificationState {}

class NotificationInitial extends NotificationState {}

class GetAllNotificationLoading extends NotificationState {}

class GetAllNotificationSuccess extends NotificationState {}

class GetAllNotificationFailed extends NotificationState {}

class ReadAllNotificationLoading extends NotificationState {}

class ReadAllNotificationSuccess extends NotificationState {}

class ReadAllNotificationFailed extends NotificationState {
  final String? error;

  ReadAllNotificationFailed({this.error});
}

class ReadOneNotificationLoading extends NotificationState {}

class ReadOneNotificationSuccess extends NotificationState {}

class ReadOneNotificationFailed extends NotificationState {
  final String? error;

  ReadOneNotificationFailed({this.error});
}
