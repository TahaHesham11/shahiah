import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/network/repository/repository_imports.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final Repository repository;

  ResetPasswordCubit(this.repository) : super(ResetPasswordInitial());

  static ResetPasswordCubit of(context) => BlocProvider.of(context);

  Future<void> resetPassword(
      {required String password, required String passwordConfirm}) async {
    emit(LoadingResetPasswordState());
    final f = await repository.resetPassword(
        password: password, confirmPassword: passwordConfirm);
    f.fold(
      (l) => emit(ErrorResetPasswordState(message: l.toString())),
      (r) => emit(SuccessResetPasswordState(r.message)),
    );
  }
}
