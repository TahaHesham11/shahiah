part of 'question_cubit.dart';

sealed class QuestionState {}

final class QuestionInitial extends QuestionState {}

final class GetQuestionUserLoading extends QuestionState {}

final class GetQuestionUserFailed extends QuestionState {
  final String error;

  GetQuestionUserFailed(this.error);
}

final class GetQuestionUserSuccess extends QuestionState {}

final class ChangeButtonState extends QuestionState {}
