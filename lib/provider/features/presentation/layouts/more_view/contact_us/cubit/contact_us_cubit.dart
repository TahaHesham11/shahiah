import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/models/provider/global/contact_us_provider_model.dart';

import '../../../../../data/date_source/remote/api/dio_consumer.dart';
import '../../../../../data/repositories/provider_repository.dart';

part 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsCubit() : super(ContactUsInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static ContactUsCubit get(context) => BlocProvider.of(context);

  final messageType = TextEditingController();
  final messageTitle = TextEditingController();
  final messageText = TextEditingController();
  final contactUsFormKey = GlobalKey<FormState>();
  String? selectedMessageType;
  SendContactUseProviderModel? sendContactUseProviderModel;
  Future<void> contactUs() async {
    if (selectedMessageType == null) {
      emit(SendContactUsFailed(errMessage: 'Please select a message type'));
      return;
    }
    emit(SendContactUsLoading());

    final response = await userRepository.sendContactUs(
        type: selectedMessageType!,
        message: messageTitle.text,
        subject: messageText.text);
    response.fold(
      (errorMessage) => emit(SendContactUsFailed(errMessage: errorMessage)),
      (signInModel) async {
        sendContactUseProviderModel = signInModel;
        messageTitle.clear();
        messageText.clear();
        selectedMessageType == null;

        emit(SendContactUsSuccess());
      },
    );
  }
}
