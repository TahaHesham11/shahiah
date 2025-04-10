import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../data/models/provider/global/contact_us_provider_model.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';

part 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  ContactUsCubit() : super(ContactUsInitial());

  static ContactUsCubit of(context) => BlocProvider.of(context);

  final messageType = TextEditingController();
  final messageTitle = TextEditingController();
  final messageText = TextEditingController();
  final contactUsFormKey = GlobalKey<FormState>();
  String? selectedMessageType;
  SendContactUseProviderModel? sendContactUseProviderModel;
  Future<void> contactUs() async {
    if (selectedMessageType == null) {
      emit(SendContactUsFailed('Please select a message type'));
      return;
    }
    emit(SendContactUsLoading());

    final response = await di<UserRepository>()
        .sendContactUs(type: selectedMessageType!, message: messageTitle.text, subject: messageText.text);
    response.fold(
      (errorMessage) => emit(SendContactUsFailed(errorMessage)),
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
