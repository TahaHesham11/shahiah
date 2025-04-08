import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../common/alert_message.dart';
import '../../domain/use_cases/add_message.dart';
import 'add_message_state.dart';

class AddMessageCubit extends Cubit<AddMessageState> {
  AddMessageCubit({required this.addMessage}) : super(AddMessageInitial());

  final AddMessage addMessage;

  Future<void> fAddMessage(AddMessageParams params) async {
    emit(AddMessageLoading());

    final response = await addMessage(params);
    response.fold(
      (l) async {
        showErrorToast(l.toString());
        emit(AddMessageError(l.toString()));
      },
      (confirmed) {
        // showSuccessToast('message_sent_successfully'.tr());
        emit(AddMessageSuccess());
      },
    );
  }
}
