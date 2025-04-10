part of '../../more_imports.dart';

abstract class StaticPagesState {}

class InitialAboutUsState extends StaticPagesState {}

class LoadingAboutUsState extends StaticPagesState {}

class ErrorAboutUsState extends StaticPagesState {
  final String message;

  ErrorAboutUsState(this.message);
}

class SuccessAboutUsState extends StaticPagesState {}
