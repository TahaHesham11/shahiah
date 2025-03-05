import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/translation/all_translation.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/loader/app_loader.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../auth/login/login_imports.dart';
import '../profile/profile_cubit.dart';
import 'more_item.dart';

class LogOutBtn extends StatelessWidget {
  const LogOutBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is SuccessLogoutState) {
          UserPreferencesHelper().logout();
          NamedNavigatorImpl.push(const LoginScreen(), clean: true);
        }
      },
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);
        if (state is LoadingLogoutState) {
          return _loading;
        } else {
          return MoreItemRow(label: 'logout'.tr(), onItemTap: () => cubit.logout());
        }
      },
    );
  }
}

class DeleteAccountBtn extends StatelessWidget {
  const DeleteAccountBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is SuccessDeleteAccountState) {
          UserPreferencesHelper().logout();
          NamedNavigatorImpl.push(const LoginScreen(), clean: true);
          showSuccessToast(state.msg);
        }
      },
      builder: (context, state) {
        final cubit = ProfileCubit.of(context);
        if (state is LoadingDeleteAccountState) {
          return _loading;
        } else {
          return MoreItemRow(
            label: 'delete account'.tr(),
            onItemTap: () => cubit.logout(),
            widget: const Icon(Icons.delete_rounded, color: AppColors.kRed),
          );
        }
      },
    );
  }
}

Widget get _loading {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 16.h),
    child: const AppLoader(),
  );
}
