// ignore_for_file: type_literal_in_constant_pattern

import 'package:flutter/cupertino.dart';

import '../../common/alert_message.dart';
import '../../core/helpers/navigator/named_navigator_impl.dart';
import '../../core/helpers/network/cubit/state.dart';
import '../../feature/user/auth/login/login_imports.dart';
import '../consts/strings.dart';

void networkCubitListener(BuildContext context, NetworkStates state) {
  switch (state.runtimeType) {
    case UnauthenticatedState:
      showErrorToastNormal(AppStrings.unauthenticatedMessage);
      NamedNavigatorImpl.push(const LoginScreen(), clean: true);
      return;
    case SocketErrorState:
      showErrorToastNormal('Internet Connection Error');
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
