import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';


part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final Repository repository;
  ForgetPasswordCubit(this.repository) : super(ForgetPasswordInitial());

  static ForgetPasswordCubit of(context) => BlocProvider.of(context);

  Future<void> forgetPassword({required String password, required String confirmPassword}) async {
    emit(ForgetPasswordLoadingState());
    final f = await repository.resetPassword(password: password, confirmPassword: confirmPassword);
    f.fold(
      (r) => emit(ForgetPasswordSuccessState()),
      (l) => emit(ForgetPasswordErrorState(l.toString())),
    );
  }
}
