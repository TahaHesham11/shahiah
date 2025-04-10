import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:shahiah/features/data/models/provider/notification/get_all_notification_provider_model.dart';
import 'package:shahiah/features/data/models/provider/notification/read_all_notfifcation_provider_model.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));
  static NotificationCubit get(context) => BlocProvider.of(context);

  String formatDateTime(String? dateTime) {
    if (dateTime == null || dateTime.isEmpty) return "N/A";

    try {
      DateTime parsedDate = DateTime.parse(dateTime);
      return DateFormat('dd MMM yyyy, hh:mm a').format(parsedDate);
    } catch (e) {
      return "Invalid date";
    }
  }

  GetAllNotificationProviderModel? getAllNotificationProviderModel;
  Future<void> getAllNotifications() async {
    emit(GetAllNotificationLoading());

    final response = await userRepository.getAllNotification();
    response.fold(
      (errorMessage) => emit(GetAllNotificationFailed()),
      (signInModel) async {
        getAllNotificationProviderModel = signInModel;

        emit(GetAllNotificationSuccess());
      },
    );
  }

  ReadAllNotificationProviderModel? readAllNotificationProviderModel;
  Future<void> readAllNotifications() async {
    emit(ReadAllNotificationLoading());

    final response = await userRepository.readAllNotification();
    response.fold(
      (errorMessage) => emit(ReadAllNotificationFailed()),
      (signInModel) async {
        readAllNotificationProviderModel = signInModel;

        emit(ReadAllNotificationSuccess());
      },
    );
  }

  Future<void> readOneNotifications({required String id}) async {
    emit(ReadOneNotificationLoading());

    final response = await userRepository.readOneNotification(id: id);
    response.fold(
      (errorMessage) => emit(ReadOneNotificationFailed()),
      (signInModel) async {
        readAllNotificationProviderModel = signInModel;

        emit(ReadOneNotificationSuccess());
      },
    );
  }
}
