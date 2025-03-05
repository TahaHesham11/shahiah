import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/alert_message.dart';
import '../../../../common/custom_drop_list.dart';
import '../../../../core/helpers/local/user_preferences/user_preferences_helper.dart';
import '../../../../core/helpers/navigator/named_navigator_impl.dart';
import '../../../../core/helpers/network/repository/repository_imports.dart';
import '../../../../core/helpers/translation/all_translation.dart';
import '../../../../core/models/cities/region_response.dart';
import '../../../../core/models/settings_response.dart';
import '../../../../core/models/user_response/login_response.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final Repository repo;

  ProfileCubit(this.repo) : super(InitialProfileState());

  static ProfileCubit of(context) => BlocProvider.of(context);
  DeliveryData? _profileData;

  DeliveryData? get profileData => _profileData ?? UserPreferencesHelper().getUserPreference()?.user;
  final formKey = GlobalKey<FormState>();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController statusController = TextEditingController();
  DropListModel? regionController;
  DropListModel? cityController;

  Future<void> init() async {
    await getProfile();
    await getRegion();
    await getSetting();
  }

  Future<void> getProfile() async {
    emit(LoadingProfileState());
    final f = await repo.profile();
    f.fold(
      (l) => emit(ErrorProfileState()),
      (r) {
        _profileData = r;
        emit(SuccessProfileState());
      },
    );
  }

  Future<void> editProfile() async {
    emit(LoadingUpdateProfileState());
    final f = await repo.editProfile(
      fname: firstNameController.text.trim(),
      lname: lastNameController.text.trim(),
      phone: profileData!.phone!,
      cityId: '${cityController!.id}',
    );
    f.fold(
      (l) => emit(ErrorUpdateProfileState()),
      (r) {
        _profileData = r;
        NamedNavigatorImpl.pop();
        showSuccessToast('Profile updated successfully'.tr());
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

  RegionResponse? region;
  Future<void> getRegion() async {
    emit(GetRegionLoadingState());
    final f = await repo.getRegion();
    f.fold(
      (l) => emit(GetRegionErrorState(l.toString())),
      (r) {
        region = r;
        emit(GetRegionSuccessState());
      },
    );
  }

  RegionResponse? cities;
  Future<void> getCities(int id) async {
    emit(GetCitiesLoadingState());
    final f = await repo.getCity(id);
    f.fold(
      (l) => emit(GetCitiesErrorState(l.toString())),
      (r) {
        cities = r;
        emit(GetCitiesSuccessState());
      },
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

  Future<void> changeLang(String lang) async {
    emit(ChangeLangLoadingState());
    final f = await repo.changeLang(lang);
    f.fold(
      (l) => emit(ChangeLangErrorState(l.toString())),
      (r) => emit(ChangeLangSuccessState()),
    );
  }

  Future<void> changeNotificationStata() async {
    emit(ChangeNotificationLoadingState());
    final f = await repo.changeNotificationStata();
    f.fold(
      (l) => emit(ChangeNotificationErrorState(l.toString())),
      (r) => emit(ChangeNotificationSuccessState()),
    );
  }
}
