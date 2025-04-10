import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/features/data/date_source/remote/api/dio_consumer.dart';
import 'package:shahiah/features/data/models/provider/global/question_provider_model.dart';
import 'package:shahiah/features/data/repositories/provider_repository.dart';

part 'question_state.dart';

class QuestionCubit extends Cubit<QuestionState> {
  QuestionCubit() : super(QuestionInitial());
  UserRepository userRepository = UserRepository(api: DioConsumer(dio: Dio()));

  static QuestionCubit get(context) => BlocProvider.of(context);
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

    final response = await userRepository.getQuestion();
    response.fold(
      (errorMessage) => emit(GetQuestionUserFailed(errMessage: errorMessage)),
      (signInModel) async {
        questionProviderModel = signInModel;

        emit(GetQuestionUserSuccess());
      },
    );
  }
}
