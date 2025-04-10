import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/helpers/di/di.dart';
import '../../../../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../../data/models/provider/global/question_provider_model.dart';

part 'question_state.dart';

class QuestionCubit extends Cubit<QuestionState> {
  QuestionCubit() : super(QuestionInitial());

  static QuestionCubit of(context) => BlocProvider.of(context);
  int? expandedIndex;

  void changeButton(int index) {
    if (expandedIndex == index) {
      expandedIndex = null; // Collapse if the same item is clicked again
    } else {
      expandedIndex = index; // Expand the clicked item
    }
    emit(ChangeButtonState());
  }

  QuestionProviderModel? questionProviderModel;
  Future<void> getQuestion() async {
    emit(GetQuestionUserLoading());

    final response = await di<UserRepository>().getQuestion();
    response.fold(
      (errorMessage) => emit(GetQuestionUserFailed(errorMessage)),
      (signInModel) async {
        questionProviderModel = signInModel;

        emit(GetQuestionUserSuccess());
      },
    );
  }
}
