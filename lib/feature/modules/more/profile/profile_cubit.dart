import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/custom_drop_list.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/pages/settings_response.dart';
import '../../../../core/models/user_response/login_response.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final Repository repo;

  ProfileCubit(this.repo) : super(InitialProfileState());

  static ProfileCubit of(context) => BlocProvider.of(context);
  UserData? _profileData;

  UserData? get profileData => _profileData ?? UserPreferencesHelper().getUserPreference()?.user;
  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  DropListModel? regionController;
  DropListModel? cityController;

  Future<void> getProfile() async {
    emit(LoadingProfileState());
    final f = await repo.profile();
    f.fold(
      (l) => emit(ErrorProfileState()),
      (r) {
        // _profileData = r;
        emit(SuccessProfileState());
      },
    );
  }

  Future<void> editProfile() async {
    emit(LoadingUpdateProfileState());
    final f = await repo.editProfile(
      fname: nameController.text.trim(),
      phone: profileData!.phone!,
      cityId: '${cityController!.id}',
    );
    f.fold(
      (l) => emit(ErrorUpdateProfileState()),
      (r) {
        // _profileData = r;
        NamedNavigatorImpl.pop();
        showSuccessToast('Profile updated successfully'.tr);
        emit(SuccessUpdateProfileState());
      },
    );
  }

  Future<void> logout() async {
    emit(LoadingLogoutState());
    final f = await repo.logout();
    f.fold(
      (l) => emit(ErrorLogoutState()),
      (r) async {
        UserPreferencesHelper().logout();
        String currentLang = await allTranslations.getPreferredLanguage();
        changeLanguage(currentLang);
        emit(SuccessLogoutState());
      },
    );
  }

  Future<void> deleteAccount() async {
    emit(LoadingDeleteAccountState());
    final f = await repo.deleteAccount();
    f.fold(
      (l) => emit(ErrorDeleteAccountState()),
      (r) => emit(SuccessDeleteAccountState(r.message.toString())),
    );
  }

  SettingsResponse? settings;
  Future<void> getSetting() async {
    emit(GetSettingLoadingState());
    final f = await repo.getSetting();
    f.fold(
      (l) => emit(GetSettingErrorState(l.toString())),
      (r) {
        settings = r;
        emit(GetSettingSuccessState());
      },
    );
  }
}
