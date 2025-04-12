import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../../../core/models/entity/general_response.dart';
import '../../../../../../../core/models/get_all_notification_provider_model.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());

  static NotificationCubit of(context) => BlocProvider.of(context);

  NotificationResponse? model;

  Future<void> getAllNotifications() async {
    emit(GetAllNotificationLoading());
    final response = await di<UserRepository>().getAllNotification();
    response.fold(
      (l) => emit(GetAllNotificationFailed(l.toString())),
      (r) async {
        model = r;
        emit(GetAllNotificationSuccess());
      },
    );
  }

  Future<void> readNotifications([String? id]) async {
    emit(ReadNotificationLoading());
    final Either<dynamic, GeneralResponse> response;
    if (id == null) {
      response = await di<UserRepository>().readAllNotification();
    } else {
      response = await di<UserRepository>().readOneNotification(id);
    }

    response.fold(
      (l) => emit(ReadNotificationFailed(l.toString())),
      (r) async => emit(ReadNotificationSuccess(r.message)),
    );
  }
}
