import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/network/repository/repository_imports.dart';

part 'contact_us_state.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  final Repository repository;

  ContactUsCubit(this.repository) : super(InitialContactUsState());

  static ContactUsCubit of(context) => BlocProvider.of(context);

  void contactUs({required String subject, required String type, required String message}) async {
    emit(LoadingContactUsState());
    final f = await repository.contactUs(subject: subject, type: type, message: message);
    f.fold(
      (l) => emit(ErrorContactUsState(l.message)),
      (r) => emit(SuccessContactUsState(r.message)),
    );
  }

  final List<String> messageTypes = ['suggestion', 'complaint', 'inquiry'];
}
