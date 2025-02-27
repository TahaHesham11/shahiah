import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/models/notifications.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final Repository repo;
  NotificationCubit(this.repo) : super(NotificationInitial());
  static NotificationCubit of(context) => BlocProvider.of(context);
  NotificationsResponse? notificationsResponse;

  void getAllNotifications() async {
    emit(NotificationLoading());
    final result = await repo.getAllNotifications();
    result.fold(
      (l) => emit(NotificationError(l.toString())),
      (r) {
        notificationsResponse = r;
        emit(NotificationLoaded());
      },
    );
  }

  void markAllAsRead() async {
    emit(NotificationLoading());
    final result = await repo.markAllAsRead();
    result.fold(
      (l) => emit(NotificationError(l.toString())),
      (r) => getAllNotifications(),
    );
  }

  void deleteAllNotifications() async {
    emit(NotificationLoading());
    final result = await repo.deleteAllNotifications();
    result.fold(
      (l) => emit(NotificationError(l.toString())),
      (r) {
        getAllNotifications();
        emit(NotificationEmpty());
      },
    );
  }

// void markAsRead(int id) async {
//   emit(NotificationLoading());
//   final result = await repo.markAsRead(id);
//   result.fold(
//     (l) => emit(NotificationError(l.toString())),
//     (r) => getAllNotifications(),
//   );
// }
// void deleteNotification(int id) async {
//   emit(NotificationLoading());
//   final result = await repo.deleteNotification(id);
//   result.fold(
//         (l) => emit(NotificationError(l.toString())),
//         (r) => getAllNotifications(),
//   );
// }
}
