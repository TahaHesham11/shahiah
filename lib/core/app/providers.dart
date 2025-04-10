import '../consts/strings.dart';
import 'package:flutter/cupertino.dart';
import '../../common/alert_message.dart';
import '../../core/helpers/network/cubit/state.dart';
import '../../feature/user/auth/login/login_imports.dart';
import '../../core/helpers/navigator/named_navigator_impl.dart';
// ignore_for_file: type_literal_in_constant_pattern



void networkCubitListener(BuildContext context, NetworkStates state) {
  switch (state.runtimeType) {
    case UnauthenticatedState:
      showErrorToast(AppStrings.unauthenticatedMessage);
      NamedNavigatorImpl.push(const LoginScreen(), clean: true);
      return;
    case SocketErrorState:
      showErrorToast('Internet Connection Error');
      break;
    case ClientErrorState:
      break;
    case ServerErrorState:
      break;
    case ErrorState:
      break;
    default:
  }
}
