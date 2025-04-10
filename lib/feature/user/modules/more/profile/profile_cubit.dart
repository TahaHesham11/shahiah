part of '../more_imports.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final Repository repo;

  ProfileCubit(this.repo) : super(InitialProfileState());

  static ProfileCubit of(context) => BlocProvider.of(context);

  UserData? _profileData;
  UserData? get profileData => _profileData ?? UserPreferencesHelper().getUserPreference()?.user;
  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  DropListModel? regionController;
  bool isEdit = false;

  void isEditSwitch() {
    isEdit = !isEdit;
    emit(ProfileEditSwitchState());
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
      fullName: nameController.text.trim(),
      phone: phoneController.text,
      cityId: '${selectedCity?.id}',
      email: emailController.text,
      gender: 'ذكر',
      countryId: '1',
      regionId: '${selectedRegion!.id!}',
      districtId: '${selectedDistricts!.id!}',
    );
    f.fold(
      (l) => emit(ErrorUpdateProfileState()),
      (r) {
        // _profileData = r;
        NamedNavigatorImpl.pop();
        showSuccessToastNormal('Profile updated successfully'.tr);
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

  DropListModel? selectedRegion;
  DropListModel? selectedCity;
  DropListModel? selectedDistricts;
  int? regionId;
  int? cityId;
  int? districtsId;
  List<DropListModel>? regionsNameList;
  List<DropListModel>? citiesNameList;
  List<DropListModel>? districtsNameList;
  List<CitiesModelData?>? citiesList;
  List<RegionsModelData?>? regionsList;
  List<CitiesModelData?>? districtsList;

  String? gender;
  List<String> genderList = ['male'.tr, 'female'.tr];
  void selectGender(String value) {
    gender = value;
    updateDropDown();
  }

  Future<void> getRegionsByCountryId() async {
    emit(ProfileGetRegionsLoading());
    selectedRegion = null;
    regionsList = null;
    regionsNameList = null;
    final f = await repo.getRegionsByCountryId(1);
    f.fold(
      (l) => emit(ProfileGetRegionsFailed(l)),
      (r) async {
        regionsList = r.data;
        regionsNameList = regionsList!.map((e) => DropListModel(id: e!.id!, name: e.name!, value: e.id)).toList();
        emit(ProfileGetRegionsSuccess());
      },
    );
  }

  Future<void> getCitiesByRegionId([int? id]) async {
    emit(ProfileGetCitiesLoading());
    selectedCity = null;
    citiesList = null;
    citiesNameList = null;
    final response = await repo.getCitiesByRegionId(id ?? (regionId ?? 1));
    response.fold(
      (l) => emit(ProfileGetCitiesFailed(l)),
      (r) async {
        citiesList = r.data;
        citiesNameList = citiesList!.map((e) => DropListModel(id: e!.id!, name: e.name!, value: e.id)).toList();
        emit(ProfileGetCitiesSuccess());
      },
    );
  }

  Future<void> getDistrictsByCityId([int? id]) async {
    emit(ProfileGetDistrictsLoading());
    selectedDistricts = null;
    districtsList = null;
    districtsNameList = null;
    final f = await repo.getDistrictsByCityId(id ?? cityId!);
    f.fold(
      (l) => emit(ProfileGetDistrictsFailed(l)),
      (r) async {
        districtsList = r.data;
        districtsNameList = districtsList!.map((e) => DropListModel(id: e!.id!, name: e.name!, value: e.id)).toList();
        emit(ProfileGetDistrictsSuccess());
      },
    );
  }

  void getRegionIdByName() {
    for (var element in regionsList!) {
      if (element!.id == selectedRegion?.id) {
        regionId = element.id;
      }
    }
    updateDropDown();
  }

  void getCityIdByName() {
    for (var element in citiesList!) {
      if (element!.id == selectedCity?.id) {
        cityId = element.id;
      }
    }
    updateDropDown();
  }

  void getDistrictIdByName() {
    for (var element in districtsList!) {
      if (element!.id == selectedDistricts?.id) {
        districtsId = element.id;
      }
    }
    log('districtsId ===> $districtsId');
    log('selectedDistricts ===> $selectedDistricts');
    updateDropDown();
  }

  void updateDropDown() => emit(ProfileUpdateDropDownState());

  ///

  late bool isSwitch = false;
  void changeSwitch() {
    isSwitch = !isSwitch;
    emit(ChangeSwitch());
  }

  GetSettingProviderModel? getSettingProviderModel;
  Future<void> getSetting() async {
    emit(GetSettingLoading());

    final response = await di<UserRepository>().getSetting();
    response.fold(
      (l) => emit(GetSettingFailed(l)),
      (r) async {
        getSettingProviderModel = r;
        log('----------///////////////');
        log(getSettingProviderModel!.data![32].value.toString());

        emit(GetSettingSuccess());
      },
    );
  }

  late bool isCheck = false;
  void changeCheck() {
    isCheck = !isCheck;
    emit(ChangeCheckState());
  }
}
