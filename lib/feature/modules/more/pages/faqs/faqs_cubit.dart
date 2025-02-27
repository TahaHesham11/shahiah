import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../core/models/pages/faqs_response.dart';

part 'faqs_state.dart';

class FaqsCubit extends Cubit<FaqsState> {
  final Repository repository;

  FaqsCubit(this.repository) : super(InitialFaqsState());

  static FaqsCubit of(context) => BlocProvider.of(context);
  List<QuestionModel>? faqs;

  void getFaqs() async {
    emit(LoadingFaqsState());
    final f = await repository.getFaqs();
    f.fold(
      (l) => emit(ErrorFaqsState()),
      (r) {
        faqs = r.data;
        emit(SuccessFaqsState());
      },
    );
  }

  // void toggleFAQ(int index) {
  //   if (faqs != null && index >= 0 && index < faqs!.length) {
  //     faqs![index].isOpen = !faqs![index].isOpen;
  //     emit(FaqsUpdatedState());
  //   }
  // }
}
