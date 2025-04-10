part of 'notification_cubit.dart';

sealed class NotificationState {}

final class NotificationInitial extends NotificationState {}

final class GetAllNotificationLoading extends NotificationState {}

final class GetAllNotificationSuccess extends NotificationState {}

final class GetAllNotificationFailed extends NotificationState {}

final class ReadAllNotificationLoading extends NotificationState {}

final class ReadAllNotificationSuccess extends NotificationState {}

final class ReadAllNotificationFailed extends NotificationState {
  final String? errMessage;

  ReadAllNotificationFailed({this.errMessage});
}

final class ReadOneNotificationLoading extends NotificationState {}

final class ReadOneNotificationSuccess extends NotificationState {}

final class ReadOneNotificationFailed extends NotificationState {
  final String? errMessage;

  ReadOneNotificationFailed({this.errMessage});
}
