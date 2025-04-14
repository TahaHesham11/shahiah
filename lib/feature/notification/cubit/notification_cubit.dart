import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../../../core/models/get_all_notification_provider_model.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());

  static NotificationCubit of(context) => BlocProvider.of(context);

  NotificationResponse? model;

  Future<void> getAllNotifications() async {
    emit(GetAllNotificationLoading());
    final response = await di<Repository>().getAllNotification();
    response.fold(
      (l) => emit(GetAllNotificationFailed(l.toString())),
      (r) async {
        model = r;
        emit(GetAllNotificationSuccess());
      },
    );
  }

  Future<void> readNotifications() async {
    emit(ReadNotificationLoading());
    final response = await di<Repository>().readAllNotification();

    response.fold(
      (l) => emit(ReadNotificationFailed(l.toString())),
      (r) async => emit(ReadNotificationSuccess(r.message)),
    );
  }
}
