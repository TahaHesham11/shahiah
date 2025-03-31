part of '../more_imports.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final Repository repo;

  ProfileCubit(this.repo) : super(InitialProfileState());

  static ProfileCubit of(context) => BlocProvider.of(context);

  Future<void> init() async {
    await getProfile();
    await getSetting();
  }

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
